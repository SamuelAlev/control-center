import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/test_database.dart';

/// `revertMessages` stamps a batch past every earlier batch of the spaces it
/// touches, so `getLatestRevertedBatch` can always address it alone.
void main() {
  late WorkspaceDatabase db;
  late MessagingDao dao;

  setUp(() async {
    db = createTestDatabase(workspaceId: 'w-1');
    dao = db.messagingDao;
    for (final space in ['s-1', 's-2']) {
      await dao.insertSpace(
        SpacesTableCompanion.insert(id: space, name: space, workspaceId: 'w-1'),
      );
      await db.conversationDao.insertConversation(
        ConversationsTableCompanion.insert(
          id: 'c-$space',
          spaceId: space,
          workspaceId: 'w-1',
        ),
      );
    }
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> message(String id, String space) => dao.insertMessage(
    ConversationMessagesTableCompanion.insert(
      id: id,
      spaceId: space,
      conversationId: 'c-$space',
      senderId: 'agent-1',
      senderType: 'agent',
      content: id,
    ),
  );

  Future<int?> stampOf(String id) async =>
      (await dao.getMessageById(id))!.revertedAt;

  test('a free stamp is kept as given', () async {
    await message('a', 's-1');
    await dao.revertMessages(['a'], 1000);
    expect(await stampOf('a'), 1000);
  });

  test('a stamp that ties an earlier batch moves past it', () async {
    await message('a', 's-1');
    await message('b', 's-1');
    await dao.revertMessages(['a'], 1000);
    await dao.revertMessages(['b'], 1000);
    expect(await stampOf('b'), 1001);
    expect(await dao.getLatestRevertedBatch('s-1'), ['b']);
  });

  test('a batch across spaces moves past the largest earlier batch', () async {
    await message('a', 's-1');
    await message('b', 's-2');
    await message('c', 's-1');
    await message('d', 's-2');
    await dao.revertMessages(['a'], 3000);
    await dao.revertMessages(['b'], 7000);

    await dao.revertMessages(['c', 'd'], 5000);

    expect(await stampOf('c'), 7001);
    expect(await stampOf('d'), 7001);
    expect(await dao.getLatestRevertedBatch('s-1'), ['c']);
    expect(await dao.getLatestRevertedBatch('s-2'), ['d']);
  });

  test('a later stamp than every earlier batch is kept', () async {
    await message('a', 's-1');
    await message('b', 's-2');
    await dao.revertMessages(['a'], 3000);
    await dao.revertMessages(['b'], 9000);
    expect(await stampOf('b'), 9000);
  });

  test('a space with no earlier batch does not move the stamp', () async {
    await message('a', 's-1');
    await message('b', 's-2');
    await dao.revertMessages(['a'], 3000);
    await dao.revertMessages(['b'], 3000);
    // s-2 had none, but s-1 is not in this batch: nothing to move past.
    expect(await stampOf('b'), 3000);
  });
}
