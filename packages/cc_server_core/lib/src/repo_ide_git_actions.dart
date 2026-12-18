part of 'repo_ide_data_service.dart';

/// Why a Source Control menu action did nothing, as the `reason` of its
/// result. Clients localize by code; git's own words, when there are any,
/// ride beside it as `error`.
abstract final class WorktreeGitRefusal {
  /// The space has no worktree for the repository.
  static const noWorktree = 'no_worktree';

  /// HEAD is detached and the action needs a branch.
  static const detached = 'detached';

  /// A branch, tag or ref name git would not accept.
  static const invalidName = 'invalid_name';

  /// A ref or stash that does not exist.
  static const unknownRef = 'unknown_ref';

  /// A branch or tag of that name already exists.
  static const exists = 'exists';

  /// Uncommitted changes are in the way.
  static const dirty = 'dirty';

  /// The action stopped on conflicts.
  static const conflict = 'conflict';

  /// There is no commit below HEAD to go back to.
  static const nothingToUndo = 'nothing_to_undo';

  /// The branch is checked out.
  static const currentBranch = 'current_branch';

  /// The branch has commits no other branch holds.
  static const notMerged = 'not_merged';

  /// The remote's default branch.
  static const defaultBranch = 'default_branch';

  /// The branch is a part of the space's stack.
  static const stackLayer = 'stack_layer';

  /// Nothing to stash.
  static const nothingToStash = 'nothing_to_stash';

  /// The worktree shares its stashes with the checkout it was cut from.
  static const sharedStash = 'shared_stash';

  /// The patch is larger than a clipboard copy should be.
  static const tooLarge = 'too_large';

  /// Git failed for a reason of its own (`error`).
  static const git = 'git_failed';
}

Map<String, dynamic> _refused(String reason, [String? error]) => {
  'ok': false,
  'reason': reason,
  if (error != null && error.trim().isNotEmpty) 'error': error.trim(),
};

Map<String, dynamic> _gitFailed(ProcessResult res) =>
    _refused(WorktreeGitRefusal.git, '${res.stderr}'.trim());

/// The Source Control menu's git actions on a conversation worktree, beyond
/// commit, sync and checkout.
///
/// Every one runs in the isolated copy through the server's own git
/// ([RepoIdeDataService._hostGit]): no host config, hook, credential helper
/// or signing key applies. What reaches the remote rides the acting person's
/// own sign-in; what writes a commit, a stash or a tag names the acting
/// person ([_personIdentity]) and is left unsigned, to be signed at the push.
/// Names from the wire pass [_isRefToken] and git's own format check before
/// they reach argv. Each returns null when the space has no worktree for the
/// repository, else `{ok, reason?, error?, …}` ([WorktreeGitRefusal]).
extension RepoIdeGitActions on RepoIdeDataService {
  /// Sync's fetch and integration, and its push when [push] is set: Pull is
  /// the same call without the push. [merge] integrates the remote's commits
  /// with a merge commit instead of a rebase.
  Future<Map<String, dynamic>?> _syncOrPull({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String? actingUserId,
    required bool push,
    required bool merge,
  }) async {
    final worktree = await _worktreeFor(workspaceId, spaceId, repoId);
    if (worktree == null) {
      return null;
    }
    final root = p.normalize(worktree.path);
    // Two fetches in one repository race for the ref locks. Sync fetches
    // itself, so the background one is not due again for a full interval.
    await _autoFetches[root];
    _autoFetchedAt[root] = DateTime.now();
    const baseEnv = {
      'GIT_TERMINAL_PROMPT': '0',
      'GIT_ASKPASS': 'echo',
      'GIT_CONFIG_NOSYSTEM': '1',
      // A conflicted rebase must not open an editor; we abort and report.
      'GIT_EDITOR': 'true',
    };
    Future<ProcessResult> git(List<String> args, {Map<String, String>? env}) =>
        _hostGit(root, args, environment: {...baseEnv, ...?env});

    var branch = worktree.branch.trim();
    if (branch.isEmpty) {
      branch =
          ((await git(['rev-parse', '--abbrev-ref', 'HEAD'])).stdout as String)
              .trim();
    }
    if (branch.isEmpty || branch == 'HEAD') {
      return {
        'pulled': false,
        'pushed': false,
        'dirty': false,
        'error': 'the worktree has no branch to sync',
      };
    }

    final token = await _githubTokenForRepo(
      workspaceId,
      repoId,
      actingUserId: actingUserId,
      write: push,
    );
    final env = _githubAuthEnv(token);
    final identity = await _personIdentity(workspaceId, repoId, actingUserId);

    // A missing remote branch (first publish) fails the fetch; the push below
    // creates it. Any other fetch failure falls through to the push, which
    // reports the network error if it is real.
    final fetch = await git([
      '-c',
      'credential.helper=',
      'fetch',
      'origin',
      branch,
    ], env: env);
    final fetched = fetch.exitCode == 0;
    if (!fetched && !push) {
      // A pull has no push to fall through to: the fetch's failure is the
      // answer (a branch the remote does not have, or the network).
      return {
        'pulled': false,
        'pushed': false,
        'dirty': false,
        'error': (fetch.stderr as String).trim(),
      };
    }
    var pulled = false;
    if (fetched) {
      final behindRes = await git(['rev-list', '--count', 'HEAD..FETCH_HEAD']);
      final behind = behindRes.exitCode == 0
          ? int.tryParse((behindRes.stdout as String).trim()) ?? 0
          : 0;
      if (behind > 0) {
        final status = await git(['status', '--porcelain', '-z']);
        final dirtyNames = status.exitCode == 0
            ? _porcelainPaths(status.stdout as String)
            : const <String>{};
        final dirty = dirtyNames.isNotEmpty;
        if (await _pullWouldConflict(git, dirtyNames)) {
          // Leave the worktree untouched. The client asks whether a person
          // or an agent should resolve it.
          return {
            'pulled': false,
            'pushed': false,
            'dirty': dirty,
            'conflict': true,
          };
        }
        if (dirty) {
          return {'pulled': false, 'pushed': false, 'dirty': true};
        }
        // The person who clicked re-commits their local commits onto the
        // remote's: under their verified identity when a forge vouches for
        // one (signed with their key before the push), else as Control Center.
        final rebase = await git([
          ...CommitResigner.unsignedGitArgs,
          if (identity != null) ...[
            '-c',
            'user.name=${identity.author.name}',
            '-c',
            'user.email=${identity.author.email}',
          ],
          if (merge) ...['merge', '--no-edit'] else 'rebase',
          'FETCH_HEAD',
        ]);
        if (rebase.exitCode != 0) {
          await git([if (merge) 'merge' else 'rebase', '--abort']);
          final err = '${rebase.stderr}\n${rebase.stdout}'.trim();
          final conflict =
              err.contains('CONFLICT') || err.contains('could not apply');
          return {
            'pulled': false,
            'pushed': false,
            'dirty': false,
            'conflict': conflict,
            'error': conflict ? null : err,
          };
        }
        pulled = true;
      }
    }

    if (!push) {
      return {'pulled': pulled, 'pushed': false, 'dirty': false};
    }
    final aheadRes = fetched
        ? await git(['rev-list', '--count', 'FETCH_HEAD..HEAD'])
        : null;
    final ahead = aheadRes == null || aheadRes.exitCode != 0
        ? (fetched ? 0 : 1)
        : int.tryParse((aheadRes.stdout as String).trim()) ?? 0;
    if (fetched && ahead == 0) {
      return {'pulled': pulled, 'pushed': false, 'dirty': false};
    }
    final signError = await _signOutgoing(
      root,
      actingUserId,
      identity,
      remoteTip: fetched ? 'FETCH_HEAD' : null,
    );
    if (signError != null) {
      return {
        'pulled': pulled,
        'pushed': false,
        'dirty': false,
        'error': signError,
      };
    }
    final pushRes = await git([
      '-c',
      'credential.helper=',
      'push',
      '-u',
      'origin',
      'HEAD:refs/heads/$branch',
    ], env: env);
    if (pushRes.exitCode != 0) {
      // The pull, when there was one, already landed. Say so separately from
      // the refusal so a protected branch does not look like a failed fetch.
      return {
        'pulled': pulled,
        'pushed': false,
        'dirty': false,
        'pushRefused': true,
        'error': ?_pushRefusalText(pushRes),
      };
    }
    return {'pulled': pulled, 'pushed': true, 'dirty': false};
  }

  static const _env = {
    'GIT_TERMINAL_PROMPT': '0',
    'GIT_ASKPASS': 'echo',
    'GIT_CONFIG_NOSYSTEM': '1',
    // Nothing here may open an editor: a stopped merge or rebase is aborted.
    'GIT_EDITOR': 'true',
  };

  /// A clipboard-sized patch: larger is refused, since half a patch applies
  /// to nothing.
  static const _patchMaxBytes = 2 * 1024 * 1024;

  Future<ProcessResult> _run(
    String root,
    List<String> args, {
    Map<String, String>? env,
  }) => _hostGit(root, args, environment: {..._env, ...?env});

  /// `-c` arguments that make what git writes next the person's own and
  /// unsigned (the signature is added at the push, with their key).
  List<String> _as(AgentCommitIdentity? identity) => [
    ...CommitResigner.unsignedGitArgs,
    '-c',
    'tag.gpgSign=false',
    if (identity != null) ...[
      '-c',
      'user.name=${identity.author.name}',
      '-c',
      'user.email=${identity.author.email}',
    ],
  ];

  Future<Map<String, dynamic>?> _inWorktree(
    String workspaceId,
    String spaceId,
    String repoId,
    Future<Map<String, dynamic>> Function(IsolatedRepo worktree, String root)
    body,
  ) => _mutating(() => _reading(workspaceId, spaceId, repoId, body));

  /// [body] against the worktree, outside the mutation fence. A rig that
  /// changed the worktree's git metadata stops host git there.
  Future<Map<String, dynamic>?> _reading(
    String workspaceId,
    String spaceId,
    String repoId,
    Future<Map<String, dynamic>> Function(IsolatedRepo worktree, String root)
    body,
  ) async {
    final worktree = await _worktreeFor(workspaceId, spaceId, repoId);
    if (worktree == null) {
      return null;
    }
    try {
      return await body(worktree, p.normalize(worktree.path));
    } on RigWorktreeTampered catch (e) {
      return _refused(WorktreeGitRefusal.git, e.message);
    }
  }

  Future<String> _head(String root) async =>
      ((await _run(root, ['rev-parse', '--abbrev-ref', 'HEAD'])).stdout
              as String)
          .trim();

  Future<String> _headSha(String root) async =>
      ((await _run(root, ['rev-parse', 'HEAD'])).stdout as String).trim();

  Future<bool> _isDirty(String root) async {
    final status = await _run(root, ['status', '--porcelain']);
    return status.exitCode != 0 || (status.stdout as String).trim().isNotEmpty;
  }

  Future<bool> _hasRef(String root, String ref) async =>
      (await _run(root, ['show-ref', '--verify', '--quiet', ref])).exitCode ==
      0;

  Future<bool> _isBranchName(String root, String name) async =>
      _isRefToken(name) &&
      (await _run(root, ['check-ref-format', '--branch', name])).exitCode == 0;

  Future<bool> _isTagName(String root, String name) async =>
      _isRefToken(name) &&
      (await _run(root, ['check-ref-format', 'refs/tags/$name'])).exitCode == 0;

  /// Pull: fetch the branch and integrate the remote's commits, by merge or
  /// ([rebase]) by rebase. Never pushes. Same answers as [syncBranch]
  /// (`{pulled, dirty, conflict?, error?}`): a tree it would clobber or
  /// conflict with is left untouched.
  Future<Map<String, dynamic>?> pullBranch({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required bool rebase,
    String? actingUserId,
  }) => _mutating(
    () => _syncOrPull(
      workspaceId: workspaceId,
      spaceId: spaceId,
      repoId: repoId,
      actingUserId: actingUserId,
      push: false,
      merge: !rebase,
    ),
  );

  /// Fetch `origin` on the acting person's sign-in; [prune] also drops
  /// remote-tracking refs the remote no longer has. Touches no file and no
  /// local branch.
  Future<Map<String, dynamic>?> fetchRemote({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required bool prune,
    String? actingUserId,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    // Two fetches in one repository race for the ref locks.
    await _autoFetches[root];
    _autoFetchedAt[root] = DateTime.now();
    final token = await _githubTokenForRepo(
      workspaceId,
      repoId,
      actingUserId: actingUserId,
    );
    final res = await _run(root, [
      '-c',
      'credential.helper=',
      'fetch',
      if (prune) '--prune',
      'origin',
    ], env: _githubAuthEnv(token));
    return res.exitCode == 0 ? {'ok': true} : _gitFailed(res);
  });

  /// Undo last commit: HEAD moves to its parent and the commit's changes stay
  /// staged (`reset --soft`). Returns the undone commit's `message` so the
  /// client can put it back in the commit box.
  Future<Map<String, dynamic>?> undoLastCommit({
    required String workspaceId,
    required String spaceId,
    required String repoId,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    final parent = await _run(root, ['rev-parse', '--verify', 'HEAD~1']);
    if (parent.exitCode != 0) {
      return _refused(WorktreeGitRefusal.nothingToUndo);
    }
    final message = await _run(root, ['log', '-1', '--format=%B']);
    final res = await _run(root, ['reset', '--soft', 'HEAD~1']);
    if (res.exitCode != 0) {
      return _gitFailed(res);
    }
    return {'ok': true, 'message': (message.stdout as String).trimRight()};
  });

  /// Merge [ref] into the checked-out branch, or ([rebase]) rebase the
  /// checked-out branch onto it. [ref] is a branch, remote-tracking ref or
  /// tag already in the worktree: nothing is fetched. A dirty tree is
  /// refused and a conflict is aborted, so the tree is as it was either way.
  /// `upToDate` when there was nothing to bring in.
  Future<Map<String, dynamic>?> integrateRef({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String ref,
    required bool rebase,
    String? actingUserId,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    final target = ref.trim();
    if (!_isRefToken(target)) {
      return _refused(WorktreeGitRefusal.invalidName);
    }
    if (!await _verifyCommit(root, target)) {
      return _refused(WorktreeGitRefusal.unknownRef);
    }
    if (await _isDirty(root)) {
      return _refused(WorktreeGitRefusal.dirty);
    }
    final identity = await _personIdentity(workspaceId, repoId, actingUserId);
    final before = await _headSha(root);
    final verb = rebase ? 'rebase' : 'merge';
    final res = await _run(root, [
      ..._as(identity),
      if (rebase) 'rebase' else ...['merge', '--no-edit'],
      target,
    ]);
    if (res.exitCode != 0) {
      await _run(root, [verb, '--abort']);
      final said = '${res.stderr}\n${res.stdout}';
      return said.contains('CONFLICT') || said.contains('could not apply')
          ? _refused(WorktreeGitRefusal.conflict)
          : _gitFailed(res);
    }
    return {'ok': true, 'upToDate': await _headSha(root) == before};
  });

  /// Rename the checked-out branch, which the caller saw as [from], to
  /// [name]. The isolated-repo row follows,
  /// since commit and push publish the stored name, and the old upstream is
  /// dropped: the renamed branch is unpublished until its next push.
  Future<Map<String, dynamic>?> renameBranch({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String from,
    required String name,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    final next = name.trim();
    final current = await _head(root);
    if (current.isEmpty || current == 'HEAD') {
      return _refused(WorktreeGitRefusal.detached);
    }
    if (current != from.trim()) {
      // Another checkout landed since the caller looked.
      return _refused(WorktreeGitRefusal.unknownRef);
    }
    if (!await _isBranchName(root, next)) {
      return _refused(WorktreeGitRefusal.invalidName);
    }
    if (await _hasRef(root, 'refs/heads/$next')) {
      return _refused(WorktreeGitRefusal.exists);
    }
    final res = await _run(root, ['branch', '-m', '--', current, next]);
    if (res.exitCode != 0) {
      return _gitFailed(res);
    }
    try {
      await _isolated.upsert(worktree.copyWith(branch: next));
    } on Object {
      await _run(root, ['branch', '-m', '--', next, current]);
      return _refused(
        WorktreeGitRefusal.git,
        'could not record the renamed branch',
      );
    }
    await _run(root, ['branch', '--unset-upstream']);
    return {'ok': true, 'branch': next};
  });

  /// Delete the local branch [branch]. The checked-out branch is refused,
  /// and so is one holding commits nothing else has unless [force].
  Future<Map<String, dynamic>?> deleteBranch({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String branch,
    required bool force,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    final name = branch.trim();
    if (!_isRefToken(name)) {
      return _refused(WorktreeGitRefusal.invalidName);
    }
    if (!await _hasRef(root, 'refs/heads/$name')) {
      return _refused(WorktreeGitRefusal.unknownRef);
    }
    if (name == await _head(root) || name == worktree.branch.trim()) {
      return _refused(WorktreeGitRefusal.currentBranch);
    }
    final res = await _run(root, [
      'branch',
      if (force) '-D' else '-d',
      '--',
      name,
    ]);
    if (res.exitCode != 0) {
      return '${res.stderr}'.contains('not fully merged')
          ? _refused(WorktreeGitRefusal.notMerged)
          : _gitFailed(res);
    }
    return {'ok': true};
  });

  /// Delete the branch ([tag]: the tag) [name] on `origin`, on the acting
  /// person's sign-in. The remote's default branch is refused here; a
  /// protected one is the forge's to refuse.
  Future<Map<String, dynamic>?> deleteRemoteRef({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String name,
    required bool tag,
    String? actingUserId,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    final target = name.trim();
    if (!_isRefToken(target)) {
      return _refused(WorktreeGitRefusal.invalidName);
    }
    if (!tag) {
      final head = await _run(root, [
        'symbolic-ref',
        '--quiet',
        '--short',
        'refs/remotes/origin/HEAD',
      ]);
      if (head.exitCode == 0 &&
          (head.stdout as String).trim() == 'origin/$target') {
        return _refused(WorktreeGitRefusal.defaultBranch);
      }
    }
    final token = await _githubTokenForRepo(
      workspaceId,
      repoId,
      actingUserId: actingUserId,
      write: true,
    );
    final res = await _run(root, [
      '-c',
      'credential.helper=',
      'push',
      'origin',
      ':refs/${tag ? 'tags' : 'heads'}/$target',
    ], env: _githubAuthEnv(token));
    // A hosted remote refuses a ref it does not have; a plain one only warns.
    final said = '${res.stderr}';
    if (said.contains('remote ref does not exist') ||
        said.contains('non-existent ref')) {
      return _refused(WorktreeGitRefusal.unknownRef);
    }
    if (res.exitCode != 0) {
      return _refused(WorktreeGitRefusal.git, _pushRefusalText(res));
    }
    return {'ok': true};
  });

  /// Create the tag [name] at HEAD: annotated, by the acting person, when
  /// [message] is given, else lightweight. Local until it is pushed.
  Future<Map<String, dynamic>?> createTag({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String name,
    String? message,
    String? actingUserId,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    final tag = name.trim();
    if (!await _isTagName(root, tag)) {
      return _refused(WorktreeGitRefusal.invalidName);
    }
    if (await _hasRef(root, 'refs/tags/$tag')) {
      return _refused(WorktreeGitRefusal.exists);
    }
    final text = message?.trim() ?? '';
    final identity = text.isEmpty
        ? null
        : await _personIdentity(workspaceId, repoId, actingUserId);
    final res = await _run(root, [
      ..._as(identity),
      'tag',
      if (text.isNotEmpty) ...['-a', '-m', text],
      '--',
      tag,
    ]);
    return res.exitCode == 0 ? {'ok': true} : _gitFailed(res);
  });

  /// Delete the local tag [name].
  Future<Map<String, dynamic>?> deleteTag({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String name,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    final tag = name.trim();
    if (!_isRefToken(tag)) {
      return _refused(WorktreeGitRefusal.invalidName);
    }
    if (!await _hasRef(root, 'refs/tags/$tag')) {
      return _refused(WorktreeGitRefusal.unknownRef);
    }
    final res = await _run(root, ['tag', '-d', '--', tag]);
    return res.exitCode == 0 ? {'ok': true} : _gitFailed(res);
  });

  /// Whether this worktree keeps its own stashes. A linked git worktree (the
  /// Windows provisioning) shares `refs/stash` with the checkout it was cut
  /// from, so a stash here would read and write the source checkout's.
  Future<bool> _ownsStash(String root) async {
    final dir = await _run(root, ['rev-parse', '--absolute-git-dir']);
    final common = await _run(root, [
      'rev-parse',
      '--path-format=absolute',
      '--git-common-dir',
    ]);
    if (dir.exitCode != 0 || common.exitCode != 0) {
      return false;
    }
    return p.equals(
      (dir.stdout as String).trim(),
      (common.stdout as String).trim(),
    );
  }

  Future<List<Map<String, Object?>>> _stashes(String root) async {
    final res = await _run(root, [
      'stash',
      'list',
      '--format=%gd\x1f%ct\x1f%gs',
    ]);
    final entries = <Map<String, Object?>>[];
    if (res.exitCode != 0) {
      return entries;
    }
    for (final line in (res.stdout as String).split('\n')) {
      final parts = line.split('\x1f');
      if (parts.length < 3) {
        continue;
      }
      final index = RegExp(r'^stash@\{(\d+)\}$').firstMatch(parts[0]);
      if (index == null) {
        continue;
      }
      entries.add({
        'index': int.parse(index.group(1)!),
        'committedAt': int.tryParse(parts[1]) ?? 0,
        'message': parts.sublist(2).join('\x1f'),
      });
    }
    return entries;
  }

  /// The worktree's stashes, newest first: `{ok, stashes: [{index,
  /// committedAt, message}]}`. A read.
  Future<Map<String, dynamic>?> stashList({
    required String workspaceId,
    required String spaceId,
    required String repoId,
  }) => _reading(workspaceId, spaceId, repoId, (worktree, root) async {
    if (!await _ownsStash(root)) {
      return _refused(WorktreeGitRefusal.sharedStash);
    }
    return {'ok': true, 'stashes': await _stashes(root)};
  });

  /// Stash the worktree's changes: tracked ones, or with [includeUntracked]
  /// new files too, or with [stagedOnly] just the index.
  Future<Map<String, dynamic>?> stashSave({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required bool includeUntracked,
    required bool stagedOnly,
    String? message,
    String? actingUserId,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    if (!await _ownsStash(root)) {
      return _refused(WorktreeGitRefusal.sharedStash);
    }
    final before = (await _stashes(root)).length;
    final text = message?.trim() ?? '';
    final identity = await _personIdentity(workspaceId, repoId, actingUserId);
    final res = await _run(root, [
      ..._as(identity),
      'stash',
      'push',
      if (stagedOnly) '--staged' else if (includeUntracked) '-u',
      if (text.isNotEmpty) ...['-m', text],
    ]);
    if (res.exitCode != 0) {
      return _gitFailed(res);
    }
    if ((await _stashes(root)).length == before) {
      return _refused(WorktreeGitRefusal.nothingToStash);
    }
    return {'ok': true};
  });

  /// Apply the stash at [index] to the worktree; [pop] drops it once it
  /// applied cleanly. A stash that conflicts is applied as git applies it
  /// (conflict markers in the files, the stash kept) and reported as
  /// `conflict`; one that would overwrite uncommitted changes applies
  /// nothing and is `dirty`.
  Future<Map<String, dynamic>?> stashApply({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required int index,
    required bool pop,
    String? actingUserId,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    if (!await _ownsStash(root)) {
      return _refused(WorktreeGitRefusal.sharedStash);
    }
    if (index < 0 || !(await _stashes(root)).any((s) => s['index'] == index)) {
      return _refused(WorktreeGitRefusal.unknownRef);
    }
    final identity = await _personIdentity(workspaceId, repoId, actingUserId);
    final res = await _run(root, [
      ..._as(identity),
      'stash',
      if (pop) 'pop' else 'apply',
      'stash@{$index}',
    ]);
    if (res.exitCode == 0) {
      return {'ok': true};
    }
    final said = '${res.stderr}\n${res.stdout}';
    if (said.contains('CONFLICT')) {
      return _refused(WorktreeGitRefusal.conflict);
    }
    if (said.contains('would be overwritten') ||
        said.contains('already exists, no checkout') ||
        said.contains('local changes')) {
      return _refused(WorktreeGitRefusal.dirty);
    }
    return _gitFailed(res);
  });

  /// Drop the stash at [index], or every stash when [index] is null.
  Future<Map<String, dynamic>?> stashDrop({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required int? index,
  }) => _inWorktree(workspaceId, spaceId, repoId, (worktree, root) async {
    if (!await _ownsStash(root)) {
      return _refused(WorktreeGitRefusal.sharedStash);
    }
    if (index == null) {
      final res = await _run(root, ['stash', 'clear']);
      return res.exitCode == 0 ? {'ok': true} : _gitFailed(res);
    }
    if (index < 0 || !(await _stashes(root)).any((s) => s['index'] == index)) {
      return _refused(WorktreeGitRefusal.unknownRef);
    }
    final res = await _run(root, ['stash', 'drop', 'stash@{$index}']);
    return res.exitCode == 0 ? {'ok': true} : _gitFailed(res);
  });

  /// The worktree's tracked changes against HEAD as one patch (`git diff
  /// HEAD`, binary included): `{ok, patch}`. Untracked files are not in it.
  /// A read.
  Future<Map<String, dynamic>?> changesPatch({
    required String workspaceId,
    required String spaceId,
    required String repoId,
  }) => _reading(workspaceId, spaceId, repoId, (worktree, root) async {
    final res = await _run(root, [
      'diff',
      '--no-ext-diff',
      '--no-color',
      '--binary',
      'HEAD',
    ]);
    if (res.exitCode != 0) {
      return _gitFailed(res);
    }
    final patch = res.stdout as String;
    if (patch.length > _patchMaxBytes) {
      return _refused(WorktreeGitRefusal.tooLarge);
    }
    return {'ok': true, 'patch': patch};
  });
}
