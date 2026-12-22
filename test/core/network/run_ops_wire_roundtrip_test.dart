import 'dart:io';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart'
    show
        JsonRpcRequest,
        RunSettingsMissingException,
        TicketAiStartRefusedException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/value_objects/run_cost.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/governance/domain/services/budget_governance_service.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show TicketAiStartResult, TicketAiStartService;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_server_core/src/catalog/agent_run_history_ops.dart';
import 'package:cc_server_core/src/catalog/budget_ops.dart';
import 'package:cc_server_core/src/catalog/ticket_ai_start_ops.dart';
import 'package:cc_server_core/src/rpc_exception_mapper.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// `tickets.startWithAi`, `agent_run_log.page` and `budget.*` end to end:
/// the server's real ops (and its real exception mapper) answer over the
/// in-process RPC space, and the real `cc_data` clients read the answers, so
/// a key or refusal kind that drifts on one side fails here.
class _InitDispatcher implements RpcDispatcher {
  @override
  Future<Map<String, dynamic>> handleRequest(JsonRpcRequest request) async => {
    'jsonrpc': '2.0',
    'id': request.id,
    'result': <String, dynamic>{
      'protocolVersion': '2025-01-01',
      'capabilities': <String, dynamic>{'tools': <String, dynamic>{}},
    },
  };
}

void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DomainEventBus bus;
  late _Service tickets;
  late RemoteRpcSession session;
  late RemoteRpcClient client;

  setUp(() async {
    // Process-wide: given back in tearDown (bundled suites share it).
    final warned = driftRuntimeOptions.dontWarnAboutMultipleDatabases;
    addTearDown(
      () => driftRuntimeOptions.dontWarnAboutMultipleDatabases = warned,
    );
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    global = GlobalDatabase.forTesting(NativeDatabase.memory());
    dbs = WorkspaceDatabaseManager(
      dataDir: Directory.systemTemp.path,
      global: global,
      executorFactory: (_) => NativeDatabase.memory(),
    );
    await global.workspaceRegistryDao.upsertWorkspace(
      WorkspacesTableCompanion(
        id: const Value('ws1'),
        name: const Value('WS One'),
        createdAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
    await dbs.create('ws1');
    bus = DomainEventBus();
    tickets = _Service();
    final runLogs = DaoAgentRunLogRepository(dbs);
    final budget = buildBudgetOps(
      governance: BudgetGovernanceService(
        budgetRepository: DaoBudgetPolicyRepository(dbs),
        spendReader: runLogs,
      ),
      eventBus: bus,
    );
    final ops = [
      ...budget.ops,
      ...buildAgentRunHistoryOps(
        runs: runLogs,
        conversations: _Conversations(),
        requireSpace: (_, _, _) async {},
        hiddenSpaces: (_, _) async => const {},
      ),
      ...buildTicketAiStartOps(
        tickets: TicketAiStartGate(
          tickets: _Tickets(),
          service: tickets,
          requireSpacePost: (_, _, _) async {},
          mayViewTicket: (_, _, _) async => true,
        ),
      ),
    ];
    final (serverChannel, clientChannel) = InProcessRpcChannel.pair();
    session = RemoteRpcSession(
      deviceId: 'dev-1',
      userId: 'user-1',
      space: serverChannel,
      dispatcher: _InitDispatcher(),
      capability: SessionCapability.fullClient,
      workspaceResolver: (_) async => const [(id: 'ws1', name: 'WS One')],
      repoOps: RepoOpDispatcher(
        registry: RepoOpRegistry(ops, catalogVersion: 1),
        mapException: mapAppExceptionToRpc,
        resolveRole: (_, _) async => WorkspaceRole.admin,
      ),
      watchQueries: WatchQueryRegistry(budget.watches),
    );
    await session.start();
    client = RemoteRpcClient(clientChannel)
      ..activeWorkspaceId = 'ws1'
      ..start();
    await client.initialize();
  });

  tearDown(() async {
    await client.close();
    await session.stop();
    bus.dispose();
    await dbs.closeAll();
    await global.close();
  });

  group('tickets.startWithAi', () {
    test('a start returns its conversation', () async {
      expect(
        await RemoteTicketRepository(client).startWithAi('ws1', 't-1'),
        'conv-t-1',
      );
    });

    test(
      'a refusal arrives as its kind, with the existing conversation',
      () async {
        tickets
          ..refusal = TicketAiStart.alreadyStartedKind
          ..existing = 'conv-old';
        await expectLater(
          RemoteTicketRepository(client).startWithAi('ws1', 't-1'),
          throwsA(
            isA<TicketAiStartRefusedException>()
                .having((e) => e.code, 'code', TicketAiStart.alreadyStartedKind)
                .having((e) => e.conversationId, 'conversationId', 'conv-old'),
          ),
        );
      },
    );

    test('a workspace with no model arrives as run_settings_missing', () async {
      tickets.refusal = TicketAiStart.runSettingsMissingKind;
      await expectLater(
        RemoteTicketRepository(client).startWithAi('ws1', 't-1'),
        throwsA(isA<RunSettingsMissingException>()),
      );
    });
  });

  test('agent_run_log.page carries a run and its filters both ways', () async {
    final runs = DaoAgentRunLogRepository(dbs);
    await dbs
        .of('ws1')
        .customStatement(
          'INSERT INTO spaces (id, name, workspace_id) '
          "VALUES ('space-1', 'Docs', 'ws1')",
        );
    await dbs
        .of('ws1')
        .customStatement(
          'INSERT INTO conversations (id, workspace_id, space_id) '
          "VALUES ('conv-1', 'ws1', 'space-1')",
        );
    final started = DateTime.utc(2026, 12, 20, 9);
    await runs.upsert(
      AgentRunLog(
        id: 'run-parent',
        workspaceId: 'ws1',
        spaceId: 'space-1',
        conversationId: 'conv-1',
        startedAt: started,
        completedAt: started.add(const Duration(minutes: 1)),
        status: RunStatus.completed,
        adapter: 'cc-harness',
        modelId: 'openai/gpt-5',
      ),
    );
    await runs.upsert(
      AgentRunLog(
        id: 'run-child',
        workspaceId: 'ws1',
        spaceId: 'space-1',
        conversationId: 'conv-1',
        startedAt: started.add(const Duration(seconds: 5)),
        completedAt: started.add(const Duration(seconds: 50)),
        status: RunStatus.error,
        adapter: 'claude-code',
        modelId: 'sonnet',
        effort: 'high',
        parentRunId: 'run-parent',
        endReason: RunEndReason.stoppedByUser,
        cost: const RunCost(inputTokens: 10, costMicros: 1234),
      ),
    );
    final repo = RemoteAgentRunLogRepository(client);

    final page = await repo.page(
      workspaceId: 'ws1',
      adapterId: 'claude-code',
      modelId: 'sonnet',
      status: RunStatus.error.name,
      endReason: RunEndReason.stoppedByUser.wire,
      parentRunId: 'run-parent',
    );
    final child = page.single;
    expect(child.id, 'run-child');
    expect(child.runRole, RunRole.agent.wire);
    expect(child.adapter, 'claude-code');
    expect(child.modelId, 'sonnet');
    expect(child.effort, 'high');
    expect(child.parentRunId, 'run-parent');
    expect(child.endReason, RunEndReason.stoppedByUser.wire);
    expect(child.costMicros, 1234);
    expect(child.conversationId, 'conv-1');

    final first = await repo.page(workspaceId: 'ws1', limit: 1);
    expect(first.map((r) => r.id), ['run-child']);
    final next = await repo.page(
      workspaceId: 'ws1',
      limit: 1,
      beforeRunId: first.last.id,
    );
    expect(next.map((r) => r.id), ['run-parent']);
  });

  test('budget.* sets, reads and watches the same budget', () async {
    final repo = RpcWorkspaceBudgetRepository(client);
    final none = await repo.get(workspaceId: 'ws1');
    expect(none.limitMicros, isNull);
    expect(none.blocked, isFalse);

    final set = await repo.set(
      workspaceId: 'ws1',
      limitMicros: 5000000,
      softThresholdPercent: 70,
      hardStop: true,
    );
    expect(set.limitMicros, 5000000);
    expect(set.softThresholdPercent, 70);
    expect(set.hardStop, isTrue);
    expect(set.spentMicros, 0);

    final read = await repo.get(workspaceId: 'ws1');
    expect(read.limitMicros, 5000000);
    expect(read.monthStart, set.monthStart);

    final watched = await repo.watch(workspaceId: 'ws1').first;
    expect(watched.limitMicros, 5000000);

    final cleared = await repo.set(workspaceId: 'ws1', limitMicros: null);
    expect(cleared.limitMicros, isNull);
    expect(cleared.blocked, isFalse);
  });
}

class _Tickets implements TicketRepository {
  @override
  Future<Ticket?> getById(String workspaceId, String id) async =>
      workspaceId == 'ws1'
      ? Ticket(
          id: id,
          workspaceId: workspaceId,
          title: 'Ticket $id',
          status: TicketStatus.open,
          spaceId: 'space-1',
          createdAt: DateTime.utc(2026, 12),
          updatedAt: DateTime.utc(2026, 12),
        )
      : null;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

class _Service implements TicketAiStartService {
  String? refusal;
  String? existing;

  @override
  Future<TicketAiStartResult> start({
    required String workspaceId,
    required String userId,
    required String ticketId,
    required String? startedByRunId,
  }) async {
    final kind = refusal;
    return kind == null
        ? TicketAiStartResult.started('conv-$ticketId')
        : TicketAiStartResult.refused(kind, conversationId: existing);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

class _Conversations implements ConversationRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}
