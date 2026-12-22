import 'package:cc_domain/cc_domain.dart'
    show
        AgentBusRefusedException,
        AppException,
        ChildConversationRefusedException,
        PipelineCapRefusedException,
        RunSettingsMissingException,
        TicketAiStartRefusedException;
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// The `data.kind` values the server's `SubAgentService` refuses a spawn
/// with that have no domain constant: an unknown model, a stop of a
/// conversation that is not the caller's child, a child that could not
/// start, and skills outside the parent's.
abstract final class SubAgentRefusalKinds {
  /// The model asked for is not offered on this server.
  static const String unknownModel = 'agent_unknown_model';

  /// Only a conversation's own parent stops or closes it.
  static const String notParent = 'agent_not_parent';

  /// The child conversation could not start its first run.
  static const String spawnFailed = 'agent_spawn_failed';

  /// A child's skills must be among its parent's.
  static const String skillsOutsideParent = 'agent_skills_outside_parent';
}

/// The `data.kind` values of the agent bus ([AgentBusRefusal]'s kinds and
/// [SubAgentRefusalKinds]).
const Set<String> agentBusRefusalKinds = {
  AgentBusRefusal.depthExceededKind,
  AgentBusRefusal.rosterFullKind,
  AgentBusRefusal.tooLongKind,
  AgentBusRefusal.rateLimitedKind,
  AgentBusRefusal.turnCeilingKind,
  AgentBusRefusal.replyCycleKind,
  AgentBusRefusal.badReplyKind,
  AgentBusRefusal.busyKind,
  AgentBusRefusal.answeredKind,
  AgentBusRefusal.titleTakenKind,
  AgentBusRefusal.titleInvalidKind,
  AgentBusRefusal.unknownTitleKind,
  AgentBusRefusal.childClosedKind,
  SubAgentRefusalKinds.unknownModel,
  SubAgentRefusalKinds.notParent,
  SubAgentRefusalKinds.spawnFailed,
  SubAgentRefusalKinds.skillsOutsideParent,
};

/// The `data.kind` values of the child-conversation rules
/// ([ChildConversationRefusedException]'s kinds).
const Set<String> childConversationRefusalKinds = {
  ChildConversationRefusedException.notChildKind,
  ChildConversationRefusedException.childModeKind,
  ChildConversationRefusedException.childTargetKind,
  ChildConversationRefusedException.childArchiveKind,
  ChildConversationRefusedException.childForkKind,
};

/// The `data.kind` values of a refused pipeline run cap raise
/// ([PipelineCapRefusedException]'s kinds).
const Set<String> pipelineCapRefusalKinds = {
  PipelineCapRefusedException.notYoursKind,
  PipelineCapRefusedException.invalidKind,
  PipelineCapRefusedException.changedKind,
};

/// The `data.kind` values of "Start with AI" on a ticket that have their own
/// exception (a missing workspace default is [RunSettingsMissingException]).
const Set<String> ticketAiStartRefusalKinds = {
  TicketAiStart.alreadyStartedKind,
  TicketAiStart.closedKind,
  TicketAiStart.noSpaceKind,
};

/// The typed exception a run refusal carries, or null for any other error.
///
/// The one reading of these `data.kind` values on the client:
/// `run_settings_missing` becomes [RunSettingsMissingException], an agent bus
/// kind [AgentBusRefusedException], a ticket start kind
/// [TicketAiStartRefusedException] (with the ticket's existing
/// `data.conversation_id`), a child-conversation rule
/// [ChildConversationRefusedException] and a pipeline cap kind
/// [PipelineCapRefusedException] (with the stored cap,
/// `data.max_cost_micros`). Matched on the kind alone, whatever the error
/// code.
AppException? runRefusalOf(Object? error) {
  if (error is AppException) {
    return switch (error) {
      RunSettingsMissingException() ||
      AgentBusRefusedException() ||
      TicketAiStartRefusedException() ||
      ChildConversationRefusedException() ||
      PipelineCapRefusedException() => error,
      _ => null,
    };
  }
  if (error is! RemoteRpcException) {
    return null;
  }
  final data = error.data;
  if (data is! Map) {
    return null;
  }
  final kind = data['kind'];
  if (kind is! String) {
    return null;
  }
  if (kind == RunSettingsMissingException.kind) {
    return const RunSettingsMissingException();
  }
  if (agentBusRefusalKinds.contains(kind)) {
    return AgentBusRefusedException(error.message, kind: kind);
  }
  if (ticketAiStartRefusalKinds.contains(kind)) {
    final conversationId = data['conversation_id'];
    return TicketAiStartRefusedException(
      error.message,
      kind: kind,
      conversationId: conversationId is String && conversationId.isNotEmpty
          ? conversationId
          : null,
    );
  }
  if (childConversationRefusalKinds.contains(kind)) {
    return ChildConversationRefusedException(error.message, kind: kind);
  }
  if (pipelineCapRefusalKinds.contains(kind)) {
    return PipelineCapRefusedException(
      error.message,
      kind: kind,
      currentMicros: (data['max_cost_micros'] as num?)?.toInt(),
    );
  }
  return null;
}

/// Calls ops that start runs, act on child conversations, raise a pipeline
/// run's cap or post to the agent bus,
/// raising the typed refusal ([runRefusalOf]) instead of the raw RPC error.
extension RunRefusalCalls on RemoteRpcClient {
  /// [call], with run refusals typed.
  Future<Map<String, dynamic>> callForRun(
    String op,
    Map<String, dynamic> args, {
    String? idempotencyKey,
  }) async {
    try {
      return await call(op, args, idempotencyKey: idempotencyKey);
    } on RemoteRpcException catch (e) {
      throw runRefusalOf(e) ?? e;
    }
  }
}

/// Whether [error] refuses the workspace default run settings: the
/// conversation has none of its own, and the default names a model this
/// server cannot run (`run_settings_unavailable` with
/// `data.source = workspace_default`). Picking the default again cannot help
/// then; only a model of the conversation's own, or a new default, can.
bool refusesWorkspaceDefaultRunSettings(Object? error) =>
    error is RemoteRpcException &&
    switch (error.data) {
      {'kind': 'run_settings_unavailable', 'source': 'workspace_default'} =>
        true,
      _ => false,
    };
