import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/providers/conversation_run_tree_provider.dart';
import 'package:control_center/features/observability/presentation/widgets/run_activity_stats.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/agent_run_row.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/run_detail_parts.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/run_labels.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/run_raw_log.dart';
import 'package:control_center/features/observability/providers/runs_page_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// One run: who ran it, where, on which model, how it ended (its error), its
/// tokens and cost, the run that started it and the runs it started, its
/// tool-call transcript, and its raw log with the log file's path.
class RunDetailView extends ConsumerWidget {
  /// Creates the view of [runId].
  const RunDetailView({
    super.key,
    required this.workspaceId,
    required this.runId,
    required this.listFilter,
  });

  /// The workspace.
  final String workspaceId;

  /// The run.
  final String runId;

  /// The list to go back to.
  final RunsFilter listFilter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final key = (workspaceId: workspaceId, runId: runId);
    final fetched = ref.watch(runByIdProvider(key));
    final back = CcButton(
      variant: CcButtonVariant.ghost,
      size: CcButtonSize.sm,
      icon: AppIcons.arrowLeft,
      onPressed: () => context.go(runsLocationOf(listFilter)),
      child: Text(l10n.runDetailBack),
    );
    final run = _live(ref, fetched.asData?.value);
    if (run == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          back,
          Expanded(
            child: fetched.isLoading
                ? const Center(child: CcSpinner())
                : CcEmptyState(
                    icon: AppIcons.scrollText,
                    message: l10n.runDetailNotFound,
                  ),
          ),
        ],
      );
    }
    return ListView(
      children: [
        Align(alignment: AlignmentDirectional.centerStart, child: back),
        const SizedBox(height: AppSpacing.sm),
        _Header(run: run, workspaceId: workspaceId),
        RunLineage(run: run, workspaceId: workspaceId),
        RunSection(
          title: l10n.runDetailTranscript,
          child: RunTranscript(run: run, workspaceId: workspaceId),
        ),
        RunSection(
          title: l10n.runDetailRawLog,
          child: run.logPath == null
              ? Text(l10n.runDetailNoLog)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RunLogPath(path: run.logPath!),
                    const SizedBox(height: AppSpacing.sm),
                    RunRawLog(workspaceId: workspaceId, runId: run.id),
                  ],
                ),
        ),
      ],
    );
  }

  /// The live version of [run] from its conversation's window, so a running
  /// run's state and cost move while the page is open.
  AgentRunLog? _live(WidgetRef ref, AgentRunLog? run) {
    final conversationId = run?.conversationId;
    if (run == null || conversationId == null) {
      return run;
    }
    final window = ref.watch(
      conversationRunLogsProvider((
        workspaceId: workspaceId,
        conversationId: conversationId,
      )),
    );
    return window.asData?.value.where((r) => r.id == run.id).firstOrNull ?? run;
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.run, required this.workspaceId});

  final AgentRunLog run;
  final String workspaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final model = runModelLabel(run);
    final failure = [?run.errorCode, ?run.errorFamily?.name].join(' · ');
    final spaceId = run.spaceId, conversationId = run.conversationId;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                runWhoLabel(ref, l10n, run),
                style: CcTypography.title.copyWith(color: t.textPrimary),
              ),
            ),
            CcBadge(
              variant: runStatusVariant(run.status),
              label: runStatusLabel(l10n, run.status),
            ),
            if (run.isRunning)
              CcIconButton(
                icon: AppIcons.circleStop,
                tooltip: l10n.stop,
                onPressed: () => stopAgentRun(context, ref, workspaceId, run),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.xl,
          runSpacing: AppSpacing.md,
          children: [
            RunFact(
              label: l10n.runDetailStarted,
              child: AppTimestamp.relative(run.startedAt),
            ),
            if (run.completedAt case final ended?)
              RunFact(
                label: l10n.runDetailEnded,
                child: AppTimestamp.relative(ended),
              ),
            RunFact(
              label: l10n.runDetailDuration,
              child: Text(runDurationLabel(l10n, run)),
            ),
            if (model.isNotEmpty)
              RunFact(label: l10n.runDetailModel, child: Text(model)),
            if (run.endReason case final reason?)
              RunFact(
                label: l10n.runDetailEndReason,
                child: Text(runEndReasonLabel(l10n, reason)),
              ),
            if (spaceId != null && conversationId != null)
              RunFact(
                label: l10n.runDetailConversation,
                child: CcButton(
                  variant: CcButtonVariant.ghost,
                  size: CcButtonSize.sm,
                  icon: AppIcons.messageSquare,
                  onPressed: () => context.go(
                    spaceRoute(
                      workspaceId,
                      spaceId,
                      tab: conversationTabKey(conversationId),
                    ),
                  ),
                  child: Text(l10n.runDetailOpenConversation),
                ),
              ),
          ],
        ),
        if (run.status == RunStatus.error && failure.isNotEmpty)
          RunSection(
            title: l10n.runDetailError,
            child: CcAlert(
              variant: CcAlertVariant.danger,
              title: failure,
              description: run.summary == null ? null : Text(run.summary!),
            ),
          )
        else if (run.summary case final summary? when summary.isNotEmpty)
          RunSection(title: l10n.runDetailSummary, child: Text(summary)),
        const SizedBox(height: AppSpacing.md),
        RunActivityStatBar(
          cost: run.cost,
          toolCount: 0,
          childCostMicros: run.childCostMicros,
        ),
      ],
    );
  }
}
