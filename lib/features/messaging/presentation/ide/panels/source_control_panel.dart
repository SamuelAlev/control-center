import 'dart:async';

import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_provisioning_status.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/core/providers/text_draft_provider.dart';
import 'package:control_center/features/forge/presentation/repo_code_refusal.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_branch_menu.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_pull_requests_section.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_menu.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_menu_items.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_remote_actions.dart';
import 'package:control_center/features/messaging/presentation/utils/provisioning_step_label.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/repo_changes_provider.dart';
import 'package:control_center/features/messaging/providers/space_stack_provider.dart';
import 'package:control_center/features/messaging/providers/space_worktrees_provider.dart';
import 'package:control_center/features/messaging/providers/worktree_file_ops_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/source_control/scm_commit_box.dart';
import 'package:control_center/shared/widgets/source_control/scm_view.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Source Control panel: the space's pull requests, followed by a collapsible
/// section per repo with a commit message and staged/unstaged changes.
///
/// Repository controls are scoped to [spaceWorktreesProvider]: repos without a
/// worktree have nothing to diff, stage or commit. Linked and branch-matched
/// pull requests remain available independently of local checkouts.
class SourceControlPanel extends ConsumerStatefulWidget {
  /// Creates a [SourceControlPanel].
  const SourceControlPanel({
    super.key,
    required this.workspaceId,
    this.spaceId,
    required this.onOpenReview,
    required this.onViewSource,
    required this.onRevertFiles,
  });

  /// The workspace whose linked repos the changes are scoped to.
  final String workspaceId;

  /// The active conversation, whose isolated CoW worktrees the panel shows.
  /// Null when no conversation is open → there is no working tree to report on.
  final String? spaceId;

  /// Called with `(repoId, repoFullName, file)` when a changed file is opened
  /// for review.
  final ValueChanged<({String repoId, String repoFullName, PrFile file})>
  onOpenReview;

  /// Called with `(repoId, path)` to open a file in the conversation's editor.
  final ValueChanged<({String repoId, String path})> onViewSource;

  /// Called with `(repoId, paths)` to revert one or more files to HEAD.
  final ValueChanged<({String repoId, List<String> paths})> onRevertFiles;

  @override
  ConsumerState<SourceControlPanel> createState() => _SourceControlPanelState();
}

class _SourceControlPanelState extends ConsumerState<SourceControlPanel> {
  @override
  void initState() {
    super.initState();
    // Stale-while-revalidate: the sidebar unmounts this panel on a tab switch
    // and its reads are held briefly (`cacheFor`), so a return paints the
    // held worktrees and stack at once. Re-read them behind that paint — an
    // agent may have checked out or cut a layer while the tab was hidden.
    final spaceId = widget.spaceId;
    if (spaceId == null) {
      return;
    }
    final worktrees = spaceWorktreesProvider((
      workspaceId: widget.workspaceId,
      spaceId: spaceId,
    ));
    final heldWorktrees = ref.read(worktrees).hasValue;
    final heldStack = ref.read(spaceStackProvider(spaceId)).hasValue;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      if (heldWorktrees) {
        ref.invalidate(worktrees);
      }
      if (heldStack) {
        ref.invalidate(spaceStackProvider(spaceId));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final spaceId = widget.spaceId;
    if (spaceId == null) {
      return CcEmptyState(
        icon: AppIcons.gitBranch,
        size: CcEmptyStateSize.sm,
        message: l10n.ideSourceControlNoSpace,
      );
    }

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.only(top: AppSpacing.xs),
          sliver: SliverToBoxAdapter(
            child: ScmPullRequestsSection(
              workspaceId: widget.workspaceId,
              spaceId: spaceId,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
          sliver: _buildRepositorySliver(context, spaceId),
        ),
      ],
    );
  }

  Widget _buildRepositorySliver(BuildContext context, String spaceId) {
    final l10n = AppLocalizations.of(context);
    // While the space is still checking repos out there are no worktrees yet;
    // saying "no repositories" then would be a lie about a tree still being
    // created. Report the provisioning step instead.
    final status = ref.watch(spaceProvisioningStatusProvider(spaceId));
    if (status == SpaceProvisioningStatus.provisioning) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: _Preparing(
          label: provisioningStepLabel(
            l10n,
            ref.watch(spaceProvisioningStepProvider(spaceId)),
          ),
        ),
      );
    }

    final reposAsync = ref.watch(reposForWorkspaceProvider(widget.workspaceId));
    final worktreesAsync = ref.watch(
      spaceWorktreesProvider((
        workspaceId: widget.workspaceId,
        spaceId: spaceId,
      )),
    );
    final repos = reposAsync.value;
    final worktrees = worktreesAsync.value;
    if (repos == null || worktrees == null) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: CcSpinner()),
      );
    }

    // The workspace's repo order is the one the operator arranged, so the
    // sections follow it; the worktree rows only decide membership + branch.
    final branchByRepo = {for (final w in worktrees) w.repoId: w.branch};
    final cloned = [
      for (final repo in repos)
        if (branchByRepo.containsKey(repo.id)) repo,
    ];
    if (cloned.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: CcEmptyState(
          icon: AppIcons.gitBranch,
          size: CcEmptyStateSize.sm,
          message: l10n.noReposInConversation,
        ),
      );
    }

    return SliverList.builder(
      itemCount: cloned.length,
      itemBuilder: (context, i) => _RepoSection(
        // Keep collapse and focused-row state with the repo on re-order; the
        // commit draft is independently keyed to its workspace worktree.
        key: ValueKey(cloned[i].id),
        workspaceId: widget.workspaceId,
        spaceId: spaceId,
        repo: cloned[i],
        branch: branchByRepo[cloned[i].id] ?? '',
        onOpenReview: widget.onOpenReview,
        onViewSource: widget.onViewSource,
        onRevertFiles: widget.onRevertFiles,
      ),
    );
  }
}

/// The "still checking out" state — the space owns no worktree to diff yet.
class _Preparing extends StatelessWidget {
  const _Preparing({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CcSpinner(),
          const SizedBox(height: AppSpacing.sm),
          Text(label, style: TextStyle(fontSize: 12, color: t.textTertiary)),
        ],
      ),
    );
  }
}

/// Where a repository's body starts: the commit box, and the chevrons of its
/// Staged changes / Changes groups, sit under the end of the repository
/// chevron (VS Code's layout).
const double _kRepoGroupIndent = AppSpacing.lg;
const double _kRepoBodyIndent = AppSpacing.sm + _kRepoGroupIndent;

/// One repo's source-control section: header (name + branch), commit
/// box and staged/unstaged groups.
class _RepoSection extends ConsumerStatefulWidget {
  const _RepoSection({
    super.key,
    required this.workspaceId,
    required this.spaceId,
    required this.repo,
    required this.branch,
    required this.onOpenReview,
    required this.onViewSource,
    required this.onRevertFiles,
  });

  final String workspaceId;
  final String spaceId;
  final Repo repo;

  /// The conversation worktree's branch — the ref "commit & push" publishes.
  final String branch;

  final ValueChanged<({String repoId, String repoFullName, PrFile file})>
  onOpenReview;
  final ValueChanged<({String repoId, String path})> onViewSource;
  final ValueChanged<({String repoId, List<String> paths})> onRevertFiles;

  @override
  ConsumerState<_RepoSection> createState() => _RepoSectionState();
}

class _RepoSectionState extends ConsumerState<_RepoSection>
    with AutomaticKeepAliveClientMixin, ScmRepoRemoteActions<_RepoSection> {
  @override
  String get scmWorkspaceId => widget.workspaceId;

  @override
  String get scmSpaceId => widget.spaceId;

  @override
  Repo get scmRepo => widget.repo;

  @override
  String get scmBranch => widget.branch;

  @override
  RepoChangesArgs get scmArgs => _args;

  @override
  set scmBusy(bool value) => setState(() => _busy = value);

  @override
  void scmRefresh() => _refresh();

  // Virtualization keeps the section alive while it scrolls offscreen; the
  // provider keeps its commit input alive even when the panel itself unmounts.
  @override
  bool get wantKeepAlive => true;

  bool _collapsed = false;
  bool _stagedCollapsed = false;
  bool _changesCollapsed = false;
  bool _busy = false;
  bool _refreshing = false;
  String? _focused;

  /// The working tree lives on the SERVER and nothing pushes an edit to the
  /// client, so an agent (or code-server) writing a file would leave this list
  /// stale. Poll lightly while the section is visible and expanded.
  Timer? _pollTimer;
  bool _polling = false;

  static const _pollInterval = Duration(seconds: 4);

  RepoChangesArgs get _args => (
    workspaceId: widget.workspaceId,
    repoId: widget.repo.id,
    spaceId: widget.spaceId,
  );

  @override
  void initState() {
    super.initState();
    // A held list (see `cacheFor`) paints at once; refresh it behind that
    // paint rather than wait out the first poll tick. A cold read is already
    // in flight, so it is left alone.
    if (ref.read(repoChangesGroupedProvider(_args)).hasValue) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _refresh());
    }
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }

  void _refresh() {
    if (!mounted) {
      return;
    }
    // The open review tab follows this read: see [_followIntoReview].
    ref.invalidate(repoChangesGroupedProvider(_args));
  }

  Future<void> _refreshFromHeader() async {
    if (_refreshing) {
      return;
    }
    final args = _args;
    final provider = repoChangesGroupedProvider(args);
    setState(() => _refreshing = true);
    try {
      if (ref.read(provider).isLoading) {
        // The server coalesces pending Git reads. Let the older capture finish
        // before requesting the snapshot this explicit refresh promises.
        try {
          await ref.read(provider.future);
        } on Object {
          // A failed older read must not prevent the requested fresh read.
        }
      }
      if (!mounted || _args != args) {
        return;
      }
      ref.invalidate(provider);
      await ref.read(provider.future);
    } on Object catch (error) {
      if (mounted && _args == args) {
        CcToastScope.maybeOf(context)?.show(
          '${AppLocalizations.of(context).failedToLoad}: $error',
          variant: CcToastVariant.danger,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _refreshing = false);
      }
    }
  }

  /// A poll tick leaves a read that is still running alone. Invalidating it
  /// would drop its result, and on a repository where one read outlasts the
  /// interval no result would ever land.
  void _poll() {
    if (!mounted ||
        _refreshing ||
        ref.read(repoChangesGroupedProvider(_args)).isLoading) {
      return;
    }
    _refresh();
  }

  /// Refetches the review tab's flat working-tree diff when this split moved.
  /// That diff is HEAD against the working tree, so a change to either bucket
  /// is the only sign it went stale; refetching it on every tick re-runs a
  /// whole-tree capture for nothing.
  void _followIntoReview(
    AsyncValue<RepoChanges>? prev,
    AsyncValue<RepoChanges> next,
  ) {
    final before = prev?.value;
    final after = next.value;
    if (after != null && !identical(before, after)) {
      _followBranch(after.branch);
    }
    if (before == null || after == null || identical(before, after)) {
      return;
    }
    if (_sameFiles(before.staged, after.staged) &&
        _sameFiles(before.unstaged, after.unstaged)) {
      return;
    }
    ref.invalidate(repoChangesProvider(_args));
  }

  /// Rereads the worktree rows when the server reports another branch on disk
  /// than the one this section was built with: an agent or a terminal switched
  /// it. The server has already recorded the new branch by the time it answers.
  void _followBranch(String? onDisk) {
    if (onDisk == null || onDisk == widget.branch || _busy) {
      return;
    }
    ref
      ..invalidate(
        spaceWorktreesProvider((
          workspaceId: widget.workspaceId,
          spaceId: widget.spaceId,
        )),
      )
      ..invalidate(spaceBranchPullRequestsProvider(widget.spaceId));
  }

  /// [PrFile] equality is the filename alone; a re-edit keeps the name.
  static bool _sameFiles(List<PrFile> a, List<PrFile> b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      final x = a[i];
      final y = b[i];
      if (x.filename != y.filename ||
          x.status != y.status ||
          x.previousFilename != y.previousFilename ||
          x.patch != y.patch) {
        return false;
      }
    }
    return true;
  }

  void _syncPolling({required bool active}) {
    if (active == _polling) {
      return;
    }
    _polling = active;
    if (active) {
      _pollTimer = Timer.periodic(_pollInterval, (_) => _poll());
    } else {
      _pollTimer?.cancel();
      _pollTimer = null;
    }
  }

  Future<void> _stage(List<String> paths) async {
    await stageWorktreeFiles(
      ref.read(rpcClientProvider),
      workspaceId: widget.workspaceId,
      spaceId: widget.spaceId,
      repoId: widget.repo.id,
      paths: paths,
    );
    _refresh();
  }

  Future<void> _unstage(List<String> paths) async {
    await unstageWorktreeFiles(
      ref.read(rpcClientProvider),
      workspaceId: widget.workspaceId,
      spaceId: widget.spaceId,
      repoId: widget.repo.id,
      paths: paths,
    );
    _refresh();
  }

  /// Runs the chosen commit [action] against the conversation's worktree.
  /// A non-empty index is committed as-is. An empty index with working-tree
  /// changes is staged first (`git add -A`) — VS Code's smart commit — and
  /// the push (when asked for) goes to the worktree's OWN branch. The server
  /// resolves that branch, which is what publishes a conversation branch
  /// GitHub has never seen.
  Future<void> _runCommit(
    ScmCommitAction action,
    RepoChangesArgs target,
    TextEditingController controller, {
    ScmCommitScope scope = ScmCommitScope.smart,
  }) async {
    final l10n = AppLocalizations.of(context);
    final originalText = controller.text;
    final message = originalText.trim();
    // Every action but an amend (which can rewrite just the message) needs one.
    if (message.isEmpty && action != ScmCommitAction.amend) {
      // The commit box disables its button; the repository menu says why.
      CcToastScope.maybeOf(
        context,
      )?.show(l10n.scmCommitMessageNeeded, variant: CcToastVariant.danger);
      return;
    }
    final push =
        action == ScmCommitAction.commitAndPush ||
        action == ScmCommitAction.commitAndSync;
    final branch = widget.branch;
    final rpc = ref.read(rpcClientProvider);
    final changes = ref.read(repoChangesGroupedProvider(target)).value;
    final me = ref.read(currentIdentityProvider).value?.user;
    var editedDuringCommit = false;
    void markEdited() => editedDuringCommit = true;
    controller.addListener(markEdited);
    setState(() => _busy = true);
    try {
      final ready = switch (scope) {
        ScmCommitScope.smart => await stageAllWhenIndexEmpty(
          rpc,
          workspaceId: target.workspaceId,
          spaceId: target.spaceId!,
          repoId: target.repoId,
          stagedCount: changes?.staged.length ?? 0,
          unstagedCount: changes?.unstaged.length ?? 0,
        ),
        // The index as it stands.
        ScmCommitScope.staged => true,
        // No paths: everything.
        ScmCommitScope.all => await stageWorktreeFiles(
          rpc,
          workspaceId: target.workspaceId,
          spaceId: target.spaceId!,
          repoId: target.repoId,
          paths: const [],
        ),
      };
      if (!ready) {
        if (mounted) {
          CcToastScope.maybeOf(
            context,
          )?.show(l10n.commitFailed, variant: CcToastVariant.danger);
        }
        return;
      }
      final res = await commitAndPushWorktree(
        rpc,
        workspaceId: target.workspaceId,
        spaceId: target.spaceId!,
        repoId: target.repoId,
        message: message,
        push: push,
        amend: action == ScmCommitAction.amend,
        sync: action == ScmCommitAction.commitAndSync,
        authorName: me?.gitAuthorName ?? me?.displayName,
        authorEmail: me?.gitAuthorEmail ?? me?.email,
      );
      if (res == null || !res.committed) {
        if (mounted) {
          CcToastScope.maybeOf(context)?.show(
            res?.error ?? l10n.commitFailed,
            variant: CcToastVariant.danger,
          );
        }
        return;
      }
      // The commit can land even when the requested push fails. In that case
      // leave the message available until the full requested action succeeds.
      if ((!push || res.pushed) && !editedDuringCommit) {
        controller.clear();
      }
      if (!mounted || _args != target) {
        return;
      }
      _refresh();
      final toast = CcToastScope.maybeOf(context);
      if (!push) {
        toast?.show(
          action == ScmCommitAction.amend ? l10n.commitAmended : l10n.committed,
          variant: CcToastVariant.success,
        );
      } else if (res.pushed) {
        // A published branch can now resolve the "create pull request" action.
        ref.invalidate(spaceBranchPullRequestsProvider(target.spaceId!));
        toast?.show(
          l10n.branchPublished(branch),
          variant: CcToastVariant.success,
        );
      } else {
        toast?.show(
          res.error ?? l10n.pushFailed,
          variant: CcToastVariant.danger,
        );
      }
    } on RemoteRpcException catch (e) {
      if (mounted) {
        CcToastScope.maybeOf(context)?.show(
          repoRefusalOf(l10n, e) ?? l10n.commitFailed,
          variant: CcToastVariant.danger,
        );
      }
    } finally {
      controller.removeListener(markEdited);
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  /// Ahead/behind for the repo header. Both numbers when the branch tracks a
  /// remote (`36↓ 0↑`); only the outgoing count when it has never been
  /// published.
  String? _syncLabel(RepoChanges changes) {
    if (changes.hasUpstream && (changes.ahead > 0 || changes.behind > 0)) {
      return '${changes.behind}↓ ${changes.ahead}↑';
    }
    if (!changes.hasUpstream && changes.ahead > 0) {
      return '${changes.ahead}↑';
    }
    return null;
  }

  /// Publish or sync, for whenever the branch is not in step with its
  /// remote: the counts chip on the repository row, and the button that
  /// replaces Commit on a clean tree. A detached HEAD has nothing to push.
  ScmIdleAction? _syncAction(AppLocalizations l10n, RepoChanges changes) {
    if (!widget.repo.hasForgeRemote || widget.branch.isEmpty) {
      return null;
    }
    if (!changes.hasUpstream) {
      return ScmIdleAction(
        label: l10n.scmPublishBranch,
        icon: AppIcons.upload,
        onPressed: runSync,
      );
    }
    if (changes.ahead == 0 && changes.behind == 0) {
      return null;
    }
    final counts = scmSyncCounts(ahead: changes.ahead, behind: changes.behind);
    return ScmIdleAction(
      label: counts.isEmpty
          ? l10n.scmSyncChanges
          : '${l10n.scmSyncChanges} $counts',
      icon: AppIcons.repeat,
      onPressed: runSync,
    );
  }

  Future<void> _refreshStack() async {
    ref.invalidate(spaceStackProvider(widget.spaceId));
    ref.invalidate(
      spaceWorktreesProvider((
        workspaceId: widget.workspaceId,
        spaceId: widget.spaceId,
      )),
    );
  }

  Future<void> _startNextPart(String name) async {
    setState(() => _busy = true);
    final l10n = AppLocalizations.of(context);
    final result = await cutStackLayer(
      ref.read(rpcClientProvider),
      workspaceId: widget.workspaceId,
      spaceId: widget.spaceId,
      repoId: widget.repo.id,
      name: name,
    );
    await _refreshStack();
    if (!mounted) {
      return;
    }
    setState(() => _busy = false);
    if (result.ok) {
      _refresh();
      return;
    }
    CcToastScope.maybeOf(context)?.show(
      result.dirty
          ? l10n.stackSwitchDirty
          : (repoRefusalOf(l10n, result.failure) ??
                result.error ??
                l10n.stackCutFailed),
      variant: CcToastVariant.danger,
    );
  }

  Future<void> _checkoutLayer(SpaceStackLayer layer) async {
    if (layer.current) {
      return;
    }
    setState(() => _busy = true);
    final l10n = AppLocalizations.of(context);
    final result = await checkoutStackLayer(
      ref.read(rpcClientProvider),
      workspaceId: widget.workspaceId,
      spaceId: widget.spaceId,
      repoId: widget.repo.id,
      branch: layer.branch,
    );
    await _refreshStack();
    if (!mounted) {
      return;
    }
    setState(() => _busy = false);
    if (result.ok) {
      _refresh();
      return;
    }
    CcToastScope.maybeOf(context)?.show(
      result.dirty
          ? l10n.stackSwitchDirty
          : repoRefusalOf(l10n, result.failure) ?? l10n.stackCutFailed,
      variant: CcToastVariant.danger,
    );
  }

  Future<void> _checkout(WorktreeCheckoutRequest request) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    final WorktreeCheckoutResult? res;
    try {
      res = await checkoutWorktreeBranch(
        ref.read(rpcClientProvider),
        workspaceId: widget.workspaceId,
        spaceId: widget.spaceId,
        repoId: widget.repo.id,
        request: request,
      );
    } on RemoteRpcException catch (e) {
      refused(e, l10n.scmCheckoutFailed);
      return;
    }
    if (!mounted) {
      return;
    }
    setState(() => _busy = false);
    final toast = CcToastScope.maybeOf(context);
    if (res == null || !res.ok) {
      toast?.show(
        res?.dirty == true
            ? l10n.scmCheckoutDirty
            : (res?.error?.isNotEmpty ?? false)
            ? res!.error!
            : l10n.scmCheckoutFailed,
        variant: CcToastVariant.danger,
      );
      return;
    }
    invalidateTree();
    if (res.detached) {
      final at = request.startPoint?.trim();
      toast?.show(
        l10n.scmDetachedAt(at == null || at.isEmpty ? 'HEAD' : at),
        variant: CcToastVariant.success,
      );
      return;
    }
    if (res.branch == widget.branch && !request.create) {
      return;
    }
    toast?.show(
      l10n.scmSwitchedToBranch(res.branch),
      variant: CcToastVariant.success,
    );
  }

  /// Confirmation dialog for discarding [paths] (restoring them to HEAD).
  Future<void> _confirmDiscard(List<String> paths) async {
    if (paths.isEmpty) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    final confirmed = await showCcDialog<bool>(
      context: context,
      builder: (context) {
        final t = context.designSystem ?? DesignSystemTokens.light();
        return CcDialog(
          title: l10n.discardChangesTitle,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.discardChangesMessage(paths.length),
                style: TextStyle(fontSize: 13, color: t.textPrimary),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CcButton(
                    variant: CcButtonVariant.line,
                    size: CcButtonSize.sm,
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(l10n.cancel),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  CcButton(
                    variant: CcButtonVariant.destructive,
                    size: CcButtonSize.sm,
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(l10n.discard),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
    if (confirmed == true) {
      // The layout owns the revert (and its toasts); it invalidates both the
      // flat and the grouped changes providers when it lands.
      widget.onRevertFiles((repoId: widget.repo.id, paths: paths));
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();

    final target = _args;
    final messageController = ref.watch(
      textDraftControllerProvider((
        workspaceId: target.workspaceId,
        surface: 'scm.commit',
        destination: (spaceId: target.spaceId!, repoId: target.repoId),
      )),
    );
    final async = ref.watch(repoChangesGroupedProvider(_args));
    ref.listen(repoChangesGroupedProvider(_args), _followIntoReview);
    final changes = async.value ?? kEmptyRepoChanges;
    final staged = changes.staged;
    final unstaged = changes.unstaged;
    final loading = async.isLoading && async.value == null;
    final stackLayers = [
      for (final layer
          in ref.watch(spaceStackProvider(widget.spaceId)).value ??
              const <SpaceStackLayer>[])
        if (layer.repoId == widget.repo.id) layer,
    ];
    _syncPolling(active: !_collapsed && TickerMode.valuesOf(context).enabled);

    // Untracked files have no HEAD version to restore, so they are not part of
    // a "discard all" — with nothing else dirty the action has no work to do.
    final revertible = [
      for (final f in unstaged)
        if (f.status != PrFileStatus.added) f.filename,
    ];

    final sync = _syncAction(l10n, changes);
    final syncLabel = _syncLabel(changes);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ScmGroup(
          title: widget.repo.fullName,
          headerTrailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: ScmBranchMenu(
                  branch: widget.branch,
                  enabled: !_busy,
                  layers: stackLayers,
                  load: () => listWorktreeBranches(
                    ref.read(rpcClientProvider),
                    workspaceId: widget.workspaceId,
                    spaceId: widget.spaceId,
                    repoId: widget.repo.id,
                  ),
                  onCheckout: _checkout,
                  onStartNextPart: _startNextPart,
                  onCheckoutLayer: _checkoutLayer,
                ),
              ),
              if (syncLabel != null) ...[
                const SizedBox(width: 4),
                ScmHeaderChip(
                  semanticLabel: sync?.label ?? l10n.scmSyncChanges,
                  enabled: !_busy && sync != null,
                  onPressed: sync?.onPressed,
                  child: Text(
                    syncLabel,
                    // RTL carve-out: ahead/behind counts are a git status glyph.
                    textDirection: TextDirection.ltr,
                  ),
                ),
              ],
              ScmRepoMenu(
                onRefresh: loading || _refreshing ? null : _refreshFromHeader,
                workspaceId: widget.workspaceId,
                spaceId: widget.spaceId,
                repoId: widget.repo.id,
                state: (
                  branch: widget.branch,
                  hasRemote: widget.repo.hasForgeRemote,
                  enabled: !_busy && !loading,
                  staged: staged.length,
                  unstaged: unstaged.length,
                  revertible: revertible.length,
                ),
                run: runMenuAction,
                onCommit: (action, scope) => unawaited(
                  _runCommit(action, target, messageController, scope: scope),
                ),
                onStageAll: () =>
                    unawaited(_stage([for (final f in unstaged) f.filename])),
                onUnstageAll: () =>
                    unawaited(_unstage([for (final f in staged) f.filename])),
                onDiscardAll: () => unawaited(_confirmDiscard(revertible)),
                onSync: () => unawaited(runSync()),
                onPull: ({required rebase}) =>
                    unawaited(runPull(rebase: rebase)),
                onPush: () => unawaited(runPush()),
                onCheckout: _checkout,
                onCommitUndone: (message) {
                  if (messageController.text.trim().isEmpty) {
                    messageController.text = message;
                  }
                },
              ),
            ],
          ),
          sectionTitle: false,
          indentGuide: true,
          collapsed: _collapsed,
          onToggleCollapse: () {
            setState(() => _collapsed = !_collapsed);
            // Expanding is a "show me what's there" gesture, and the poll is
            // off while collapsed — what's cached can be minutes old.
            if (!_collapsed) {
              _refresh();
            }
          },
          children: [
            if (loading)
              const Padding(
                padding: EdgeInsets.all(AppSpacing.md),
                child: Center(child: CcSpinner(size: 14)),
              )
            else ...[
              // The field and button sit under the repository name, inside the
              // chevron's column. A clean tree keeps the field and swaps Commit
              // for Publish or Sync; it gets no "No changes" line.
              ScmCommitBox(
                controller: messageController,
                busy: _busy,
                dense: true,
                branch: widget.branch,
                stagedCount: staged.length,
                unstagedCount: unstaged.length,
                canPush: widget.repo.hasForgeRemote && widget.branch.isNotEmpty,
                idleAction: sync,
                padding: const EdgeInsetsDirectional.fromSTEB(
                  _kRepoBodyIndent,
                  AppSpacing.xxs,
                  AppSpacing.sm,
                  AppSpacing.sm,
                ),
                onAction: (action) =>
                    _runCommit(action, target, messageController),
              ),
              if (staged.isNotEmpty || unstaged.isNotEmpty) ...[
                if (staged.isNotEmpty)
                  ScmGroup(
                    title: l10n.stagedChanges,
                    indent: _kRepoGroupIndent,
                    count: staged.length,
                    collapsed: _stagedCollapsed,
                    onToggleCollapse: () =>
                        setState(() => _stagedCollapsed = !_stagedCollapsed),
                    actions: [
                      (
                        icon: AppIcons.minus,
                        tooltip: l10n.unstageAll,
                        onPressed: () =>
                            _unstage([for (final f in staged) f.filename]),
                      ),
                    ],
                    children: [
                      for (final file in staged)
                        _fileRow(l10n, file, staged: true),
                    ],
                  ),
                if (unstaged.isNotEmpty)
                  ScmGroup(
                    title: l10n.changes,
                    indent: _kRepoGroupIndent,
                    count: unstaged.length,
                    collapsed: _changesCollapsed,
                    onToggleCollapse: () =>
                        setState(() => _changesCollapsed = !_changesCollapsed),
                    actions: [
                      (
                        icon: AppIcons.rotateCcw,
                        tooltip: l10n.discardAll,
                        onPressed: revertible.isEmpty
                            ? null
                            : () => _confirmDiscard(revertible),
                      ),
                      (
                        icon: AppIcons.plus,
                        tooltip: l10n.stageAll,
                        onPressed: () =>
                            _stage([for (final f in unstaged) f.filename]),
                      ),
                    ],
                    children: [
                      for (final file in unstaged)
                        _fileRow(l10n, file, staged: false),
                    ],
                  ),
              ],
            ],
          ],
        ),
        // Outside the group so a collapsed repo keeps its separator.
        Container(height: 1, color: t.borderSecondary),
      ],
    );
  }

  /// One changed-file row. Staged rows offer "unstage"; unstaged rows offer
  /// "discard" (never for an untracked file — there is no HEAD version to
  /// restore) and "stage".
  Widget _fileRow(AppLocalizations l10n, PrFile file, {required bool staged}) {
    return ScmFileRow(
      file: file,
      indent: _kRepoGroupIndent,
      selected: _focused == file.filename,
      onTap: () {
        setState(() => _focused = file.filename);
        widget.onOpenReview((
          repoId: widget.repo.id,
          repoFullName: widget.repo.fullName,
          file: file,
        ));
      },
      actions: [
        (
          icon: AppIcons.fileCode,
          tooltip: l10n.openInEditor,
          onPressed: () => widget.onViewSource((
            repoId: widget.repo.id,
            path: file.filename,
          )),
        ),
        if (staged)
          (
            icon: AppIcons.minus,
            tooltip: l10n.unstageFile,
            onPressed: () => _unstage([file.filename]),
          )
        else ...[
          (
            icon: AppIcons.rotateCcw,
            tooltip: file.status == PrFileStatus.added
                ? l10n.ideRevertUntracked
                : l10n.discard,
            onPressed: file.status == PrFileStatus.added
                ? null
                : () => _confirmDiscard([file.filename]),
          ),
          (
            icon: AppIcons.plus,
            tooltip: l10n.stageFile,
            onPressed: () => _stage([file.filename]),
          ),
        ],
      ],
    );
  }
}
