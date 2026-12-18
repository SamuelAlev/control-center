import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_rpc/cc_rpc.dart';
import 'package:control_center/features/messaging/providers/worktree_file_ops_provider.dart';

/// Why a Source Control menu action did nothing: the server's `reason` codes
/// (`WorktreeGitRefusal` in `cc_server_core`), which the menu localizes.
abstract final class WorktreeGitReason {
  /// The space has no worktree for the repository.
  static const noWorktree = 'no_worktree';

  /// HEAD is detached and the action needs a branch.
  static const detached = 'detached';

  /// A name git would not accept.
  static const invalidName = 'invalid_name';

  /// A branch, tag or stash that no longer exists.
  static const unknownRef = 'unknown_ref';

  /// A branch or tag of that name already exists.
  static const exists = 'exists';

  /// Uncommitted changes are in the way.
  static const dirty = 'dirty';

  /// The action stopped on conflicts.
  static const conflict = 'conflict';

  /// There is no commit below HEAD.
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

  /// The worktree shares its stashes with its source checkout.
  static const sharedStash = 'shared_stash';

  /// The patch is too large to copy.
  static const tooLarge = 'too_large';
}

/// The answer of a Source Control menu action: `ok`, or why not (`reason`, a
/// [WorktreeGitReason], with git's own words in `error` when it had any).
/// `data` is the whole answer, for the fields one action adds.
typedef WorktreeGitResult = ({
  bool ok,
  String? reason,
  String? error,
  Map<String, dynamic> data,
});

/// One stash of a conversation worktree.
typedef WorktreeStashEntry = ({int index, DateTime? at, String message});

WorktreeGitResult _result(Map<String, dynamic> data) => (
  ok: data['ok'] == true,
  reason: data['reason'] as String?,
  error: data['error'] as String?,
  data: data,
);

/// A refusal (`unauthorized`: no write grant, the forge refusing, the space
/// unreadable) reaches the caller, which words it by kind; anything else is
/// a plain failure.
WorktreeGitResult _failed(Exception error, StackTrace stackTrace) {
  if (error is RemoteRpcException && error.code == RpcErrorCodes.unauthorized) {
    Error.throwWithStackTrace(error, stackTrace);
  }
  return (ok: false, reason: null, error: null, data: const {});
}

/// Pulls the conversation branch from `origin`: a merge, or with [rebase] a
/// rebase. Never pushes. Answers like [syncWorktreeBranch]; null when the op
/// is unavailable.
Future<WorktreeBranchSyncResult?> pullWorktreeBranch(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required bool rebase,
}) async {
  try {
    final data = await rpcClient.call('worktree.pull', {
      'workspace_id': workspaceId,
      'space_id': spaceId,
      'repo_id': repoId,
      'rebase': rebase,
    });
    if (data['reason'] == WorktreeGitReason.noWorktree) {
      return null;
    }
    return (
      pulled: data['pulled'] as bool? ?? false,
      pushed: false,
      dirty: data['dirty'] as bool? ?? false,
      conflict: data['conflict'] as bool? ?? false,
      pushRefused: false,
      error: data['error'] as String?,
    );
  } on Exception catch (e, st) {
    _failed(e, st);
    return null;
  }
}

/// The stashes of the conversation worktree, newest first. Null when they
/// cannot be read; the result's reason says why when it is not `ok`.
Future<({WorktreeGitResult result, List<WorktreeStashEntry> stashes})>
listWorktreeStashes(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
}) async {
  try {
    final data = await rpcClient.call('worktree.stashList', {
      'workspace_id': workspaceId,
      'space_id': spaceId,
      'repo_id': repoId,
    });
    final stashes = <WorktreeStashEntry>[];
    final raw = data['stashes'];
    if (raw is List) {
      for (final item in raw) {
        if (item is! Map) {
          continue;
        }
        final index = (item['index'] as num?)?.toInt();
        if (index == null) {
          continue;
        }
        final seconds = (item['committedAt'] as num?)?.toInt() ?? 0;
        stashes.add((
          index: index,
          at: seconds <= 0
              ? null
              : DateTime.fromMillisecondsSinceEpoch(seconds * 1000),
          message: item['message'] as String? ?? '',
        ));
      }
    }
    return (result: _result(data), stashes: stashes);
  } on Exception catch (e, st) {
    return (result: _failed(e, st), stashes: const <WorktreeStashEntry>[]);
  }
}

/// The worktree's tracked changes against HEAD as one patch (`patch` in the
/// result's data).
Future<WorktreeGitResult> readWorktreeChangesPatch(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.changesPatch', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Fetches `origin` into the conversation worktree; [prune] also drops remote-tracking refs the remote no longer has.
Future<WorktreeGitResult> fetchWorktreeRemote(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required bool prune,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.fetch', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'prune': prune,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Moves HEAD back one commit and keeps its changes staged. The undone message comes back as `message`.
Future<WorktreeGitResult> undoWorktreeLastCommit(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.undoLastCommit', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Merges [ref] into the checked-out branch.
Future<WorktreeGitResult> mergeWorktreeBranch(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required String ref,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.mergeBranch', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'ref': ref,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Rebases the checked-out branch onto [ref].
Future<WorktreeGitResult> rebaseWorktreeBranch(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required String ref,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.rebaseBranch', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'ref': ref,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Renames the checked-out branch [from] to [name].
Future<WorktreeGitResult> renameWorktreeBranch(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required String from,
  required String name,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.renameBranch', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'from': from,
        'name': name,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Deletes the local branch [branch]; [force] when it holds unmerged commits.
Future<WorktreeGitResult> deleteWorktreeBranch(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required String branch,
  required bool force,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.deleteBranch', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'branch': branch,
        'force': force,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Deletes the branch [name] on `origin`.
Future<WorktreeGitResult> deleteWorktreeRemoteBranch(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required String name,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.deleteRemoteBranch', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'name': name,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Deletes the tag [name] on `origin`.
Future<WorktreeGitResult> deleteWorktreeRemoteTag(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required String name,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.deleteRemoteTag', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'name': name,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Creates the tag [name] at HEAD, annotated when [message] is given.
Future<WorktreeGitResult> createWorktreeTag(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required String name,
  String? message,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.createTag', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'name': name,
        'message': ?message,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Deletes the local tag [name].
Future<WorktreeGitResult> deleteWorktreeTag(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required String name,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.deleteTag', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'name': name,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Stashes the worktree's changes: with [includeUntracked] new files too, with [stagedOnly] just the index.
Future<WorktreeGitResult> saveWorktreeStash(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required bool includeUntracked,
  required bool stagedOnly,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.stashSave', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'include_untracked': includeUntracked,
        'staged_only': stagedOnly,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Applies the stash at [index]; [pop] drops it once applied.
Future<WorktreeGitResult> applyWorktreeStash(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  required int index,
  required bool pop,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.stashApply', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'index': index,
        'pop': pop,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}

/// Drops the stash at [index], or every stash when it is null.
Future<WorktreeGitResult> dropWorktreeStash(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String spaceId,
  required String repoId,
  int? index,
}) async {
  try {
    return _result(
      await rpcClient.call('worktree.stashDrop', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
        'repo_id': repoId,
        'index': ?index,
      }),
    );
  } on Exception catch (e, st) {
    return _failed(e, st);
  }
}
