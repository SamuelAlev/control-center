import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/seed_parents.dart';
import 'helpers/seed_platform.dart';
import 'helpers/test_database.dart';

void main() {
  late WorkspaceDatabase db;

  setUp(() async {
    db = createTestDatabase();
    await db
        .into(db.reposTable)
        .insert(
          ReposTableCompanion.insert(id: 'r-1', name: 'o/r', path: '/src/r'),
        );
    await seedRepo(db, 'r-2');
    await seedTicket(db, 't-1');
    await seedTicket(db, 't-2');
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> seed({
    required String id,
    required String workspaceId,
    required String spaceId,
    String repoId = 'r-1',
    String? ticketId,
  }) => db.isolatedRepoDao.upsert(
    IsolatedReposTableCompanion.insert(
      id: id,
      workspaceId: workspaceId,
      spaceId: spaceId,
      repoId: repoId,
      path: '/iso/$id',
      branch: 'feature/$id',
      sourcePath: '/src/r',
      ticketId: Value(ticketId),
    ),
  );

  group('IsolatedRepoDao — workspace isolation', () {
    test('findForUnit + forSpace are scoped by workspaceId', () async {
      // A space holds one isolated copy per repo, so the second workspace's
      // row in this one file isolates another repo.
      await seed(id: 'a', workspaceId: 'w-1', spaceId: 'ch', ticketId: 't-1');
      await seed(
        id: 'b',
        workspaceId: 'w-2',
        spaceId: 'ch',
        repoId: 'r-2',
        ticketId: 't-2',
      );

      final a = await db.isolatedRepoDao.findForUnit('w-1', 'ch', 'r-1');
      expect(a?.id, 'a');

      // A foreign workspace must not surface w-1's row even with same space.
      expect(await db.isolatedRepoDao.findForUnit('w-2', 'ch', 'r-1'), isNull);
      final own = await db.isolatedRepoDao.findForUnit('w-2', 'ch', 'r-2');
      expect(own?.id, 'b');

      final w1 = await db.isolatedRepoDao.forSpace('w-1', 'ch');
      expect(w1.map((r) => r.id), ['a']);
      final w2 = await db.isolatedRepoDao.forSpace('w-2', 'ch');
      expect(w2.map((r) => r.id), ['b']);
    });

    test('forTicket is scoped by workspaceId', () async {
      await seed(id: 'a', workspaceId: 'w-1', spaceId: 'ch', ticketId: 't-1');
      final rows = await db.isolatedRepoDao.forTicket('w-1', 't-1');
      expect(rows.map((r) => r.id), ['a']);
      expect(await db.isolatedRepoDao.forTicket('w-2', 't-1'), isEmpty);
    });

    test('cross-workspace teardown lookups span all workspaces', () async {
      await seed(id: 'a', workspaceId: 'w-1', spaceId: 'ch', ticketId: 't-1');
      await seed(
        id: 'b',
        workspaceId: 'w-2',
        spaceId: 'ch',
        repoId: 'r-2',
        ticketId: 't-1',
      );

      final bySpace = await db.isolatedRepoDao.findBySpaceAcrossWorkspaces(
        'ch',
      );
      expect(bySpace.map((r) => r.id).toSet(), {'a', 'b'});

      final byTicket = await db.isolatedRepoDao.findByTicketAcrossWorkspaces(
        't-1',
      );
      expect(byTicket.map((r) => r.id).toSet(), {'a', 'b'});
    });

    test(
      'unique (spaceId, repoId) — upsert updates the unit in place',
      () async {
        await seed(id: 'a', workspaceId: 'w-1', spaceId: 'ch');
        // Same unit, different row id → conflict on the unique index updates
        // the existing row, which keeps its id.
        await db.isolatedRepoDao.upsert(
          IsolatedReposTableCompanion.insert(
            id: 'a-again',
            workspaceId: 'w-1',
            spaceId: 'ch',
            repoId: 'r-1',
            path: '/iso/updated',
            branch: 'feature/updated',
            sourcePath: '/src/r',
          ),
        );
        final row = await db.isolatedRepoDao.findForUnit('w-1', 'ch', 'r-1');
        expect(row?.id, 'a');
        expect(row?.path, '/iso/updated');
      },
    );

    test('deleteById removes the row', () async {
      await seed(id: 'a', workspaceId: 'w-1', spaceId: 'ch');
      await db.isolatedRepoDao.deleteById('a');
      expect(await db.isolatedRepoDao.findForUnit('w-1', 'ch', 'r-1'), isNull);
    });
  });
}
