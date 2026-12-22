import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        ConcurrencyConflictException,
        NotFoundException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/todos/domain/repositories/todo_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show PlanDecisionService;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/plan_decision_ops.dart';
import 'package:test/test.dart';

import '../helpers/seed_spaces.dart';
import '../helpers/test_database.dart';

/// `messaging.approvePlan`, `messaging.rejectPlan` and `messaging.planById`
/// over the real conversation and plan tables: the conversation is found in
/// the caller's workspace only, the space gates run before anything is
/// written or watched, a plan is decided once, and a plan of another
/// conversation is neither decided nor shown.
void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoConversationRepository conversations;
  late DaoPlanDocumentRepository plans;
  late _Messages messages;
  late Set<String> unreadable;
  late Set<String> readOnly;
  late List<({String conversationId, String userId})> runs;
  late List<RepoOp> ops;
  late List<WatchQuery> watches;

  PlanDocument plan(String id, String conversationId, {String ws = 'ws-1'}) =>
      PlanDocument(
        id: id,
        workspaceId: ws,
        conversationId: conversationId,
        goal: 'Ship the importer',
        graph: const PlanGraph(
          nodes: [PlanNode(key: 'a', title: 'Parse', type: PlanNodeType.work)],
        ),
        createdAt: DateTime.utc(2026, 12, 21),
        updatedAt: DateTime.utc(2026, 12, 21),
      );

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    for (final ws in ['ws-1', 'ws-2']) {
      await seedTestWorkspace(global, dbs, ws);
    }
    await seedConversation(dbs.of('ws-1'), 'conv-1', spaceId: 'space-1');
    await seedConversation(dbs.of('ws-1'), 'conv-2', spaceId: 'space-1');
    await seedConversation(dbs.of('ws-2'), 'conv-9', spaceId: 'space-9');
    conversations = DaoConversationRepository(dbs);
    plans = DaoPlanDocumentRepository(dbs);
    await plans.upsert(plan('p1', 'conv-1'));
    await plans.upsert(plan('p2', 'conv-2'));
    await plans.upsert(plan('p9', 'conv-9', ws: 'ws-2'));
    messages = _Messages();
    unreadable = {};
    readOnly = {};
    runs = [];
    final pack = buildPlanDecisionOps(
      conversations: conversations,
      plans: plans,
      decisions: PlanDecisionService(
        plans: plans,
        conversations: conversations,
        messages: messages,
        todos: _Todos(),
        dispatch:
            ({
              required workspaceId,
              required spaceId,
              required conversationId,
              required prompt,
              required userId,
            }) async {
              runs.add((conversationId: conversationId, userId: userId));
              return 'run-${runs.length}';
            },
      ),
      requireSpace: (ws, user, space) async {
        if (unreadable.contains(space)) {
          throw const AuthException('no access', code: 'space_forbidden');
        }
      },
      requireSpaceWrite: (ws, user, space) async {
        if (unreadable.contains(space) || readOnly.contains(space)) {
          throw const AuthException('no post', code: 'space_forbidden');
        }
      },
      guardSpace: (ws, user, space, source) => source.map((frame) {
        if (unreadable.contains(space)) {
          throw const AuthException('no access', code: 'space_forbidden');
        }
        return frame;
      }),
    );
    ops = pack.ops;
    watches = pack.watches;
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<Object?> call(String name, Map<String, Object?> args) => ops
      .firstWhere((o) => o.name == name)
      .handler(
        RepoOpContext(
          args: args,
          workspaceId: 'ws-1',
          deviceId: 'device-1',
          userId: 'ada',
        ),
      );

  Stream<Object?> watch(Map<String, Object?> args) => watches.single.handler(
    WatchQueryContext(
      args: args,
      workspaceId: 'ws-1',
      deviceId: 'device-1',
      userId: 'ada',
    ),
  );

  Future<PlanDocumentStatus> status(String id) async =>
      (await plans.getById('ws-1', id))!.status;

  test('the pack', () {
    expect(
      [for (final o in ops) o.name],
      ['messaging.approvePlan', 'messaging.rejectPlan'],
    );
    expect([for (final w in watches) w.name], ['messaging.planById']);
  });

  test('approve starts the conversation agent as the person, once', () async {
    expect(
      await call('messaging.approvePlan', {
        'conversation_id': 'conv-1',
        'plan_id': 'p1',
      }),
      {'run_id': 'run-1'},
    );
    expect(runs, [(conversationId: 'conv-1', userId: 'ada')]);
    expect(await status('p1'), PlanDocumentStatus.approved);
    final conversation = await conversations.getById(
      workspaceId: 'ws-1',
      conversationId: 'conv-1',
    );
    expect(conversation!.mode, Mode.chat);
    await expectLater(
      call('messaging.approvePlan', {
        'conversation_id': 'conv-1',
        'plan_id': 'p1',
      }),
      throwsA(
        isA<ConcurrencyConflictException>().having(
          (e) => e.code,
          'kind',
          PlanDecisionService.alreadyDecidedKind,
        ),
      ),
    );
    expect(runs, hasLength(1));
  });

  test('reject closes the plan with the reason, and starts nothing', () async {
    expect(
      await call('messaging.rejectPlan', {
        'conversation_id': 'conv-1',
        'plan_id': 'p1',
        'reason': 'Too broad.',
      }),
      {'ok': true},
    );
    expect(await status('p1'), PlanDocumentStatus.rejected);
    expect(messages.said, ['Plan rejected: Too broad.']);
    expect(runs, isEmpty);
  });

  test(
    'a plan of another conversation is not decided through this one',
    () async {
      for (final name in ['messaging.approvePlan', 'messaging.rejectPlan']) {
        await expectLater(
          call(name, {'conversation_id': 'conv-1', 'plan_id': 'p2'}),
          throwsA(isA<NotFoundException>()),
          reason: name,
        );
      }
      expect(await status('p2'), PlanDocumentStatus.proposed);
    },
  );

  test('both need post on the space, and the caller\'s workspace', () async {
    readOnly.add('space-1');
    for (final name in ['messaging.approvePlan', 'messaging.rejectPlan']) {
      await expectLater(
        call(name, {'conversation_id': 'conv-1', 'plan_id': 'p1'}),
        throwsA(isA<AuthException>()),
        reason: name,
      );
      await expectLater(
        call(name, {'conversation_id': 'conv-9', 'plan_id': 'p9'}),
        throwsA(isA<WorkspaceMismatchException>()),
        reason: name,
      );
    }
    expect(await status('p1'), PlanDocumentStatus.proposed);
    expect(runs, isEmpty);
  });

  group('messaging.planById', () {
    test('frames the plan as it changes', () async {
      final frames = <Object?>[];
      final sub = watch({
        'conversation_id': 'conv-1',
        'plan_id': 'p1',
      }).listen(frames.add);
      await pumpEventQueue();
      await plans.setStatus(
        'ws-1',
        'p1',
        from: {PlanDocumentStatus.proposed},
        to: PlanDocumentStatus.approved,
      );
      await pumpEventQueue(times: 50);
      await sub.cancel();
      final statuses = [
        for (final f in frames) ((f! as Map)['plan'] as Map)['status'],
      ];
      expect(statuses.first, 'proposed');
      expect(statuses.last, 'approved');
      expect(
        ((frames.first! as Map)['plan'] as Map)['plan_json'],
        isA<String>(),
      );
    });

    test('a plan of another conversation frames null', () async {
      final frame = await watch({
        'conversation_id': 'conv-1',
        'plan_id': 'p2',
      }).first;
      expect(frame, {'plan': null});
    });

    test('needs read on the space, and ends when it is lost', () async {
      unreadable.add('space-1');
      await expectLater(
        watch({'conversation_id': 'conv-1', 'plan_id': 'p1'}).first,
        throwsA(isA<AuthException>()),
      );
      unreadable.clear();
      final done = Completer<Object>();
      final sub = watch({
        'conversation_id': 'conv-1',
        'plan_id': 'p1',
      }).listen((_) {}, onError: done.complete);
      await pumpEventQueue();
      unreadable.add('space-1');
      await plans.setStatus(
        'ws-1',
        'p1',
        from: {PlanDocumentStatus.proposed},
        to: PlanDocumentStatus.rejected,
      );
      expect(await done.future, isA<AuthException>());
      await sub.cancel();
    });

    test("another workspace's conversation is refused", () async {
      await expectLater(
        watch({'conversation_id': 'conv-9', 'plan_id': 'p9'}).first,
        throwsA(isA<WorkspaceMismatchException>()),
      );
    });
  });
}

class _Messages implements MessagingRepository {
  final List<String> said = [];

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
  }) async => const [];

  @override
  Future<String> sendMessage({
    required String workspaceId,
    required String spaceId,
    required String content,
    required String senderId,
    required String senderType,
    String? conversationId,
    String messageType = 'text',
    Map<String, dynamic>? metadata,
    String? id,
  }) async {
    said.add(content);
    return 'm-${said.length}';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

class _Todos implements TodoRepository {
  @override
  Future<void> setGoal(
    String workspaceId,
    String conversationId,
    String title,
  ) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}
