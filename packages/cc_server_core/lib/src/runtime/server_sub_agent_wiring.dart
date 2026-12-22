import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/wake_repository.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/agent_message_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/todos/domain/repositories/todo_repository.dart';
import 'package:cc_host/cc_host.dart' show CcHostLog;
import 'package:cc_infra/cc_infra.dart'
    show
        ChildConversationRuns,
        CompletionFacts,
        DispatchSession,
        DispatchSessionPark,
        ModelAvailability,
        RunActorResolver,
        SandboxedAgentDispatchAdapter,
        SubAgentService,
        TicketSettledWakes,
        WakeQueueService;
import 'package:cc_mcp/cc_mcp.dart'
    show
        AgentActivityTool,
        AgentListTool,
        AgentSendTool,
        AgentStopTool,
        AgentWaitTool,
        HiddenSpacesForCaller,
        LiveRunSignals,
        SpawnAgentTool;
import 'package:cc_persistence/cc_persistence.dart'
    show
        DaoAgentGoalRunRepository,
        DaoAgentRunLogRepository,
        DaoConversationRepository,
        WorkspaceDatabaseManager;
import 'package:cc_server_core/src/agent_awaiting_input_publisher.dart';

/// Child conversations as the server wires them: the sub-agent service
/// behind `spawn_agent`, `agent_send`, `agent_wait`, `agent_list` and
/// `agent_stop` (and a person's stop and close of a child), the
/// ticket-completion wakes, and the read-only look at a run
/// (`agent_activity`). Built by [registerSubAgentTools]; [attach]
/// hooks it to the wake queue once that exists, [settleAtBoot] runs after
/// the queue started.
class ServerSubAgents {
  ServerSubAgents._({required this.subAgents, required this.ticketWakes});

  /// The child conversations and the messages between their agents.
  final SubAgentService subAgents;

  /// Wakes the conversation a ticket was delegated from when the ticket
  /// completed, failed or was cancelled.
  final TicketSettledWakes ticketWakes;

  /// Hooks the wake queue: the sub-agents' admission guard (queued spawns),
  /// the delivery of an agent message a held wake carried, and where ticket
  /// completion wakes go.
  void attach(WakeQueueService queue) {
    queue
      ..registerGuard(subAgents)
      ..registerSettledHandler(subAgents.onWakeSettled);
    ticketWakes.sink = queue.enqueue;
  }

  /// Marks every workspace's child conversations that were running when the
  /// server stopped as idle (at boot no run is live), then finishes the end
  /// of every child run whose report or parent notice was not written
  /// before the server stopped ([SubAgentService.recoverAtBoot]). The open
  /// trees of an archived space are archived with it
  /// ([SubAgentService.archiveTreesOfArchivedSpaces]). The overlays of the
  /// per-agent layout no run names any more go too ([removeLegacyOverlays]).
  Future<void> settleAtBoot(
    List<String> workspaceIds, {
    required Future<int> Function(String workspaceId) removeLegacyOverlays,
  }) async {
    for (final workspaceId in workspaceIds) {
      final legacy = await removeLegacyOverlays(workspaceId);
      if (legacy > 0) {
        CcHostLog.info('overlays: removed $legacy per-agent overlays');
      }
      await subAgents.settleAtBoot(workspaceId);
      final carried = await subAgents.archiveTreesOfArchivedSpaces(workspaceId);
      if (carried > 0) {
        CcHostLog.info(
          'spaces: archived $carried open trees of archived spaces in '
          '$workspaceId at boot',
        );
      }
      final finished = await subAgents.recoverAtBoot(workspaceId);
      if (finished > 0) {
        CcHostLog.info(
          'sub-agents: finished $finished ended runs in $workspaceId at boot',
        );
      }
    }
  }

  /// Stops the service's listeners and pending waits.
  Future<void> dispose() => subAgents.dispose();
}

/// Registers the tools through which the agents of a conversation tree
/// reach one another ([SpawnAgentTool], [AgentSendTool], [AgentWaitTool],
/// [AgentListTool], [AgentStopTool]) and look at a run (`agent_activity`),
/// and builds the [ServerSubAgents] they deliver through.
///
/// A child spawned without a model starts from its parent conversation's
/// effective run settings ([actors]).
ServerSubAgents registerSubAgentTools(
  McpToolRegistry registry, {
  required WorkspaceDatabaseManager workspaceDbs,
  required LateChildConversationRuns childRuns,
  required AgentMessageRepository agentMessages,
  required MessagingRepository messaging,
  required ConversationRepository conversations,
  required TicketRepository tickets,
  required DomainEventBus eventBus,
  required AgentRunLogRepository runLogs,
  required WakeRepository wakes,
  required TodoRepository todos,
  required ActiveStreamRegistry streams,
  required HiddenSpacesForCaller hiddenSpaces,
  required SandboxedAgentDispatchAdapter agentDispatch,
  required AgentAwaitingInputPublisher personWaits,
  required RunActorResolver actors,
  required ModelAvailability modelAvailable,
  required Future<bool> Function(String workspaceId) budgetBlocked,
  required Future<void> Function(String workspaceId, String runId) stopRun,
  required Future<void> Function(String workspaceId, String runId)
  stopRunArchived,
  required Future<void> Function(String workspaceId, List<String> ids)
  treeReopened,
  required WakeQueueService Function() wakeQueue,
}) {
  final subAgents = SubAgentService(
    conversations: conversations,
    // The stores over the same databases: a space's marked archive, and the
    // boot pass's one run read per workspace.
    spaceTrees: DaoConversationRepository(workspaceDbs),
    messages: agentMessages,
    feed: messaging,
    runLogs: runLogs,
    runDigests: DaoAgentRunLogRepository(workspaceDbs).runDigests,
    wakeQueue: wakeQueue,
    settingsOf: actors.settingsOf,
    modelAvailable: modelAvailable,
    budgetBlocked: budgetBlocked,
    stopRun: stopRun,
    stopRunArchived: stopRunArchived,
    treeReopened: treeReopened,
    eventBus: eventBus,
    // A run whose stop began has no session any more, before it settles.
    runLive: (conversationId, runId) => agentDispatch
        .sessionsForConversation(conversationId)
        .any((s) => s.runLogId == runId),
  );
  childRuns._target = subAgents;
  final ticketWakes = TicketSettledWakes(
    tickets: tickets,
    conversations: conversations,
    facts: CompletionFacts(
      messages: messaging,
      runLogs: runLogs,
      goals: DaoAgentGoalRunRepository(workspaceDbs),
    ),
  )..start(eventBus);
  registry
    ..register(SpawnAgentTool(agents: subAgents))
    ..register(AgentSendTool(agents: subAgents))
    ..register(AgentWaitTool(agents: subAgents))
    ..register(AgentListTool(agents: subAgents))
    ..register(AgentStopTool(agents: subAgents));
  registry.register(
    AgentActivityTool(
      runLogs: runLogs,
      conversations: conversations,
      wakes: wakes,
      todos: todos,
      messaging: messaging,
      streams: streams,
      hiddenSpaces: hiddenSpaces,
      live: (run) => liveRunSignals(
        run,
        agentDispatch: agentDispatch,
        personWaits: personWaits,
      ),
    ),
  );
  return ServerSubAgents._(subAgents: subAgents, ticketWakes: ticketWakes);
}

/// [ChildConversationRuns] for the messaging service, which is built before
/// the [SubAgentService] it reaches: bound by [registerSubAgentTools].
class LateChildConversationRuns implements ChildConversationRuns {
  ChildConversationRuns? _target;

  ChildConversationRuns get _runs =>
      _target ?? (throw StateError('Child conversations are not wired yet'));

  @override
  Future<void> beforePersonMessage(Conversation conversation) =>
      _runs.beforePersonMessage(conversation);

  @override
  Future<bool> runStarting(String workspaceId, String conversationId) =>
      _runs.runStarting(workspaceId, conversationId);
}

/// What the live sessions say about [run]: parked when a session of the run
/// has a harness loop parked on a background command, waiting on a person
/// when an announced wait (question, approval, credential block) holds it.
LiveRunSignals liveRunSignals(
  AgentRunLog run, {
  required SandboxedAgentDispatchAdapter agentDispatch,
  required AgentAwaitingInputPublisher personWaits,
}) {
  final workspaceId = run.workspaceId;
  final conversationId = run.conversationId;
  final session = conversationId == null
      ? null
      : agentDispatch
            .sessionsForConversation(conversationId)
            .whereType<DispatchSession>()
            .where((view) => view.runLogId == run.id)
            .firstOrNull;
  final parked = session?.parked ?? false;
  final waiting =
      workspaceId != null &&
      personWaits.holdsRun(
        workspaceId: workspaceId,
        runId: run.id,
        conversationId: conversationId,
        spaceId: run.spaceId,
      );
  return LiveRunSignals(
    parked: parked,
    waitingOnPerson: waiting,
    compacting: session?.compacting ?? false,
    compactionEndedAt: session?.lastCompactionEndedAt,
  );
}
