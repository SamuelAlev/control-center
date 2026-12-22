import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart'
    show ErrorSegment;
import 'package:cc_domain/features/agents/domain/value_objects/agent_live_state.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/providers/conversation_run_tree_provider.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/paused_runs_provider.dart';
import 'package:control_center/features/observability/presentation/widgets/agent_status.dart';
import 'package:control_center/features/observability/presentation/widgets/run_activity_stats.dart';
import 'package:control_center/features/observability/providers/run_activity_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The header of a run-activity tab: who ran, its live status, its metrics and
/// the run-scoped controls (pause/resume, stop) that only make sense here.
class AgentActivityHeader extends ConsumerWidget {
  /// Creates an [AgentActivityHeader].
  const AgentActivityHeader({
    super.key,
    required this.workspaceId,
    required this.spaceId,
    required this.runId,
    required this.run,
    this.fallbackLabel,
  });

  /// The workspace the run belongs to.
  final String workspaceId;

  /// The conversation the run belongs to.
  final String spaceId;

  /// The run being shown.
  final String runId;

  /// The run's log row, or null when it is not (or no longer) resolvable.
  final AgentRunLog? run;

  /// Tab label to show before the run row resolves, or after it is gone.
  final String? fallbackLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final toolCount = ref.watch(
      runToolCountProvider((workspaceId: workspaceId, runId: runId)),
    );
    final isActive = run?.isActive ?? false;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AgentStatusBadge(
                state: run == null ? AgentLiveState.idle : runLiveState(run!),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _title(l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: t.textPrimary,
                      ),
                    ),
                    Text(
                      _agentLabel(ref, l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CcTypography.caption.copyWith(
                        color: t.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
              if (isActive) ..._controls(context, ref, l10n),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          RunActivityStatBar(
            cost: run?.cost,
            toolCount: toolCount,
            childCostMicros: run?.childCostMicros ?? 0,
          ),
        ],
      ),
    );
  }

  /// The run's own summary, else the label the tab was opened with.
  String _title(AppLocalizations l10n) {
    // A run refused for want of a sandbox is worded here, by its code: its
    // summary is the server's English sentence.
    if (run?.errorCode == ErrorSegment.sandboxUnavailableCode) {
      return l10n.runSandboxUnavailableTitle;
    }
    final summary = run?.summary?.trim();
    if (summary != null && summary.isNotEmpty) {
      return summary;
    }
    final fallback = fallbackLabel?.trim();
    return (fallback == null || fallback.isEmpty)
        ? l10n.ideAgentActivity
        : fallback;
  }

  /// Who ran it: the title of the conversation whose agent ran it, "Checker"
  /// for a check of that conversation's work, or "Subagent of <title>" for a
  /// lane's own subagent run.
  String _agentLabel(WidgetRef ref, AppLocalizations l10n) {
    final run = this.run;
    if (run == null) {
      return l10n.ideAgentActivity;
    }
    if (run.runRole == RunRole.checker) {
      return l10n.checkerLabel;
    }
    final conversationId = run.conversationId;
    final title = conversationId == null
        ? null
        : ref
              .watch(
                spaceConversationProvider((
                  spaceId: spaceId,
                  conversationId: conversationId,
                )),
              )
              ?.title;
    final name = title ?? l10n.ideAgentActivity;
    return run.parentRunId != null ? l10n.agentActivitySubagentOf(name) : name;
  }

  List<Widget> _controls(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    final paused = ref.watch(pausedRunsProvider).contains(runId);
    return [
      CcIconButton(
        icon: paused ? AppIcons.play : AppIcons.pause,
        tooltip: paused ? l10n.resumeAgent : l10n.pauseAgent,
        onPressed: () => _togglePause(ref, context, paused: paused),
      ),
      CcIconButton(
        icon: AppIcons.circleStop,
        tooltip: l10n.stopAgentRun,
        onPressed: () => _stop(context, ref, l10n),
      ),
    ];
  }

  /// Pauses or resumes the run at a turn boundary. Optimistically flips the
  /// affordance; the server is the authority, so a run it refuses (an external
  /// CLI, or one already finished) surfaces a toast and stays un-paused.
  Future<void> _togglePause(
    WidgetRef ref,
    BuildContext context, {
    required bool paused,
  }) async {
    final port = ref.read(messagingServiceProvider);
    final notifier = ref.read(pausedRunsProvider.notifier);
    final toast = CcToastScope.of(context);
    final cannotPause = AppLocalizations.of(context).agentCannotPause;
    if (paused) {
      notifier.markResumed(runId);
      await port.resumeRun(runId);
      return;
    }
    if (await port.pauseRun(runId)) {
      notifier.markPaused(runId);
    } else {
      toast.show(cannotPause, variant: CcToastVariant.neutral);
    }
  }

  Future<void> _stop(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final port = ref.read(messagingServiceProvider);
    // The run belongs to the workspace open when Stop was pressed: read it
    // before the dialog, which a workspace switch or an unmount can outlast.
    final workspaceId = ref.requireWorkspaceId();
    final confirmed = await showCcConfirmDialog(
      context: context,
      title: l10n.stopAgentRun,
      message: l10n.stopAgentRunConfirm,
      confirmLabel: l10n.stopAgentRun,
      cancelLabel: l10n.cancel,
      danger: true,
    );
    if (confirmed) {
      await port.stopRun(workspaceId, runId);
    }
  }
}
