import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show AppException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/ports/run_control_port.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_control_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/peer_delegation_guards.dart';
import 'package:cc_domain/features/messaging/domain/services/peer_message_limits.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_infra/cc_infra.dart' show PeerAskRefusal, PeerAskService;
import 'package:cc_mcp/src/mcp_scoped_tool.dart';
import 'package:cc_mcp/src/tools/control_plane_tool.dart';
import 'package:cc_mcp/src/tools/peer_delegation_gate.dart';
import 'package:cc_mcp/src/tools/peer_tool_caller.dart';

Map<String, dynamic> _runJson(AgentRunLog run) => {
  'run_id': run.id,
  'agent_id': run.agentId,
  'conversation_id': run.conversationId,
  'space_id': run.spaceId,
  'status': run.status.name,
  'started_at': run.startedAt.toUtc().toIso8601String(),
  'role': run.role.name,
  // Whether a person asked for this run; never who.
  'started_by_person': run.requestedByUserId != null,
};

const Map<String, dynamic> _runIdProperty = {
  'type': 'string',
  'description': 'The run, by id (see list_runs).',
};

/// Lists the runs in progress in a space.
class ListRunsTool extends ControlPlaneTool {
  /// Creates a [ListRunsTool].
  ListRunsTool({required this._runs});

  final RunControlPort _runs;

  @override
  String get name => 'list_runs';

  @override
  String get description =>
      'Lists the agent runs in progress in a space the person this run acts '
      'for can read: which agent, in which conversation, since when. Use it '
      'before stop_run, pause_run or resume_run.';

  @override
  String get resultNote =>
      'JSON {runs: [{run_id, agent_id, conversation_id, space_id, status, '
      'started_at, role, started_by_person}]}, newest first.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'space_id': {
        'type': 'string',
        'description': 'The space, by id (see list_spaces).',
      },
    },
    'required': ['workspace_id', 'space_id'],
  };

  /// `space_id` is a target here: the model names it.
  @override
  Set<String> get forcedScopeKeys => const {};

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final spaceId = call.string('space_id');
    if (spaceId == null) {
      return CallResult.error(McpTool.missingArgument('space_id'));
    }
    try {
      final runs = await _runs.activeRuns(
        workspaceId: call.workspaceId,
        userId: call.person!,
        spaceId: spaceId,
      );
      return CallResult.success(
        jsonEncode({
          'runs': [for (final run in runs) _runJson(run)],
        }),
      );
    } on AppException {
      return CallResult.error(ControlPlaneTool.unknown('space', spaceId));
    }
  }
}

/// What a run control tool does to a run.
enum _RunControl { stop, pause, resume }

abstract class _RunControlTool extends ControlPlaneTool {
  _RunControlTool(this._runs, this._control);

  final RunControlPort _runs;
  final _RunControl _control;

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'run_id': _runIdProperty,
    },
    'required': ['workspace_id', 'run_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final runId = arguments['run_id'];
    final workspaceId = arguments['workspace_id'];
    final person = scope?.actingUserId;
    if (runId is! String || workspaceId is! String || person == null) {
      return null;
    }
    try {
      final run = await _runs.readableRun(
        workspaceId: workspaceId,
        userId: person,
        runId: runId,
      );
      final verb = switch (_control) {
        _RunControl.stop => 'Stop',
        _RunControl.pause => 'Pause',
        _RunControl.resume => 'Resume',
      };
      return ApprovalPayload(
        title: '$verb a run of agent ${run.agentId}?',
        detail: switch (_control) {
          _RunControl.stop =>
            'The run ends now and is recorded as interrupted. Work it has '
                'not committed stays in its worktree.',
          _RunControl.pause =>
            'The run waits at its next turn boundary until it is resumed.',
          _RunControl.resume => 'The paused run continues and spends again.',
        },
        isDestructive: _control == _RunControl.stop,
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final runId = call.string('run_id');
    if (runId == null) {
      return CallResult.error(McpTool.missingArgument('run_id'));
    }
    if (runId == call.scope?.runLogId) {
      return CallResult.error(
        'This is the run you are in. End your turn to stop; a run does not '
        '${_control.name} itself through this tool.',
      );
    }
    try {
      await _runs.readableRun(
        workspaceId: call.workspaceId,
        userId: call.person!,
        runId: runId,
      );
    } on AppException {
      return CallResult.error(ControlPlaneTool.unknown('run', runId));
    }
    switch (_control) {
      case _RunControl.stop:
        await _runs.stop(
          workspaceId: call.workspaceId,
          userId: call.person!,
          runId: runId,
        );
        return CallResult.success(
          jsonEncode({'run_id': runId, 'stopped': true}),
        );
      case _RunControl.pause:
        final paused = await _runs.pause(
          workspaceId: call.workspaceId,
          userId: call.person!,
          runId: runId,
        );
        return CallResult.success(
          jsonEncode({
            'run_id': runId,
            'paused': paused,
            if (!paused)
              'note':
                  'This run cannot be paused (it finished, or its agent '
                  'has no safe point to wait at). Use stop_run to end it.',
          }),
        );
      case _RunControl.resume:
        final resumed = await _runs.resume(
          workspaceId: call.workspaceId,
          userId: call.person!,
          runId: runId,
        );
        return CallResult.success(
          jsonEncode({
            'run_id': runId,
            'resumed': resumed,
            if (!resumed) 'note': 'No paused run with this id is waiting.',
          }),
        );
    }
  }
}

/// Stops a run in a space the acting person can read.
class StopRunTool extends _RunControlTool {
  /// Creates a [StopRunTool].
  StopRunTool({required RunControlPort runs}) : super(runs, _RunControl.stop);

  @override
  String get name => 'stop_run';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      "Stops another agent's run in a space the person this run acts for "
      'can read. The run ends now and is recorded as interrupted; what it '
      'had not committed stays in its worktree. The person is asked to '
      'approve. Not for your own run.';

  @override
  String get resultNote => 'JSON {run_id, stopped: true}.';
}

/// Pauses a run at its next turn boundary.
class PauseRunTool extends _RunControlTool {
  /// Creates a [PauseRunTool].
  PauseRunTool({required RunControlPort runs}) : super(runs, _RunControl.pause);

  @override
  String get name => 'pause_run';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      "Pauses another agent's run at its next clean turn boundary, in a "
      'space the person this run acts for can read. It waits until '
      'resume_run. Only runs of the built-in agent can pause; the result '
      'says when a run cannot. The person is asked to approve.';

  @override
  String get resultNote =>
      'JSON {run_id, paused: bool, note?}: paused is false when the run has '
      'no point to wait at.';
}

/// Releases a paused run, which spends again.
class ResumeRunTool extends _RunControlTool {
  /// Creates a [ResumeRunTool].
  ResumeRunTool({required RunControlPort runs})
    : super(runs, _RunControl.resume);

  @override
  String get name => 'resume_run';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.runStart};

  /// Not for scripts: it sets another agent run going again.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Resumes a run paused with pause_run, in a space the person this run '
      'acts for can read. The run continues from where it waited and spends '
      'again. The person is asked to approve.';

  @override
  String get resultNote => 'JSON {run_id, resumed: bool, note?}.';
}

/// Posts a message to an agent in a conversation of another space and wakes
/// it there.
///
/// How an agent puts another agent to work somewhere else for its person: the
/// person must be able to post in the space and the recipient must sit in
/// it. The message is the calling agent's own (never shown as the person's),
/// reaches the recipient inside the wake-data envelope, and starts a run
/// nobody is accountable for, as every peer message does. It passes
/// [PeerDelegationGate] (depth, cycle, autonomy ceiling, budget) and the
/// per-pair rate limit before anything is posted.
class MessageAgentInSpaceTool extends ControlPlaneTool {
  /// Creates a [MessageAgentInSpaceTool]. [service], `peerAsks` and
  /// `rateLimiter` are the instances every peer tool shares.
  MessageAgentInSpaceTool({
    required this._spaces,
    required this._agents,
    required this._messaging,
    required this._rateLimiter,
    required TicketWorkflowService service,
    required this._peerAsks,
  }) : _gate = PeerDelegationGate(service: service);

  final SpaceControlPort _spaces;
  final AgentRepository _agents;
  final MessagingRepository _messaging;
  final PairRateLimiter _rateLimiter;
  final PeerDelegationGate _gate;
  final PeerAskService _peerAsks;

  @override
  String get name => 'message_agent_in_space';

  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.runStart,
    ActionClass.processSpawn,
  };

  /// Not for scripts: it starts another agent run.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Posts a message from you to an agent in a conversation of a space '
      'and wakes that agent there, so it works in that space with its '
      'repositories and history. The person this run acts for must be able '
      'to post in the space, and the agent must sit in it (update_space '
      'seats one). The message is shown as yours, not as the person\'s, and '
      'the run it starts acts for nobody: it cannot change Control Center '
      'itself. Does not wait for a reply; read the conversation later with '
      'get_messages. The person is asked to approve. For an agent you only '
      'want an answer from, use ask_agent instead.';

  @override
  String get resultNote =>
      'JSON {space_id, conversation_id, message_id, recipient_agent_id, '
      'delivery_status: "woken" | "queued_behind_run" | "refused", '
      'delivery_kind?}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'target_conversation_id': {
        'type': 'string',
        'description':
            'The conversation to post in (see get_space, or '
            'create_conversation for a new one).',
      },
      'to_agent_id': {
        'type': 'string',
        'description': 'The agent to wake; it must sit in that space.',
      },
      'message': {
        'type': 'string',
        'description':
            'What you ask of it, complete on its own: it does not see this '
            'conversation.',
      },
      'from_agent_id': {
        'type': 'string',
        'description': 'Set by Control Center to you (the sender).',
      },
    },
    'required': [
      'workspace_id',
      'target_conversation_id',
      'to_agent_id',
      'message',
    ],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final conversationId = arguments['target_conversation_id'];
    final workspaceId = arguments['workspace_id'];
    final toAgentId = arguments['to_agent_id'];
    final person = scope?.actingUserId;
    if (conversationId is! String ||
        workspaceId is! String ||
        toAgentId is! String ||
        person == null) {
      return null;
    }
    try {
      final conversation = await _spaces.readableConversation(
        workspaceId: workspaceId,
        userId: person,
        conversationId: conversationId,
      );
      final space = await _spaces.readableSpace(
        workspaceId: workspaceId,
        userId: person,
        spaceId: conversation.spaceId,
      );
      final agent = await _agents.getById(workspaceId, toAgentId);
      return ApprovalPayload(
        title: 'Start ${agent?.name ?? 'an agent'} working in "${space.name}"?',
        detail:
            'The agent wants to post a message in the conversation '
            '"${conversation.title}" and wake ${agent?.name ?? toAgentId} '
            'there. That starts a run, which spends.',
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final conversationId = call.string('target_conversation_id');
    final toAgentId = call.string('to_agent_id');
    final message = call.arguments['message'];
    if (conversationId == null) {
      return CallResult.error(
        McpTool.missingArgument('target_conversation_id'),
      );
    }
    if (toAgentId == null) {
      return CallResult.error(McpTool.missingArgument('to_agent_id'));
    }
    if (message is! String || message.trim().isEmpty) {
      return CallResult.error(McpTool.missingArgument('message'));
    }
    final tooLong = peerMessageSizeRefusal(message, label: 'message');
    if (tooLong != null) {
      return CallResult.error(tooLong);
    }
    final fromAgentId = call.string('from_agent_id');
    if (fromAgentId == null) {
      return CallResult.error(
        'message_agent_in_space is called by an agent run.',
      );
    }
    final person = call.person!;
    final ws = call.workspaceId;
    final String spaceId;
    try {
      final conversation = await _spaces.readableConversation(
        workspaceId: ws,
        userId: person,
        conversationId: conversationId,
      );
      if (conversation.isArchived) {
        return CallResult.error(
          'That conversation is archived. Reopen it with '
          'update_conversation, or create a new one.',
        );
      }
      spaceId = conversation.spaceId;
    } on AppException {
      return CallResult.error(
        ControlPlaneTool.unknown('conversation', conversationId),
      );
    }
    await _spaces.checkSpacePermission(
      workspaceId: ws,
      userId: person,
      spaceId: spaceId,
      permission: 'post',
    );
    final seated = (await _messaging.getParticipants(ws, spaceId)).any(
      (p) =>
          p.participantType == PrincipalType.agent &&
          p.principalId == toAgentId,
    );
    final recipient = seated ? await _agents.getById(ws, toAgentId) : null;
    if (recipient == null) {
      return CallResult.error(
        'Agent "$toAgentId" does not sit in that space. Seat it with '
        'update_space (add_agent_ids) first.',
      );
    }
    if (toAgentId == fromAgentId) {
      return CallResult.error('You cannot wake yourself in another space.');
    }
    final caller = PeerCaller.of(
      call.arguments,
      McpCallContext(scope: call.scope),
      agentKey: 'from_agent_id',
    );
    final readOnly = caller.readOnlyRefusal(_peerAsks);
    if (readOnly != null) {
      return peerRefusalResult(readOnly);
    }
    // Every guard before any side effect, as for send_to_agent.
    final chain = await _peerAsks.chainOf(
      ws,
      fromAgentId,
      runId: caller.runId,
      conversationId: caller.conversationId,
    );
    final refusal = await _gate.refusal(
      workspaceId: ws,
      fromAgentId: fromAgentId,
      recipientId: toAgentId,
      chain: chain,
      spaceId: spaceId,
    );
    if (refusal != null) {
      return peerRefusalResult(refusal);
    }
    if (!_rateLimiter.tryAcquire(fromAgentId, toAgentId, DateTime.now())) {
      return peerRefusalResult(
        PeerAskRefusal(
          PeerGateRefusals.rateLimited,
          'Rate limited: too many messages from you to "${recipient.name}" '
          'in a short window. Wait before sending again.',
        ),
      );
    }
    final messageId = await _messaging.sendMessage(
      workspaceId: ws,
      spaceId: spaceId,
      conversationId: conversationId,
      content: message,
      senderId: fromAgentId,
      senderType: 'agent',
    );
    final receipt = await _peerAsks.deliver(
      workspaceId: ws,
      spaceId: spaceId,
      conversationId: conversationId,
      recipientAgentId: toAgentId,
      payload: message,
      messageId: messageId,
      chain: chain.extendedBy(fromAgentId),
      senderAgentId: fromAgentId,
      senderName: (await _agents.getById(ws, fromAgentId))?.name,
      senderRunId: caller.runId,
      senderConversationId: caller.conversationId,
    );
    final delivery = peerDeliveryStatus(receipt);
    return CallResult.success(
      jsonEncode({
        'space_id': spaceId,
        'conversation_id': conversationId,
        'message_id': messageId,
        'recipient_agent_id': toAgentId,
        'delivery_status': delivery.status,
        'delivery_kind': ?delivery.kind,
      }),
    );
  }
}
