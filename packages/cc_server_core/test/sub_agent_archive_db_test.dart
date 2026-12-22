import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show AgentBusRefusedException, ChildConversationRefusedException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_admission.dart'
    show WakeStateReasons;
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_infra/src/dispatch/sub_agent_service.dart';
import 'package:cc_infra/src/dispatch/wake_queue_service.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/seed_spaces.dart';
import 'helpers/test_database.dart';

const _ws = 'ws-1';
const _root = 'conv-1';
const _space = 'space-1';

/// The archive of a conversation tree over the real tables: the service
/// ([SubAgentService.setTreeArchived]) and the table
/// ([DaoConversationRepository.archiveTree]) each refuse a child alone; the
/// tree is archived as one, its live runs are stopped as archived (never as
/// a person's stop), its wakes end, a child that never ran is idle with its
/// brief unread and its parent told, a spawn into it is refused, and a
/// reopen restores it.
void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoConversationRepository conversations;
  late DaoAgentMessageRepository agentMessages;
  late DaoWakeRepository wakes;
  late DaoAgentRunLogRepository runLogs;
  late WakeQueueService queue;
  late SubAgentService service;
  late List<String> stoppedRuns;
  late List<String> archivedRuns;
  var now = DateTime.utc(2026, 12, 21, 10);
  var runs = 0;

  final sonnet = RunSettings(adapterId: 'claude-code', modelId: 'sonnet');
  const caller = AgentCaller(
    workspaceId: _ws,
    conversationId: _root,
    runId: 'run-main',
    requestedByUserId: 'user-1',
  );

  Future<void> startRun(String id, String conversationId) => runLogs.upsert(
    AgentRunLog(
      id: id,
      runRole: RunRole.agent,
      workspaceId: _ws,
      spaceId: _space,
      conversationId: conversationId,
      startedAt: now,
      status: RunStatus.running,
      requestedByUserId: 'user-1',
    ),
  );

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, _ws);
    await seedConversation(dbs.of(_ws), _root, spaceId: _space);
    conversations = DaoConversationRepository(dbs);
    agentMessages = DaoAgentMessageRepository(dbs);
    wakes = DaoWakeRepository(dbs, clock: () => now);
    runLogs = DaoAgentRunLogRepository(dbs);
    stoppedRuns = [];
    archivedRuns = [];
    runs = 0;
    final bus = DomainEventBus();
    queue = WakeQueueService(
      wakes: wakes,
      runLedger: runLogs,
      eventBus: bus,
      clock: () => now,
      timerFactory: (_, _) => _NoTimer(),
      nonce: () => 'nonce1',
      ports: WakeQueuePorts(
        workspaceActive: (ws) async => ws == _ws,
        conversationSpace: (ws, conv) async => (await conversations.getById(
          workspaceId: ws,
          conversationId: conv,
        ))?.spaceId,
        isChild: (ws, conv) async =>
            (await conversations.getById(
              workspaceId: ws,
              conversationId: conv,
            ))?.isChild ??
            false,
        targetRefusal: (ws, conv, role) async {
          final c = await conversations.getById(
            workspaceId: ws,
            conversationId: conv,
          );
          return c == null || c.isArchived
              ? WakeStateReasons.conversationArchived
              : null;
        },
        isMember: (ws, user) async => true,
        takenOver: (ws, space) async => false,
        budgetBlocked: (ws) async => false,
        liveSessions: (_) => const [],
        hasLiveRun: (ws, conv, role) async => false,
        dispatch: (run) async {
          final id = 'run-${++runs}';
          await startRun(id, run.conversationId);
          return id;
        },
        postSystemRow:
            ({
              required String workspaceId,
              required String spaceId,
              required String conversationId,
              required String content,
              required Map<String, Object?> metadata,
            }) async {},
      ),
    );
    service = SubAgentService(
      conversations: conversations,
      spaceTrees: conversations,
      messages: agentMessages,
      feed: DaoMessagingRepository(dbs),
      runLogs: runLogs,
      runDigests: runLogs.runDigests,
      wakeQueue: () => queue,
      settingsOf: (ws, conv) async => sonnet,
      modelAvailable: (ws, settings) async => true,
      budgetBlocked: (ws) async => false,
      stopRun: (ws, runId) async => stoppedRuns.add(runId),
      stopRunArchived: (ws, runId) async => archivedRuns.add(runId),
      eventBus: bus,
      limits: const AgentBusLimits(
        maxChildrenPerRoot: 4,
        maxRunningPerParent: 2,
      ),
      clock: () => now,
    );
    queue
      ..registerGuard(service)
      ..registerSettledHandler(service.onWakeSettled);
    await queue.start();
    await startRun('run-main', _root);
  });

  tearDown(() async {
    await service.dispose();
    await queue.stop();
    await dbs.closeAll();
    await global.close();
  });

  Matcher refusedChild() => throwsA(
    isA<ChildConversationRefusedException>().having(
      (e) => e.code,
      'kind',
      ChildConversationRefusedException.childArchiveKind,
    ),
  );

  test('archives the tree as one at both seams, stops its runs as archived '
      'and ends its wakes; a reopen restores it', () async {
    final a = await service.spawn(
      caller,
      const SpawnAgentRequest(title: 'A', task: 'Look at A'),
    );
    await service.spawn(
      caller,
      const SpawnAgentRequest(title: 'B', task: 'Look at B'),
    );
    final c = await service.spawn(
      caller,
      const SpawnAgentRequest(title: 'C', task: 'Look at C'),
    );
    expect(c.queued, isTrue);

    // A child alone, at the service and at the table.
    await expectLater(
      service.setTreeArchived(
        workspaceId: _ws,
        conversationId: a.child.id,
        archived: true,
        withSpace: false,
      ),
      refusedChild(),
    );
    await expectLater(
      conversations.archiveTree(
        workspaceId: _ws,
        rootConversationId: a.child.id,
      ),
      refusedChild(),
    );

    final ids = await service.setTreeArchived(
      workspaceId: _ws,
      conversationId: _root,
      archived: true,
      withSpace: false,
    );
    expect(ids, hasLength(4));
    final tree = await conversations.treeOf(
      workspaceId: _ws,
      rootConversationId: _root,
    );
    expect(tree.every((t) => t.isArchived), isTrue);
    for (final child in tree.where((t) => t.isChild)) {
      expect(child.subAgentState, SubAgentState.idle, reason: child.title);
    }
    expect(archivedRuns, unorderedEquals(['run-main', 'run-1', 'run-2']));
    expect(stoppedRuns, isEmpty);
    expect(
      await wakes.listForConversation(
        _ws,
        c.child.id,
        states: const {WakeState.pending, WakeState.held, WakeState.claimed},
      ),
      isEmpty,
    );
    // C never ran: its brief is unread, and its parent has the report.
    expect(
      await agentMessages.undeliveredFor(
        workspaceId: _ws,
        toConversationId: c.child.id,
      ),
      hasLength(1),
    );
    final reports = await agentMessages.undeliveredFor(
      workspaceId: _ws,
      toConversationId: _root,
      fromConversationId: c.child.id,
    );
    expect(reports.single.body, contains('did not start'));
    // Nothing is added to it.
    await expectLater(
      service.spawn(
        caller,
        const SpawnAgentRequest(title: 'D', task: 'Look at D'),
      ),
      throwsA(isA<AgentBusRefusedException>()),
    );

    now = now.add(const Duration(minutes: 1));
    await service.setTreeArchived(
      workspaceId: _ws,
      conversationId: _root,
      archived: false,
      withSpace: false,
    );
    final reopened = await conversations.treeOf(
      workspaceId: _ws,
      rootConversationId: _root,
    );
    expect(reopened, hasLength(4));
    expect(reopened.any((t) => t.isArchived), isFalse);
  });
}

class _NoTimer implements Timer {
  @override
  void cancel() {}

  @override
  bool get isActive => false;

  @override
  int get tick => 0;
}
