import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_persistence/repositories/db_mode_resolver.dart';
import 'package:test/test.dart';

import 'helpers/test_database.dart';

void main() {
  const ws = 'ws-1';
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DbModeResolver resolver;
  late DaoConversationRepository conversations;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, ws);
    resolver = DbModeResolver(dbs);
    conversations = DaoConversationRepository(dbs);
    await dbs
        .of(ws)
        .messagingDao
        .insertSpace(
          const SpacesTableCompanion(
            id: Value('space-1'),
            name: Value('Space'),
            workspaceId: Value(ws),
          ),
        );
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<String> conversation(Mode mode) async => (await conversations.create(
    workspaceId: ws,
    spaceId: 'space-1',
    title: mode.name,
    mode: mode,
    runSettings: null,
    instructions: null,
    skills: null,
  )).id;

  group('resolveForConversation', () {
    test('returns chat for null conversationId', () async {
      final mode = await resolver.resolveForConversation(ws, null);
      expect(mode, Mode.chat);
    });

    test('returns chat for empty conversationId', () async {
      final mode = await resolver.resolveForConversation(ws, '');
      expect(mode, Mode.chat);
    });

    test('returns chat for unknown conversation id', () async {
      final mode = await resolver.resolveForConversation(ws, 'nonexistent');
      expect(mode, Mode.chat);
    });

    test('a space id names no conversation and resolves to chat', () async {
      await conversation(Mode.review);
      expect(await resolver.resolveForConversation(ws, 'space-1'), Mode.chat);
    });

    test('the standing conversation ensure mints is in chat', () async {
      final standing = await conversations.ensure(
        workspaceId: ws,
        spaceId: 'space-1',
      );
      expect(standing.mode, Mode.chat);
      expect(await resolver.resolveForConversation(ws, standing.id), Mode.chat);
    });

    test('returns each conversation its own mode in one space', () async {
      final review = await conversation(Mode.review);
      final plan = await conversation(Mode.plan);
      final chat = await conversation(Mode.chat);
      expect(await resolver.resolveForConversation(ws, review), Mode.review);
      expect(await resolver.resolveForConversation(ws, plan), Mode.plan);
      expect(await resolver.resolveForConversation(ws, chat), Mode.chat);
    });

    test('returns updated mode after mode change, for that conversation '
        'only', () async {
      final changed = await conversation(Mode.plan);
      final sibling = await conversation(Mode.plan);

      await conversations.setMode(
        workspaceId: ws,
        conversationId: changed,
        mode: Mode.chat,
      );

      expect(await resolver.resolveForConversation(ws, changed), Mode.chat);
      expect(await resolver.resolveForConversation(ws, sibling), Mode.plan);
    });

    test('a conversation of another workspace resolves to chat', () async {
      const other = 'ws-2';
      await seedTestWorkspace(global, dbs, other);
      final review = await conversation(Mode.review);
      expect(await resolver.resolveForConversation(other, review), Mode.chat);
    });
  });
}
