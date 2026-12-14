import 'dart:async';

import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_edit_notifier.dart';
import 'package:control_center/features/pr_review/presentation/widgets/merge_flyout_button.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_draft_actions.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_copy_payloads.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_edit_panels.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_items.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_model.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_reviewers_panel.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_open_in_editor.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_quick_approve_action.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_remind_panel.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_merge_readiness.dart';
import 'package:control_center/features/pr_review/providers/ide_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_reminder_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_run_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/open_url.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The pull request's menu, right after its breadcrumb in the title bar: open
/// it elsewhere, remind me, copy, people and labels, review, draft and merge
/// state, close. Every row is the action an existing surface already offers,
/// behind that surface's own gate; Merge opens the same merge flow as the
/// rail, hung under this button.
class PrTitleBarMenu extends ConsumerStatefulWidget {
  /// Creates a [PrTitleBarMenu].
  const PrTitleBarMenu({super.key, required this.prRef, required this.onAskAi});

  /// The pull request.
  final PrRef prRef;

  /// Shows the review the menu's Ask AI starts (the review artifact tab).
  final VoidCallback onAskAi;

  @override
  ConsumerState<PrTitleBarMenu> createState() => _PrTitleBarMenuState();
}

class _PrTitleBarMenuState extends ConsumerState<PrTitleBarMenu> {
  final CcOverlayController _menu = CcOverlayController();
  final MergeFlyoutController _merge = MergeFlyoutController();
  bool _aiLoading = false;

  PrRef get _ref => widget.prRef;

  @override
  void initState() {
    super.initState();
    // The rows read some providers only while open; rebuild as it opens.
    _menu.addListener(_onMenu);
  }

  void _onMenu() => setState(() {});

  @override
  void dispose() {
    _menu
      ..removeListener(_onMenu)
      ..dispose();
    super.dispose();
  }

  void _copy(String text) {
    unawaited(Clipboard.setData(ClipboardData(text: text)));
    CcToastScope.maybeOf(context)?.show(
      AppLocalizations.of(context).copied,
      variant: CcToastVariant.success,
    );
  }

  Future<void> _askAi(PullRequest pr, ReviewLevel level) async {
    if (_aiLoading) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    final toaster = CcToastScope.maybeOf(context);
    if (ref.read(activeWorkspaceProvider) == null ||
        ref.read(prRepoRowProvider(_ref)) == null) {
      toaster?.show(l10n.noActiveWorkspace, variant: CcToastVariant.danger);
      return;
    }
    // Show the review tab now: starting can wait on the worktree for a minute,
    // and the tab renders that wait (see `prReviewStarterProvider`).
    widget.onAskAi();
    setState(() => _aiLoading = true);
    try {
      final result = await ref
          .read(prReviewStarterProvider.notifier)
          .start(pr: pr, level: level);
      if (result['status'] == 'already_running') {
        toaster?.show(
          l10n.reviewHubAlreadyRunning,
          variant: CcToastVariant.warning,
        );
      }
    } on Exception catch (e) {
      toaster?.show(
        l10n.failedToStartAiReview('$e'),
        variant: CcToastVariant.danger,
      );
    } finally {
      if (mounted) {
        setState(() => _aiLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final pr = ref.watch(prDetailProvider(_ref)).value;
    if (pr == null) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final repo = ref.watch(prRepoRowProvider(_ref));
    final forge = _ref.forge ?? repo?.forge ?? ForgeHost.github;
    final canEdit = ref.watch(prCanEditProvider(_ref));
    if (canEdit) {
      // The checklists save through it after they close; keep it alive.
      ref.watch(prEditProvider(_ref).select((_) => 0));
    }
    final permission = repo == null
        ? null
        : ref.watch(
            repoPermissionProvider((
              owner: repo.remoteOwner,
              repo: repo.remoteName,
            )),
          );
    // The rail's own gate for its Merge button.
    final canMerge = (permission?.value?.canWrite ?? false) && pr.canMerge;
    final checks = canMerge
        ? ref.watch(prCheckRunsProvider(_ref)).value ?? const <CheckRun>[]
        : const <CheckRun>[];
    final reviews = canMerge
        ? ref.watch(prReviewsProvider(_ref)).value ??
              const <PrReviewSubmission>[]
        : const <PrReviewSubmission>[];

    final trigger = CcIconButton(
      onPressed: _menu.toggle,
      icon: AppIcons.moreHorizontal,
      tooltip: l10n.prMoreActions,
    );
    final menu = CcMenu(
      controller: _menu,
      toggleOnTargetTap: false,
      followerAnchor: AlignmentDirectional.topStart,
      targetAnchor: AlignmentDirectional.bottomStart,
      items: _menu.isOpen
          ? _items(l10n, pr, forge, repo, canEdit, canMerge, checks, reviews)
          : const [],
      target: trigger,
    );
    // Merge opens the rail's own merge flow, hung under this button.
    return MergeFlyoutButton(
      pr: pr,
      prRef: _ref,
      owner: repo?.remoteOwner ?? '',
      repo: repo?.remoteName ?? '',
      checks: checks,
      reviews: reviews,
      controller: _merge,
      trigger: menu,
    );
  }

  List<CcMenuItem> _items(
    AppLocalizations l10n,
    PullRequest pr,
    ForgeHost forge,
    Repo? repo,
    bool canEdit,
    bool canMerge,
    List<CheckRun> checks,
    List<PrReviewSubmission> reviews,
  ) {
    // The editor opens the pull request's worktree, cut from the repository's
    // checkout on the host: no checkout, nothing to open.
    final canOpenInEditor = repo != null && repo.path.trim().isNotEmpty;
    final editors = canOpenInEditor
        ? orderedInstalledEditors(
            ref.watch(installedEditorsProvider).value ?? const <IdeEditor>[],
            ref.watch(selectedIdeProvider),
          )
        : const <IdeEditor>[];
    final logos = editors.isEmpty
        ? const <String>{}
        : ref.watch(ideLogoAssetsProvider).value ?? const <String>{};
    final canRemind = !ref.watch(isDemoServerProvider);
    final reminder = canRemind
        ? ref.watch(prReminderProvider(_ref)).value
        : null;
    final conflicts = pr.mergeableState == PrMergeableState.dirty;
    final reviewers = ref.watch(prReviewersProvider(_ref)).value;
    final toaster = CcToastScope.maybeOf(context);
    final gates = PrMenuGates(
      pr: pr,
      forge: forge,
      editors: editors,
      canRemind: canRemind,
      reminderLabel: reminder == null
          ? null
          : reminderTimeLabel(context, reminder.remindAt),
      canEdit: canEdit,
      canEditLabels:
          canEdit && ref.watch(capabilitiesForProvider(forge)).labels,
      canEditReviewers: canEdit && reviewers != null,
      canQuickApprove: viewerCanQuickApprove(ref, pr, _ref),
      canToggleDraft: canToggleDraft(ref, pr, _ref),
      mergeLabel: canMerge
          ? prMergeActionLabel(
              l10n,
              conflicts: conflicts,
              canFixConflicts: ref.watch(
                prSupportsProvider((
                  _ref,
                  ForgeCapability.mergeConflictResolution,
                )),
              ),
              readiness: prMergeReadiness(
                pr: pr,
                checks: checks,
                reviews: reviews,
              ),
            )
          : null,
      canClose: canClosePullRequest(ref, pr, _ref),
      aiLoading: _aiLoading,
      reviewLevel: ref.watch(workspaceReviewLevelProvider),
      checkoutCommand: prCheckoutCommand(pr, forge),
    );
    final actions = PrMenuActions(
      openOnForge: () => openExternalUrl(pr.htmlUrl),
      openInEditor: (editor) => unawaited(
        openPullRequestInEditor(
          ref: ref,
          toaster: toaster,
          l10n: l10n,
          pr: pr,
          repo: repo!,
          editor: editor,
        ),
      ),
      copy: _copy,
      appLink: pullRequestDetailRoute(
        _ref.workspaceId,
        pr.repoFullName,
        pr.number,
        forge: forge,
      ),
      reviewPrompt: prReviewPrompt(pr),
      titleLink: prTitleMarkdownLink(pr),
      remindPanel: (context, close) =>
          PrRemindPanel(prRef: _ref, prTitle: pr.title, close: close),
      assigneesPanel: (context, close) =>
          PrMenuAssigneesPanel(prRef: _ref, current: pr.assignees),
      labelsPanel: (context, close) =>
          PrMenuLabelsPanel(prRef: _ref, current: pr.labels),
      reviewersPanel: (context, close) => PrMenuReviewersPanel(
        prRef: _ref,
        // Requested reviewers only: a code owner the draft has yet to
        // request has no request to untick.
        current: [
          for (final r in reviewers ?? const <PrReviewer>[])
            if (!r.awaitsReady) r,
        ],
      ),
      editorLogo: (editor, color) =>
          IdeLogo(editorId: editor.id, color: color, bundled: logos),
      quickApprove: () =>
          unawaited(quickApprovePullRequest(ref, context, _ref)),
      askAi: (level) => unawaited(_askAi(pr, level)),
      toggleDraft: () => unawaited(
        pr.isDraft
            ? confirmAndMarkReadyForReview(context, ref, _ref)
            : confirmAndConvertToDraft(context, ref, pr, _ref),
      ),
      merge: _merge.open,
      close: () => unawaited(confirmAndClosePullRequest(context, ref, pr)),
    );
    return buildPrMenuItems(l10n, gates, actions);
  }
}
