import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/seed_parents.dart';
import 'helpers/test_database.dart';

void main() {
  late WorkspaceDatabase db;

  setUp(() async {
    db = createTestDatabase();
    for (final trigger in ['trig-1', 'trig-2', 'trig-3']) {
      await seedPipelineTrigger(db, trigger);
    }
  });

  tearDown(() async {
    await db.close();
  });

  group('CronExecutionDao', () {
    test('claimSlot records a fresh slot and returns true', () async {
      final claimed = await db.cronExecutionDao.claimSlot(
        id: 'ce-1',
        workspaceId: 'w-1',
        triggerId: 'trig-1',
        plannedAt: DateTime.utc(2025, 1, 1, 0, 15),
      );
      expect(claimed, isTrue);

      final rows = await db.cronExecutionDao.forTrigger('w-1', 'trig-1');
      expect(rows, hasLength(1));
      // The DAO normalizes plannedAt to UTC; Drift returns the stored instant in
      // the local zone, so compare in UTC.
      expect(rows.first.plannedAt.toUtc(), DateTime.utc(2025, 1, 1, 0, 15));
    });

    test(
      'claimSlot is idempotent for the same (triggerId, plannedAt) slot',
      () async {
        final slot = DateTime.utc(2025, 1, 1, 0, 15);
        final first = await db.cronExecutionDao.claimSlot(
          id: 'ce-1',
          workspaceId: 'w-1',
          triggerId: 'trig-1',
          plannedAt: slot,
        );
        final second = await db.cronExecutionDao.claimSlot(
          id: 'ce-2',
          workspaceId: 'w-1',
          triggerId: 'trig-1',
          plannedAt: slot,
        );
        expect(first, isTrue);
        expect(second, isFalse);

        // Only the first row was recorded.
        expect(
          await db.cronExecutionDao.forTrigger('w-1', 'trig-1'),
          hasLength(1),
        );
      },
    );

    test(
      'claimSlot allows the same triggerId at a different plannedAt',
      () async {
        final a = await db.cronExecutionDao.claimSlot(
          id: 'ce-1',
          workspaceId: 'w-1',
          triggerId: 'trig-1',
          plannedAt: DateTime.utc(2025, 1, 1, 0, 15),
        );
        final b = await db.cronExecutionDao.claimSlot(
          id: 'ce-2',
          workspaceId: 'w-1',
          triggerId: 'trig-1',
          plannedAt: DateTime.utc(2025, 1, 1, 0, 30),
        );
        expect(a, isTrue);
        expect(b, isTrue);
        expect(
          await db.cronExecutionDao.forTrigger('w-1', 'trig-1'),
          hasLength(2),
        );
      },
    );

    test('overlapping claims of one slot have exactly one winner', () async {
      final slot = DateTime.utc(2025, 1, 1, 0, 45);
      final results = await Future.wait([
        for (final id in ['ce-a', 'ce-b', 'ce-c'])
          db.cronExecutionDao.claimSlot(
            id: id,
            workspaceId: 'w-1',
            triggerId: 'trig-1',
            plannedAt: slot,
          ),
      ]);
      expect(results.where((won) => won), hasLength(1));
      expect(
        await db.cronExecutionDao.forTrigger('w-1', 'trig-1'),
        hasLength(1),
      );
    });

    test('releaseSlot reopens only the released slot', () async {
      final released = DateTime.utc(2025, 1, 1, 0, 15);
      final kept = DateTime.utc(2025, 1, 1, 0, 30);
      for (final (id, slot) in [('ce-1', released), ('ce-2', kept)]) {
        await db.cronExecutionDao.claimSlot(
          id: id,
          workspaceId: 'w-1',
          triggerId: 'trig-1',
          plannedAt: slot,
        );
      }

      await db.cronExecutionDao.releaseSlot(
        triggerId: 'trig-1',
        plannedAt: released,
      );

      Future<bool> reclaim(String id, DateTime slot) =>
          db.cronExecutionDao.claimSlot(
            id: id,
            workspaceId: 'w-1',
            triggerId: 'trig-1',
            plannedAt: slot,
          );
      expect(await reclaim('ce-3', released), isTrue);
      expect(await reclaim('ce-4', kept), isFalse);
    });

    test('forTrigger is workspace-scoped', () async {
      await db.cronExecutionDao.claimSlot(
        id: 'ce-1',
        workspaceId: 'w-1',
        triggerId: 'trig-1',
        plannedAt: DateTime.utc(2025, 1, 1, 0, 15),
      );
      await db.cronExecutionDao.claimSlot(
        id: 'ce-2',
        workspaceId: 'w-2',
        triggerId: 'trig-1',
        plannedAt: DateTime.utc(2025, 1, 1, 0, 15),
      );
      expect(
        await db.cronExecutionDao.forTrigger('w-1', 'trig-1'),
        hasLength(1),
      );
    });

    test('forTrigger is newest-planned-first', () async {
      await db.cronExecutionDao.claimSlot(
        id: 'ce-1',
        workspaceId: 'w-1',
        triggerId: 'trig-1',
        plannedAt: DateTime.utc(2025, 1, 1, 0, 15),
      );
      await db.cronExecutionDao.claimSlot(
        id: 'ce-2',
        workspaceId: 'w-1',
        triggerId: 'trig-1',
        plannedAt: DateTime.utc(2025, 1, 1, 0, 30),
      );
      final rows = await db.cronExecutionDao.forTrigger('w-1', 'trig-1');
      expect(rows.first.plannedAt.toUtc(), DateTime.utc(2025, 1, 1, 0, 30));
    });

    test(
      'deleteOlderThan removes rows whose createdAt precedes the cutoff',
      () async {
        await db.cronExecutionDao.claimSlot(
          id: 'ce-1',
          workspaceId: 'w-1',
          triggerId: 'trig-1',
          plannedAt: DateTime.utc(2025, 1, 1, 0, 15),
        );
        // createdAt defaults to now, so deleteOlderThan(now + 1s) clears it.
        final deleted = await db.cronExecutionDao.deleteOlderThan(
          DateTime.now().add(const Duration(seconds: 1)),
        );
        expect(deleted, 1);
        expect(await db.cronExecutionDao.forTrigger('w-1', 'trig-1'), isEmpty);
      },
    );
  });
}
