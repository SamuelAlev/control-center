import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_run_attempts.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_attempts_menu.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_formatting.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_status_visuals.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_labels.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// The run's meta strip: when it started, how long it was active, step progress,
/// and the run-level actions. The name and status are the breadcrumb's job.
///
/// Showing a superseded attempt ([viewedAttempt]), it reports that attempt
/// instead: its start, its own active time and how it ended.
class PipelineRunMetaStrip extends StatelessWidget {
  /// Creates the strip for [run].
  const PipelineRunMetaStrip({
    super.key,
    required this.run,
    required this.definition,
    required this.stepRuns,
    required this.tokens,
    required this.l10n,
    required this.failedStepLabel,
    required this.failedReason,
    this.viewedAttempt,
    this.onRetry,
    required this.onDelete,
  });

  /// The run.
  final PipelineRun run;

  /// The graph the run executes.
  final PipelineDefinition definition;

  /// The run's step rows, as the attempt on screen left them.
  final List<PipelineStepRun> stepRuns;

  /// The design tokens.
  final DesignSystemTokens tokens;

  /// The localizations.
  final AppLocalizations l10n;

  /// The name of the step the attempt on screen failed at, if it failed.
  final String? failedStepLabel;

  /// Why that step failed.
  final String? failedReason;

  /// The superseded attempt the page is showing, or null when it shows the
  /// attempt the run is on. The strip then reports that attempt's start,
  /// duration and outcome, and offers the way back instead of a retry.
  final PipelineRunAttemptEntry? viewedAttempt;

  /// Re-runs the run; null where it cannot be (a demo).
  final VoidCallback? onRetry;

  /// Deletes the run.
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final viewed = viewedAttempt;
    // PRD 25 §6: active run time, excluding idle stop→restart gaps.
    final duration = viewed?.activeDuration ?? run.activeDurationAt(now);

    // Progress over the action steps (excluding the trigger and any terminal).
    final stepIds = definition.steps
        .where((s) => s.kind != StepKind.terminal && s.kind != StepKind.trigger)
        .map((s) => s.id)
        .toSet();
    final latest = <String, PipelineStepRun>{};
    for (final sr in stepRuns) {
      final prev = latest[sr.stepId];
      if (prev == null || sr.startedAt.isAfter(prev.startedAt)) {
        latest[sr.stepId] = sr;
      }
    }
    final total = stepIds.length;
    final completed = stepIds
        .where((id) => latest[id]?.status == PipelineStepStatus.completed)
        .length;

    // "12 min ago" answers "is this recent?" without arithmetic; the exact
    // instant stays one hover away via AppTimestamp. It names the attempt on
    // screen: after a rerun the original instant answers a question nobody
    // asked. The original start is the last segment of the meta line below.
    final attemptStart = viewed?.startedAt ?? run.currentAttemptStartedAt;
    final relative = formatPipelineRelative(attemptStart, now, l10n);
    final startedLabel = viewed == null && run.wasRestarted
        ? l10n.pipelineRunRerunAgo(relative)
        : relative;
    final status = viewed?.status ?? run.status;
    // The trigger belongs in the meta line, not only in the row's tooltip:
    // this is the page an operator opens to ask why a run happened.
    final triggerReason = runTriggerReason(l10n, run);
    final meta = <String>[
      // A queued run has not started, so it has no duration to report and the
      // coarse formatter would floor its zero to `<1s` — a run that has done
      // nothing reading as one that finished instantly. The status badge
      // beside this already says it is waiting.
      if (status != PipelineRunStatus.queued)
        formatPipelineDurationCoarse(duration),
      // The breadcrumb names the run's status now; an earlier attempt says
      // how it ended itself.
      if (viewed != null)
        viewed.wasInterrupted
            ? l10n.pipelineStepAttemptInterrupted
            : pipelineRunStatusLabel(viewed.status, l10n),
      if (total > 0) l10n.pipelineRunStepProgress(completed, total),
      ?runTriggerLabel(l10n, run),
      ?triggerReason,
      if (viewed != null)
        l10n.pipelineRunAttemptOf(viewed.number, run.attemptCount)
      else if (run.attemptCount > 1)
        l10n.pipelineRunAttempt(run.attemptCount),
      if (viewed == null && run.wasRestarted)
        l10n.pipelineRunFirstStarted(
          formatPipelineRelative(run.startedAt, now, l10n),
        ),
    ].join(' · ');

    final isFailed = status == PipelineRunStatus.failed;
    // Exactly what `PipelineEngine.retry` accepts. Offering it on a COMPLETED
    // run, as this did, is a button that does nothing. An earlier attempt is
    // not what a retry would re-open, so it offers the way back instead.
    final canRetry =
        viewed == null &&
        (isFailed || run.status == PipelineRunStatus.cancelled);

    return Container(
      decoration: BoxDecoration(
        color: tokens.bgPrimary,
        border: Border(bottom: BorderSide(color: tokens.borderSecondary)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: DefaultTextStyle.merge(
                  style: TextStyle(
                    color: tokens.textTertiary,
                    fontSize: 12,
                    height: 1.4,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppTimestamp(
                        dateTime: attemptStart,
                        child: Text(startedLabel),
                      ),
                      Flexible(
                        child: Text(
                          ' · $meta',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (canRetry && onRetry != null) ...[
                AppSpacing.hGapSm,
                CcButton(
                  onPressed: onRetry,
                  icon: AppIcons.refreshCw,
                  size: CcButtonSize.sm,
                  variant: CcButtonVariant.secondary,
                  child: Text(l10n.retry),
                ),
              ],
              if (viewed != null) ...[
                AppSpacing.hGapSm,
                CcButton(
                  onPressed: () => GoRouter.of(
                    context,
                  ).go(pipelineRunRoute(run.workspaceId, run.id)),
                  size: CcButtonSize.sm,
                  variant: CcButtonVariant.secondary,
                  child: Text(l10n.pipelineRunLatestAttempt),
                ),
              ],
              AppSpacing.hGapSm,
              // Beside the run's own actions: which try is on screen is a
              // question about THIS run, not a place to navigate to.
              PipelineRunAttemptsMenu(run: run, viewedNumber: viewed?.number),
              AppSpacing.hGapSm,
              CcTooltip(
                message: l10n.deletePipelineRun,
                child: CcIconButton(
                  variant: CcButtonVariant.destructive,
                  icon: AppIcons.trash2,
                  semanticLabel: l10n.deletePipelineRun,
                  onPressed: onDelete,
                ),
              ),
            ],
          ),
          if (isFailed && failedStepLabel != null) ...[
            const SizedBox(height: AppSpacing.sm),
            _FailureSummary(
              stepLabel: failedStepLabel!,
              reason: failedReason,
              tokens: tokens,
              l10n: l10n,
            ),
          ],
        ],
      ),
    );
  }
}

/// Error-toned banner naming the step a failed run died on, with its reason,
/// so the operator never has to hunt the graph to learn why a run failed.
class _FailureSummary extends StatelessWidget {
  const _FailureSummary({
    required this.stepLabel,
    required this.reason,
    required this.tokens,
    required this.l10n,
  });

  final String stepLabel;
  final String? reason;
  final DesignSystemTokens tokens;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final trimmed = reason?.trim();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: tokens.bgErrorPrimary,
        border: Border.all(color: tokens.borderErrorSubtle),
        borderRadius: AppRadii.brSm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(AppIcons.circleAlert, size: 14, color: tokens.textErrorPrimary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.pipelineRunFailedAtStep(stepLabel),
                  style: TextStyle(
                    color: tokens.textErrorPrimary,
                    fontSize: 12,
                    height: 1.3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (trimmed != null && trimmed.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    trimmed,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: tokens.textErrorPrimary,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
