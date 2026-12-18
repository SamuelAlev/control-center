import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_stack_port.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_server_core/src/repo_ide_data_service.dart';

/// The Source Control menu's git actions on a conversation's isolated
/// worktree: pull, fetch, undo last commit, merge and rebase, branch rename
/// and delete, stashes, tags, and the changes as a patch.
///
/// Omitted when [ide] is null (a host that owns no worktrees).
///
/// A space's worktree is its code: each op runs [requireSpace] (the space
/// read gate) first, then needs the repository's grant and forge read: read
/// for the two lists and for fetch, which moves remote-tracking refs only (as
/// the viewer's background fetch does), write for everything that changes
/// files, branches, tags or stashes.
///
/// What reaches the remote declares it: a fetch or pull is `networkEgress`, a
/// remote delete is that and `gitPush`. Merge, rebase and an annotated tag
/// write git objects under the acting person's identity and are `gitCommit`.
/// The rest stay inside the isolated copy and declare nothing (see
/// `test/core/action_class_coverage_test.dart`).
///
/// A branch that is a part of the space's stack is not renamed or deleted
/// here: the stack records its layers by branch name.
///
/// Every handler answers `{ok, reason?, error?, …}`; `reason` is a
/// [WorktreeGitRefusal] code the clients localize.
List<RepoOp> buildWorktreeGitOps({
  required Future<void> Function(RepoOpContext ctx) requireSpace,
  required RepoIdeDataService? ide,
  required SpaceStackPort? stack,
}) {
  if (ide == null) {
    return const [];
  }
  String ws(RepoOpContext ctx) => ctx.workspaceId!;
  String space(RepoOpContext ctx) => ctx.args['space_id'] as String;
  String repo(RepoOpContext ctx) => ctx.args['repo_id'] as String;
  Map<String, dynamic> answer(Map<String, dynamic>? res) =>
      res ?? const {'ok': false, 'reason': WorktreeGitRefusal.noWorktree};
  Map<String, dynamic> pulled(Map<String, dynamic>? res) => res == null
      ? answer(null)
      : {
          ...res,
          'ok':
              res['error'] == null &&
              res['dirty'] != true &&
              res['conflict'] != true,
          if (res['conflict'] == true)
            'reason': WorktreeGitRefusal.conflict
          else if (res['dirty'] == true)
            'reason': WorktreeGitRefusal.dirty
          else if (res['error'] != null)
            'reason': WorktreeGitRefusal.git,
        };

  /// Whether [branch] is a recorded part of the space's stack in this repo.
  Future<bool> isStackLayer(RepoOpContext ctx, String branch) async {
    if (stack == null) {
      return false;
    }
    final view = await stack.list(workspaceId: ws(ctx), spaceId: space(ctx));
    return view.entries.any((e) => e.repoId == repo(ctx) && e.branch == branch);
  }

  const stackLayer = {'ok': false, 'reason': WorktreeGitRefusal.stackLayer};

  return [
    RepoOp(
      name: 'worktree.fetch',
      kind: RepoOpKind.mutate,
      actionClasses: const {ActionClass.networkEgress},
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id'],
      repoAccess: RepoGrantLevel.read,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.fetchRemote(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            prune: ctx.args['prune'] == true,
            actingUserId: ctx.userId,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.pull',
      kind: RepoOpKind.mutate,
      actionClasses: const {ActionClass.networkEgress, ActionClass.gitCommit},
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return pulled(
          await ide.pullBranch(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            rebase: ctx.args['rebase'] == true,
            actingUserId: ctx.userId,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.undoLastCommit',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.undoLastCommit(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.mergeBranch',
      kind: RepoOpKind.mutate,
      actionClasses: const {ActionClass.gitCommit},
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id', 'ref'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.integrateRef(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            ref: ctx.args['ref'] as String,
            rebase: false,
            actingUserId: ctx.userId,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.rebaseBranch',
      kind: RepoOpKind.mutate,
      actionClasses: const {ActionClass.gitCommit},
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id', 'ref'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.integrateRef(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            ref: ctx.args['ref'] as String,
            rebase: true,
            actingUserId: ctx.userId,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.renameBranch',
      kind: RepoOpKind.mutate,
      requiredArgs: const [
        'workspace_id',
        'space_id',
        'repo_id',
        'from',
        'name',
      ],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        // `from` is the branch the caller saw checked out: the stack check
        // and the rename then speak of the same branch.
        final from = ctx.args['from'] as String;
        if (await isStackLayer(ctx, from)) {
          return stackLayer;
        }
        return answer(
          await ide.renameBranch(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            from: from,
            name: ctx.args['name'] as String,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.deleteBranch',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id', 'branch'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        final branch = ctx.args['branch'] as String;
        if (await isStackLayer(ctx, branch)) {
          return stackLayer;
        }
        return answer(
          await ide.deleteBranch(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            branch: branch,
            force: ctx.args['force'] == true,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.deleteRemoteBranch',
      kind: RepoOpKind.mutate,
      actionClasses: const {ActionClass.networkEgress, ActionClass.gitPush},
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id', 'name'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        final name = ctx.args['name'] as String;
        // Deleting a layer's remote branch closes its pull request.
        if (await isStackLayer(ctx, name) ||
            (name.startsWith('origin/') &&
                await isStackLayer(ctx, name.substring(7)))) {
          return stackLayer;
        }
        return answer(
          await ide.deleteRemoteRef(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            name: name,
            tag: false,
            actingUserId: ctx.userId,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.deleteRemoteTag',
      kind: RepoOpKind.mutate,
      actionClasses: const {ActionClass.networkEgress, ActionClass.gitPush},
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id', 'name'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.deleteRemoteRef(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            name: ctx.args['name'] as String,
            tag: true,
            actingUserId: ctx.userId,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.createTag',
      kind: RepoOpKind.mutate,
      actionClasses: const {ActionClass.gitCommit},
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id', 'name'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.createTag(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            name: ctx.args['name'] as String,
            message: ctx.args['message'] as String?,
            actingUserId: ctx.userId,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.deleteTag',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id', 'name'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.deleteTag(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            name: ctx.args['name'] as String,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.stashList',
      kind: RepoOpKind.read,
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id'],
      repoAccess: RepoGrantLevel.read,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.stashList(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.stashSave',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.stashSave(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            includeUntracked: ctx.args['include_untracked'] == true,
            stagedOnly: ctx.args['staged_only'] == true,
            message: ctx.args['message'] as String?,
            actingUserId: ctx.userId,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.stashApply',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id', 'index'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.stashApply(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            index: (ctx.args['index'] as num).toInt(),
            pop: ctx.args['pop'] == true,
            actingUserId: ctx.userId,
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.stashDrop',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id'],
      repoAccess: RepoGrantLevel.write,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.stashDrop(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
            index: (ctx.args['index'] as num?)?.toInt(),
          ),
        );
      },
    ),
    RepoOp(
      name: 'worktree.changesPatch',
      kind: RepoOpKind.read,
      requiredArgs: const ['workspace_id', 'space_id', 'repo_id'],
      repoAccess: RepoGrantLevel.read,
      handler: (ctx) async {
        await requireSpace(ctx);
        return answer(
          await ide.changesPatch(
            workspaceId: ws(ctx),
            spaceId: space(ctx),
            repoId: repo(ctx),
          ),
        );
      },
    ),
  ];
}
