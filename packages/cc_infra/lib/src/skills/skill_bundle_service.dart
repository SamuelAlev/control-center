import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/skill_events.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/skills/domain/entities/skill_lock.dart';
import 'package:cc_domain/features/skills/domain/exceptions/skill_scan_blocked_exception.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_bundle_port.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_scan_port.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_source_port.dart';
import 'package:cc_domain/features/skills/domain/repositories/skill_scan_repository.dart';
import 'package:cc_domain/features/skills/domain/scanner/installed_skill_status.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_capability_extractor.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_scan_types.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_static_rules.dart';
import 'package:cc_harness/tools.dart';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:pool/pool.dart';

/// Resolves a GitHub skill to its full, pinned file set: given the repo-relative
/// path of a skill's `SKILL.md` and a [ref], returns every file of the skill's
/// directory (path relative to the directory) at a commit SHA. [workspaceId]
/// selects the credential: the workspace's GitHub App reads it, or the
/// [actingUserId]'s own sign-in when the App cannot and a person asked.
/// Injected so the service is testable without a live GitHub client.
typedef GitHubSkillFilesFetcher =
    Future<SourceSkillFiles> Function({
      required String workspaceId,
      required String owner,
      required String repo,
      required String path,
      String? ref,
      String? actingUserId,
    });

/// Resolves the latest commit SHA touching a path on a branch (null branch =
/// default branch). Injected for the update-check; null disables it.
typedef GitHubLatestCommitResolver =
    Future<String?> Function({
      required String workspaceId,
      required String owner,
      required String repo,
      required String path,
      String? branch,
      String? actingUserId,
    });

/// Resolves a repo's default branch. Injected for the update-check.
typedef GitHubDefaultBranchResolver =
    Future<String?> Function({
      required String workspaceId,
      required String owner,
      required String repo,
      String? actingUserId,
    });

/// Content-addresses, pins and installs workspace skill bundles, persisting a
/// `skills-lock.json` next to the workspace's skills.
///
/// Hashing is a rolled-up SHA256: every file in the skill directory is hashed,
/// the per-file hashes are combined in sorted path order and that digest is
/// the skill's content address. A GitHub install is pinned to a commit SHA so
/// the recorded hash is reproducible.
class SkillBundleService implements SkillBundlePort {
  /// Creates a [SkillBundleService].
  ///
  /// [_scanner] is the mandatory install-gate (PRD 23 §2). It is OPTIONAL only so
  /// pre-scanner callers/tests still compile — when null the gate is a no-op and
  /// behavior is unchanged. The server ALWAYS wires it; a wired scanner is
  /// fail-closed (a quarantine verdict or a scanner error aborts before write).
  SkillBundleService({
    required WorkspaceFilesystemPort filesystem,
    required GitHubSkillFilesFetcher fetchGitHubSkill,
    this._scanner,
    this._scanCache,
    this._actionGuard,
    this._latestCommit,
    this._defaultBranch,
    this._eventBus,
  }) : _fs = filesystem,
       _fetch = fetchGitHubSkill;

  final WorkspaceFilesystemPort _fs;
  final GitHubSkillFilesFetcher _fetch;
  final SkillScanPort? _scanner;
  final GitHubLatestCommitResolver? _latestCommit;
  final GitHubDefaultBranchResolver? _defaultBranch;

  /// Publishes [SkillUpdated] after every gated write (install / update /
  /// editor save). Null (tests) skips publishing. Consumers: the seeded
  /// `skill_analysis` pipeline trigger and any user-authored trigger.
  final DomainEventBus? _eventBus;

  /// The persisted scan cache/audit (PRD 23 §2/§3), read for status lookups:
  /// `listInstalledStatus` resolves each skill's freshest verdict by its current
  /// content hash. Null (tests) simply reports no cached verdicts.
  final SkillScanRepository? _scanCache;

  /// The shared PRD 24 action guard. When set, a skill's declared capabilities
  /// are resolved against the workspace policy at install time (before any disk
  /// write) — a capability the policy denies blocks the install. Null (pre-
  /// scanner callers / tests) skips the check.
  final ActionGuardService? _actionGuard;

  /// Publishes [SkillUpdated] for a just-written pin. Best-effort: a bus
  /// failure must never fail the write that already succeeded.
  void _publishUpdated(
    String workspaceId,
    SkillLockEntry entry,
    String origin,
  ) {
    final bus = _eventBus;
    if (bus == null) {
      return;
    }
    try {
      bus.publish(
        SkillUpdated(
          workspaceId: workspaceId,
          slug: entry.slug,
          origin: origin,
          computedHash: entry.computedHash,
          scanVerdict: entry.scanVerdict,
          occurredAt: DateTime.now(),
        ),
      );
    } on Object {
      // The write is durable; the notification is advisory.
    }
  }

  static const String _lockFileName = 'skills-lock.json';

  @override
  Future<String?> readSkillFile(String workspaceId, String slug) =>
      _fs.readSkillFile(workspaceId, slug);

  @override
  Future<String?> computeSkillHash(String workspaceId, String slug) async {
    final dirPath = await _fs.skillDir(workspaceId, slug);
    final dir = Directory(dirPath);
    if (!dir.existsSync()) {
      // Fall back to the single SKILL.md when there is no directory listing.
      final content = await _fs.readSkillFile(workspaceId, slug);
      if (content == null) {
        return null;
      }
      return sha256.convert(utf8.encode(content)).toString();
    }
    final entries = <(String, String)>[];
    await for (final entity in dir.list(recursive: true, followLinks: false)) {
      if (entity is! File) {
        continue;
      }
      // POSIX-canonical on every platform: the hash travels in a lockfile
      // that a Windows author and a POSIX consumer must agree on, so a
      // platform-specific separator must never enter the digest.
      final rel = p.relative(entity.path, from: dirPath);
      final relPosix = Platform.isWindows ? rel.replaceAll('\\', '/') : rel;
      if (relPosix == _lockFileName) {
        continue; // The lock never hashes itself.
      }
      final bytes = await entity.readAsBytes();
      entries.add((relPosix, sha256.convert(bytes).toString()));
    }
    if (entries.isEmpty) {
      return null;
    }
    entries.sort((a, b) => a.$1.compareTo(b.$1));
    final rollup = entries.map((e) => '${e.$1}:${e.$2}').join('\n');
    return sha256.convert(utf8.encode(rollup)).toString();
  }

  @override
  Future<SkillLock> readLock(String workspaceId) async {
    final file = File(await _lockPath(workspaceId));
    if (!file.existsSync()) {
      return SkillLock.empty;
    }
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is Map<String, dynamic>) {
        return SkillLock.fromJson(decoded);
      }
    } on FormatException {
      // Malformed lock — treat as empty rather than crash an install.
    }
    return SkillLock.empty;
  }

  @override
  Future<void> writeLock(String workspaceId, SkillLock lock) async {
    final file = File(await _lockPath(workspaceId));
    await file.parent.create(recursive: true);
    const encoder = JsonEncoder.withIndent('  ');
    await file.writeAsString('${encoder.convert(lock.toJson())}\n');
  }

  @override
  Future<SkillLockEntry> installFromGitHub({
    required String workspaceId,
    required String slug,
    required String owner,
    required String repo,
    required String path,
    String? ref,
    bool allowQuarantineOverride = false,
    String? spaceId,
    String? agentId,
    String? actingUserId,
  }) async {
    final resolved = await _fetch(
      workspaceId: workspaceId,
      owner: owner,
      repo: repo,
      path: path,
      ref: ref,
      actingUserId: actingUserId,
    );
    final (scanResult, hash) = await _installGatedFiles(
      workspaceId: workspaceId,
      slug: slug,
      files: resolved.files,
      trustTier: SkillTrustTier.community,
      runLlmReview: true,
      allowQuarantineOverride: allowQuarantineOverride,
      spaceId: spaceId,
      agentId: agentId,
    );
    final entry = SkillLockEntry(
      slug: slug,
      source: '$owner/$repo',
      sourceType: SkillOrigin.github,
      skillPath: path,
      computedHash: hash,
      ref: resolved.ref,
      trustTier: SkillTrustTier.community,
      scanVerdict: scanResult?.verdict,
      rulesVersion: scanResult?.rulesVersion,
    );
    final lock = await readLock(workspaceId);
    await writeLock(workspaceId, lock.withEntry(entry));
    _publishUpdated(workspaceId, entry, SkillUpdateOrigin.github);
    return entry;
  }

  @override
  Future<SkillScanResult> previewFiles({
    required String workspaceId,
    required String slug,
    required Map<String, String> files,
  }) async {
    final scanner = _scanner;
    if (scanner == null) {
      throw StateError('No scanner is configured; cannot preview an install.');
    }
    // Scan-only: returns even a quarantine verdict, writes nothing. The bytes
    // are byte-identical to what an install would write, so the later
    // install's scan is a free cache hit.
    return scanner.scan(
      SkillBundle(slug: slug, files: files),
      workspaceId: workspaceId,
      trustTier: SkillTrustTier.community,
      runLlmReview: true,
    );
  }

  @override
  Future<SkillLockEntry?> uninstall({
    required String workspaceId,
    required String slug,
  }) async {
    final lock = await readLock(workspaceId);
    final entry = lock.skills[slug];
    await _fs.deleteSkillDir(workspaceId, slug);
    if (entry != null) {
      await writeLock(workspaceId, lock.without(slug));
    }
    return entry;
  }

  /// Replaces the skill's on-disk directory with exactly [files] (relative
  /// path → content): delete-then-write so a file dropped upstream between
  /// versions never lingers to pollute the rolled-up hash.
  Future<void> _replaceSkillDir(
    String workspaceId,
    String slug,
    Map<String, String> files,
  ) async {
    await _fs.deleteSkillDir(workspaceId, slug);
    final dirPath = await _fs.skillDir(workspaceId, slug);
    final dir = Directory(dirPath);
    await dir.create(recursive: true);
    for (final e in files.entries) {
      // Bundle paths are POSIX-relative; split explicitly so a path never
      // lands on disk as a single weirdly-named file on any platform.
      final file = File(p.joinAll([dirPath, ...e.key.split('/')]));
      await file.parent.create(recursive: true);
      await file.writeAsString(e.value);
    }
  }

  /// Gates one buffered bundle before replacing its directory and pinning the
  /// hash of exactly the files that passed both checks.
  Future<(SkillScanResult?, String)> _installGatedFiles({
    required String workspaceId,
    required String slug,
    required Map<String, String> files,
    required SkillTrustTier trustTier,
    required bool runLlmReview,
    required bool allowQuarantineOverride,
    String? spaceId,
    String? agentId,
  }) async {
    final scanResult = await _runGate(
      workspaceId: workspaceId,
      slug: slug,
      files: files,
      trustTier: trustTier,
      runLlmReview: runLlmReview,
      allowQuarantineOverride: allowQuarantineOverride,
    );
    await _checkManifestPolicy(
      workspaceId: workspaceId,
      slug: slug,
      files: files,
      scanResult: scanResult,
      spaceId: spaceId,
      agentId: agentId,
    );
    await _replaceSkillDir(workspaceId, slug, files);
    final hash = await computeSkillHash(workspaceId, slug);
    if (hash == null) {
      throw StateError('Installed skill "$slug" vanished before hashing.');
    }
    return (scanResult, hash);
  }

  @override
  Future<List<SkillUpdateCandidate>> checkUpdates(
    String workspaceId, {
    String? actingUserId,
  }) async {
    final resolveLatest = _latestCommit;
    if (resolveLatest == null) {
      return const [];
    }
    final lock = await readLock(workspaceId);
    // One default-branch lookup per repository, however many of its skills
    // are installed.
    final branches = <String, Future<String?>>{};
    final pool = Pool(_updateCheckConcurrency);
    Future<SkillUpdateCandidate?> check(SkillLockEntry entry) async {
      if (entry.sourceType != SkillOrigin.github) {
        return null;
      }
      final parts = entry.source.split('/');
      if (parts.length != 2 || parts.any((p) => p.isEmpty)) {
        return null;
      }
      try {
        final branch = await branches.putIfAbsent(
          entry.source,
          () async => _defaultBranch?.call(
            workspaceId: workspaceId,
            owner: parts[0],
            repo: parts[1],
            actingUserId: actingUserId,
          ),
        );
        final latest = await resolveLatest(
          workspaceId: workspaceId,
          owner: parts[0],
          repo: parts[1],
          path: entry.skillPath,
          branch: branch,
          actingUserId: actingUserId,
        );
        if (latest == null || latest.isEmpty) {
          return null;
        }
        final candidate = SkillUpdateCandidate(
          slug: entry.slug,
          currentRef: entry.ref ?? '',
          latestRef: latest,
        );
        return candidate.hasUpdate ? candidate : null;
      } on Object {
        // Best-effort: a network error for one skill must not fail the sweep.
        return null;
      }
    }

    try {
      final checked = await Future.wait([
        for (final entry in lock.skills.values)
          pool.withResource(() => check(entry)),
      ]);
      return [...checked.nonNulls];
    } finally {
      await pool.close();
    }
  }

  /// How many skills [checkUpdates] asks GitHub about at once.
  static const int _updateCheckConcurrency = 6;

  @override
  Future<SkillLockEntry> applyUpdate({
    required String workspaceId,
    required String slug,
    String? ref,
    bool allowQuarantineOverride = false,
    String? spaceId,
    String? agentId,
    String? actingUserId,
  }) async {
    final lock = await readLock(workspaceId);
    final existing = lock.skills[slug];
    if (existing == null) {
      throw StateError('Skill "$slug" is not installed; cannot update it.');
    }
    if (existing.sourceType != SkillOrigin.github) {
      throw StateError(
        'Skill "$slug" is not a GitHub skill; cannot update it.',
      );
    }
    final parts = existing.source.split('/');
    if (parts.length != 2 || parts.any((p) => p.isEmpty)) {
      throw StateError('Skill "$slug" has an unparseable source.');
    }

    // Re-fetch at the target ref: ONE buffer through gate → manifest → write →
    // hash → re-pin (TOCTOU-safe, identical to install).
    final resolved = await _fetch(
      workspaceId: workspaceId,
      owner: parts[0],
      repo: parts[1],
      path: existing.skillPath,
      ref: ref,
      actingUserId: actingUserId,
    );
    final (scanResult, hash) = await _installGatedFiles(
      workspaceId: workspaceId,
      slug: slug,
      files: resolved.files,
      trustTier: existing.trustTier,
      runLlmReview: true,
      allowQuarantineOverride: allowQuarantineOverride,
      spaceId: spaceId,
      agentId: agentId,
    );
    final entry = SkillLockEntry(
      slug: slug,
      source: existing.source,
      sourceType: SkillOrigin.github,
      skillPath: existing.skillPath,
      computedHash: hash,
      ref: resolved.ref,
      trustTier: existing.trustTier,
      scanVerdict: scanResult?.verdict,
      rulesVersion: scanResult?.rulesVersion,
      // The rollback chain: keep the version we just replaced.
      previousHash: existing.computedHash,
    );
    await writeLock(
      workspaceId,
      (await readLock(workspaceId)).withEntry(entry),
    );
    _publishUpdated(workspaceId, entry, SkillUpdateOrigin.github);
    return entry;
  }

  /// Reads every file in the skill's directory (lock excluded) into a bundle —
  /// the exact file set [computeSkillHash] addresses, so a scan over this bundle
  /// is keyed by the same content hash the lock pins. Returns null when the
  /// skill is absent on disk or has no files.
  Future<SkillBundle?> _readBundleFromDisk(
    String workspaceId,
    String slug,
  ) async {
    final dirPath = await _fs.skillDir(workspaceId, slug);
    final dir = Directory(dirPath);
    if (!dir.existsSync()) {
      return null;
    }
    final files = <String, String>{};
    await for (final entity in dir.list(recursive: true, followLinks: false)) {
      if (entity is! File) {
        continue;
      }
      // POSIX-canonical on every platform: the hash travels in a lockfile
      // that a Windows author and a POSIX consumer must agree on, so a
      // platform-specific separator must never enter the digest.
      final rel = p.relative(entity.path, from: dirPath);
      final relPosix = Platform.isWindows ? rel.replaceAll('\\', '/') : rel;
      if (relPosix == _lockFileName) {
        continue; // The lock never scans (or hashes) itself.
      }
      final bytes = await entity.readAsBytes();
      final text = utf8.decode(bytes);
      // Dart's UTF-8 decoder consumes an initial BOM. Keep it in the bundle
      // so replacing a locally edited directory cannot change companion bytes.
      final hasBom =
          bytes.length >= 3 &&
          bytes[0] == 0xef &&
          bytes[1] == 0xbb &&
          bytes[2] == 0xbf;
      files[relPosix] = hasBom ? '\uFEFF$text' : text;
    }
    if (files.isEmpty) {
      return null;
    }
    return SkillBundle(slug: slug, files: files);
  }

  @override
  Future<SkillScanResult> scanInstalled({
    required String workspaceId,
    required String slug,
    bool runLlmReview = true,
  }) async {
    final scanner = _scanner;
    if (scanner == null) {
      throw StateError('No scanner is configured; cannot scan a skill.');
    }
    final bundle = await _readBundleFromDisk(workspaceId, slug);
    if (bundle == null) {
      throw StateError('Skill "$slug" is not present on disk; cannot scan it.');
    }
    final lock = await readLock(workspaceId);
    final entry = lock.skills[slug];
    // Scan-only over the on-disk bytes; returns even a quarantine verdict so
    // the operator sees why. The adapter persists the result to the scan cache.
    final result = await scanner.scan(
      bundle,
      workspaceId: workspaceId,
      trustTier: entry?.trustTier ?? SkillTrustTier.workspace,
      runLlmReview: runLlmReview,
    );
    if (result.verdict == SkillScanVerdict.quarantine) {
      // Make the quarantine durable: enforcement (the agent-link filter and
      // detach passes) reads lock verdicts, so a quarantined skill MUST have a
      // lock entry — an unmanaged skill is adopted as manual-origin here. A
      // non-quarantine verdict leaves the lock untouched (scan is not a pin).
      final hash = await computeSkillHash(workspaceId, slug);
      final pinned = SkillLockEntry(
        slug: slug,
        source: entry?.source ?? 'workspace',
        sourceType: entry?.sourceType ?? SkillOrigin.manual,
        skillPath: entry?.skillPath ?? 'skills/$slug/SKILL.md',
        // Keep an existing pin (drift stays visible via verify()); only an
        // adopted unmanaged skill gets pinned, at its current hash.
        computedHash: entry?.computedHash ?? hash ?? '',
        ref: entry?.ref,
        trustTier: entry?.trustTier ?? SkillTrustTier.workspace,
        scanVerdict: result.verdict,
        rulesVersion: result.rulesVersion,
        previousHash: entry?.previousHash,
      );
      await writeLock(workspaceId, lock.withEntry(pinned));
    }
    return result;
  }

  @override
  Future<SkillLockEntry> saveLocal({
    required String workspaceId,
    required String slug,
    required String content,
    bool allowQuarantineOverride = false,
    String? spaceId,
    String? agentId,
  }) async {
    // Compose the full on-disk bundle before scanning. The editor changes
    // SKILL.md, but companion files are still installed and hash-locked.
    final existingBundle = await _readBundleFromDisk(workspaceId, slug);
    final files = {...?existingBundle?.files, 'SKILL.md': content};
    final (scanResult, hash) = await _installGatedFiles(
      workspaceId: workspaceId,
      slug: slug,
      files: files,
      trustTier: SkillTrustTier.workspace,
      runLlmReview: false,
      allowQuarantineOverride: allowQuarantineOverride,
      spaceId: spaceId,
      agentId: agentId,
    );
    final existing = (await readLock(workspaceId)).skills[slug];
    final entry = SkillLockEntry(
      slug: slug,
      // Preserve the install provenance across a local edit (a registry skill
      // edited in the UI stays a registry skill); new skills pin as manual.
      source: existing?.source ?? 'workspace',
      sourceType: existing?.sourceType ?? SkillOrigin.manual,
      skillPath: existing?.skillPath ?? 'skills/$slug/SKILL.md',
      computedHash: hash,
      ref: existing?.ref,
      trustTier: existing?.trustTier ?? SkillTrustTier.workspace,
      scanVerdict: scanResult?.verdict,
      rulesVersion: scanResult?.rulesVersion,
      // The rollback chain: keep the version we just replaced.
      previousHash: existing?.computedHash,
    );
    await writeLock(
      workspaceId,
      (await readLock(workspaceId)).withEntry(entry),
    );
    _publishUpdated(workspaceId, entry, SkillUpdateOrigin.manual);
    return entry;
  }

  @override
  Future<List<InstalledSkillStatus>> listInstalledStatus(
    String workspaceId,
  ) async {
    final slugs = await _fs.listSkillSlugs(workspaceId);
    final lock = await readLock(workspaceId);
    final cache = _scanCache;
    final statuses = <InstalledSkillStatus>[];
    for (final slug in slugs) {
      final entry = lock.skills[slug];
      final hash = await computeSkillHash(workspaceId, slug);
      if (hash == null) {
        continue; // Raced with a delete; the next refresh won't see it.
      }
      // The verdict shown is the freshest cached scan of the CURRENT bytes —
      // never the (possibly stale-pinned) lock verdict.
      final scan = cache == null
          ? null
          : await cache.latestForHash(workspaceId, hash);
      statuses.add(
        InstalledSkillStatus(
          slug: slug,
          lockState: entry == null
              ? InstalledSkillLockState.unmanaged
              : (entry.computedHash == hash
                    ? InstalledSkillLockState.managed
                    : InstalledSkillLockState.drifted),
          computedHash: hash,
          origin: entry?.sourceType,
          source: entry?.source,
          trustTier: entry?.trustTier,
          scan: scan,
        ),
      );
    }
    statuses.sort((a, b) => a.slug.compareTo(b.slug));
    return statuses;
  }

  @override
  Future<List<String>> reVerify(String workspaceId) async {
    final scanner = _scanner;
    if (scanner == null) {
      return const [];
    }
    final lock = await readLock(workspaceId);
    final reScanned = <String>[];
    for (final entry in lock.skills.values) {
      final rv = entry.rulesVersion;
      // A skill is due for a re-scan when its recorded verdict is rules-stale
      // OR its on-disk bytes drifted from the pin: the recorded verdict
      // describes the pinned bytes, not what is on disk now, so a current-rules
      // verdict over edited content is still a lie.
      var due = rv == null || rv < kSkillRulesVersion;
      if (!due) {
        final current = await computeSkillHash(workspaceId, entry.slug);
        due = current != null && current != entry.computedHash;
      }
      if (!due) {
        continue;
      }
      try {
        final bundle = await _readBundleFromDisk(workspaceId, entry.slug);
        if (bundle == null) {
          continue; // Missing on disk — surfaced by verify(), not here.
        }
        // Re-scan the on-disk bytes under the CURRENT rules (the cache misses on
        // the bumped rules version, so this genuinely re-runs). runLlmReview is
        // off — re-verify is a fast, deterministic Layers 1-2 refresh.
        final result = await scanner.scan(
          bundle,
          workspaceId: workspaceId,
          trustTier: entry.trustTier,
          runLlmReview: false,
        );
        // The pin itself is NOT refreshed: a drifted skill stays drifted (the
        // tamper signal `verify()` reports survives the sweep). Only the
        // verdict/rulesVersion move — and the verdict describes the CURRENT
        // on-disk bytes, which is what enforcement (the agent-link filter)
        // reads.
        final updated = SkillLockEntry(
          slug: entry.slug,
          source: entry.source,
          sourceType: entry.sourceType,
          skillPath: entry.skillPath,
          computedHash: entry.computedHash,
          ref: entry.ref,
          trustTier: entry.trustTier,
          scanVerdict: result.verdict,
          rulesVersion: result.rulesVersion,
          previousHash: entry.previousHash,
        );
        await writeLock(
          workspaceId,
          (await readLock(workspaceId)).withEntry(updated),
        );
        reScanned.add(entry.slug);
      } on Object {
        // Best-effort: one skill's failure never aborts the sweep.
        continue;
      }
    }
    return reScanned;
  }

  /// Runs the mandatory scan gate over [files] BEFORE any disk write and returns
  /// the passing/warning result (or null when no scanner is wired). Fail-closed: a scanner error, or a
  /// `quarantine` verdict without [allowQuarantineOverride], throws a
  /// [SkillScanBlockedException] and aborts the install.
  Future<SkillScanResult?> _runGate({
    required String workspaceId,
    required String slug,
    required Map<String, String> files,
    required SkillTrustTier trustTier,
    required bool runLlmReview,
    required bool allowQuarantineOverride,
  }) async {
    final scanner = _scanner;
    if (scanner == null) {
      return null;
    }
    final SkillScanResult result;
    try {
      result = await scanner.scan(
        SkillBundle(slug: slug, files: files),
        workspaceId: workspaceId,
        trustTier: trustTier,
        runLlmReview: runLlmReview,
      );
    } on SkillScanBlockedException {
      rethrow;
    } on Object catch (e) {
      // A scanner failure blocks the install — never write on an errored scan.
      throw SkillScanBlockedException(slug, reason: 'scan failed: $e');
    }
    if (result.verdict == SkillScanVerdict.quarantine &&
        !allowQuarantineOverride) {
      throw SkillScanBlockedException(slug, result: result);
    }
    return result;
  }

  /// Resolves the skill's declared capabilities against the PRD 24 action policy
  /// before install (PRD 23 §2). The manifest maps to [ActionClass]es; the
  /// shared [ActionGuardService] combines them most-restrictively and surfaces
  /// one confirmation for a `prompt` decision or refuses on `deny`. Fail-closed:
  /// a denied/blocked capability throws before any disk write. No-op when no
  /// guard is wired or the skill requests no classified capabilities.
  Future<void> _checkManifestPolicy({
    required String workspaceId,
    required String slug,
    required Map<String, String> files,
    required SkillScanResult? scanResult,
    String? spaceId,
    String? agentId,
  }) async {
    final guard = _actionGuard;
    if (guard == null) {
      return;
    }
    // Prefer the manifest the scanner already computed; fall back to a direct
    // extraction so the policy still applies when no scanner is wired.
    final manifest =
        scanResult?.manifest ??
        SkillCapabilityExtractor.extract(SkillBundle(slug: slug, files: files));
    final classes = <ActionClass>{};
    for (final wire in manifest.requiredActionClassWires) {
      final actionClass = ActionClass.fromWire(wire);
      if (actionClass == null) {
        throw SkillScanBlockedException(
          slug,
          reason: 'unknown required action class: $wire',
        );
      }
      classes.add(actionClass);
    }
    if (classes.isEmpty) {
      return;
    }
    final GuardVerdict verdict;
    try {
      verdict = await guard.check(
        workspaceId: workspaceId,
        classes: classes,
        spaceId: spaceId,
        agentId: agentId,
        // A distinct summary keeps this install-time capability prompt from
        // colliding with the tool-level guard's remembered decisions.
        actionSummary:
            'install skill "$slug" — wants: '
            '${manifest.labels.join(", ")} '
            '(scan: ${scanResult?.verdict.wire ?? 'n/a'})',
      );
    } on Object catch (e) {
      // Fail-closed: a policy-resolution error must not let an install through.
      throw SkillScanBlockedException(slug, reason: 'policy check failed: $e');
    }
    if (!verdict.allowed) {
      throw SkillScanBlockedException(
        slug,
        reason: 'blocked by action policy: ${verdict.reason}',
      );
    }
  }

  @override
  Future<SkillLockEntry> pinLocal({
    required String workspaceId,
    required String slug,
    SkillOrigin origin = SkillOrigin.manual,
    String source = 'workspace',
  }) async {
    final hash = await computeSkillHash(workspaceId, slug);
    if (hash == null) {
      throw StateError('Skill "$slug" is not present on disk; cannot pin it.');
    }
    final entry = SkillLockEntry(
      slug: slug,
      source: source,
      sourceType: origin,
      skillPath: 'skills/$slug/SKILL.md',
      computedHash: hash,
    );
    final lock = await readLock(workspaceId);
    await writeLock(workspaceId, lock.withEntry(entry));
    return entry;
  }

  @override
  Future<SkillVerifyResult> verify(String workspaceId) async {
    final lock = await readLock(workspaceId);
    final matched = <String>[];
    final drifted = <String>[];
    final missing = <String>[];
    final stale = <String>[];
    final quarantined = <String>[];
    for (final entry in lock.skills.values) {
      final current = await computeSkillHash(workspaceId, entry.slug);
      if (current == null) {
        missing.add(entry.slug);
      } else if (current == entry.computedHash) {
        matched.add(entry.slug);
      } else {
        drifted.add(entry.slug);
      }
      // Verdict staleness (PRD 23 §6): a skill scanned under an older rules
      // version is due for a re-scan. Derived from the lock's recorded version
      // vs the current `kSkillRulesVersion` — no scan-cache read needed.
      final rv = entry.rulesVersion;
      if (rv != null && rv < kSkillRulesVersion) {
        stale.add(entry.slug);
      }
      // A lock-recorded quarantine is blocked pending operator action (PRD 23
      // §6): enforcement (agent-link filtering) already detaches these.
      if (entry.scanVerdict == SkillScanVerdict.quarantine) {
        quarantined.add(entry.slug);
      }
    }
    return SkillVerifyResult(
      matched: matched,
      drifted: drifted,
      missing: missing,
      stale: stale,
      quarantined: quarantined,
    );
  }

  Future<String> _lockPath(String workspaceId) async {
    final skillsDir = await _fs.skillsDir(workspaceId);
    return p.join(skillsDir, _lockFileName);
  }
}
