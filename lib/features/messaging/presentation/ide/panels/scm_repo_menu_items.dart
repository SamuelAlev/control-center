import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/providers/worktree_git_ops_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/source_control/scm_commit_box.dart';

/// What a commit from the repository menu takes in.
enum ScmCommitScope {
  /// The staged changes, or everything when nothing is staged (the commit
  /// box's own rule).
  smart,

  /// The staged changes only.
  staged,

  /// Every change, staged first.
  all,
}

/// What the repository menu's rows are enabled by.
typedef ScmRepoMenuState = ({
  /// The checked-out branch; empty on a detached HEAD.
  String branch,

  /// Whether the repository has a forge remote to pull from and push to.
  bool hasRemote,

  /// False while a commit, sync or other action is running.
  bool enabled,

  /// Staged files.
  int staged,

  /// Unstaged files, untracked ones included.
  int unstaged,

  /// Unstaged files a discard can restore (tracked ones).
  int revertible,
});

/// The repository menu's actions.
class ScmRepoMenuActions {
  /// Creates the action set.
  const ScmRepoMenuActions({
    required this.pull,
    required this.push,
    required this.sync,
    required this.fetch,
    required this.commit,
    required this.undoLastCommit,
    required this.stageAll,
    required this.unstageAll,
    required this.discardAll,
    required this.copyPatch,
    required this.integrate,
    required this.createBranch,
    required this.renameBranch,
    required this.deleteBranch,
    required this.deleteRemoteBranch,
    required this.stash,
    required this.applyStash,
    required this.dropStash,
    required this.createTag,
    required this.deleteTag,
  });

  /// Pull, by merge or by rebase.
  final void Function({required bool rebase}) pull;

  /// Push the branch.
  final void Function() push;

  /// Pull, then push.
  final void Function() sync;

  /// Fetch, optionally pruning gone remote branches.
  final void Function({required bool prune}) fetch;

  /// Commit or amend, taking in the given scope.
  final void Function(ScmCommitAction action, ScmCommitScope scope) commit;

  /// Take the last commit back, keeping its changes staged.
  final void Function() undoLastCommit;

  /// Stage every change.
  final void Function() stageAll;

  /// Unstage everything.
  final void Function() unstageAll;

  /// Discard every tracked change.
  final void Function() discardAll;

  /// Copy the changes as a patch.
  final void Function() copyPatch;

  /// Merge a picked ref in, or rebase onto it.
  final void Function({required bool rebase}) integrate;

  /// Create a branch at HEAD, or from a picked start point.
  final void Function({required bool pickStart}) createBranch;

  /// Rename the checked-out branch.
  final void Function() renameBranch;

  /// Delete a picked local branch.
  final void Function() deleteBranch;

  /// Delete a picked branch on the remote.
  final void Function() deleteRemoteBranch;

  /// Stash the changes.
  final void Function({bool untracked, bool staged}) stash;

  /// Apply or pop the latest stash or a picked one.
  final void Function({required bool pop, required bool latest}) applyStash;

  /// Drop a picked stash, or all of them.
  final void Function({required bool all}) dropStash;

  /// Create a tag at HEAD.
  final void Function() createTag;

  /// Delete a picked tag, here or on the remote.
  final void Function({required bool remote}) deleteTag;
}

/// The repository menu's rows: pull, push and fetch up top, then one submenu
/// per subject. A row whose state rules it out is disabled, not hidden, so
/// the menu keeps its shape.
List<CcMenuItem> buildScmRepoMenuItems(
  AppLocalizations l10n,
  ScmRepoMenuState s,
  ScmRepoMenuActions a,
) {
  final on = s.enabled;
  final onBranch = on && s.branch.isNotEmpty;
  final remote = on && s.hasRemote;
  final remoteBranch = onBranch && s.hasRemote;
  final dirty = s.staged + s.unstaged > 0;
  return [
    CcMenuItem(
      label: l10n.scmMenuPull,
      enabled: remoteBranch,
      onSelected: () => a.pull(rebase: false),
    ),
    CcMenuItem(
      label: l10n.scmMenuPush,
      enabled: remoteBranch,
      onSelected: a.push,
    ),
    CcMenuItem(
      label: l10n.scmMenuFetch,
      enabled: remote,
      onSelected: () => a.fetch(prune: false),
    ),
    const CcMenuItem.divider(),
    CcMenuItem.submenu(
      label: l10n.commit,
      children: [
        CcMenuItem(
          label: l10n.commit,
          enabled: on && dirty,
          onSelected: () =>
              a.commit(ScmCommitAction.commit, ScmCommitScope.smart),
        ),
        CcMenuItem(
          label: l10n.scmMenuCommitStaged,
          enabled: on && s.staged > 0,
          onSelected: () =>
              a.commit(ScmCommitAction.commit, ScmCommitScope.staged),
        ),
        CcMenuItem(
          label: l10n.scmMenuCommitAll,
          enabled: on && dirty,
          onSelected: () =>
              a.commit(ScmCommitAction.commit, ScmCommitScope.all),
        ),
        CcMenuItem(
          label: l10n.scmMenuUndoLastCommit,
          enabled: on,
          onSelected: a.undoLastCommit,
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmMenuAmend,
          enabled: on,
          onSelected: () =>
              a.commit(ScmCommitAction.amend, ScmCommitScope.smart),
        ),
        CcMenuItem(
          label: l10n.scmMenuAmendStaged,
          enabled: on && s.staged > 0,
          onSelected: () =>
              a.commit(ScmCommitAction.amend, ScmCommitScope.staged),
        ),
        CcMenuItem(
          label: l10n.scmMenuAmendAll,
          enabled: on && dirty,
          onSelected: () => a.commit(ScmCommitAction.amend, ScmCommitScope.all),
        ),
      ],
    ),
    CcMenuItem.submenu(
      label: l10n.changes,
      children: [
        CcMenuItem(
          label: l10n.stageAll,
          enabled: on && s.unstaged > 0,
          onSelected: a.stageAll,
        ),
        CcMenuItem(
          label: l10n.unstageAll,
          enabled: on && s.staged > 0,
          onSelected: a.unstageAll,
        ),
        CcMenuItem(
          label: l10n.discardAll,
          destructive: true,
          enabled: on && s.revertible > 0,
          onSelected: a.discardAll,
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmMenuCopyPatch,
          enabled: dirty,
          onSelected: a.copyPatch,
        ),
      ],
    ),
    CcMenuItem.submenu(
      label: l10n.scmMenuPullPush,
      children: [
        CcMenuItem(
          label: l10n.scmMenuSync,
          enabled: remoteBranch,
          onSelected: a.sync,
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmMenuPull,
          enabled: remoteBranch,
          onSelected: () => a.pull(rebase: false),
        ),
        CcMenuItem(
          label: l10n.scmMenuPullRebase,
          enabled: remoteBranch,
          onSelected: () => a.pull(rebase: true),
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmMenuPush,
          enabled: remoteBranch,
          onSelected: a.push,
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmMenuFetch,
          enabled: remote,
          onSelected: () => a.fetch(prune: false),
        ),
        CcMenuItem(
          label: l10n.scmMenuFetchPrune,
          enabled: remote,
          onSelected: () => a.fetch(prune: true),
        ),
      ],
    ),
    CcMenuItem.submenu(
      label: l10n.scmMenuBranch,
      children: [
        CcMenuItem(
          label: l10n.scmMenuMerge,
          enabled: on,
          onSelected: () => a.integrate(rebase: false),
        ),
        CcMenuItem(
          label: l10n.scmMenuRebase,
          enabled: onBranch,
          onSelected: () => a.integrate(rebase: true),
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmCreateBranch,
          enabled: on,
          onSelected: () => a.createBranch(pickStart: false),
        ),
        CcMenuItem(
          label: l10n.scmCreateBranchFrom,
          enabled: on,
          onSelected: () => a.createBranch(pickStart: true),
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmMenuRename,
          enabled: onBranch,
          onSelected: a.renameBranch,
        ),
        CcMenuItem(
          label: l10n.scmMenuDelete,
          enabled: on,
          onSelected: a.deleteBranch,
        ),
        CcMenuItem(
          label: l10n.scmMenuDeleteRemote,
          destructive: true,
          enabled: remote,
          onSelected: a.deleteRemoteBranch,
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmPublishBranch,
          enabled: remoteBranch,
          onSelected: a.push,
        ),
      ],
    ),
    CcMenuItem.submenu(
      label: l10n.scmMenuStash,
      children: [
        CcMenuItem(
          label: l10n.scmMenuStash,
          enabled: on && dirty,
          onSelected: a.stash,
        ),
        CcMenuItem(
          label: l10n.scmMenuStashUntracked,
          enabled: on && dirty,
          onSelected: () => a.stash(untracked: true),
        ),
        CcMenuItem(
          label: l10n.scmMenuStashStaged,
          enabled: on && s.staged > 0,
          onSelected: () => a.stash(staged: true),
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmMenuStashApplyLatest,
          enabled: on,
          onSelected: () => a.applyStash(pop: false, latest: true),
        ),
        CcMenuItem(
          label: l10n.scmMenuStashApply,
          enabled: on,
          onSelected: () => a.applyStash(pop: false, latest: false),
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmMenuStashPopLatest,
          enabled: on,
          onSelected: () => a.applyStash(pop: true, latest: true),
        ),
        CcMenuItem(
          label: l10n.scmMenuStashPop,
          enabled: on,
          onSelected: () => a.applyStash(pop: true, latest: false),
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.scmMenuStashDrop,
          destructive: true,
          enabled: on,
          onSelected: () => a.dropStash(all: false),
        ),
        CcMenuItem(
          label: l10n.scmMenuStashDropAll,
          destructive: true,
          enabled: on,
          onSelected: () => a.dropStash(all: true),
        ),
      ],
    ),
    CcMenuItem.submenu(
      label: l10n.scmTags,
      children: [
        CcMenuItem(
          label: l10n.scmMenuCreate,
          enabled: on,
          onSelected: a.createTag,
        ),
        CcMenuItem(
          label: l10n.scmMenuDelete,
          enabled: on,
          onSelected: () => a.deleteTag(remote: false),
        ),
        CcMenuItem(
          label: l10n.scmMenuDeleteRemote,
          destructive: true,
          enabled: remote,
          onSelected: () => a.deleteTag(remote: true),
        ),
      ],
    ),
  ];
}

/// What a refused menu action says: the app's words for the server's reason
/// code, else git's own message, else a plain failure.
String scmGitRefusalText(AppLocalizations l10n, WorktreeGitResult result) {
  final known = switch (result.reason) {
    WorktreeGitReason.noWorktree => l10n.scmRefusalNoWorktree,
    WorktreeGitReason.detached => l10n.scmRefusalDetached,
    WorktreeGitReason.invalidName => l10n.scmRefusalInvalidName,
    WorktreeGitReason.unknownRef => l10n.scmRefusalUnknownRef,
    WorktreeGitReason.exists => l10n.scmRefusalExists,
    WorktreeGitReason.dirty => l10n.scmRefusalDirty,
    WorktreeGitReason.conflict => l10n.scmRefusalConflict,
    WorktreeGitReason.nothingToUndo => l10n.scmRefusalNothingToUndo,
    WorktreeGitReason.currentBranch => l10n.scmRefusalCurrentBranch,
    WorktreeGitReason.notMerged => l10n.scmRefusalNotMerged,
    WorktreeGitReason.defaultBranch => l10n.scmRefusalDefaultBranch,
    WorktreeGitReason.stackLayer => l10n.scmRefusalStackLayer,
    WorktreeGitReason.nothingToStash => l10n.scmRefusalNothingToStash,
    WorktreeGitReason.sharedStash => l10n.scmRefusalSharedStash,
    WorktreeGitReason.tooLarge => l10n.scmRefusalTooLarge,
    _ => null,
  };
  if (known != null) {
    return known;
  }
  final error = result.error?.trim() ?? '';
  return error.isEmpty ? l10n.scmActionFailed : error;
}
