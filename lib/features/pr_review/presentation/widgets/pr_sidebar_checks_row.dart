import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/auth/presentation/widgets/sign_in_prompts.dart';
import 'package:control_center/features/auth/providers/oauth_providers.dart'
    show SignInNeed;
import 'package:control_center/features/pr_review/presentation/notifiers/pr_checks_ui_notifier.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_checks_fix_with_agent.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_checks_rail_parts.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_detail_skeleton.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_failed_check_row.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_rail_tree.dart';
import 'package:control_center/features/pr_review/providers/pr_check_rerun_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/collapsible_sidebar_section.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The checks group in the PR Overview rail.
///
/// One group row rolls every check up into a status badge and a proportion
/// bar; each failed job hangs under it, so the failures are named where the
/// verdict is, with a re-run beside each. The Actions tab stays the detail
/// surface: the header's "Open all checks" button opens it, a failed row opens
/// it at its workflow. The header itself only folds the section.
///
/// "Fix failing checks with agent" only writes a prompt into the pull
/// request chat's composer; the person sends it.
class PrSidebarChecksRow extends ConsumerStatefulWidget {
  /// Creates a [PrSidebarChecksRow].
  const PrSidebarChecksRow({
    super.key,
    required this.pr,
    required this.prRef,
    required this.checks,
    this.pending = false,
    this.onOpenActions,
    this.onOpenWorkflow,
  });

  /// The pull request the checks ran on.
  final PullRequest pr;

  /// The PR's identity key for PR-keyed providers.
  final PrRef prRef;

  /// The pull request's checks.
  final List<CheckRun> checks;

  /// True while the check-runs stream has not answered. "No checks have run
  /// yet" is a verdict on the PR; unknown is not the same as none.
  final bool pending;

  /// Opens the Actions tab.
  final VoidCallback? onOpenActions;

  /// Opens the Actions tab at the workflow group with this key.
  final ValueChanged<String>? onOpenWorkflow;

  /// Failed checks listed under the group before the rest fold into one
  /// "N more" row: past a handful the rail stops being a summary.
  static const int maxFailedRows = 5;

  @override
  ConsumerState<PrSidebarChecksRow> createState() => _PrSidebarChecksRowState();
}

/// A failed job and the key of the workflow group it belongs to.
typedef _Failed = ({CheckRun check, String workflowKey});

class _PrSidebarChecksRowState extends ConsumerState<PrSidebarChecksRow> {
  bool _drafting = false;

  /// Identity of a check row. Not the [CheckRun] itself: its equality is the
  /// name alone, and two workflows can each have a `build` job.
  static String _keyOf(_Failed f) =>
      f.check.jobId?.toString() ?? '${f.workflowKey}/${f.check.name}';

  List<_Failed> _failedJobs() => [
    for (final w in groupChecksByWorkflow(widget.checks))
      for (final j in w.jobs)
        if (j.isComplete && j.isFailing) (check: j, workflowKey: w.key),
  ];

  Future<void> _fixWithAgent(List<_Failed> failed) async {
    final toast = CcToastScope.maybeOf(context);
    final l10n = AppLocalizations.of(context);
    setState(() => _drafting = true);
    try {
      await draftFailingChecksFix(
        ref,
        pr: widget.pr,
        prRef: widget.prRef,
        failing: [for (final f in failed) f.check],
      );
    } catch (e) {
      toast?.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
    } finally {
      if (mounted) {
        setState(() => _drafting = false);
      }
    }
  }

  /// Re-runs [check]. A refusal for want of the person's own GitHub sign-in
  /// offers that sign-in; any other is worded by its kind, as the rail's other
  /// edits are.
  Future<void> _rerun(CheckRun check) async {
    final l10n = AppLocalizations.of(context);
    final toast = CcToastScope.maybeOf(context);
    try {
      await ref.read(prCheckRerunProvider(widget.prRef).notifier).rerun(check);
    } on Object catch (e) {
      if (!mounted ||
          offerSignInForRefusal(
            context,
            e,
            fallback: SignInNeed.forForge(ForgeHost.github),
            workspaceId: widget.prRef.workspaceId,
          )) {
        return;
      }
      toast?.show(
        prCheckRerunRefusalMessage(l10n, e) ??
            l10n.prCheckRerunFailed(checkFullName(check)),
        variant: CcToastVariant.danger,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    // Watched, not read: the in-flight set is autoDispose, and the rows spin
    // off it until the new attempt shows up in the checks.
    final rerunning = ref.watch(prCheckRerunProvider(widget.prRef));
    final canRerun = ref.watch(prCheckRerunAvailableProvider(widget.prRef));
    final tally = PrChecksTally.of(widget.checks);
    final failed = _failedJobs();
    final empty = tally.isEmpty;
    final unknown = empty && widget.pending;
    final summary = unknown
        ? l10n.loadingChecks
        : empty
        ? l10n.noChecksYet
        : tally.describe(l10n);

    // The header carries the at-a-glance facts and the two actions; the body
    // carries the verdict in words and the jobs that failed. The header only
    // folds the section, as every other rail section's does: the Actions tab
    // has its own button.
    final headerTrailing = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (unknown)
          // A bar, not words, while unknown: "No checks have run yet"
          // swapping to the real counts a moment later reads as the checks
          // having changed rather than as us having found out.
          const PrSkeletonBar(width: 64, height: 4, radius: 2)
        else if (!empty)
          CcTooltip(
            message: summary,
            // The track is 4px tall; the hover target is the row's height.
            child: SizedBox(
              height: PrRailTree.lineHeight,
              child: Center(child: PrChecksProportionBar(tally: tally)),
            ),
          ),
        // The bar stands clear of the buttons' hover wash.
        if (failed.isNotEmpty) ...[
          const SizedBox(width: AppSpacing.sm),
          CcIconButton(
            icon: AppIcons.bot,
            size: CcButtonSize.xs,
            // Quiet at rest beside the bar; its wash marks hover and press.
            color: t.fgTertiary,
            tooltip: l10n.prChecksFixWithAgent,
            onPressed: _drafting ? null : () => _fixWithAgent(failed),
          ),
        ],
        if (!empty && widget.onOpenActions != null) ...[
          SizedBox(width: failed.isEmpty ? AppSpacing.sm : AppSpacing.xxs),
          CcIconButton(
            icon: AppIcons.listChecks,
            size: CcButtonSize.xs,
            color: t.fgTertiary,
            tooltip: l10n.prChecksOpenActions,
            onPressed: widget.onOpenActions,
          ),
        ],
        // Puts the last button's glyph on the column of the reviewer rows'
        // trailing status icons (23px from the rail's edge).
        if (!empty) const SizedBox(width: 3),
      ],
    );

    final Widget body;
    if (unknown) {
      body = Semantics(
        label: summary,
        child: const PrSidebarSectionSkeleton(rows: 1, people: false),
      );
    } else if (empty) {
      body = Text(
        l10n.noChecksYet,
        style: CcTypography.caption.copyWith(color: t.textTertiary),
      );
    } else {
      body = PrRailTreeGroup(
        leading: ExcludeSemantics(
          child: PrChecksStatusBadge(status: tally.status),
        ),
        label: Text(summary),
        children: [
          for (final f in failed.take(PrSidebarChecksRow.maxFailedRows))
            PrFailedCheckRow(
              key: ValueKey(_keyOf(f)),
              check: f.check,
              onPressed: () => widget.onOpenWorkflow?.call(f.workflowKey),
              onRetry: canRerun && f.check.canRerun
                  ? () => _rerun(f.check)
                  : null,
              retrying:
                  f.check.jobId != null && rerunning.contains(f.check.jobId),
            ),
          if (failed.length > PrSidebarChecksRow.maxFailedRows)
            PrRailTreeRow(
              onPressed: widget.onOpenActions,
              child: Text(
                l10n.prChecksMoreFailed(
                  failed.length - PrSidebarChecksRow.maxFailedRows,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CcTypography.caption.copyWith(color: t.textTertiary),
              ),
            ),
        ],
      );
    }

    return CollapsibleSidebarSection(
      icon: AppIcons.shieldCheck,
      label: l10n.checks,
      count: failed.isEmpty ? null : '${failed.length}',
      trailing: headerTrailing,
      bodyGap: empty ? PrRailTree.sectionGap : PrRailTree.sectionGap - 4,
      child: Padding(
        // Tree rows carry their own 4px inset, as in the Reviewers section.
        padding: empty
            ? const EdgeInsetsDirectional.fromSTEB(
                12,
                4,
                12,
                0,
              )
            : const EdgeInsetsDirectional.fromSTEB(
                8,
                0,
                8,
                0,
              ),
        child: body,
      ),
    );
  }
}
