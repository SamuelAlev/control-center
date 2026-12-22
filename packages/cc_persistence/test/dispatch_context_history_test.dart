import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart' show WorkspaceMismatchException;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:drift/drift.dart' show Variable;
import 'package:test/test.dart';

import 'helpers/test_database.dart';

void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoMessagingRepository repo;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, 'ws-1');
    repo = DaoMessagingRepository(dbs);
    final db = dbs.of('ws-1');
    await db.messagingDao.insertSpace(
      SpacesTableCompanion.insert(id: 's', name: 'S', workspaceId: 'ws-1'),
    );
    await db.conversationDao.insertConversation(
      ConversationsTableCompanion.insert(
        id: 'c',
        spaceId: 's',
        workspaceId: 'ws-1',
      ),
    );
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<void> message({
    required String id,
    required String senderType,
    required String messageType,
    required int second,
    String? senderId,
    String content = 'body',
    String? metadata,
    bool compacted = false,
    String conversationId = 'c',
  }) {
    return dbs
        .of('ws-1')
        .messagingDao
        .insertMessage(
          ConversationMessagesTableCompanion.insert(
            id: id,
            spaceId: 's',
            conversationId: conversationId,
            // An agent's turn is the orchestrator's unless a test names
            // another handle, as dispatch writes it.
            senderId: senderId ?? (senderType == 'agent' ? 'main' : id),
            senderType: senderType,
            content: content,
            messageType: Value(messageType),
            createdAt: Value(DateTime.utc(2026, 1, 1, 0, 0, second)),
            metadata: Value(metadata),
            compacted: Value(compacted),
          ),
        );
  }

  test('dispatch history stops before older transcripts', () async {
    final chunk = 'x' * 4000;
    final blob = '{"segments":[{"type":"tool","toolName":"Old","t":"$chunk"}]}';
    await message(
      id: 'sum-old',
      senderType: 'agent',
      messageType: 'compaction',
      second: 1,
      content: 'SUM-OLD',
    );
    await message(
      id: 'old-blob',
      senderType: 'agent',
      messageType: 'agent_turn',
      second: 2,
      content: 'OLD-TURN',
      metadata: blob,
    );
    // Only `compaction` rows are summaries; a compacted system notice is not.
    await message(
      id: 'compacted-system',
      senderType: 'agent',
      messageType: 'system',
      second: 3,
      content: 'COMPACTED-SYSTEM',
      metadata: '{"compacted":true}',
      compacted: true,
    );
    await message(
      id: 'latest-turn',
      senderType: 'agent',
      messageType: 'agent_turn',
      second: 4,
      content: 'LATEST-TURN',
      metadata:
          '{"segments":[{"type":"tool","toolName":"Read","toolCallId":"1","ts":0}],"outcome":"completed"}',
    );
    for (var second = 10; second < 16; second++) {
      final label = 'u$second';
      await message(
        id: label,
        senderId: 'user',
        senderType: 'user',
        messageType: 'text',
        second: second,
        content: label.padRight(100, 'x'),
      );
    }

    final history = await repo.dispatchContextHistory(
      workspaceId: 'ws-1',
      spaceId: 's',
      conversationId: 'c',
      characterBudget: 250,
      pageSize: 2,
    );

    expect(history.messages.map((m) => m.id).toList(), ['u13', 'u14', 'u15']);
    expect(
      history.messages.every((m) => m.metadata?['segments'] == null),
      isTrue,
    );
    expect(history.summaries.map((m) => m.content).toList(), ['SUM-OLD']);
    expect(history.lastAgentTurn?.id, 'latest-turn');
    final segments = history.lastAgentTurn?.metadata?['segments'];
    expect(segments, isA<List<dynamic>>());
    expect((segments as List<dynamic>).first, containsPair('toolName', 'Read'));

    final dao = dbs.of('ws-1').messagingDao;
    final tailPlan = await dbs
        .of('ws-1')
        .customSelect(
          'EXPLAIN QUERY PLAN ${dao.contextTailSql(hasCursor: false)}',
          variables: [Variable.withString('c'), Variable.withInt(2)],
        )
        .get();
    final tailText = tailPlan.map((r) => r.data.values.join(' ')).join('\n');
    expect(
      tailText,
      contains('idx_conversation_messages_conversation_created'),
    );
    expect(
      dao.contextTailSql(hasCursor: false),
      isNot(contains('transcript_segments')),
    );
    // `list_metadata` (no transcript) is read; the heavy column never is.
    expect(
      MessagingDao.latestContextAgentTurnsSql.contains(RegExp(r'\bmetadata\b')),
      isFalse,
    );

    final turnPlan = await dbs
        .of('ws-1')
        .customSelect(
          'EXPLAIN QUERY PLAN ${MessagingDao.latestContextAgentTurnsSql}',
          variables: [Variable.withString('c'), Variable.withInt(8)],
        )
        .get();
    final turnText = turnPlan.map((r) => r.data.values.join(' ')).join('\n');
    expect(
      turnText,
      contains('idx_conversation_messages_conversation_created'),
    );
  });

  test("the agent's window and digest leave out agent messages, and its "
      "last turn is never the checker's", () async {
    await message(
      id: 'agent-turn',
      senderId: 'c',
      senderType: 'agent',
      messageType: 'agent_turn',
      second: 1,
      content: 'AGENT'.padRight(100, 'a'),
    );
    await message(
      id: 'person',
      senderId: 'user',
      senderType: 'user',
      messageType: 'text',
      second: 2,
      content: 'PERSON'.padRight(100, 'p'),
    );
    for (var second = 3; second < 7; second++) {
      await message(
        id: 'bus-$second',
        senderId: 'child',
        senderType: 'agent',
        messageType: 'agent_message',
        second: second,
        content: 'BUS'.padRight(100, 'b'),
      );
    }
    await message(
      id: 'checker-turn',
      senderId: 'c',
      senderType: 'agent',
      messageType: 'agent_turn',
      second: 8,
      content: 'CHECKER'.padRight(40, 'k'),
      metadata: '{"run_role":"checker"}',
    );

    final history = await repo.dispatchContextHistory(
      workspaceId: 'ws-1',
      spaceId: 's',
      conversationId: 'c',
      characterBudget: 250,
      pageSize: 3,
    );
    // The bus rows did not fill the budget: the person's message and the
    // agent's own turn are reached. The checker's turn is no last turn.
    expect(
      history.messages.map((m) => m.id),
      containsAll(['person', 'agent-turn']),
    );
    expect(history.lastAgentTurn?.id, 'agent-turn');
  });

  test('a conversation\'s history is its own, never the standing '
      'conversation\'s', () async {
    // `c` is the space's oldest conversation (the standing one). A run in a
    // newer conversation used to be handed `c`'s history.
    await dbs
        .of('ws-1')
        .conversationDao
        .insertConversation(
          ConversationsTableCompanion.insert(
            id: 'side',
            spaceId: 's',
            workspaceId: 'ws-1',
          ),
        );
    await message(
      id: 'standing-ask',
      senderType: 'user',
      messageType: 'text',
      second: 2,
      content: 'STANDING-ASK',
    );
    await message(
      id: 'standing-turn',
      senderType: 'agent',
      messageType: 'agent_turn',
      second: 3,
      content: 'STANDING-TURN',
    );
    await message(
      id: 'side-ask',
      senderType: 'user',
      messageType: 'text',
      second: 4,
      content: 'SIDE-ASK',
      conversationId: 'side',
    );

    final side = await repo.dispatchContextHistory(
      workspaceId: 'ws-1',
      spaceId: 's',
      conversationId: 'side',
      characterBudget: 10000,
    );
    expect(side.messages.map((m) => m.id).toList(), ['side-ask']);
    expect(side.summaries, isEmpty);
    expect(side.lastAgentTurn, isNull);

    final standing = await repo.dispatchContextHistory(
      workspaceId: 'ws-1',
      spaceId: 's',
      conversationId: 'c',
      characterBudget: 10000,
    );
    expect(standing.messages.map((m) => m.id).toList(), [
      'standing-ask',
      'standing-turn',
    ]);
    expect(standing.lastAgentTurn?.id, 'standing-turn');
  });

  group('a conversation named with another space', () {
    // Callers are cleared for a space, and these go by conversation id: a
    // caller cleared for `other` must not reach `c` (in `s`) by naming it.
    setUp(() async {
      await dbs
          .of('ws-1')
          .messagingDao
          .insertSpace(
            SpacesTableCompanion.insert(
              id: 'other',
              name: 'Other',
              workspaceId: 'ws-1',
            ),
          );
      await message(
        id: 'secret',
        senderType: 'user',
        messageType: 'text',
        second: 1,
        content: 'SECRET',
      );
    });

    final refused = throwsA(isA<WorkspaceMismatchException>());

    test('is not read', () async {
      await expectLater(
        repo.getMessages('ws-1', 'other', conversationId: 'c'),
        refused,
      );
      await expectLater(
        repo.dispatchContextHistory(
          workspaceId: 'ws-1',
          spaceId: 'other',
          conversationId: 'c',
          characterBudget: 1000,
        ),
        refused,
      );
      await expectLater(
        repo.forkConversation(
          workspaceId: 'ws-1',
          spaceId: 'other',
          conversationId: 'c',
        ),
        refused,
      );
    });

    test('is not written to', () async {
      await expectLater(
        repo.sendMessage(
          workspaceId: 'ws-1',
          spaceId: 'other',
          content: 'INJECTED',
          senderId: 'user-1',
          senderType: 'user',
          conversationId: 'c',
        ),
        refused,
      );
      await expectLater(
        repo.insertSteeringMessage(
          workspaceId: 'ws-1',
          spaceId: 'other',
          conversationId: 'c',
          content: 'INJECTED',
          senderId: 'user-1',
          metadata: const {},
        ),
        refused,
      );
      final rows = await repo.getMessages('ws-1', 's', conversationId: 'c');
      expect(rows.map((m) => m.content), ['SECRET']);
    });

    test('its own space still reads and writes it', () async {
      await repo.sendMessage(
        workspaceId: 'ws-1',
        spaceId: 's',
        content: 'FINE',
        senderId: 'user-1',
        senderType: 'user',
        conversationId: 'c',
      );
      final rows = await repo.getMessages('ws-1', 's', conversationId: 'c');
      expect(rows.map((m) => m.content), ['SECRET', 'FINE']);
    });
  });

  test('embedded recall does not return transcript segments', () async {
    final chunk = 'x' * 2000;
    final blob = '{"segments":[{"type":"tool","toolName":"Old","t":"$chunk"}]}';
    await message(
      id: 'embedded',
      senderType: 'user',
      messageType: 'text',
      second: 1,
      content: 'remember this',
      metadata: blob,
    );
    await repo.updateMessageEmbedding(
      'ws-1',
      'embedded',
      Uint8List.fromList(const [1, 2, 3, 4]),
    );
    final vectors = await repo.getConversationEmbeddings('ws-1', 'c');
    expect(vectors.single.messageId, 'embedded');
    expect(vectors.single.embedding, isNotEmpty);
    final rows = await repo.getMessagesByIds('ws-1', ['embedded']);
    expect(rows, hasLength(1));
    expect(rows.single.content, 'remember this');
    expect(rows.single.metadata?['segments'], isNull);
  });
}
