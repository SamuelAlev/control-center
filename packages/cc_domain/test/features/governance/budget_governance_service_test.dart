import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/observability_events.dart';
import 'package:cc_domain/features/governance/domain/entities/budget_incident.dart';
import 'package:cc_domain/features/governance/domain/entities/budget_policy.dart';
import 'package:cc_domain/features/governance/domain/entities/workspace_budget.dart';
import 'package:cc_domain/features/governance/domain/ports/workspace_spend_reader.dart';
import 'package:cc_domain/features/governance/domain/repositories/budget_policy_repository.dart';
import 'package:cc_domain/features/governance/domain/services/budget_governance_service.dart';
import 'package:test/test.dart';

class _Budgets implements BudgetPolicyRepository {
  BudgetPolicy? policy;
  final incidents = <BudgetIncident>[];

  @override
  Future<BudgetPolicy?> policyForWorkspace(String workspaceId) async =>
      policy?.workspaceId == workspaceId ? policy : null;

  @override
  Future<void> recordIncident(BudgetIncident incident) async =>
      incidents.add(incident);

  @override
  Future<void> upsertPolicy(BudgetPolicy p) async => policy = p;

  @override
  Future<void> deletePolicy(String workspaceId, String id) async {
    if (policy?.workspaceId == workspaceId && policy?.id == id) {
      policy = null;
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Spend implements WorkspaceSpendReader {
  int micros = 0;
  DateTime? askedSince;

  @override
  Future<int> spentMicrosSince(String workspaceId, DateTime since) async {
    askedSince = since;
    return micros;
  }
}

void main() {
  late _Budgets budgets;
  late _Spend spend;
  late DomainEventBus bus;
  late BudgetGovernanceService service;

  setUp(() {
    budgets = _Budgets();
    spend = _Spend();
    bus = DomainEventBus();
    service = BudgetGovernanceService(
      budgetRepository: budgets,
      spendReader: spend,
      eventBus: bus,
      clock: () => DateTime.utc(2026, 12, 20, 15),
    );
  });

  tearDown(() => bus.dispose());

  BudgetPolicy policy({
    int budget = 1000,
    bool hardStop = true,
    String status = 'active',
  }) => BudgetPolicy(
    id: 'p1',
    workspaceId: 'ws',
    monthlyBudgetMicros: budget,
    hardStopEnabled: hardStop,
    status: status,
  );

  group('BudgetPolicy', () {
    test('is scoped to its own workspace', () {
      expect(policy().scopeType, 'workspace');
      expect(policy().scopeId, 'ws');
      expect(
        () => BudgetPolicy(
          id: 'p',
          workspaceId: 'ws',
          scopeId: 'other',
          monthlyBudgetMicros: 1,
        ),
        throwsArgumentError,
      );
      expect(
        () => BudgetPolicy(
          id: 'p',
          workspaceId: 'ws',
          scopeType: 'agent',
          monthlyBudgetMicros: 1,
        ),
        throwsArgumentError,
      );
    });
  });

  group('blockFor', () {
    test('no policy, no block', () async {
      spend.micros = 1 << 40;
      expect(await service.blockFor('ws'), isNull);
    });

    test('spend under the ceiling runs', () async {
      budgets.policy = policy();
      spend.micros = 999;
      expect(await service.blockFor('ws'), isNull);
    });

    test('spend at the ceiling blocks, counted from the month start', () async {
      budgets.policy = policy();
      spend.micros = 1000;
      final block = await service.blockFor('ws');
      expect(block?.reason, BudgetGovernanceService.budgetExhausted);
      expect(block?.spentMicros, 1000);
      expect(block?.budgetMicros, 1000);
      expect(spend.askedSince, DateTime.utc(2026, 12));
    });

    test('a paused, unlimited or soft-only policy never blocks', () async {
      spend.micros = 5000;
      for (final p in [
        policy(status: 'paused'),
        policy(budget: 0),
        policy(hardStop: false),
      ]) {
        budgets.policy = p;
        expect(await service.blockFor('ws'), isNull);
      }
    });
  });

  group('evaluate', () {
    test('records a soft warning at the threshold', () async {
      budgets.policy = policy();
      spend.micros = 800;
      final events = <BudgetThresholdCrossed>[];
      final sub = bus.on<BudgetThresholdCrossed>().listen(events.add);
      final decision = await service.evaluate('ws');
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      expect(decision.outcome, BudgetOutcome.softWarning);
      expect(budgets.incidents.single.isHardStop, isFalse);
      expect(budgets.incidents.single.scopeType, 'workspace');
      expect(events.single.isHardStop, isFalse);
    });

    test('records a hard stop at the ceiling', () async {
      budgets.policy = policy();
      spend.micros = 1200;
      final decision = await service.evaluate('ws');
      expect(decision.isHardStop, isTrue);
      expect(budgets.incidents.single.isHardStop, isTrue);
      expect(budgets.incidents.single.scopeId, 'ws');
    });

    test('below the threshold records nothing', () async {
      budgets.policy = policy();
      spend.micros = 10;
      expect((await service.evaluate('ws')).outcome, BudgetOutcome.ok);
      expect(budgets.incidents, isEmpty);
    });
  });

  group('budgetOf and setLimit', () {
    test(
      'a workspace without a policy has no limit and is not blocked',
      () async {
        spend.micros = 5;
        final budget = await service.budgetOf('ws');
        expect(budget.limitMicros, isNull);
        expect(budget.spentMicros, 5);
        expect(budget.blocked, isFalse);
        expect(budget.monthStart, DateTime.utc(2026, 12));
        expect(budget.softThresholdPercent, 80);
        expect(budget.hardStop, isTrue);
      },
    );

    test('a first limit creates the workspace policy in force', () async {
      spend.micros = 2000;
      final budget = await service.setLimit('ws', limitMicros: 1000);
      expect(budgets.policy!.workspaceId, 'ws');
      expect(budgets.policy!.scopeId, 'ws');
      expect(budgets.policy!.monthlyBudgetMicros, 1000);
      expect(budgets.policy!.isActive, isTrue);
      expect(budget.limitMicros, 1000);
      expect(budget.blocked, isTrue);
      expect(await service.blockFor('ws'), isNotNull);
    });

    test('a raise keeps the policy id and its thresholds and lifts the '
        'block', () async {
      budgets.policy = policy(
        status: 'paused',
      ).copyWith(softThresholdPercent: 50);
      spend.micros = 1500;
      final budget = await service.setLimit('ws', limitMicros: 3000);
      expect(budgets.policy!.id, 'p1');
      expect(budgets.policy!.softThresholdPercent, 50);
      expect(budgets.policy!.isActive, isTrue);
      expect(budget.blocked, isFalse);
      expect(budget.nearLimit, isTrue);
      expect(await service.blockFor('ws'), isNull);
    });

    test('null removes the limit', () async {
      budgets.policy = policy();
      spend.micros = 5000;
      final budget = await service.setLimit('ws', limitMicros: null);
      expect(budgets.policy, isNull);
      expect(budget.limitMicros, isNull);
      expect(budget.blocked, isFalse);
    });

    test('without the hard stop the limit never blocks', () async {
      spend.micros = 5000;
      final budget = await service.setLimit(
        'ws',
        limitMicros: 1000,
        hardStop: false,
      );
      expect(budget.blocked, isFalse);
      expect(await service.blockFor('ws'), isNull);
    });

    test('refuses a limit out of range and a bad threshold', () async {
      for (final bad in [0, -1, BudgetGovernanceService.maxLimitMicros + 1]) {
        await expectLater(
          service.setLimit('ws', limitMicros: bad),
          throwsArgumentError,
        );
      }
      await expectLater(
        service.setLimit('ws', limitMicros: 10, softThresholdPercent: 101),
        throwsArgumentError,
      );
      expect(budgets.policy, isNull);
    });
  });

  group('WorkspaceBudget', () {
    final budget = WorkspaceBudget(
      limitMicros: 1000,
      softThresholdPercent: 80,
      hardStop: true,
      spentMicros: 900,
      monthStart: DateTime.utc(2026, 12),
      blocked: false,
    );

    test('round-trips its wire shape', () {
      expect(budget.toJson(), {
        'monthly_micros': 1000,
        'soft_threshold_percent': 80,
        'hard_stop': true,
        'spent_micros': 900,
        'month_start': '2026-12-01T00:00:00.000Z',
        'blocked': false,
      });
      expect(WorkspaceBudget.fromJson(budget.toJson()), budget);
      expect(budget.spentPercent, 90);
      expect(budget.nearLimit, isTrue);
    });

    test('refuses a malformed wire value', () {
      expect(
        () => WorkspaceBudget.fromJson({...budget.toJson(), 'blocked': 'no'}),
        throwsFormatException,
      );
      expect(
        () =>
            WorkspaceBudget.fromJson({...budget.toJson(), 'monthly_micros': 0}),
        throwsFormatException,
      );
    });
  });
}
