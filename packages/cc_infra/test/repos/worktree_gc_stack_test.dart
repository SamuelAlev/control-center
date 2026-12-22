import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/ports/pr_worktree_port.dart';
import 'package:cc_domain/core/domain/ports/repo_workspace_provisioner_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_infra/src/repos/worktree_gc_listener.dart';
import 'package:test/test.dart';

void main() {
  test("a closed child's overlays go once no run of it is live", () async {
    final bus = DomainEventBus();
    final provisioner = _Provisioner();
    final runLogs = _RunLogs({'child-1'});
    final closed = Conversation(
      id: 'child-1',
      workspaceId: 'ws-1',
      spaceId: 'review-room',
      title: 'Scout',
      parentConversationId: 'root-open',
      spawnDepth: 1,
      subAgentState: SubAgentState.stopped,
      task: 'Look around.',
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );
    final listener = WorktreeGcListener(
      eventBus: bus,
      provisioner: provisioner,
      prWorktrees: _PrWorktrees(),
      conversations: _Conversations([_conversation('root-open'), closed]),
      runLogs: runLogs,
    )..start();
    Future<void> pump() async {
      for (var i = 0; i < 10; i++) {
        await Future<void>.delayed(Duration.zero);
      }
    }

    bus.publish(
      ChildConversationStateChanged(
        workspaceId: 'ws-1',
        conversationId: 'child-1',
        parentConversationId: 'root-open',
        state: SubAgentState.stopped,
        occurredAt: DateTime.utc(2026),
      ),
    );
    await pump();
    expect(provisioner.overlaysRemoved, isEmpty);

    runLogs.live.clear();
    for (final id in const ['root-open', 'child-1']) {
      bus.publish(
        AgentRunSettled(
          role: RunRole.agent,
          workspaceId: 'ws-1',
          spaceId: 'review-room',
          conversationId: id,
          runId: 'run-1',
          status: RunStatus.completed,
          endReason: RunEndReason.stoppedByUser,
          costMicros: 0,
          limitResetsAt: null,
          wakeIds: const [],
          requestedByUserId: 'user-1',
          wakeReason: null,
          occurredAt: DateTime.utc(2026),
        ),
      );
    }
    await pump();
    expect(provisioner.overlaysRemoved, ['review-room/child-1']);
    listener.dispose();
  });
}

class _RunLogs implements AgentRunLogRepository {
  _RunLogs(this.live);

  /// The conversations with a live run.
  final Set<String> live;

  @override
  Future<List<AgentRunLog>> activeByConversation(
    String workspaceId,
    String conversationId,
  ) async => [
    if (live.contains(conversationId))
      AgentRunLog(
        id: 'run-1',
        workspaceId: workspaceId,
        conversationId: conversationId,
        startedAt: DateTime.utc(2026),
        status: RunStatus.running,
      ),
  ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Conversation _conversation(String id, {bool archived = false}) => Conversation(
  id: id,
  workspaceId: 'ws-1',
  spaceId: 'review-room',
  title: id,
  status: archived ? ConversationStatus.archived : ConversationStatus.active,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

class _Conversations implements ConversationRepository {
  _Conversations(this.roots);

  final List<Conversation> roots;
  final asked = <bool>[];
  final rowsArchived = <String>[];

  @override
  Future<List<Conversation>> listForSpace({
    required String workspaceId,
    required String spaceId,
    bool rootsOnly = false,
  }) async {
    asked.add(rootsOnly);
    return roots;
  }

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async => roots.where((c) => c.id == conversationId).firstOrNull;

  @override
  Future<List<String>> archiveTree({
    required String workspaceId,
    required String rootConversationId,
  }) async {
    rowsArchived.add(rootConversationId);
    return [rootConversationId];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Provisioner implements RepoWorkspaceProvisionerPort {
  final List<String> released = [];
  final List<String> overlaysRemoved = [];

  @override
  Future<void> removeConversationOverlays({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
  }) async {
    overlaysRemoved.add('$spaceId/$conversationId');
  }

  @override
  Future<void> releaseSpace({
    required String workspaceId,
    required String spaceId,
  }) async {
    released.add(spaceId);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PrWorktrees implements PrWorktreePort {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
