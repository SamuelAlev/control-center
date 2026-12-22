import 'dart:io';

import 'package:cc_domain/features/skills/domain/ports/skill_scan_port.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_scan_types.dart';
import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';
import 'package:cc_harness_runtime/cc_harness_runtime.dart';
import 'package:path/path.dart' as p;

/// One skill a repo in the space ships, with the repo it came from.
class RepoSkillEntry {
  /// Creates a [RepoSkillEntry].
  const RepoSkillEntry({
    required this.repo,
    required this.repoId,
    required this.slug,
    required this.name,
    required this.description,
    required this.dir,
  });

  /// The repo directory name under `<spaceRoot>/repos/` (or the repository's
  /// name, for a skill read from its linked checkout).
  final String repo;

  /// The workspace's id of the repository, or null when the catalog was not
  /// told which repository the directory holds.
  final String? repoId;

  /// The skill's directory name.
  final String slug;

  /// Frontmatter `name`, falling back to [slug].
  final String name;

  /// Frontmatter `description`.
  final String description;

  /// Absolute path to the skill directory inside the worktree.
  final String dir;

  /// Absolute path to the skill's `SKILL.md`.
  String get path => p.join(dir, 'SKILL.md');

  /// The name a human types to invoke this skill explicitly, qualified by its
  /// repo so two repos may each ship a `testing`.
  ///
  /// Mirrors the directory-qualified form the wider ecosystem settled on
  /// (`apps/web:deploy`), so the disambiguation looks familiar rather than
  /// invented here.
  String get qualifiedName => '$repo:$name';

  /// The ref a run's skill selection names this skill by
  /// (`repo:<repoId>:<slug>`), or null when the repository is unknown or the
  /// slug cannot be a ref.
  SkillRef? get ref {
    final id = repoId;
    if (id == null ||
        !SkillRef.isValidPart(id) ||
        !SkillRef.isValidPart(slug)) {
      return null;
    }
    return SkillRef.repo(id, slug);
  }
}

/// What every repo in a space ships, behind the supply-chain scan gate.
///
/// Shared by the two things that need it and must never disagree: the projector
/// that links every repo's skills into the overlay, and the RPC that lists them
/// for the composer's slash palette. If they used separate gates, the palette
/// could offer a name the server then refuses to load — the exact failure mode
/// the workspace skills already had.
///
/// The active repo decides whose root instructions are inlined, not which
/// skills exist: Claude Code's Skill tool only sees `.claude/skills` in the
/// working directory, so a skill left under `repos/<name>/` is unreachable. A
/// slug two repos both ship is linked under a repo-qualified name, so the bare
/// name cannot run the wrong repository's instructions. A human naming a skill
/// reaches any repo the same way.
class RepoSkillCatalog {
  /// Creates a [RepoSkillCatalog].
  ///
  /// [_scanner] is the mandatory gate: a repo is cloned content and its skills
  /// reach a prompt, so they pass the same verdict an installed skill does.
  /// Null yields nothing at all rather than ungated content.
  ///
  /// [repoIds] names the repository each worktree directory holds (directory
  /// name to repository id), so an entry carries its [RepoSkillEntry.ref].
  /// [selection] restricts the catalog to the repository skills it names;
  /// null offers every one. A skill outside the selection is neither scanned
  /// nor offered, and a skill whose repository is unknown is outside every
  /// selection.
  RepoSkillCatalog({
    required this.workspaceId,
    required this.reposDir,
    Map<String, String> repoIds = const {},
    Iterable<SkillRef>? selection,
    this._scanner,
    this._onWarning,
  }) : _repoIds = Map.unmodifiable(repoIds),
       _selection = selection?.where((ref) => ref.isRepo).toSet();

  /// The workspace the space belongs to; scopes the scanner's result cache.
  final String workspaceId;

  /// The space's shared worktree directory (`<spaceRoot>/repos`).
  final String reposDir;

  final Map<String, String> _repoIds;
  final Set<SkillRef>? _selection;

  final SkillScanPort? _scanner;
  final void Function(String message)? _onWarning;

  /// Verdict memo, keyed by repository id (else directory), directory and
  /// slug. Without it a run that moves back and forth between two repos
  /// re-scans the same unchanged files on every switch.
  final Map<String, bool> _admitted = {};

  /// The repo directory names checked out in this space.
  List<String> repos() {
    try {
      return [
        for (final entity in Directory(reposDir).listSync(followLinks: false))
          if (entity is Directory) p.basename(entity.path),
      ]..sort();
    } on FileSystemException catch (e) {
      _onWarning?.call('RepoSkillCatalog: cannot list $reposDir: $e');
      return const [];
    }
  }

  /// Every admitted skill across every repo in the space.
  Future<List<RepoSkillEntry>> listAll() async {
    final all = <RepoSkillEntry>[];
    for (final repo in repos()) {
      all.addAll(await forRepo(repo));
    }
    return all;
  }

  /// [repo]'s admitted skills, and the slugs the gate withheld.
  Future<({List<RepoSkillEntry> admitted, List<String> withheld})> inspect(
    String repo,
  ) => _inspectAt(
    repo: repo,
    root: p.join(reposDir, repo),
    repoId: _repoIds[repo],
  );

  /// The admitted skills and the withheld slugs of the checkout at [root],
  /// which holds the repository [repoId] named [repo]. Reads files only.
  Future<({List<RepoSkillEntry> admitted, List<String> withheld})>
  inspectCheckout({
    required String repo,
    required String root,
    required String repoId,
  }) => _inspectAt(repo: repo, root: root, repoId: repoId);

  Future<({List<RepoSkillEntry> admitted, List<String> withheld})> _inspectAt({
    required String repo,
    required String root,
    required String? repoId,
  }) async {
    if (!Directory(root).existsSync()) {
      return (admitted: const <RepoSkillEntry>[], withheld: const <String>[]);
    }
    final admitted = <RepoSkillEntry>[];
    final withheld = <String>[];
    for (final entry in await _discover(repo, repoId, root)) {
      if (!_selected(entry)) {
        continue;
      }
      if (await _admits(entry)) {
        admitted.add(entry);
      } else {
        withheld.add(entry.slug);
      }
    }
    return (admitted: admitted, withheld: withheld);
  }

  /// [repo]'s admitted skills.
  Future<List<RepoSkillEntry>> forRepo(String repo) async =>
      (await inspect(repo)).admitted;

  /// Whether more than one admitted skill matches [name].
  ///
  /// A qualified `<repo>:<skill>` names one repo, so it is never ambiguous. A
  /// bare name is ambiguous when two repositories each ship it — those are
  /// different instructions, and a caller must not pick one.
  Future<bool> isAmbiguous(String name) async {
    if (name.indexOf(':') > 0) {
      return false;
    }
    var matches = 0;
    for (final entry in await listAll()) {
      if (entry.name == name || entry.slug == name) {
        matches++;
        if (matches > 1) {
          return true;
        }
      }
    }
    return false;
  }

  /// Resolves a name to one skill, or null.
  ///
  /// Accepts the qualified `<repo>:<name>` form, and a bare name when exactly
  /// one repo ships it — an ambiguous bare name resolves to nothing rather than
  /// silently picking a repo, because the two are different instructions and
  /// guessing wrong is worse than saying so.
  Future<RepoSkillEntry?> resolve(String name) async {
    final colon = name.indexOf(':');
    if (colon > 0) {
      final repo = name.substring(0, colon);
      final skill = name.substring(colon + 1);
      for (final entry in await forRepo(repo)) {
        if (entry.name == skill || entry.slug == skill) {
          return entry;
        }
      }
      return null;
    }
    final matches = [
      for (final entry in await listAll())
        if (entry.name == name || entry.slug == name) entry,
    ];
    return matches.length == 1 ? matches.single : null;
  }

  /// The skills [repoRoot] ships, across every convention the scanner knows
  /// (`.agents/skills`, `.claude/skills`, `.opencode/skills`, `skills`).
  ///
  /// A repo commonly carries `.claude/skills → ../.agents/skills`, so the same
  /// skill is reachable under two spellings; the scanner's first-wins dedupe
  /// collapses them, and the slug dedupe here catches the case where two
  /// spellings disagree about a skill's frontmatter name.
  ///
  /// Links are gated to [repoRoot]: a skill entry pointing outside the worktree
  /// is not this repo's to contribute.
  Future<List<RepoSkillEntry>> _discover(
    String repo,
    String? repoId,
    String repoRoot,
  ) async {
    // A selection narrows the scan itself, so the scanner's cap counts only
    // selected skills.
    final selection = _selection;
    final infos = await HarnessSkillScanner(
      only: selection == null
          ? null
          : [
              for (final ref in selection)
                if (repoId != null && ref.repoId == repoId)
                  HarnessSkillPick(ref.slug),
            ],
    ).scan([repoRoot], permittedLinkRoots: [repoRoot]);
    final found = <String, RepoSkillEntry>{};
    for (final info in infos) {
      final dir = p.dirname(info.path);
      final slug = p.basename(dir);
      found.putIfAbsent(
        slug,
        () => RepoSkillEntry(
          repo: repo,
          repoId: repoId,
          slug: slug,
          name: info.name,
          description: info.description,
          dir: dir,
        ),
      );
    }
    return found.values.toList();
  }

  /// Whether the selection offers [entry].
  bool _selected(RepoSkillEntry entry) {
    final selection = _selection;
    if (selection == null) {
      return true;
    }
    final ref = entry.ref;
    return ref != null && selection.contains(ref);
  }

  /// Whether the scan gate admits [entry]. Fail-closed: no scanner, or a
  /// scanner that throws, admits nothing.
  Future<bool> _admits(RepoSkillEntry entry) async {
    final scanner = _scanner;
    if (scanner == null) {
      return false;
    }
    final key = '${entry.repoId ?? entry.repo}/${entry.repo}/${entry.slug}';
    final memo = _admitted[key];
    if (memo != null) {
      return memo;
    }
    var verdict = false;
    try {
      final result = await scanner.scan(
        SkillBundle(slug: entry.slug, files: _bundleFiles(entry.dir)),
        workspaceId: workspaceId,
        // Provenance only: the operator linked this repo, which is why its
        // skills are eligible at all. Never a reason to skip the scan.
        trustTier: SkillTrustTier.workspace,
        // Layers 1-2 only, matching the `create_skill` gate. This runs on the
        // dispatch path and again on every repo switch; an LLM review there
        // would put a model call in front of the agent's next turn.
        runLlmReview: false,
      );
      verdict = result.verdict.installable;
    } on Object catch (e) {
      _onWarning?.call(
        'RepoSkillCatalog: scan failed for ${entry.slug}, withholding: $e',
      );
      verdict = false;
    }
    _admitted[key] = verdict;
    return verdict;
  }

  /// The skill's files as the scanner wants them, bundle-relative.
  static Map<String, String> _bundleFiles(String dir) {
    final files = <String, String>{};
    for (final entity in Directory(
      dir,
    ).listSync(recursive: true, followLinks: false)) {
      if (entity is! File) {
        continue;
      }
      try {
        files[p.relative(entity.path, from: dir)] = entity.readAsStringSync();
      } on Object {
        // A binary or unreadable asset contributes no text to scan; the
        // verdict is about the instructions.
        continue;
      }
    }
    return files;
  }
}
