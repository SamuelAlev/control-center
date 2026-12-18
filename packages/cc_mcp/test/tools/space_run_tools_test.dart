import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/messaging/domain/ports/run_control_port.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_control_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/peer_delegation_guards.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_infra/cc_infra.dart' show PeerAskService;
import 'package:cc_mcp/cc_mcp.dart';
import 'package:test/test.dart';

final _t = DateTime.utc(2026);

AgentRunLog _run(String id, {String? person}) => AgentRunLog(
  id: id,
  agentId: 'agent-2',
  workspaceId: 'ws1',
  conversationId: 'c1',
  spaceId: 's1',
  startedAt: _t,
  status: RunStatus.running,
  requestedByUserId: person,
);

class _Runs implements RunControlPort {
  final calls = <String>[];
  final runs = <String, AgentRunLog>{'r1': _run('r1', person: 'bob')};
  bool pausable = true;

  @override
  Future<List<AgentRunLog>> activeRuns({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async {
    if (spaceId != 's1') {
      throw const WorkspaceMismatchException('elsewhere');
    }
    return runs.values.toList();
  }

  @override
  Future<int> activeRunCount({
    required String workspaceId,
    required String spaceId,
  }) async => runs.length;

  @override
  Future<AgentRunLog> readableRun({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async =>
      (workspaceId == 'ws1' ? runs[runId] : null) ??
      (throw const WorkspaceMismatchException('elsewhere'));

  @override
  Future<void> stop({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async => calls.add('stop $runId as $userId');

  @override
  Future<bool> pause({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async {
    calls.add('pause $runId');
    return pausable;
  }

  @override
  Future<bool> resume({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async {
    calls.add('resume $runId');
    return true;
  }
}

class _Spaces implements SpaceControlPort {
  bool mayPost = true;

  @override
  Future<Conversation> readableConversation({
    required String workspaceId,
    required String userId,
    required String conversationId,
  }) async => conversationId == 'c1'
      ? Conversation(
          id: 'c1',
          workspaceId: 'ws1',
          spaceId: 's1',
          title: 'Cut 1.2',
          createdAt: _t,
          updatedAt: _t,
        )
      : throw const WorkspaceMismatchException('elsewhere');

  @override
  Future<Space> readableSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async => Space(id: spaceId, name: 'Release', createdAt: _t, updatedAt: _t);

  @override
  Future<void> checkSpacePermission({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String permission,
  }) async {
    if (!mayPost) {
      throw const WorkspaceMismatchException('You may not post here');
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

class _Messaging implements MessagingRepository {
  final sent = <String>[];

  @override
  Future<List<SpaceParticipant>> getParticipants(
    String workspaceId,
    String spaceId,
  ) async => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #sendMessage) {
      sent.add('sent');
    }
    throw UnimplementedError('${invocation.memberName}');
  }
}

class _NoAgents implements AgentRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

class _NoTickets implements TicketWorkflowService {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

class _NoPeers implements PeerAskService {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

const _alice = McpCallScope(
  workspaceId: 'ws1',
  agentId: 'agent-1',
  conversationId: 'c-own',
  spaceId: 's-own',
  attested: true,
  runLogId: 'r-own',
  actingUserId: 'alice',
);
const _nobody = McpCallScope(
  workspaceId: 'ws1',
  agentId: 'agent-1',
  attested: true,
  runLogId: 'r-own',
);

Future<CallResult> _call(
  McpTool tool,
  Map<String, dynamic> args, {
  McpCallScope scope = _alice,
}) => tool.callForRun({'workspace_id': 'ws1', ...args}, scope);

String _text(CallResult result) => result.content.first.text;
Map<String, dynamic> _json(CallResult result) {
  expect(result.isError, isFalse, reason: _text(result));
  return jsonDecode(_text(result)) as Map<String, dynamic>;
}

void main() {
  late _Runs runs;
  setUp(() => runs = _Runs());

  test(
    'classes: stopping and pausing change, resuming and messaging start',
    () {
      expect(StopRunTool(runs: runs).actionClasses, {
        ActionClass.controlPlaneWrite,
      });
      expect(PauseRunTool(runs: runs).actionClasses, {
        ActionClass.controlPlaneWrite,
      });
      expect(ResumeRunTool(runs: runs).actionClasses, {ActionClass.runStart});
      expect(ResumeRunTool(runs: runs).scriptCallable, isFalse);
      expect(ListRunsTool(runs: runs).actionClasses, isEmpty);
    },
  );

  test(
    'list_runs shows the runs of a readable space, never who asked',
    () async {
      final out = _json(
        await _call(ListRunsTool(runs: runs), {'space_id': 's1'}),
      );
      final run = (out['runs'] as List).single as Map;
      expect(run['run_id'], 'r1');
      expect(run['started_by_person'], isTrue);
      expect(jsonEncode(out), isNot(contains('bob')));
    },
  );

  test('list_runs on an unreadable space reads as a missing one', () async {
    final result = await _call(ListRunsTool(runs: runs), {'space_id': 'x'});
    expect(_text(result), 'No space "x" in this workspace.');
  });

  test('stop, pause and resume act as the person', () async {
    _json(await _call(StopRunTool(runs: runs), {'run_id': 'r1'}));
    expect(
      _json(await _call(PauseRunTool(runs: runs), {'run_id': 'r1'}))['paused'],
      isTrue,
    );
    expect(
      _json(
        await _call(ResumeRunTool(runs: runs), {'run_id': 'r1'}),
      )['resumed'],
      isTrue,
    );
    expect(runs.calls, ['stop r1 as alice', 'pause r1', 'resume r1']);
  });

  test('a run that cannot pause says to stop it instead', () async {
    runs.pausable = false;
    final out = _json(await _call(PauseRunTool(runs: runs), {'run_id': 'r1'}));
    expect(out['paused'], isFalse);
    expect(out['note'], contains('stop_run'));
  });

  test('never the run that is calling', () async {
    runs.runs['r-own'] = _run('r-own');
    for (final tool in <McpTool>[
      StopRunTool(runs: runs),
      PauseRunTool(runs: runs),
      ResumeRunTool(runs: runs),
    ]) {
      expect((await _call(tool, {'run_id': 'r-own'})).isError, isTrue);
    }
    expect(runs.calls, isEmpty);
  });

  test(
    'an unknown or foreign run reads as missing; nobody is refused',
    () async {
      final missing = await _call(StopRunTool(runs: runs), {'run_id': 'nope'});
      expect(_text(missing), 'No run "nope" in this workspace.');
      final nobody = await _call(StopRunTool(runs: runs), {
        'run_id': 'r1',
      }, scope: _nobody);
      expect(_text(nobody), ActionGuardService.kRequesterRequiredReason);
      expect(runs.calls, isEmpty);
    },
  );

  test('the stop card names the agent and what stopping means', () async {
    final card = await StopRunTool(
      runs: runs,
    ).describeForApproval({'workspace_id': 'ws1', 'run_id': 'r1'}, _alice);
    expect(card!.title, 'Stop a run of agent agent-2?');
    expect(card.isDestructive, isTrue);
    expect(
      await StopRunTool(
        runs: runs,
      ).describeForApproval({'workspace_id': 'ws1', 'run_id': 'nope'}, _alice),
      isNull,
    );
  });

  group('message_agent_in_space', () {
    late _Spaces spaces;
    late _Messaging messaging;
    late MessageAgentInSpaceTool tool;
    setUp(() {
      spaces = _Spaces();
      messaging = _Messaging();
      tool = MessageAgentInSpaceTool(
        spaces: spaces,
        agents: _NoAgents(),
        messaging: messaging,
        rateLimiter: PairRateLimiter(),
        service: _NoTickets(),
        peerAsks: _NoPeers(),
      );
    });

    Map<String, dynamic> args([Map<String, dynamic> over = const {}]) => {
      'target_conversation_id': 'c1',
      'to_agent_id': 'agent-2',
      'message': 'Please cut the release.',
      'from_agent_id': 'agent-1',
      ...over,
    };

    test('starts a run, spawns work and is not for scripts', () {
      expect(tool.actionClasses, {
        ActionClass.runStart,
        ActionClass.processSpawn,
      });
      expect(tool.scriptCallable, isFalse);
      expect(tool.requiresRunGrant, isTrue);
    });

    test('a run that acts for nobody is refused', () async {
      final result = await _call(tool, args(), scope: _nobody);
      expect(_text(result), ActionGuardService.kRequesterRequiredReason);
    });

    test('a conversation the person cannot read reads as missing', () async {
      final result = await _call(
        tool,
        args({'target_conversation_id': 'hidden'}),
      );
      expect(_text(result), 'No conversation "hidden" in this workspace.');
    });

    test(
      'a person who may not post there is refused, nothing posted',
      () async {
        spaces.mayPost = false;
        final result = await _call(tool, args());
        expect(result.isError, isTrue);
        expect(messaging.sent, isEmpty);
      },
    );

    test('an agent that does not sit in the space is refused', () async {
      final result = await _call(tool, args());
      expect(_text(result), contains('does not sit in that space'));
      expect(messaging.sent, isEmpty);
    });

    test('an empty message is refused', () async {
      expect((await _call(tool, args({'message': ' '}))).isError, isTrue);
    });
  });

  // Mode is part of the port's surface the fakes stand in for.
  test(
    'modes parse by name',
    () => expect(Mode.values.asNameMap()['chat'], Mode.chat),
  );
}
