import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/agent_run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_server_core/src/runtime/server_wake_queue_wiring.dart';
import 'package:test/test.dart';

/// `ServerRunQueues.newestRunStoppedByPerson`, which the wake queue asks
/// before it lets a wake for a conversation's agent in: true only while the
/// agent's newest run of the conversation is one a person stopped.
void main() {
  late List<AgentRunLog> runs;

  AgentRunLog run(
    String id, {
    required int minute,
    RunEndReason? endReason,
    RunRole runRole = RunRole.agent,
    AgentRunRole role = AgentRunRole.main,
  }) => AgentRunLog(
    id: id,
    workspaceId: 'ws',
    conversationId: 'conv',
    runRole: runRole,
    role: role,
    startedAt: DateTime.utc(2026, 12, 21, 9, minute),
    completedAt: DateTime.utc(2026, 12, 21, 9, minute, 30),
    status: RunStatus.completed,
    endReason: endReason,
  );

  Future<bool> stopped({bool child = false}) =>
      ServerRunQueues.newestRunStoppedByPerson(
        _Runs(() => runs),
        _Conversations(child: child),
        'ws',
        'conv',
        RunRole.agent,
      );

  test(
    "the newest run of the conversation's agent was stopped by a person",
    () async {
      runs = [
        run('r1', minute: 1, endReason: RunEndReason.completed),
        run('r2', minute: 2, endReason: RunEndReason.stoppedByUser),
      ];
      expect(await stopped(), isTrue);
    },
  );

  test('a newer run (the person wrote again) clears it', () async {
    runs = [
      run('r1', minute: 1, endReason: RunEndReason.stoppedByUser),
      run('r2', minute: 2, endReason: RunEndReason.completed),
    ];
    expect(await stopped(), isFalse);
  });

  test(
    "a lane subagent's run and the checker's are not the root agent's",
    () async {
      runs = [
        run('r1', minute: 1, endReason: RunEndReason.stoppedByUser),
        run(
          'native-child',
          minute: 2,
          endReason: RunEndReason.completed,
          role: AgentRunRole.sub,
        ),
        run(
          'scout-run',
          minute: 3,
          endReason: RunEndReason.completed,
          runRole: RunRole.checker,
        ),
      ];
      expect(await stopped(), isTrue);
    },
  );

  test(
    "in a child conversation its own sub-agent runs are its agent's",
    () async {
      runs = [
        run('r1', minute: 1, endReason: RunEndReason.stoppedByUser),
        run(
          'child-turn',
          minute: 2,
          endReason: RunEndReason.completed,
          role: AgentRunRole.sub,
        ),
      ];
      expect(await stopped(), isTrue, reason: 'a root ignores sub runs');
      expect(await stopped(child: true), isFalse);
    },
  );

  test('no run, or a run that ended otherwise, holds nothing', () async {
    runs = [];
    expect(await stopped(), isFalse);
    runs = [run('r1', minute: 1, endReason: RunEndReason.serverStopped)];
    expect(await stopped(), isFalse);
  });

  group('a wake target in an archived space', () {
    Future<String?> refusal(String? own, {DateTime? archivedAt}) =>
        ServerRunQueues.spaceArchivedFirst(
          own,
          _Conversations(child: false),
          _Spaces(archivedAt),
          'ws',
          'conv',
        );

    test('waits (space_archived), even over a settings refusal the restore '
        'may change', () async {
      final archived = DateTime.utc(2026);
      expect(await refusal(null, archivedAt: archived), 'space_archived');
      expect(
        await refusal('run_settings_unavailable', archivedAt: archived),
        'space_archived',
      );
      expect(
        await refusal('run_settings_missing', archivedAt: archived),
        'space_archived',
      );
    });

    test('a gone or archived conversation keeps its own refusal; an open '
        'space adds none', () async {
      final archived = DateTime.utc(2026);
      expect(
        await refusal('agent_deleted', archivedAt: archived),
        'agent_deleted',
      );
      expect(
        await refusal('conversation_archived', archivedAt: archived),
        'conversation_archived',
      );
      expect(await refusal(null), isNull);
      expect(
        await refusal('run_settings_unavailable'),
        'run_settings_unavailable',
      );
    });
  });
}

class _Spaces implements MessagingRepository {
  _Spaces(this.archivedAt);

  final DateTime? archivedAt;

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async =>
      Space(
        id: spaceId,
        workspaceId: workspaceId,
        name: spaceId,
        archivedAt: archivedAt,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Conversations implements ConversationRepository {
  _Conversations({required this.child});

  final bool child;

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async => Conversation(
    id: conversationId,
    workspaceId: workspaceId,
    spaceId: 'space',
    title: 'Scout',
    parentConversationId: child ? 'root' : null,
    spawnDepth: child ? 1 : 0,
    subAgentState: child ? SubAgentState.idle : null,
    task: child ? 'Look around.' : null,
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Runs implements AgentRunLogRepository {
  _Runs(this._rows);

  final List<AgentRunLog> Function() _rows;

  @override
  Stream<List<AgentRunLog>> watchByConversation(
    String workspaceId,
    String conversationId,
  ) => Stream.value(_rows());

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
