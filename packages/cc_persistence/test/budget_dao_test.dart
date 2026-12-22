import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/test_database.dart';

void main() {
  late WorkspaceDatabase db;

  setUp(() async {
    db = createTestDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> seedPolicy({
    required String id,
    required String ws,
    int monthlyBudgetMicros = 1000,
  }) => db.budgetDao.upsertPolicy(
    BudgetPolicyTableCompanion.insert(
      id: id,
      workspaceId: ws,
      scopeType: 'workspace',
      scopeId: ws,
      monthlyBudgetMicros: Value(monthlyBudgetMicros),
    ),
  );

  group('BudgetDao policies', () {
    test('getPolicies is workspace-scoped', () async {
      await seedPolicy(id: 'bp-1', ws: 'w-1');
      await seedPolicy(id: 'bp-2', ws: 'w-2');

      final rows = await db.budgetDao.getPolicies('w-1');
      expect(rows, hasLength(1));
      expect(rows.first.id, 'bp-1');
    });

    test('watchPolicies emits scoped rows', () async {
      await seedPolicy(id: 'bp-1', ws: 'w-1');
      final rows = await db.budgetDao.watchPolicies('w-1').first;
      expect(rows, hasLength(1));
    });

    test('upsertPolicy replaces on conflict (same id PK)', () async {
      await seedPolicy(id: 'bp-1', ws: 'w-1', monthlyBudgetMicros: 1000);
      await seedPolicy(id: 'bp-1', ws: 'w-1', monthlyBudgetMicros: 2000);
      final row = await db.budgetDao.getPolicyById('w-1', 'bp-1');
      expect(row?.monthlyBudgetMicros, 2000);
    });

    test('getPolicyById is workspace-scoped', () async {
      await seedPolicy(id: 'bp-1', ws: 'w-1');
      expect((await db.budgetDao.getPolicyById('w-1', 'bp-1'))?.id, 'bp-1');
      expect(await db.budgetDao.getPolicyById('w-2', 'bp-1'), isNull);
      expect(await db.budgetDao.getPolicyById('w-1', 'missing'), isNull);
    });

    test('getPolicyForScope is workspace-scoped', () async {
      await seedPolicy(id: 'bp-1', ws: 'w-1');
      await seedPolicy(id: 'bp-2', ws: 'w-2');
      expect(
        (await db.budgetDao.getPolicyForScope('w-1', 'workspace', 'w-1'))?.id,
        'bp-1',
      );
      expect(
        await db.budgetDao.getPolicyForScope('w-2', 'workspace', 'w-1'),
        isNull,
      );
      expect(
        (await db.budgetDao.getPolicyForScope('w-2', 'workspace', 'w-2'))?.id,
        'bp-2',
      );
    });

    test(
      'deletePolicy is workspace-scoped — foreign workspace is a no-op',
      () async {
        await seedPolicy(id: 'bp-1', ws: 'w-1');
        expect(await db.budgetDao.deletePolicy('w-2', 'bp-1'), 0);
        expect(await db.budgetDao.getPolicyById('w-1', 'bp-1'), isNotNull);
        expect(await db.budgetDao.deletePolicy('w-1', 'bp-1'), 1);
        expect(await db.budgetDao.getPolicyById('w-1', 'bp-1'), isNull);
      },
    );
  });

  group('BudgetDao incidents', () {
    Future<void> seedIncident({
      required String id,
      required String ws,
      bool hardStop = false,
    }) => db.budgetDao.insertIncident(
      BudgetIncidentsTableCompanion.insert(
        id: id,
        workspaceId: ws,
        scopeType: 'workspace',
        scopeId: ws,
        spentMicros: const Value(800),
        budgetMicros: const Value(1000),
        isHardStop: Value(hardStop),
        reason: 'soft_threshold',
      ),
    );

    test('watchIncidents is workspace-scoped, newest first', () async {
      await seedIncident(id: 'bi-1', ws: 'w-1');
      await seedIncident(id: 'bi-2', ws: 'w-2');
      final rows = await db.budgetDao.watchIncidents('w-1').first;
      expect(rows, hasLength(1));
      expect(rows.first.id, 'bi-1');
    });
  });
}
