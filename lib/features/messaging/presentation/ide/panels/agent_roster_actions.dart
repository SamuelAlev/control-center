import 'dart:async';

import 'package:cc_domain/features/agents/domain/value_objects/agent_live_state.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/ide/messaging_ide_tabs.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agent_roster_row.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agent_run_target.dart';
import 'package:control_center/features/messaging/providers/conversation_run_tree_provider.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/paused_runs_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// What the rows of a conversation's Agents panel do: open a run, open or
/// stop a child conversation, pause the conversation's own run, and the row
/// menu.
class AgentRosterActions {
  /// Creates the actions for the conversation [conversationId].
  const AgentRosterActions({
    required this.ref,
    required this.context,
    required this.workspaceId,
    required this.conversationId,
    required this.onOpenAgentRun,
  });

  /// The panel's ref.
  final WidgetRef ref;

  /// The panel's context (toasts, menus, dialogs, the tab opener).
  final BuildContext context;

  /// The workspace.
  final String workspaceId;

  /// The conversation.
  final String conversationId;

  /// Opens a run in the IDE.
  final ValueChanged<AgentRunTarget> onOpenAgentRun;

  /// Opens the run [runId]'s activity tab, labelled [label].
  void openActivity(String runId, String label) =>
      onOpenAgentRun((runId: runId, label: label, isSubAgent: true));

  /// Brings the conversation forward: its agent's activity is the chat.
  void focusConversation() => onOpenAgentRun((
    runId: '',
    label: AppLocalizations.of(context).focusConversation,
    isSubAgent: false,
  ));

  /// Opens [child] in its own chat tab, beside its parent's.
  void openChild(Conversation child) => EditorTabOpenerScope.maybeOf(context)
      ?.open(
        MessagingIdeTabs.chat(
          child.spaceId,
          conversationId: child.id,
          title: child.title,
        ),
      );

  /// The pause/resume toggle of the conversation's own run while it works,
  /// else null.
  Widget? pauseAction(RunTreeNode? node, Set<String> pausedRunIds) {
    if (node == null ||
        (node.status != AgentLiveState.running &&
            node.status != AgentLiveState.blocked)) {
      return null;
    }
    final l10n = AppLocalizations.of(context);
    final paused = pausedRunIds.contains(node.runId);
    return AgentRosterRowAction(
      icon: paused ? AppIcons.play : AppIcons.pause,
      semanticLabel: paused ? l10n.resumeAgent : l10n.pauseAgent,
      onPressed: () => unawaited(_togglePause(node.runId, paused)),
    );
  }

  /// The stop action of [child]'s run.
  Widget stopAction(Conversation child) => AgentRosterRowAction(
    icon: AppIcons.circleStop,
    semanticLabel: AppLocalizations.of(
      context,
    ).agentsPanelStopChild(child.title),
    onPressed: () => unawaited(stop(child)),
  );

  /// Stops [child]'s live run (`conversation.stopChildRun`). The child stays
  /// open: a message from its parent or a person starts it again. A refusal
  /// is said in a toast.
  Future<void> stop(Conversation child) async {
    final l10n = AppLocalizations.of(context);
    final toast = CcToastScope.maybeOf(context);
    try {
      await ref
          .read(childConversationActionsProvider)
          .stopRun(workspaceId: workspaceId, conversationId: child.id);
    } on Object catch (e) {
      toast?.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
    }
  }

  /// Opens the Runs page on the runs of [conversation] (this conversation
  /// when null).
  void viewLogs([String? conversation]) => GoRouter.of(context).go(
    runsRoute(workspaceId, conversationId: conversation ?? conversationId),
  );

  /// The row's actions: View logs of [logsOf], then [primary] (stop, or
  /// pause/resume).
  Widget rowActions(Widget? primary, {String? logsOf}) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AgentRosterRowAction(
        icon: AppIcons.scrollText,
        semanticLabel: AppLocalizations.of(context).agentsPanelViewLogs,
        onPressed: () => viewLogs(logsOf),
      ),
      ?primary,
    ],
  );

  /// The row menu at [position]: the raw timeline of the latest run
  /// ([runId], labelled [label]) and the logs of [logsOf].
  void showMenu(
    Offset position, {
    required String label,
    String? runId,
    String? logsOf,
  }) {
    final l10n = AppLocalizations.of(context);
    showCcMenuAt(
      context: context,
      position: position,
      items: [
        if (runId != null)
          CcMenuItem(
            label: l10n.openAgentActivity,
            icon: AppIcons.activity,
            onSelected: () => openActivity(runId, label),
          ),
        CcMenuItem(
          label: l10n.agentsPanelViewLogs,
          icon: AppIcons.scrollText,
          onSelected: () => viewLogs(logsOf),
        ),
      ],
    );
  }

  /// Pauses or resumes the conversation's run at a turn boundary. A run that
  /// cannot pause (an external CLI, or one that already finished) says so.
  Future<void> _togglePause(String runId, bool paused) async {
    final port = ref.read(messagingServiceProvider);
    final notifier = ref.read(pausedRunsProvider.notifier);
    final toast = CcToastScope.maybeOf(context);
    final cannotPause = AppLocalizations.of(context).agentCannotPause;
    if (paused) {
      notifier.markResumed(runId);
      await port.resumeRun(runId);
      return;
    }
    if (await port.pauseRun(runId)) {
      notifier.markPaused(runId);
    } else {
      toast?.show(cannotPause, variant: CcToastVariant.neutral);
    }
  }
}
