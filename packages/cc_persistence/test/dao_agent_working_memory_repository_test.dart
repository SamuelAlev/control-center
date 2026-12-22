import 'package:cc_domain/core/domain/entities/agent_working_memory.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/seed_parents.dart';
import 'helpers/test_database.dart';

void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoAgentWorkingMemoryRepository repo;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    // A workspace is a database FILE now, so there is no `workspaces` row to
    // seed inside it; registering it is what makes it addressable.
    await seedTestWorkspace(global, dbs, 'ws1');
    await seedTestWorkspace(global, dbs, 'ws2');
    repo = DaoAgentWorkingMemoryRepository(dbs);
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  /// Seeds conversation [id] in [workspaceId]'s own database, the parent the
  /// `agent_working_memory` row points at.
  Future<void> seedConv(String id, String workspaceId) =>
      seedConversation(dbs.of(workspaceId), id);

  test('upsert then getByConversation returns the working memory', () async {
    await seedConv('conv1', 'ws1');

    final memory = AgentWorkingMemory(
      id: 'wm1',
      workspaceId: 'ws1',
      conversationId: 'conv1',
      content: 'Remember: user likes short answers',
      updatedAt: DateTime(2025, 6, 1),
    );

    await repo.upsert(memory);

    final retrieved = await repo.getByConversation('ws1', 'conv1');
    expect(retrieved, isNotNull);
    expect(retrieved!.id, 'wm1');
    expect(retrieved.content, 'Remember: user likes short answers');
    expect(retrieved.conversationId, 'conv1');
  });

  test('getByConversation returns null for a conversation with none', () async {
    final result = await repo.getByConversation('ws1', 'nonexistent');
    expect(result, isNull);
  });

  /// `upsert` reads the workspace off the entity and `getByConversation` takes it as a
  /// parameter, so this now proves the repository ROUTES to the right database
  /// file on top of the DAO's `WHERE workspace_id = ?`.
  test('getByConversation returns null for wrong workspace', () async {
    await seedConv('conv1', 'ws1');

    final memory = AgentWorkingMemory(
      id: 'wm1',
      workspaceId: 'ws1',
      conversationId: 'conv1',
      content: 'test',
      updatedAt: DateTime(2025),
    );
    await repo.upsert(memory);

    final result = await repo.getByConversation('ws2', 'conv1');
    expect(result, isNull);
  });

  test('upsert overwrites existing working memory', () async {
    await seedConv('conv1', 'ws1');

    final original = AgentWorkingMemory(
      id: 'wm1',
      workspaceId: 'ws1',
      conversationId: 'conv1',
      content: 'original',
      updatedAt: DateTime(2025, 1, 1),
    );
    await repo.upsert(original);

    final updated = AgentWorkingMemory(
      id: 'wm1',
      workspaceId: 'ws1',
      conversationId: 'conv1',
      content: 'updated content',
      updatedAt: DateTime(2025, 6, 15),
    );
    await repo.upsert(updated);

    final retrieved = await repo.getByConversation('ws1', 'conv1');
    expect(retrieved!.content, 'updated content');
    expect(retrieved.updatedAt, DateTime(2025, 6, 15));
  });

  test('watchByConversation emits upserted memory', () async {
    await seedConv('conv1', 'ws1');

    final memory = AgentWorkingMemory(
      id: 'wm1',
      workspaceId: 'ws1',
      conversationId: 'conv1',
      content: 'stream test',
      updatedAt: DateTime(2025),
    );
    await repo.upsert(memory);

    final stream = repo.watchByConversation('ws1', 'conv1');
    final emitted = await stream.first;

    expect(emitted, isNotNull);
    expect(emitted!.content, 'stream test');
  });

  test('watchByConversation emits null for non-existent', () async {
    final stream = repo.watchByConversation('ws1', 'nonexistent');
    final emitted = await stream.first;
    expect(emitted, isNull);
  });

  test('watchByWorkspace returns all memories in workspace', () async {
    await seedConv('conv1', 'ws1');
    await seedConv('conv2', 'ws1');

    await repo.upsert(
      AgentWorkingMemory(
        id: 'wm1',
        workspaceId: 'ws1',
        conversationId: 'conv1',
        content: 'mem1',
        updatedAt: DateTime(2025),
      ),
    );
    await repo.upsert(
      AgentWorkingMemory(
        id: 'wm2',
        workspaceId: 'ws1',
        conversationId: 'conv2',
        content: 'mem2',
        updatedAt: DateTime(2025),
      ),
    );

    final stream = repo.watchByWorkspace('ws1');
    final emitted = await stream.first;

    expect(emitted.length, 2);
    expect(emitted.map((m) => m.content).toSet(), {'mem1', 'mem2'});
  });

  test('watchByWorkspace returns empty for empty workspace', () async {
    final stream = repo.watchByWorkspace('ws1');
    final emitted = await stream.first;
    expect(emitted, isEmpty);
  });

  test('upsert with empty content', () async {
    await seedConv('conv1', 'ws1');

    final memory = AgentWorkingMemory(
      id: 'wm1',
      workspaceId: 'ws1',
      conversationId: 'conv1',
      content: '',
      updatedAt: DateTime(2025),
    );
    await repo.upsert(memory);

    final retrieved = await repo.getByConversation('ws1', 'conv1');
    expect(retrieved!.content, '');
  });
}
