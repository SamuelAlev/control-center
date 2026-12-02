import 'dart:async';
import 'dart:io';

import 'package:cc_domain/core/domain/ports/git_command_port.dart';
import 'package:cc_domain/core/domain/ports/repo_isolation_port.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/repo_isolation_backend.dart';
import 'package:cc_harness/cancellation.dart';
import 'package:cc_infra/src/git/working_tree_capture.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/network/forge_git_auth.dart';
import 'package:cc_infra/src/repos/space_provisioning_log.dart';
import 'package:cc_natives/cc_natives.dart';
import 'package:path/path.dart' as p;

/// [RepoIsolationPort] backed by the bundled rift CoW library.
///
/// Source repo is never written to (except rift's untracked `.rift` marker).
/// CoW is the sole backend wherever rift ships; all git runs inside the copy.
/// A CoW failure propagates — never falls back to `git worktree add` on the
/// source (that pollutes the checkout with branches / `.git/worktrees` /
/// FETCH_HEAD). Fix: data dir on the same CoW volume as the repo.
///
/// `git worktree` survives only as [_worktreeFallback] on Windows
/// (`missingRiftIsExpected`; no MSVC CoW) and as [destroy] for persisted
/// `gitWorktree` rows (teardown removes source state). Unrecognised `.rift`
/// markers are cleared and re-adopted in place. Missing `librift_ffi` where
/// it ships is `RiftException(code: 'unavailable')`. The fetch URL and token
/// are transient args only — never written to `.git/config`, never in argv.
class RiftRepoIsolationAdapter implements RepoIsolationPort {
  /// Creates a [RiftRepoIsolationAdapter].
  ///
  /// [missingRiftIsExpected] defaults to `Platform.isWindows` (no rift).
  /// [_wipRescueDir] is the pre-teardown WIP capture dir; null skips capture
  /// (no improvised fallback — see [_rescueUncommittedWork]).
  RiftRepoIsolationAdapter({
    required this._rift,
    required this._git,
    bool? missingRiftIsExpected,
    this._wipRescueDir,
  }) : _missingRiftIsExpected = missingRiftIsExpected ?? Platform.isWindows;

  final RiftClient _rift;
  final GitCommandPort _git;

  /// Where the pre-teardown WIP capture lands. Never inside a checkout.
  final String? _wipRescueDir;

  /// Whether an unloadable `librift_ffi` is a supported platform gap (Windows)
  /// rather than a broken install.
  final bool _missingRiftIsExpected;

  /// Total bytes of untracked files one WIP capture may copy. A teardown must
  /// stay a teardown: an agent that dropped a multi-gigabyte artifact in its
  /// worktree must not turn every GC into a long copy.
  static const _rescueByteBudget = 64 * 1024 * 1024;

  /// How often a CoW copy reports it is still going. rift has no progress to
  /// forward, and a large checkout copies for minutes.
  static const _copyHeartbeat = Duration(seconds: 15);

  @override
  bool get isCowAvailable => _rift.isAvailable;

  /// The error raised when the rift native is missing on a platform that ships
  /// it. Deliberately the same `code` the client/worker synthesise, so every
  /// caller can branch on `RiftException.isUnavailable`.
  static const _unavailable = RiftException(
    code: 'unavailable',
    message:
        'rift native library is not loaded — build it with '
        'scripts/natives/build_rift.sh, or rebuild the host bundle with the '
        'natives staged. CoW worktrees are required on this platform; there is '
        'no git-worktree fallback for a missing dylib.',
  );

  Map<String, String> get _baseEnv => const {
    'GIT_TERMINAL_PROMPT': '0',
    'GIT_ASKPASS': 'echo',
    'GIT_CONFIG_NOSYSTEM': '1',
  };

  List<String> get _noCred => const ['-c', 'credential.helper='];

  /// Fetch argv prefix: no credential helpers, no prune (a user
  /// `fetch.prune` in `~/.gitconfig` must not delete `origin/main` as a
  /// side effect of writing FETCH_HEAD).
  List<String> get _fetchCmd => [
    ..._noCred,
    '-c',
    'fetch.prune=false',
    'fetch',
    '--no-tags',
    '--force',
  ];

  /// [_fetchCmd], asking git for the progress it withholds from a pipe.
  List<String> _fetchArgs(void Function(String line)? onOutput) => [
    ..._fetchCmd,
    if (onOutput != null) '--progress',
  ];

  /// `checkout --force -B`, with progress when someone is reading it.
  List<String> _checkoutArgs(void Function(String line)? onOutput) => [
    ..._noCred,
    'checkout',
    '--force',
    if (onOutput != null) '--progress',
    '-B',
  ];

  /// The fetch URL plus an auth env: [token] rides in `GIT_CONFIG_PARAMETERS`
  /// (env, not argv, so invisible to `ps`) as an Authorization header scoped
  /// to `https://github.com/` (never echoed on stderr). A URL that carries
  /// credentials itself is refused rather than passed to git.
  ({String url, Map<String, String> env}) _resolveAuth(
    String? url,
    String? token,
  ) {
    if (url == null || url.isEmpty) {
      return (url: '', env: _baseEnv);
    }
    final uri = Uri.tryParse(url);
    if (uri == null || uri.userInfo.isNotEmpty) {
      throw ArgumentError.value(
        '<redacted>',
        'fetchUrl',
        'carries credentials',
      );
    }
    if (token == null || token.isEmpty || uri.host != 'github.com') {
      return (url: url, env: _baseEnv);
    }
    return (
      url: url,
      env: {
        ..._baseEnv,
        'GIT_CONFIG_PARAMETERS': forgeGitAuthConfigParameter(
          ForgeHost.github,
          token,
        ),
      },
    );
  }

  @override
  Future<RepoIsolationResult> provision({
    required String sourcePath,
    required String destParentDir,
    required String name,
    required String branch,
    String baseRef = '',
    String? fetchUrl,
    String? fetchToken,
    String? headRef,
    bool pristine = false,
    CancellationToken? cancel,
    void Function(String line)? onOutput,
  }) async {
    cancel?.throwIfCancelled();
    await Directory(destParentDir).create(recursive: true);
    final auth = _resolveAuth(fetchUrl, fetchToken);

    if (!_rift.isAvailable) {
      if (!_missingRiftIsExpected) {
        // Broken install, not an environment gap — fail loudly rather than
        // provisioning a git worktree that writes into the user's checkout and
        // hides the broken native behind a slower path forever.
        throw _unavailable;
      }
      // The one platform that ships no CoW backend at all. `git worktree` is
      // the BACKEND here, and this is the only provisioning path in the class
      // that touches the source repo — see the class doc.
      return _worktreeFallback(
        sourcePath: sourcePath,
        destParentDir: destParentDir,
        name: name,
        branch: branch,
        baseRef: await _startRef(sourcePath, baseRef, headRef, cancel: cancel),
        fetchUrl: auth.url,
        authEnv: auth.env,
        headRef: headRef,
        pristine: pristine,
        cancel: cancel,
        onOutput: onOutput,
      );
    }

    // CoW or nothing. Every failure below propagates: the only other way to
    // materialize a worktree writes branches, worktree metadata and FETCH_HEAD
    // into the user's repo, which is not a fallback worth having.
    final String copyPath;
    try {
      copyPath = await _copyReportingProgress(
        sourcePath,
        onOutput,
        () => _riftCreate(sourcePath, destParentDir, name),
      );
    } on RiftException catch (e) {
      _explainNoFallback(e, sourcePath, destParentDir);
      rethrow;
    }
    cancel?.throwIfCancelled();
    await _fetchAndBranch(
      worktree: copyPath,
      branch: branch,
      // Resolved from the COPY, which carries the source's refs verbatim — so
      // the answer is identical and git never even reads the source.
      baseRef: await _startRef(copyPath, baseRef, headRef, cancel: cancel),
      fetchUrl: auth.url,
      authEnv: auth.env,
      headRef: headRef,
      cancel: cancel,
      onOutput: onOutput,
    );
    if (pristine) {
      onOutput?.call('Removing untracked files');
      await _scrubToHead(copyPath, cancel: cancel);
    }
    return RepoIsolationResult(
      path: copyPath,
      backend: RepoIsolationBackend.rift,
    );
  }

  /// Runs [copy], narrating it: rift reports nothing until it returns, so the
  /// start, a heartbeat and the time taken are all there is to show.
  Future<String> _copyReportingProgress(
    String sourcePath,
    void Function(String line)? onOutput,
    Future<String> Function() copy,
  ) async {
    if (onOutput == null) {
      return copy();
    }
    onOutput('Copying $sourcePath (copy-on-write)');
    final elapsed = Stopwatch()..start();
    final heartbeat = Timer.periodic(
      _copyHeartbeat,
      (_) =>
          onOutput('Still copying (${provisioningElapsed(elapsed.elapsed)})'),
    );
    try {
      final path = await copy();
      onOutput('Copied in ${provisioningElapsed(elapsed.elapsed)}');
      return path;
    } finally {
      heartbeat.cancel();
    }
  }

  /// The ref a new branch starts from, read out of [workdir].
  ///
  /// An explicit [baseRef] wins; the [headRef] path checks out fetched commits
  /// directly and needs no base at all, so the default-branch probe is skipped
  /// there rather than run for a value nothing reads.
  Future<String> _startRef(
    String workdir,
    String baseRef,
    String? headRef, {
    CancellationToken? cancel,
  }) async {
    if ((headRef != null && headRef.isNotEmpty) || baseRef.isNotEmpty) {
      return baseRef;
    }
    return _resolveDefaultBranch(workdir, cancel: cancel);
  }

  /// Logs WHY a rift failure ends the provision, so an operator gets the fix
  /// rather than a bare error code from a path that used to silently succeed.
  void _explainNoFallback(
    RiftException e,
    String sourcePath,
    String destParentDir,
  ) {
    if (e.isUnsafeGit) {
      // Self-explanatory and actionable already: the source is mid-merge or
      // mid-rebase, and no backend could have copied it safely.
      return;
    }
    if (e.isCowUnavailable) {
      CcInfraLog.warning(
        'copy-on-write copy of $sourcePath into $destParentDir failed: the '
        'filesystem cannot reflink, or the two are on different volumes. Put '
        'the server data dir on the same copy-on-write volume as the repo — '
        'there is no git-worktree fallback, because that backend writes '
        'branches, worktree metadata and FETCH_HEAD into the source repo.',
      );
      return;
    }
    CcInfraLog.warning(
      'rift create failed for $sourcePath (${e.code}): ${e.message}. There is '
      'no git-worktree fallback on a platform that ships rift — that backend '
      'writes into the source repo.',
    );
  }

  /// Scrubs the worktree to exactly its checked-out tree: removes untracked and
  /// ignored files (`git clean -ffdx`) that a `copyAll` CoW copy inherited from
  /// the source working dir. Best-effort — a clean failure must not fail the
  /// provision (the worst case is the prior behaviour: leftover cruft).
  Future<void> _scrubToHead(
    String worktree, {
    CancellationToken? cancel,
  }) async {
    if (!await _isCheckoutRoot(worktree)) {
      CcInfraLog.warning(
        'pristine clean skipped: $worktree is not the root of its own checkout '
        '(a `git clean -ffdx` there would delete files from the enclosing '
        'repo).',
      );
      return;
    }
    await _setAsideUntrackedDirectories(worktree, cancel: cancel);
    cancel?.throwIfCancelled();
    final res = await _git.run(
      [..._noCred, 'clean', '-ffdx'],
      workdir: worktree,
      env: _baseEnv,
      cancel: cancel,
    );
    cancel?.throwIfCancelled();
    if (!res.isSuccess) {
      CcInfraLog.warning(
        'pristine clean failed for $worktree: ${res.stderr.trim()}',
      );
    }
  }

  /// Moves every untracked or ignored DIRECTORY of [worktree] out of the tree
  /// and deletes it in the background, so the `git clean` that follows has
  /// only loose files left to remove.
  ///
  /// A CoW copy inherits the source's dependency and build directories, and
  /// `git clean` unlinks them one file at a time while the space waits: a few
  /// gigabytes of `node_modules` held a PR checkout for minutes, long past
  /// what the callers waiting on it allow. A rename is instant whatever the
  /// directory holds. They go under the copy's own `.git`, which is on the
  /// same volume, invisible to git and to the tree a reviewer reads, and is
  /// removed with the copy if the server stops before the delete finishes.
  ///
  /// Purely an accelerator: anything not moved (a failed rename, a checkout
  /// whose `.git` is a file) is still removed by `git clean`.
  Future<void> _setAsideUntrackedDirectories(
    String worktree, {
    CancellationToken? cancel,
  }) async {
    final gitDir = p.join(worktree, '.git');
    if (FileSystemEntity.typeSync(gitDir, followLinks: false) !=
        FileSystemEntityType.directory) {
      return;
    }
    // Unlike `git clean`, this lists an untracked directory without walking
    // it, so it costs the same however much the directory holds.
    final listed = await _git.run(
      [..._noCred, 'ls-files', '--others', '--directory', '-z'],
      workdir: worktree,
      env: _baseEnv,
      cancel: cancel,
    );
    if (!listed.isSuccess) {
      return;
    }
    final directories = [
      for (final entry in listed.stdout.split('\x00'))
        if (entry.endsWith('/')) p.normalize(p.join(worktree, entry)),
    ].where((path) => p.isWithin(worktree, path) && !p.isWithin(gitDir, path));
    if (directories.isEmpty) {
      return;
    }
    final aside = Directory(
      p.join(gitDir, 'cc-scrub-${DateTime.now().microsecondsSinceEpoch}'),
    );
    try {
      await aside.create();
      var index = 0;
      for (final path in directories) {
        try {
          await Directory(path).rename(p.join(aside.path, '${index++}'));
        } on FileSystemException {
          // Left where it is for `git clean`.
        }
      }
    } on FileSystemException {
      return;
    }
    unawaited(
      aside.delete(recursive: true).then<void>((_) {}).catchError((Object e) {
        CcInfraLog.warning(
          'could not delete the directories set aside from $worktree: $e',
        );
      }),
    );
  }

  /// True when [path] is the root of its own checkout, not a directory that
  /// merely sits inside one. Git walks UP for the repo, so status/add/commit/
  /// clean in a non-checkout under the data dir silently hits the enclosing
  /// user repo. Negative answer: skip or throw — never guess.
  Future<bool> _isCheckoutRoot(String path) async {
    if (!Directory(path).existsSync()) {
      return false;
    }
    final top = await _git.run(
      [..._noCred, 'rev-parse', '--show-toplevel'],
      workdir: path,
      env: _baseEnv,
    );
    final resolved = top.stdout.trim();
    if (!top.isSuccess || resolved.isEmpty) {
      return false;
    }
    return _canonical(resolved) == _canonical(path);
  }

  /// [path] with symlinks resolved, so `/var/…` and `/private/var/…` (macOS) or
  /// a checkout reached through a symlinked parent compare equal. Falls back to
  /// lexical normalisation for a path that is not on disk.
  String _canonical(String path) {
    try {
      return Directory(path).resolveSymbolicLinksSync();
    } on FileSystemException {
      return p.normalize(p.absolute(path));
    }
  }

  /// Runs `rift init` (idempotent) then `rift create`, retrying once if the
  /// source turns out not to be registered yet, carries a marker this registry
  /// does not know, or the destination is claimed by a registry entry whose
  /// directory is gone.
  Future<String> _riftCreate(
    String sourcePath,
    String destParentDir,
    String name,
  ) async {
    await _initSource(sourcePath);
    try {
      return await _create(sourcePath, destParentDir, name);
    } on RiftException catch (e) {
      if (e.isAlreadyExists) {
        // rift's `path` column is UNIQUE, so `already_exists` is a REGISTRY
        // verdict, not a filesystem one. When the directory is gone the entry
        // outlived what it described and nothing expires it on its own: every
        // later create at that path is refused and silently degrades to `git
        // worktree`, stranding it on the slow backend for ever. Prune and
        // retry — the same recovery [isStaleMarker] already gets, for the same
        // reason.
        if (await _pruneStaleRegistryEntry(destParentDir, name)) {
          return _create(sourcePath, destParentDir, name);
        }
        rethrow;
      }
      final retryable =
          e.isInitRequired ||
          (e.isStaleMarker && await _clearStaleMarker(sourcePath, e));
      if (!retryable) {
        rethrow;
      }
      await _rift.init(at: sourcePath);
      return _create(sourcePath, destParentDir, name);
    }
  }

  /// Drops a registry entry for `<destParentDir>/<name>` whose directory no
  /// longer exists, so the path can be created again on the CoW backend.
  ///
  /// Refuses when the directory IS there: a live managed copy is somebody's
  /// worktree, and tearing it down from inside a create is not this layer's
  /// call — the caller reaps an orphaned directory before provisioning.
  /// Returns whether the path is now free.
  Future<bool> _pruneStaleRegistryEntry(
    String destParentDir,
    String name,
  ) async {
    final destPath = p.join(destParentDir, name);
    if (Directory(destPath).existsSync()) {
      return false;
    }
    try {
      await _rift.remove(at: destPath);
    } on RiftException catch (e) {
      // `missing` is the expected answer for an entry with nothing behind it —
      // that is the case being repaired, so it is not a reason to stop.
      if (!e.isMissing) {
        CcInfraLog.warning(
          'could not release the stale rift entry for $destPath '
          '(${e.code}): ${e.message}',
        );
        return false;
      }
    } on Object catch (e) {
      CcInfraLog.warning(
        'could not release the stale rift entry $destPath: $e',
      );
      return false;
    }
    try {
      await _rift.gc();
    } on Object catch (e) {
      CcInfraLog.info('rift gc note while pruning $destPath: $e');
    }
    CcInfraLog.warning(
      'rift still claimed $destPath with no directory behind it; pruned the '
      'entry so the copy stays copy-on-write',
    );
    return true;
  }

  Future<String> _create(
    String sourcePath,
    String destParentDir,
    String name,
  ) => _rift.create(
    from: sourcePath,
    into: destParentDir,
    name: name,
    copyAll: true,
    hooks: false,
  );

  /// `rift init` on the source. Idempotent, so every outcome but an unsafe git
  /// state is tolerated — except a marker this registry does not recognise,
  /// which is cleared and re-initialised rather than left to strand the repo on
  /// the `git worktree` backend for good (see [RiftException.isStaleMarker]).
  Future<void> _initSource(String sourcePath) async {
    try {
      await _rift.init(at: sourcePath);
      return;
    } on RiftException catch (e) {
      if (e.isUnsafeGit) {
        rethrow;
      }
      if (!e.isStaleMarker || !await _clearStaleMarker(sourcePath, e)) {
        CcInfraLog.info('rift init note (${e.code}): ${e.message}');
        return;
      }
    }
    try {
      await _rift.init(at: sourcePath);
    } on RiftException catch (e) {
      if (e.isUnsafeGit) {
        rethrow;
      }
      CcInfraLog.info('rift init note (${e.code}): ${e.message}');
    }
  }

  /// Drops the unrecognised `.rift` marker so the source can be re-adopted.
  /// Returns whether the caller should retry. Best-effort: a marker we cannot
  /// delete (permissions, read-only checkout) leaves the caller on the previous
  /// behaviour — the `git worktree` backend — instead of failing the provision.
  Future<bool> _clearStaleMarker(String sourcePath, RiftException cause) async {
    try {
      final cleared = await _rift.clearMarker(at: sourcePath);
      if (!cleared) {
        return false;
      }
      CcInfraLog.warning(
        'rift marker at $sourcePath was unknown to this registry '
        '(${cause.code}); cleared it and re-adopting the source so worktrees '
        'stay copy-on-write',
      );
      return true;
    } on Object catch (e) {
      CcInfraLog.warning(
        'could not clear the stale rift marker at $sourcePath ($e); '
        'falling back to the git worktree backend',
      );
      return false;
    }
  }

  Future<void> _fetchAndBranch({
    required String worktree,
    required String branch,
    required String baseRef,
    required String? fetchUrl,
    required Map<String, String> authEnv,
    String? headRef,
    CancellationToken? cancel,
    void Function(String line)? onOutput,
  }) async {
    // Everything below runs `git` with [worktree] as the working directory, and
    // `checkout --force -B` there would move the ENCLOSING repo's HEAD and
    // discard its uncommitted work if this is not a checkout of its own. The
    // copy was just materialized, so a miss is a broken provision, not a case
    // to degrade through.
    if (!await _isCheckoutRoot(worktree)) {
      throw StateError(
        '$worktree is not the root of a git checkout; refusing to branch there '
        'because git would resolve the command against the enclosing repo.',
      );
    }

    // PR / explicit-ref path: fetch the requested ref to FETCH_HEAD, then point
    // [branch] at exactly that commit and check it out — so the copy lands on
    // the fetched commits (e.g. a PR head), never a fresh branch off the base.
    if (headRef != null && headRef.isNotEmpty) {
      // `_resolveAuth` normalises a missing/empty fetch URL to '' (never null),
      // so guard on emptiness too — fetching a PR head-ref needs a real remote
      // URL and `git fetch '' <ref>` would silently target the wrong remote.
      if (fetchUrl == null || fetchUrl.isEmpty) {
        throw StateError('Cannot check out $headRef without an fetch URL');
      }
      onOutput?.call('Fetching $headRef');
      final fetch = await _git.run(
        [..._fetchArgs(onOutput), fetchUrl, headRef],
        workdir: worktree,
        env: authEnv,
        onProgress: onOutput,
        cancel: cancel,
      );
      // A killed fetch reports as a failure; say what actually happened rather
      // than surfacing "Failed to fetch" for work the operator stopped.
      cancel?.throwIfCancelled();
      if (!fetch.isSuccess) {
        throw StateError('Failed to fetch $headRef: ${fetch.stderr.trim()}');
      }
      // `-B` (re)creates [branch] at FETCH_HEAD even if it already exists or is
      // the current branch, guaranteeing the working tree matches the PR head.
      onOutput?.call('Checking out $branch');
      final checkout = await _git.run(
        [..._checkoutArgs(onOutput), branch, 'FETCH_HEAD'],
        workdir: worktree,
        env: _baseEnv,
        onProgress: onOutput,
        cancel: cancel,
      );
      cancel?.throwIfCancelled();
      if (!checkout.isSuccess) {
        throw StateError(
          'Failed to check out $headRef in $worktree: ${checkout.stderr.trim()}',
        );
      }
      return;
    }

    final fetched = await _fetchToFetchHead(
      workdir: worktree,
      fetchUrl: fetchUrl,
      authEnv: authEnv,
      ref: baseRef,
      cancel: cancel,
      onOutput: onOutput,
    );
    cancel?.throwIfCancelled();

    // Prefer the freshly-fetched remote default branch; then the inherited
    // remote-tracking ref / local branch of the same name. Never start from
    // the copy's current HEAD unless those are all missing — that is often a
    // custom feature branch the source had checked out.
    final startPoints = [
      if (fetched) 'FETCH_HEAD',
      'refs/remotes/origin/$baseRef',
      if (baseRef.isNotEmpty) baseRef,
    ];
    onOutput?.call('Checking out $branch');
    for (final start in startPoints) {
      final res = await _git.run(
        [..._checkoutArgs(onOutput), branch, start],
        workdir: worktree,
        env: _baseEnv,
        onProgress: onOutput,
        cancel: cancel,
      );
      cancel?.throwIfCancelled();
      if (res.isSuccess) {
        return;
      }
    }
    CcInfraLog.warning(
      'no default-branch start point for $branch in $worktree; '
      "branching off the copy's current HEAD",
    );
    final fallback = await _git.run(
      [..._noCred, 'checkout', '--force', '-B', branch],
      workdir: worktree,
      env: _baseEnv,
      cancel: cancel,
    );
    cancel?.throwIfCancelled();
    if (!fallback.isSuccess) {
      throw StateError(
        'Failed to create branch $branch in $worktree: ${fallback.stderr.trim()}',
      );
    }
  }

  /// Resolves a fetch URL that is not the named remote `origin` (fetching
  /// `origin` would update `refs/remotes/origin/*` and can lock/delete
  /// `origin/main`). Empty [fetchUrl] falls back to `git remote get-url origin`
  /// so the URL is still positional. Never returns `''`.
  Future<String?> _resolveFetchUrl(
    String? fetchUrl,
    String workdir, {
    CancellationToken? cancel,
  }) async {
    if (fetchUrl != null && fetchUrl.isNotEmpty) {
      return fetchUrl;
    }
    final remote = await _git.run(
      ['remote', 'get-url', 'origin'],
      workdir: workdir,
      cancel: cancel,
    );
    if (!remote.isSuccess) {
      return null;
    }
    final url = remote.stdout.trim();
    return url.isEmpty ? null : url;
  }

  /// Fetches [ref] from a URL into FETCH_HEAD only (no dest refspec). Returns
  /// whether the fetch succeeded. A missing URL is a skip, not a failure.
  Future<bool> _fetchToFetchHead({
    required String workdir,
    required String? fetchUrl,
    required Map<String, String> authEnv,
    required String ref,
    CancellationToken? cancel,
    void Function(String line)? onOutput,
  }) async {
    if (ref.isEmpty) {
      return false;
    }
    final url = await _resolveFetchUrl(fetchUrl, workdir, cancel: cancel);
    if (url == null) {
      return false;
    }
    onOutput?.call('Fetching $ref');
    final fetch = await _git.run(
      [..._fetchArgs(onOutput), url, ref],
      workdir: workdir,
      env: authEnv,
      onProgress: onOutput,
      cancel: cancel,
    );
    cancel?.throwIfCancelled();
    if (!fetch.isSuccess) {
      CcInfraLog.warning('fetch of $ref failed: ${fetch.stderr.trim()}');
      onOutput?.call('Could not fetch $ref; using what the copy already has');
    }
    return fetch.isSuccess;
  }

  /// Plain `git worktree` backend — Windows only (`missingRiftIsExpected`).
  /// Only provisioning path that writes the source (FETCH_HEAD, `.git/worktrees`,
  /// shared refs). Non-CoW / operational rift errors must not reach here.
  Future<RepoIsolationResult> _worktreeFallback({
    required String sourcePath,
    required String destParentDir,
    required String name,
    required String branch,
    required String baseRef,
    required String? fetchUrl,
    required Map<String, String> authEnv,
    String? headRef,
    bool pristine = false,
    CancellationToken? cancel,
    void Function(String line)? onOutput,
  }) async {
    cancel?.throwIfCancelled();
    final destPath = p.join(destParentDir, name);

    // PR / explicit-ref path: fetch the ref to the source's FETCH_HEAD (this
    // touches the source .git — accepted on the fallback path), then add a
    // worktree with [branch] (re)created at exactly that commit.
    if (headRef != null && headRef.isNotEmpty) {
      // `_resolveAuth` normalises a missing/empty fetch URL to '' (never null),
      // so guard on emptiness too — fetching a PR head-ref needs a real remote
      // URL and `git fetch '' <ref>` would silently target the wrong remote.
      if (fetchUrl == null || fetchUrl.isEmpty) {
        throw StateError('Cannot check out $headRef without an fetch URL');
      }
      onOutput?.call('Fetching $headRef');
      final fetch = await _git.run(
        [..._fetchArgs(onOutput), fetchUrl, headRef],
        workdir: sourcePath,
        env: authEnv,
        onProgress: onOutput,
        cancel: cancel,
      );
      cancel?.throwIfCancelled();
      if (!fetch.isSuccess) {
        throw StateError(
          'worktree-fallback PR fetch failed: ${fetch.stderr.trim()}',
        );
      }
      // Check out detached at the fetched commit rather than creating a branch
      // named after the PR head-ref in the SOURCE repo's shared branch
      // namespace — that could reset/delete the user's same-named local branch
      // on teardown. (The rift path keeps a real branch; it's an isolated copy.)
      onOutput?.call('Creating worktree $destPath');
      final add = await _git.run(
        ['worktree', 'add', '--force', '--detach', destPath, 'FETCH_HEAD'],
        workdir: sourcePath,
        env: _baseEnv,
        onProgress: onOutput,
        cancel: cancel,
      );
      cancel?.throwIfCancelled();
      if (!add.isSuccess) {
        throw StateError(
          'git worktree add failed for $destPath: ${add.stderr.trim()}',
        );
      }
      // A fresh `git worktree add` checkout carries no untracked cruft, but scrub
      // anyway when pristine is requested so hooks-generated files can't linger.
      if (pristine) {
        onOutput?.call('Removing untracked files');
        await _scrubToHead(destPath, cancel: cancel);
      }
      CcInfraLog.warning(
        'Provisioned PR worktree via git worktree '
        '(touched source .git): $destPath on $branch',
      );
      return RepoIsolationResult(
        path: destPath,
        backend: RepoIsolationBackend.gitWorktree,
      );
    }

    // Refresh latest default branch into FETCH_HEAD only — never rewrite
    // origin/main in the user's source repo (that dest refspec is what
    // deletes origin/main and trips the lock). Touches source .git; accepted
    // only on this fallback path.
    final fetched = await _fetchToFetchHead(
      workdir: sourcePath,
      fetchUrl: fetchUrl,
      authEnv: authEnv,
      ref: baseRef,
      cancel: cancel,
      onOutput: onOutput,
    );
    cancel?.throwIfCancelled();

    final startPoints = [
      if (fetched) 'FETCH_HEAD',
      'refs/remotes/origin/$baseRef',
      if (baseRef.isNotEmpty) baseRef,
      'HEAD',
    ];
    onOutput?.call('Creating worktree $destPath');
    for (final start in startPoints) {
      if (start == 'HEAD') {
        CcInfraLog.warning(
          'no default-branch start point for $destPath; '
          'worktree will use the source HEAD',
        );
      }
      final res = await _git.run(
        ['worktree', 'add', '-b', branch, destPath, start],
        workdir: sourcePath,
        env: _baseEnv,
        onProgress: onOutput,
        cancel: cancel,
      );
      cancel?.throwIfCancelled();
      if (res.isSuccess) {
        CcInfraLog.warning(
          'Provisioned via git worktree (touched source .git): '
          '$destPath on $branch',
        );
        return RepoIsolationResult(
          path: destPath,
          backend: RepoIsolationBackend.gitWorktree,
        );
      }
    }
    throw StateError('git worktree add failed for $destPath');
  }

  /// Default branch without mutating the repo. On CoW, [workdir] is the copy
  /// (same `origin/*` refs). Never uses the checked-out branch — a repo on
  /// `feat/foo` must still provision off `main`/`master`.
  Future<String> _resolveDefaultBranch(
    String workdir, {
    CancellationToken? cancel,
  }) async {
    final originHead = await _git.run(
      ['symbolic-ref', '--short', 'refs/remotes/origin/HEAD'],
      workdir: workdir,
      cancel: cancel,
    );
    if (originHead.isSuccess) {
      final ref = originHead.stdout.trim();
      final slash = ref.lastIndexOf('/');
      final name = slash >= 0 ? ref.substring(slash + 1) : ref;
      if (name.isNotEmpty) {
        return name;
      }
    }
    if (await _remoteBranchExists(workdir, 'main', cancel: cancel)) {
      return 'main';
    }
    if (await _remoteBranchExists(workdir, 'master', cancel: cancel)) {
      return 'master';
    }
    return 'main';
  }

  Future<bool> _remoteBranchExists(
    String workdir,
    String name, {
    CancellationToken? cancel,
  }) async {
    final res = await _git.run(
      ['show-ref', '--verify', '--quiet', 'refs/remotes/origin/$name'],
      workdir: workdir,
      cancel: cancel,
    );
    return res.isSuccess;
  }

  /// Tears down a provisioned worktree.
  ///
  /// The `gitWorktree` branch runs on EVERY platform, not just the one that
  /// still provisions that way: rows minted by the fallback this class used to
  /// have are still on disk and in the registry, and their teardown is what
  /// REMOVES the worktree registration and branch from the user's repo. Losing
  /// it would strand that state — `.git/worktrees/<name>` entries and `space/*`
  /// branches — in the checkout for good.
  @override
  Future<void> destroy({
    required String path,
    required String sourcePath,
    required RepoIsolationBackend backend,
    String? branch,
    List<String> branches = const [],
  }) async {
    // Capture any uncommitted agent work BEFORE tearing the worktree down, so
    // a ticket/conversation/PR-end GC never silently discards in-progress
    // edits (FINDINGS §11.2). READ-ONLY — a patch under the data dir, never a
    // commit in a repo. Best-effort: a failure here never blocks the destroy.
    await _rescueUncommittedWork(path, sourcePath, branch);
    switch (backend) {
      case RepoIsolationBackend.rift:
        try {
          await _rift.remove(at: path);
        } on RiftException catch (e) {
          if (!e.isMissing) {
            CcInfraLog.warning('rift remove failed (${e.code}): ${e.message}');
          }
        }
        try {
          await _rift.gc();
        } on RiftException catch (e) {
          CcInfraLog.info('rift gc note: ${e.message}');
        }
        // Belt-and-suspenders: drop the directory if rift left it behind.
        final dir = Directory(path);
        if (dir.existsSync()) {
          try {
            await dir.delete(recursive: true);
            // And gc AGAIN. `gc` prunes entries whose directory is missing, so
            // the pass above — which ran while this directory was still there —
            // could not have pruned this one. Skipping the second pass is what
            // left registry entries claiming paths that no longer existed, and
            // every later create at such a path is refused (`already_exists`)
            // and silently degrades to `git worktree`.
            try {
              await _rift.gc();
            } on Object catch (e) {
              CcInfraLog.info('rift gc note after removing $path: $e');
            }
          } catch (e) {
            CcInfraLog.warning(
              'rift gc: failed to remove leftover worktree dir $path: $e',
            );
          }
        }
      case RepoIsolationBackend.gitWorktree:
        final remove = await _git.run([
          'worktree',
          'remove',
          '--force',
          path,
        ], workdir: sourcePath);
        if (!remove.isSuccess) {
          CcInfraLog.warning('worktree remove failed: ${remove.stderr.trim()}');
        }
        if (branch != null && branch.isNotEmpty) {
          await _git.run(['branch', '-D', branch], workdir: sourcePath);
        }
        for (final name in branches) {
          if (name.isEmpty || name == branch) {
            continue;
          }
          await _git.run(['branch', '-D', name], workdir: sourcePath);
        }
    }
    // The review diff's warm index for this worktree lives outside it, in
    // the temp dir, so removing the worktree does not take it along.
    await discardWorkingTreeCapture(path);
  }

  /// Read-only capture of uncommitted work at [path] before GC — no `add`,
  /// `commit`, or `branch`. Mutating rescue wrote into the operator's repo
  /// whenever the worktree shared its store (linked worktree) or a non-checkout
  /// resolved upward into the data dir's enclosing repo.
  ///
  /// Writes `git diff --binary HEAD` plus bounded untracked files under
  /// [_wipRescueDir] with `RESTORE.txt`. Identity/checkout-root probes stay so
  /// a non-checkout never captures the operator tree. Never throws: rescue
  /// failure must not block destroy.
  Future<void> _rescueUncommittedWork(
    String path,
    String sourcePath,
    String? branch,
  ) async {
    final rescueRoot = _wipRescueDir;
    if (rescueRoot == null || rescueRoot.isEmpty) {
      // Deliberately no fallback location. The only directories in reach here
      // are the worktree (about to be deleted) and the source repo (the thing
      // this must never write to), so "somewhere is better than nowhere" is
      // how the capture ends up in the user's checkout again.
      return;
    }
    try {
      if (_canonical(path) == _canonical(sourcePath)) {
        CcInfraLog.warning(
          'WIP rescue: refusing to read $path — that is the source repo, not '
          'an isolated copy.',
        );
        return;
      }
      if (!await _isCheckoutRoot(path)) {
        // Covers "the directory is gone" too, so no separate existence probe.
        // A `git diff` here would describe the ENCLOSING repo's working tree.
        return;
      }
      final status = await _git.run(
        [..._noCred, 'status', '--porcelain'],
        workdir: path,
        env: _baseEnv,
      );
      if (!status.isSuccess || status.stdout.trim().isEmpty) {
        return; // clean, or status couldn't be read — nothing to rescue
      }

      final out = Directory(p.join(rescueRoot, _rescueFolderName(branch)));
      await out.create(recursive: true);

      // Tracked edits. `--binary` keeps a modified binary file applicable
      // instead of degrading to a "Binary files differ" stub the patch cannot
      // restore from.
      var patchBytes = 0;
      final diff = await _git.run(
        [..._noCred, 'diff', '--binary', 'HEAD'],
        workdir: path,
        env: _baseEnv,
      );
      if (diff.isSuccess && diff.stdout.isNotEmpty) {
        final patch = File(p.join(out.path, 'changes.patch'));
        await patch.writeAsString(diff.stdout);
        patchBytes = diff.stdout.length;
      }

      final untracked = await _copyUntrackedFiles(path, out.path);

      await File(p.join(out.path, 'RESTORE.txt')).writeAsString(
        'Uncommitted work captured before the worktree below was garbage '
        'collected.\n'
        '\n'
        'worktree: $path\n'
        'source:   $sourcePath\n'
        'branch:   ${branch ?? '(none)'}\n'
        '\n'
        'Nothing was committed and no branch was created — the capture is '
        'read-only\n'
        'by design, so recovery is yours to run, in a repo you choose:\n'
        '\n'
        '  git apply /path/to/changes.patch     # tracked edits\n'
        '  cp -R untracked/. <your-checkout>/   # files git was not '
        'tracking\n',
      );

      CcInfraLog.info(
        'WIP rescue: uncommitted work at $path captured read-only in '
        '${out.path} ($patchBytes B patch, $untracked untracked file(s)); no '
        'commit and no branch were created.',
      );
    } on Object catch (e) {
      CcInfraLog.warning('WIP rescue before GC failed (proceeding to GC): $e');
    }
  }

  /// Copies the worktree's untracked, non-ignored files into `untracked/`
  /// under [destDir] and returns how many were copied. Read-only with respect
  /// to the repo: `ls-files --others` neither stages nor writes an object.
  ///
  /// Bounded by [_rescueByteBudget], because this runs on the teardown path.
  /// A skipped file is LOGGED rather than dropped silently — "the rescue
  /// folder exists" must not be read as "everything is in it".
  Future<int> _copyUntrackedFiles(String worktree, String destDir) async {
    final listed = await _git.run(
      [..._noCred, 'ls-files', '--others', '--exclude-standard', '-z'],
      workdir: worktree,
      env: _baseEnv,
    );
    if (!listed.isSuccess) {
      return 0;
    }
    var budget = _rescueByteBudget;
    var copied = 0;
    var skipped = 0;
    // NUL-separated (`-z`), so a path containing a space or a newline survives
    // the round trip — git's default output would hand back a quoted string.
    for (final rel in listed.stdout.split('\u0000')) {
      if (rel.isEmpty) {
        continue;
      }
      final src = File(p.join(worktree, rel));
      if (!src.existsSync()) {
        continue; // a symlink to nowhere, or deleted since `ls-files` ran
      }
      final len = src.lengthSync();
      if (len > budget) {
        skipped++;
        continue;
      }
      final dst = File(p.join(destDir, 'untracked', rel));
      await dst.parent.create(recursive: true);
      await src.copy(dst.path);
      budget -= len;
      copied++;
    }
    if (skipped > 0) {
      CcInfraLog.warning(
        'WIP rescue: $skipped untracked file(s) at $worktree exceeded the '
        '${_rescueByteBudget ~/ (1024 * 1024)} MB capture budget and were NOT '
        'copied.',
      );
    }
    return copied;
  }

  /// A filesystem-safe, collision-resistant folder name for one capture,
  /// derived from the working [branch] (or `worktree` when absent). Slashes
  /// are flattened: a branch like `space/abc` must not become a nested path
  /// under the rescue root.
  String _rescueFolderName(String? branch) {
    final base = (branch == null || branch.isEmpty)
        ? 'worktree'
        : branch.replaceAll(RegExp('[^A-Za-z0-9._-]'), '-');
    return '$base-${DateTime.now().millisecondsSinceEpoch}';
  }
}
