import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        NotFoundException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/agent_run_history_ops.dart';
import 'package:test/test.dart';

import '../helpers/seed_spaces.dart';
import '../helpers/test_database.dart';

/// `agent_run_log.page` and `agent_run_log.activeRunFor` over the real run
/// log table: every filter narrows the page, the caller sees only runs of
/// spaces they may read, naming such a space or conversation is refused, and
/// another workspace's runs never show.
void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late List<RepoOp> ops;
  late Set<String> hidden;

  Future<void> run(
    String ws,
    String id, {
    required int startedAt,
    String? space,
    String? conversation,
    String runRole = 'agent',
    String? adapter,
    String? model,
    String status = 'completed',
    String? endReason,
    String? parent,
  }) => dbs.of(ws).customStatement(
    'INSERT INTO agent_run_logs (id, workspace_id, space_id, '
    'conversation_id, run_role, adapter, model_id, status, end_reason, '
    'parent_run_id, started_at, completed_at) '
    'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
    [
      id,
      ws,
      space,
      conversation,
      runRole,
      adapter,
      model,
      status,
      endReason,
      parent,
      startedAt,
      // A run is live until it completes.
      if (status == 'running') null else startedAt + 10,
    ],
  );

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    for (final ws in ['ws-1', 'ws-2']) {
      await seedTestWorkspace(global, dbs, ws);
    }
    final db = dbs.of('ws-1');
    await seedConversation(db, 'conv-a', spaceId: 'space-a');
    await seedConversation(db, 'conv-b', spaceId: 'space-b');
    await seedConversation(db, 'conv-secret', spaceId: 'space-secret');
    await seedConversation(dbs.of('ws-2'), 'conv-x', spaceId: 'space-x');

    await run(
      'ws-1',
      'r1',
      startedAt: 100,
      space: 'space-a',
      conversation: 'conv-a',
      adapter: 'claude-code',
      model: 'sonnet',
      endReason: 'completed',
    );
    await run(
      'ws-1',
      'r2',
      startedAt: 200,
      space: 'space-a',
      conversation: 'conv-a',
      runRole: 'checker',
      adapter: 'cc-harness',
      model: 'openai/gpt-5',
      status: 'error',
      endReason: 'error',
      parent: 'r1',
    );
    await run(
      'ws-1',
      'r3',
      startedAt: 300,
      space: 'space-b',
      conversation: 'conv-b',
      adapter: 'claude-code',
      model: 'opus',
      status: 'running',
    );
    await run(
      'ws-1',
      'r4',
      startedAt: 400,
      space: 'space-secret',
      conversation: 'conv-secret',
      adapter: 'claude-code',
      model: 'sonnet',
      status: 'running',
    );
    await run(
      'ws-2',
      'rx',
      startedAt: 500,
      space: 'space-x',
      conversation: 'conv-x',
      adapter: 'claude-code',
      model: 'sonnet',
    );

    hidden = {'space-secret'};
    ops = buildAgentRunHistoryOps(
      runs: DaoAgentRunLogRepository(dbs),
      conversations: DaoConversationRepository(dbs),
      requireSpace: (ws, user, space) async {
        if (hidden.contains(space)) {
          throw const AuthException('no access', code: 'space_forbidden');
        }
      },
      hiddenSpaces: (ws, user) async => hidden,
    );
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<Map<String, Object?>> call(
    String name, [
    Map<String, Object?> args = const {},
  ]) async => Map<String, Object?>.from(
    await ops
            .firstWhere((o) => o.name == name)
            .handler(
              RepoOpContext(
                args: args,
                workspaceId: 'ws-1',
                deviceId: 'device-1',
                userId: 'user-1',
              ),
            )
        as Map,
  );

  Future<List<String>> ids([Map<String, Object?> args = const {}]) async => [
    for (final log in (await call('agent_run_log.page', args))['logs']! as List)
      (log as Map)['id'] as String,
  ];

  group('agent_run_log.page', () {
    test('lists the readable spaces only, newest first', () async {
      expect(await ids(), ['r3', 'r2', 'r1']);
      hidden = {};
      expect(await ids(), ['r4', 'r3', 'r2', 'r1']);
    });

    test('a run outside every space stays listed while spaces are '
        'hidden', () async {
      await run(
        'ws-1',
        'r-loose',
        startedAt: 50,
        adapter: 'claude-code',
        model: 'sonnet',
      );
      expect(hidden, isNotEmpty);
      expect(await ids(), ['r3', 'r2', 'r1', 'r-loose']);
    });

    test('each filter narrows the page', () async {
      expect(await ids({'space_id': 'space-a'}), ['r2', 'r1']);
      expect(await ids({'conversation_id': 'conv-b'}), ['r3']);
      expect(await ids({'run_role': 'checker'}), ['r2']);
      expect(await ids({'run_role': 'agent', 'space_id': 'space-a'}), ['r1']);
      expect(await ids({'adapter_id': 'claude-code'}), ['r3', 'r1']);
      expect(await ids({'adapter_id': 'claude-code', 'model_id': 'sonnet'}), [
        'r1',
      ]);
      expect(await ids({'status': 'running'}), ['r3']);
      expect(await ids({'end_reason': 'error'}), ['r2']);
      expect(await ids({'parent_run_id': 'r1'}), ['r2']);
    });

    test('child_of lists the runs of the children of a conversation', () async {
      final conversations = DaoConversationRepository(dbs);
      final root = (await conversations.getById(
        workspaceId: 'ws-1',
        conversationId: 'conv-a',
      ))!;
      await conversations.insertChildWithinCap(
        child: Conversation(
          id: 'conv-a-scout',
          workspaceId: 'ws-1',
          spaceId: root.spaceId,
          title: 'Scout',
          parentConversationId: root.id,
          spawnDepth: 1,
          subAgentState: SubAgentState.idle,
          task: 'Look around.',
          createdAt: root.createdAt,
          updatedAt: root.updatedAt,
        ),
        rootConversationId: root.id,
        maxChildren: 8,
      );
      await run(
        'ws-1',
        'r-child',
        startedAt: 250,
        space: 'space-a',
        conversation: 'conv-a-scout',
        adapter: 'claude-code',
        model: 'sonnet',
      );
      expect(await ids({'child_of': 'conv-a'}), ['r-child']);
      expect(await ids({'child_of': 'conv-b'}), isEmpty);
      await expectLater(
        ids({'child_of': 'conv-secret'}),
        throwsA(isA<AuthException>()),
      );
    });

    test('pages by limit and the previous page\'s last run', () async {
      expect(await ids({'limit': 2}), ['r3', 'r2']);
      expect(await ids({'limit': 2, 'before': 'r2'}), ['r1']);
    });

    test('naming a space or conversation the caller cannot read is '
        'refused', () async {
      await expectLater(
        ids({'space_id': 'space-secret'}),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        ids({'conversation_id': 'conv-secret'}),
        throwsA(isA<AuthException>()),
      );
    });

    test("another workspace's runs, conversations and cursors are not "
        'here', () async {
      expect(await ids(), isNot(contains('rx')));
      await expectLater(
        ids({'conversation_id': 'conv-x'}),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      await expectLater(
        ids({'before': 'rx'}),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('refuses malformed filters', () async {
      for (final args in <Map<String, Object?>>[
        {'model_id': 'sonnet'},
        {'status': 'sleeping'},
        {'end_reason': 'bored'},
        {'run_role': 'main'},
        {'limit': 'ten'},
        {'space_id': ''},
      ]) {
        await expectLater(
          ids(args),
          throwsA(isA<ValidationException>()),
          reason: '$args',
        );
      }
    });
  });

  group('agent_run_log.activeRunFor', () {
    test('finds the live run of an agent of the conversation', () async {
      final live = await call('agent_run_log.activeRunFor', {
        'conversation_id': 'conv-b',
        'run_role': 'agent',
      });
      expect((live['log']! as Map)['id'], 'r3');
      final none = await call('agent_run_log.activeRunFor', {
        'conversation_id': 'conv-a',
        'run_role': 'agent',
      });
      expect(none['log'], isNull);
    });

    test('refuses an unreadable or foreign conversation', () async {
      await expectLater(
        call('agent_run_log.activeRunFor', {
          'conversation_id': 'conv-secret',
          'run_role': 'agent',
        }),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        call('agent_run_log.activeRunFor', {
          'conversation_id': 'conv-x',
          'run_role': 'agent',
        }),
        throwsA(isA<WorkspaceMismatchException>()),
      );
    });
  });
}
