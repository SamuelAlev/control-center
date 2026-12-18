import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/forge/presentation/repo_code_refusal.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_conflict_handoff.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_pull_conflict_dialog.dart';
import 'package:control_center/features/messaging/providers/repo_changes_provider.dart';
import 'package:control_center/features/messaging/providers/repo_directory_listing_provider.dart';
import 'package:control_center/features/messaging/providers/repo_file_content_provider.dart';
import 'package:control_center/features/messaging/providers/space_worktrees_provider.dart';
import 'package:control_center/features/messaging/providers/worktree_file_ops_provider.dart';
import 'package:control_center/features/messaging/providers/worktree_git_ops_provider.dart';
import 'package:control_center/features/pr_review/providers/ide_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What a Source Control repository section does against the remote, and how
/// it reports it: sync, pull, push, the conflict hand-off, and the wrapper
/// the repository menu's own actions run in.
///
/// The section supplies what it is about (the `scm*` members); the actions
/// hold it busy for their length and re-read what they may have moved.
mixin ScmRepoRemoteActions<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  /// The workspace.
  String get scmWorkspaceId;

  /// The space whose worktree this is.
  String get scmSpaceId;

  /// The repository.
  Repo get scmRepo;

  /// The checked-out branch; empty on a detached HEAD.
  String get scmBranch;

  /// The section's changes read.
  RepoChangesArgs get scmArgs;

  /// Holds the section's controls while an action runs.
  set scmBusy(bool value);

  /// Re-reads the section's changes.
  void scmRefresh();

  /// Ends a branch action the server refused, in the app's words when the
  /// refusal has a kind (no write grant, the forge refusing), else [fallback].
  void refused(RemoteRpcException error, String fallback) {
    if (!mounted) {
      return;
    }
    scmBusy = false;
    CcToastScope.maybeOf(context)?.show(
      repoRefusalOf(AppLocalizations.of(context), error) ?? fallback,
      variant: CcToastVariant.danger,
    );
  }

  ScmConflictTarget get _conflictTarget => (
    workspaceId: scmWorkspaceId,
    spaceId: scmSpaceId,
    repo: scmRepo,
    branch: scmBranch,
  );

  /// Sync: pull the remote's commits in, then push.
  Future<void> runSync() async {
    final l10n = AppLocalizations.of(context);
    final behind =
        ref.read(repoChangesGroupedProvider(scmArgs)).value?.behind ?? 0;
    scmBusy = true;
    final WorktreeBranchSyncResult? res;
    try {
      res = await syncWorktreeBranch(
        ref.read(rpcClientProvider),
        workspaceId: scmWorkspaceId,
        spaceId: scmSpaceId,
        repoId: scmRepo.id,
      );
    } on RemoteRpcException catch (e) {
      refused(e, l10n.scmSyncFailed);
      return;
    }
    await _afterSync(res, behind, pullOnly: false);
  }

  /// Pull on its own, from the repository menu: Sync without the push.
  Future<void> runPull({required bool rebase}) async {
    final l10n = AppLocalizations.of(context);
    final behind =
        ref.read(repoChangesGroupedProvider(scmArgs)).value?.behind ?? 0;
    scmBusy = true;
    final WorktreeBranchSyncResult? res;
    try {
      res = await pullWorktreeBranch(
        ref.read(rpcClientProvider),
        workspaceId: scmWorkspaceId,
        spaceId: scmSpaceId,
        repoId: scmRepo.id,
        rebase: rebase,
      );
    } on RemoteRpcException catch (e) {
      refused(e, l10n.scmPullFailed);
      return;
    }
    await _afterSync(res, behind, pullOnly: true);
  }

  /// Push on its own, from the repository menu: no fetch, no rebase, so a
  /// branch the remote has moved past is refused with git's own words.
  Future<void> runPush() async {
    final l10n = AppLocalizations.of(context);
    scmBusy = true;
    final WorktreePublishResult? res;
    try {
      res = await publishWorktreeBranch(
        ref.read(rpcClientProvider),
        workspaceId: scmWorkspaceId,
        spaceId: scmSpaceId,
        repoId: scmRepo.id,
      );
    } on RemoteRpcException catch (e) {
      refused(e, l10n.pushFailed);
      return;
    }
    if (!mounted) {
      return;
    }
    scmBusy = false;
    scmRefresh();
    final toast = CcToastScope.maybeOf(context);
    if (res == null || !res.pushed) {
      final reason = res?.error?.trim() ?? '';
      toast?.show(
        reason.isEmpty ? l10n.pushFailed : reason,
        variant: CcToastVariant.danger,
      );
      return;
    }
    ref.invalidate(spaceBranchPullRequestsProvider(scmSpaceId));
    toast?.show(
      l10n.branchPublished(res.branch),
      variant: CcToastVariant.success,
    );
  }

  /// Runs one repository-menu action with the section held busy, then
  /// re-reads everything a moved HEAD, branch or tree can change.
  Future<void> runMenuAction(Future<void> Function() action) async {
    scmBusy = true;
    try {
      await action();
    } finally {
      if (mounted) {
        scmBusy = false;
        invalidateTree();
      }
    }
  }

  /// Re-reads everything a moved HEAD, branch or tree can change.
  void invalidateTree() {
    ref
      ..invalidate(
        spaceWorktreesProvider((
          workspaceId: scmWorkspaceId,
          spaceId: scmSpaceId,
        )),
      )
      ..invalidate(repoChangesGroupedProvider(scmArgs))
      ..invalidate(repoChangesProvider(scmArgs))
      ..invalidate(repoFileContentProvider)
      ..invalidate(repoDirectoryListingProvider)
      ..invalidate(spaceBranchPullRequestsProvider(scmSpaceId));
  }

  /// What a sync or pull ([pullOnly]) came back with: the conflict dialog, a
  /// refusal, or the toast for what landed.
  Future<void> _afterSync(
    WorktreeBranchSyncResult? res,
    int behind, {
    required bool pullOnly,
  }) async {
    final l10n = AppLocalizations.of(context);
    if (!mounted) {
      return;
    }
    scmBusy = false;
    scmRefresh();
    final toast = CcToastScope.maybeOf(context);
    if (res == null) {
      toast?.show(
        pullOnly ? l10n.scmPullFailed : l10n.scmSyncFailed,
        variant: CcToastVariant.danger,
      );
      return;
    }
    if (res.conflict) {
      final choice = await showScmPullConflictDialog(
        context,
        count: behind,
        branch: scmBranch,
      );
      if (!mounted || choice == null) {
        return;
      }
      switch (choice) {
        case ScmPullConflictOpenIde(:final editor, :final remember):
          if (remember) {
            await ref.read(selectedIdeProvider.notifier).set(editor.id);
          }
          if (!mounted) {
            return;
          }
          await openScmWorktreeInEditor(this, _conflictTarget, editor);
        case ScmPullConflictAskAi():
          if (!mounted) {
            return;
          }
          await askAiToResolveScmConflict(this, _conflictTarget, behind);
      }
      return;
    }
    if (res.dirty) {
      toast?.show(
        pullOnly ? l10n.scmRefusalDirty : l10n.scmSyncDirty,
        variant: CcToastVariant.danger,
      );
      return;
    }
    if (res.pushRefused) {
      final reason = res.error?.trim() ?? '';
      toast?.show(
        reason.isEmpty ? l10n.scmPushRefusedHint : reason,
        title: res.pulled ? l10n.scmPulledPushRefused : l10n.scmPushRefused,
        variant: CcToastVariant.danger,
      );
      return;
    }
    if (res.error != null && res.error!.isNotEmpty) {
      toast?.show(res.error!, variant: CcToastVariant.danger);
      return;
    }
    if (res.pushed) {
      ref.invalidate(spaceBranchPullRequestsProvider(scmSpaceId));
      toast?.show(
        l10n.branchPublished(scmBranch),
        variant: CcToastVariant.success,
      );
      return;
    }
    if (pullOnly) {
      // A pull moves files: the trees and editors re-read.
      invalidateTree();
      toast?.show(
        res.pulled ? l10n.scmPulled : l10n.scmUpToDate,
        variant: CcToastVariant.success,
      );
      return;
    }
    toast?.show(l10n.scmSynced, variant: CcToastVariant.success);
  }
}
