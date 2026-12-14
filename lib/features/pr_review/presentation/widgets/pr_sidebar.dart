import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/environments/presentation/widgets/pr_environment_section.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_checks_ui_notifier.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_edit_notifier.dart';
import 'package:control_center/features/pr_review/presentation/utils/diff_file_tree.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_status_palette.dart';
import 'package:control_center/features/pr_review/presentation/widgets/assignee_picker_flyout.dart';
import 'package:control_center/features/pr_review/presentation/widgets/hover_focus_reveal.dart';
import 'package:control_center/features/pr_review/presentation/widgets/label_picker_flyout.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_complexity_badge.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_detail_skeleton.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_label_wrap.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_rail_tree.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewers_section.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sidebar_checks_row.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_status_menu.dart';
import 'package:control_center/features/pr_review/presentation/widgets/ship_show_ask_badge.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/ship_show_ask_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/collapsible_sidebar_section.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:control_center/shared/widgets/github_user_hover_target.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'package:control_center/features/pr_review/presentation/widgets/workflow_status_icon.dart';

/// Tab index of the Actions tab inside the PR detail body. Kept here so the
/// sidebar can request a switch via the [prChecksUiProvider] without taking
/// a direct dependency on the tab strip.
const int kPrActionsTabIndex = 2;

/// Pr sidebar.
class PrSidebar extends ConsumerWidget {
  /// Creates a [PrSidebar].
  const PrSidebar({
    super.key,
    required this.pr,
    required this.prRef,
    this.checks = const [],
    this.checksPending = false,
    this.detailPending = false,
    this.canEdit = false,
    this.optimisticMyState,
    this.onOpenFileInDiff,
    this.onOpenEnvironment,
    this.actions,
  });

  /// The review and merge block (`PrSidebarActions`) above Status. The
  /// Overview passes it only while the rail sits beside the conversation; when
  /// the rail stacks below, the block goes under the title instead.
  final Widget? actions;

  /// The pull request displayed in this sidebar.
  final PullRequest pr;

  /// The PR's identity key (repo coords + number) for PR-keyed providers.
  final PrRef prRef;

  /// Checks associated with this PR.
  final List<CheckRun> checks;

  /// Whether the current user may edit reviewers, assignees and labels (shows
  /// the `+` affordances and inline remove buttons). Labels additionally
  /// require the forge's `labels` capability.
  final bool canEdit;

  /// Optimistic review state for the current user, if a review was just submitted.
  final PrReviewSubmissionState? optimisticMyState;

  /// Called when a changed-file row is tapped, with its index into the
  /// tree-sorted file list — the Overview tab uses it to switch to the Diff tab
  /// and jump to that file. Null disables the file-tap affordance.
  final ValueChanged<int>? onOpenFileInDiff;

  /// Opens the PR's Environment tab. Null hides the action.
  final VoidCallback? onOpenEnvironment;

  /// Whether the checks stream has produced an answer yet. Passed in because
  /// the Overview tab already watches it for the rest of the page.
  final bool checksPending;

  /// Whether the page is rendering the list-row SEED rather than a fetched PR.
  ///
  /// Assignees are the one rail read straight off the entity instead of a
  /// stream, and the list query does not fetch them — so on a seeded page an
  /// assigned PR would confidently report "No assignees" and then fill in.
  final bool detailPending;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    // Each rail tracks whether its stream has ANSWERED, separately from what
    // the answer was: while a request is still in flight the honest rendering
    // is a skeleton, not the confident opposite of what usually arrives a
    // moment later.

    // Pending optimistic sets (only watched when editable).
    final editState = canEdit ? ref.watch(prEditProvider(prRef)) : null;

    final filesAsync = ref.watch(prFileIndexProvider(prRef));
    final filesPending = !filesAsync.hasValue && !filesAsync.hasError;
    final files = filesAsync.hasError
        ? const <PrFile>[]
        : (filesAsync.value ?? const <PrFile>[]);
    final sortedFiles = sortFilesByTreeOrder(files);
    final hasComplexity = files.isNotEmpty;
    final hasShipShowAsk = ref.watch(shipShowAskProvider(prRef)).value != null;
    final canEditLabels = canEdit && _labelsSupported(ref);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ?actions,
        CollapsibleSidebarSection(
          icon: AppIcons.gitPullRequest,
          label: l10n.status,
          child: _sectionBody(
            // One tag per fact, in a single row that wraps only when the
            // sidebar is too narrow to hold them.
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                PrStatusMenu(pr: pr, prRef: prRef),
                if (hasShipShowAsk) ShipShowAskBadge(prRef: prRef),
                if (hasComplexity) PrComplexityBadge.fromFiles(files),
              ],
            ),
          ),
        ),
        PrEnvironmentSection(
          workspaceId: prRef.workspaceId,
          pr: pr,
          onOpenPanel: onOpenEnvironment,
        ),
        PrSidebarChecksRow(
          pr: pr,
          prRef: prRef,
          checks: checks,
          pending: checksPending,
          onOpenActions: () => ref
              .read(prChecksUiProvider.notifier)
              .requestTab(kPrActionsTabIndex),
          onOpenWorkflow: (key) => ref
              .read(prChecksUiProvider.notifier)
              .openWorkflow(key, actionsTabIndex: kPrActionsTabIndex),
        ),
        PrReviewersSection(
          pr: pr,
          prRef: prRef,
          canEdit: canEdit,
          optimisticMyState: optimisticMyState,
        ),
        CollapsibleSidebarSection(
          icon: AppIcons.userCheck,
          label: l10n.assignees,
          count: pr.assignees.isEmpty ? null : '${pr.assignees.length}',
          trailing: AssigneePickerHeader(
            prRef: prRef,
            current: pr.assignees,
            enabled: canEdit,
            compact: true,
          ),
          child: _sectionBody(
            child: pr.assignees.isEmpty
                ? (detailPending
                      ? const PrSidebarSectionSkeleton(rows: 1)
                      : _SidebarEmpty(label: l10n.noAssignees))
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.sm,
                    children: [
                      for (final u in pr.assignees)
                        _AssigneeRow(
                          user: u,
                          pending:
                              editState?.pendingAssignees.contains(
                                u.login.toLowerCase(),
                              ) ??
                              false,
                          onRemove: canEdit
                              ? () => ref
                                    .read(prEditProvider(prRef).notifier)
                                    .removeAssignee(u.login)
                              : null,
                        ),
                    ],
                  ),
          ),
        ),
        CollapsibleSidebarSection(
          icon: AppIcons.tag,
          label: l10n.labels,
          count: pr.labels.isEmpty ? null : '${pr.labels.length}',
          trailing: LabelPickerHeader(
            prRef: prRef,
            current: pr.labels,
            enabled: canEditLabels,
            compact: true,
          ),
          child: _sectionBody(
            child: pr.labels.isEmpty
                ? _SidebarEmpty(label: l10n.noLabelsYet)
                : PrLabelWrap(
                    labels: pr.labels,
                    pendingNames: editState?.pendingLabels ?? const {},
                    onRemove: canEditLabels
                        ? (name) => _removeLabel(ref, context, name)
                        : null,
                  ),
          ),
        ),
        CollapsibleSidebarSection(
          icon: AppIcons.fileText,
          label: l10n.filesChanged,
          count: sortedFiles.isEmpty ? null : '${sortedFiles.length}',
          child: _sectionBody(
            child: sortedFiles.isEmpty
                ? (filesPending
                      ? const PrSidebarSectionSkeleton(rows: 3, people: false)
                      : _SidebarEmpty(label: l10n.noFilesChanged))
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < sortedFiles.length; i++)
                        _FileSummaryRow(
                          file: sortedFiles[i],
                          onTap: onOpenFileInDiff == null
                              ? null
                              : () => onOpenFileInDiff!(i),
                        ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  /// Consistent inset for a section's body so rows align under the eyebrow.
  Widget _sectionBody({required Widget child}) => Padding(
    padding: const EdgeInsets.fromLTRB(12, 4, 12, PrRailTree.sectionGap),
    child: child,
  );

  /// Labels are a forge capability. A missing repo row hides the controls
  /// rather than offering a write the server will refuse.
  bool _labelsSupported(WidgetRef ref) {
    if (!canEdit) {
      return false;
    }
    final repo = ref.watch(prRepoRowProvider(prRef));
    if (repo == null) {
      return false;
    }
    return ref.watch(capabilitiesForProvider(repo.forge)).labels;
  }

  Future<void> _removeLabel(
    WidgetRef ref,
    BuildContext context,
    String name,
  ) async {
    final error = await ref
        .read(prEditProvider(prRef).notifier)
        .removeLabel(name);
    if (error != null && context.mounted) {
      CcToastScope.of(context).show(
        AppLocalizations.of(context).failedToUpdateLabels(error),
        variant: CcToastVariant.danger,
      );
    }
  }
}

/// A muted one-line placeholder for an empty sidebar section.
class _SidebarEmpty extends StatelessWidget {
  const _SidebarEmpty({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Text(
      label,
      style: CcTypography.caption.copyWith(color: tokens.textTertiary),
    );
  }
}

/// A compact changed-file row for the Overview sidebar: the file's basename
/// over its (muted) directory, with per-file `+`/`−` counts. Tapping it hands
/// the file's index back so the Overview tab can open it in the Diff tab.
class _FileSummaryRow extends StatelessWidget {
  const _FileSummaryRow({required this.file, this.onTap});

  final PrFile file;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final slash = file.filename.lastIndexOf('/');
    final name = slash < 0 ? file.filename : file.filename.substring(slash + 1);
    final dir = slash < 0 ? '' : file.filename.substring(0, slash);

    final l10n = AppLocalizations.of(context);
    // The colored +/− counts read as "plus 12, minus 3" fragments otherwise;
    // name them, after the file.
    final semanticLabel = [
      name,
      if (dir.isNotEmpty) dir,
      l10n.prLineChangesSemantics(file.additions, file.deletions),
    ].join(', ');

    return CcTappable(
      onPressed: onTap,
      borderRadius: AppRadii.brSm,
      semanticLabel: semanticLabel,
      builder: (context, states) {
        final hovered = states.contains(WidgetState.hovered);
        return ExcludeSemantics(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
            decoration: BoxDecoration(
              color: hovered ? t.hover : t.hover.withValues(alpha: 0),
              borderRadius: AppRadii.brSm,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CcTypography.caption.copyWith(
                          color: t.textPrimary,
                        ),
                      ),
                      if (dir.isNotEmpty)
                        Text(
                          dir,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: CcTypography.caption.copyWith(
                            color: t.textTertiary,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                if (file.additions > 0)
                  Text(
                    '+${file.additions}',
                    style: CcTypography.caption.copyWith(
                      color: ReviewStatusColors.success,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                if (file.additions > 0 && file.deletions > 0)
                  const SizedBox(width: 4),
                if (file.deletions > 0)
                  Text(
                    '−${file.deletions}',
                    style: CcTypography.caption.copyWith(
                      color: ReviewStatusColors.failure,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// The trailing slot of an assignee row: empty at rest, swapped for a remove
/// button on hover or keyboard focus. The button stays mounted — transparent
/// at rest — so it is reachable with Tab and by screen readers rather than only
/// under the mouse.
class _RevealedRemoveSlot extends StatelessWidget {
  const _RevealedRemoveSlot({
    required this.revealed,
    required this.label,
    required this.onRemove,
  });

  final bool revealed;
  final String label;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final remove = onRemove;
    if (remove == null) {
      return const SizedBox.shrink();
    }
    return HoverFocusReveal.fade(
      revealed: revealed,
      child: CcTappable(
        onPressed: remove,
        semanticLabel: label,
        borderRadius: AppRadii.brSm,
        builder: (context, states) =>
            Icon(AppIcons.x, size: 14, color: t.fgQuaternary),
      ),
    );
  }
}

/// An assignee rail row: avatar + login, with a hover-revealed remove when
/// editable. Assignees are never code-owners and are always freely removable.
class _AssigneeRow extends StatelessWidget {
  const _AssigneeRow({
    required this.user,
    required this.pending,
    this.onRemove,
  });

  final PrUser user;
  final bool pending;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return GitHubUserHoverTarget(
      login: user.login,
      avatarUrl: user.avatarUrl,
      child: HoverFocusReveal(
        builder: (context, revealed) => Opacity(
          opacity: pending ? 0.5 : 1,
          child: Row(
            children: [
              // The login once, not the avatar's initial and then the login.
              Expanded(
                child: Semantics(
                  container: true,
                  label: user.login,
                  child: ExcludeSemantics(
                    child: Row(
                      children: [
                        GitHubUserAvatar(
                          login: user.login,
                          avatarUrl: user.avatarUrl,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            user.login,
                            style: CcTypography.caption.copyWith(
                              color: t.textPrimary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (pending)
                const CcSpinner(size: 14)
              else
                _RevealedRemoveSlot(
                  revealed: revealed,
                  label: l10n.removeLabel(user.login),
                  onRemove: onRemove,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
