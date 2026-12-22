import 'dart:io';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart'
    show
        ChildConversationRefusedException,
        JsonRpcRequest,
        PipelineCapRefusedException;
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show PlanDecisionService, WorkspaceDefaultRunSettings;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_server_core/src/catalog/child_conversation_ops.dart';
import 'package:cc_server_core/src/catalog/pipeline_run_cap_ops.dart';
import 'package:cc_server_core/src/catalog/plan_decision_ops.dart';
import 'package:cc_server_core/src/rpc_exception_mapper.dart';
import 'package:cc_server_core/src/runtime/pipeline_run_cap_store.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// The child conversation ops, the plan decision ops and the pipeline run
/// cap end to end: the server's real ops (over the real tables, with its
/// real exception mapper) answer over the in-process RPC space, and the real
/// `cc_data` clients the desktop and the phone use call them, so an op name,
/// an argument key or a refusal kind that drifts on one side fails here.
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
  late DaoConversationRepository conversations;
  late DaoPlanDocumentRepository plans;
  late DaoMessagingRepository messages;
  late PipelineRunRepositoryImpl runs;
  late _Children children;
  late List<String> dispatched;
  late RemoteRpcSession session;
  late RemoteRpcClient client;

  Future<void> sql(String statement) =>
      dbs.of('ws1').customStatement(statement);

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
    await sql(
      'INSERT INTO spaces (id, name, workspace_id) '
      "VALUES ('space-1', 'Docs', 'ws1')",
    );
    await sql(
      'INSERT INTO conversations (id, workspace_id, space_id, title, mode) '
      "VALUES ('conv-1', 'ws1', 'space-1', 'Release prep', 'plan')",
    );
    await sql(
      'INSERT INTO conversations (id, workspace_id, space_id, title, '
      'parent_conversation_id, spawn_depth, sub_agent_state, task, '
      'title_key) '
      "VALUES ('child-1', 'ws1', 'space-1', 'Scout the callers', 'conv-1', "
      "1, 'running', 'List every caller', 'scout the callers')",
    );

    conversations = DaoConversationRepository(dbs);
    plans = DaoPlanDocumentRepository(dbs);
    messages = DaoMessagingRepository(dbs);
    runs = PipelineRunRepositoryImpl(dbs, global.workspaceRouteDao);
    children = _Children(conversations);
    dispatched = [];

    Future<void> open(String _, String _, String _) async {}
    final plan = buildPlanDecisionOps(
      conversations: conversations,
      plans: plans,
      decisions: PlanDecisionService(
        plans: plans,
        conversations: conversations,
        messages: messages,
        todos: DaoTodoRepository(dbs),
        dispatch:
            ({
              required workspaceId,
              required spaceId,
              required conversationId,
              required prompt,
              required userId,
            }) async {
              dispatched.add('$conversationId $userId');
              return 'run-1';
            },
      ),
      requireSpace: open,
      requireSpaceWrite: open,
      guardSpace: (_, _, _, source) => source,
    );
    final ops = [
      ...buildChildConversationOps(
        conversations: conversations,
        defaults: WorkspaceDefaultRunSettings(
          store: DaoWorkspaceSettingsRepository(dbs),
          activity: DaoUserActivityRepository(dbs),
        ),
        children: children,
        modelAvailable: (_, _) async => true,
        requireSpaceWrite: open,
      ),
      ...plan.ops,
      ...buildPipelineRunCapOps(
        runs: runs,
        caps: WorkspacePipelineRunCapStore(dbs),
        messages: messages,
        resumeHeld: (_, _) async => true,
        requireRun: (_, _, _) async {},
        requireSpace: open,
        reposExposedBy: (_, _) async => const [],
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
      watchQueries: WatchQueryRegistry(plan.watches),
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
    await dbs.closeAll();
    await global.close();
  });

  group('child conversation ops', () {
    test('stopRun and close reach the child as the person', () async {
      final actions = RpcChildConversationActions(client);
      await actions.stopRun(workspaceId: 'ws1', conversationId: 'child-1');
      await actions.close(workspaceId: 'ws1', conversationId: 'child-1');
      expect(children.calls, ['stop child-1 user-1', 'close child-1 user-1']);
    });

    test('a root arrives as conversation_not_child on both', () async {
      final actions = RpcChildConversationActions(client);
      for (final call in [actions.stopRun, actions.close]) {
        await expectLater(
          call(workspaceId: 'ws1', conversationId: 'conv-1'),
          throwsA(
            isA<ChildConversationRefusedException>().having(
              (e) => e.code,
              'code',
              ChildConversationRefusedException.notChildKind,
            ),
          ),
        );
      }
      expect(children.calls, isEmpty);
    });
  });

  group('plan ops', () {
    PlanDocument planOf(String id, String conversationId) => PlanDocument(
      id: id,
      workspaceId: 'ws1',
      conversationId: conversationId,
      goal: 'Ship the importer',
      graph: const PlanGraph(
        nodes: [
          PlanNode(key: 'a', title: 'Parse', type: PlanNodeType.work),
          PlanNode(
            key: 'b',
            title: 'Import',
            type: PlanNodeType.work,
            dependsOn: ['a'],
          ),
        ],
      ),
      createdAt: DateTime.utc(2026, 12, 21),
      updatedAt: DateTime.utc(2026, 12, 21),
    );

    test('planById carries the plan of its own conversation only', () async {
      await plans.upsert(planOf('plan-1', 'conv-1'));
      final repo = RpcPlanRepository(client);
      final plan = await repo
          .watchById(
            workspaceId: 'ws1',
            conversationId: 'conv-1',
            planId: 'plan-1',
          )
          .firstWhere((p) => p != null);
      expect(plan!.goal, 'Ship the importer');
      expect(plan.status, PlanDocumentStatus.proposed);
      expect(plan.graph.nodes.last.dependsOn, ['a']);

      final foreign = await repo
          .watchById(
            workspaceId: 'ws1',
            conversationId: 'child-1',
            planId: 'plan-1',
          )
          .first;
      expect(foreign, isNull);
    });

    test('approve starts the run as the person; a second decision is '
        'plan_already_decided', () async {
      await plans.upsert(planOf('plan-1', 'conv-1'));
      final repo = RpcPlanRepository(client);
      expect(
        await repo.approve(
          workspaceId: 'ws1',
          conversationId: 'conv-1',
          planId: 'plan-1',
        ),
        'run-1',
      );
      expect(dispatched, ['conv-1 user-1']);
      expect(
        (await plans.getById('ws1', 'plan-1'))!.status,
        PlanDocumentStatus.approved,
      );
      await expectLater(
        repo.reject(
          workspaceId: 'ws1',
          conversationId: 'conv-1',
          planId: 'plan-1',
        ),
        throwsA(
          isA<RemoteRpcException>().having(
            (e) => (e.data as Map?)?['kind'],
            'kind',
            PlanDecisionService.alreadyDecidedKind,
          ),
        ),
      );
    });

    test('reject with a reason closes the plan and starts nothing', () async {
      await plans.upsert(planOf('plan-2', 'conv-1'));
      await RpcPlanRepository(client).reject(
        workspaceId: 'ws1',
        conversationId: 'conv-1',
        planId: 'plan-2',
        reason: 'Too broad',
      );
      expect(dispatched, isEmpty);
      expect(
        (await plans.getById('ws1', 'plan-2'))!.status,
        PlanDocumentStatus.rejected,
      );
    });
  });

  group('pipeline_run.raiseCap', () {
    Future<void> seedRun(int capMicros) => runs.insertRun(
      PipelineRun(
        id: 'pr-1',
        pipelineId: 'p-1',
        workspaceId: 'ws1',
        status: PipelineRunStatus.running,
        triggerPayload: const {'space_id': 'space-1'},
        startedAt: DateTime.utc(2026, 12, 21),
        totalCostMicros: 4000000,
        maxCostMicros: capMicros,
      ),
    );

    test('a raise stores the run\'s cap and posts the audit row', () async {
      await seedRun(5000000);
      await RpcPipelineCap(client).raiseCap(
        workspaceId: 'ws1',
        pipelineRunId: 'pr-1',
        fromMicros: 5000000,
        toMicros: 9000000,
      );
      expect((await runs.getRun('pr-1'))!.maxCostMicros, 9000000);
      final rows = await messages.getMessages('ws1', 'space-1');
      final row = rows.singleWhere(
        (m) => m.metadata?['kind'] == 'pipeline_cap_raised',
      );
      expect(row.metadata, containsPair('pipeline_run_id', 'pr-1'));
      expect(row.metadata, containsPair('old_micros', 5000000));
      expect(row.metadata, containsPair('new_micros', 9000000));
      expect(row.metadata, containsPair('user_id', 'user-1'));
    });

    test(
      'a stale cap arrives as pipeline_cap_changed with the stored cap',
      () async {
        await seedRun(6000000);
        await expectLater(
          RpcPipelineCap(client).raiseCap(
            workspaceId: 'ws1',
            pipelineRunId: 'pr-1',
            fromMicros: 5000000,
            toMicros: 9000000,
          ),
          throwsA(
            isA<PipelineCapRefusedException>()
                .having(
                  (e) => e.code,
                  'code',
                  PipelineCapRefusedException.changedKind,
                )
                .having((e) => e.currentMicros, 'currentMicros', 6000000),
          ),
        );
        expect((await runs.getRun('pr-1'))!.maxCostMicros, 6000000);
      },
    );
  });
}

/// The person's side of [SubAgentPort], over the real conversation table:
/// records the calls; `closeChild` refuses a root the way the service does.
class _Children implements SubAgentPort {
  _Children(this._conversations);

  final DaoConversationRepository _conversations;
  final List<String> calls = [];

  Future<Conversation> _child(String workspaceId, String id) async {
    final conversation = (await _conversations.getById(
      workspaceId: workspaceId,
      conversationId: id,
    ))!;
    if (!conversation.isChild) {
      throw const ChildConversationRefusedException(
        'Not a child conversation.',
        kind: ChildConversationRefusedException.notChildKind,
      );
    }
    return conversation;
  }

  @override
  Future<void> stopRunForPerson({
    required String workspaceId,
    required String conversationId,
    required String userId,
  }) async {
    // As the service: a person's stop takes any conversation, so a root
    // must be refused by the op itself.
    calls.add('stop $conversationId $userId');
  }

  @override
  Future<Conversation> closeChild({
    required String workspaceId,
    required String conversationId,
    required String userId,
  }) async {
    final child = await _child(workspaceId, conversationId);
    calls.add('close $conversationId $userId');
    return child;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}
