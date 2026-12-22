import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/observability/presentation/obs_format.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Who ran [run], as a label: its conversation named with its ancestors
/// (`Release prep › Audit the auth module`), "Agent" until that loads, and
/// "Checker" after it for a check of the conversation's work.
///
/// The path comes from the run's space ([spaceConversationPathsProvider]),
/// shared by every row of that space: no call per row, and a rename shows
/// at once. The row rebuilds only when its own path changes.
String runWhoLabel(WidgetRef ref, AppLocalizations l10n, AgentRunLog run) {
  final spaceId = run.spaceId, conversationId = run.conversationId;
  final path = spaceId == null || conversationId == null
      ? null
      : ref.watch(
          spaceConversationPathsProvider(
            spaceId,
          ).select((paths) => paths[conversationId]),
        );
  return [
    path ?? l10n.agent,
    if (run.runRole == RunRole.checker) l10n.checkerLabel,
  ].join(' · ');
}

/// A run's state, as a label.
String runStatusLabel(AppLocalizations l10n, RunStatus status) =>
    switch (status) {
      RunStatus.pending => l10n.obsStatusPending,
      RunStatus.running => l10n.obsStatusRunning,
      RunStatus.completed => l10n.obsStatusCompleted,
      RunStatus.error => l10n.obsStatusError,
    };

/// The badge tone of a run's state.
CcBadgeVariant runStatusVariant(RunStatus status) => switch (status) {
  RunStatus.completed => CcBadgeVariant.success,
  RunStatus.error => CcBadgeVariant.danger,
  RunStatus.running => CcBadgeVariant.brand,
  RunStatus.pending => CcBadgeVariant.neutral,
};

/// How a run ended, as a label.
String runEndReasonLabel(AppLocalizations l10n, RunEndReason reason) =>
    switch (reason) {
      RunEndReason.completed => l10n.runEndCompleted,
      RunEndReason.error => l10n.runEndError,
      RunEndReason.stoppedByUser => l10n.runEndStoppedByUser,
      RunEndReason.budget => l10n.runEndBudget,
      RunEndReason.silence => l10n.runEndSilence,
      RunEndReason.usageLimit => l10n.runEndUsageLimit,
      RunEndReason.serverStopped => l10n.runEndServerStopped,
      RunEndReason.archived => l10n.runEndArchived,
    };

/// How long [run] took, or has been running.
String runDurationLabel(AppLocalizations l10n, AgentRunLog run) {
  final ms =
      run.cost.durationMs ??
      run.completedAt?.difference(run.startedAt).inMilliseconds;
  return ms == null ? l10n.runsDurationRunning : fmtDuration(ms);
}

/// The model [run] ran on with its effort: `adapter/model · effort`.
String runModelLabel(AgentRunLog run) => [
  [run.adapter, run.modelId].whereType<String>().join('/'),
  ?run.effort,
].where((part) => part.isNotEmpty).join(' · ');
