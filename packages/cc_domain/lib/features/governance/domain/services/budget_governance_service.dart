import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/observability_events.dart';
import 'package:cc_domain/core/domain/services/activity_logger.dart';
import 'package:cc_domain/core/domain/value_objects/money.dart';
import 'package:cc_domain/core/logging/cc_domain_log.dart';
import 'package:cc_domain/features/governance/domain/entities/budget_incident.dart';
import 'package:cc_domain/features/governance/domain/entities/budget_policy.dart';
import 'package:cc_domain/features/governance/domain/entities/workspace_budget.dart';
import 'package:cc_domain/features/governance/domain/ports/workspace_spend_reader.dart';
import 'package:cc_domain/features/governance/domain/repositories/budget_policy_repository.dart';
import 'package:cc_domain/features/governance/domain/value_objects/budget_scope.dart';
import 'package:uuid/uuid.dart';

/// The outcome of a budget governance evaluation.
enum BudgetOutcome {
  /// Spend is comfortably below the soft threshold.
  ok,

  /// Spend crossed the soft threshold; a warning incident was recorded.
  softWarning,

  /// Spend exhausted the budget; a hard incident was recorded and wakes and
  /// spawns of the workspace are refused from now on.
  hardStop,
}

/// The decision returned by [BudgetGovernanceService.evaluate].
class BudgetDecision {
  /// Creates a [BudgetDecision].
  const BudgetDecision({
    required this.outcome,
    required this.spentMicros,
    required this.budgetMicros,
    this.incident,
  });

  /// What the evaluation concluded.
  final BudgetOutcome outcome;

  /// Micro-dollars spent in the current month.
  final int spentMicros;

  /// The budget ceiling (0 means unlimited — outcome is always [BudgetOutcome.ok]).
  final int budgetMicros;

  /// The incident recorded, when one was raised.
  final BudgetIncident? incident;

  /// Whether the budget is spent and hard-stops.
  bool get isHardStop => outcome == BudgetOutcome.hardStop;
}

/// Enforces the workspace budget.
///
/// [blockFor] is asked before every wake and every child-conversation spawn:
/// it refuses once the month's spend reaches an active, hard-stopping workspace policy.
/// [evaluate] runs after each run settles and records a durable
/// [BudgetIncident] (a warning at the soft threshold, a hard stop at the
/// ceiling). Spend is the sum of the workspace's runs since the start of the
/// current UTC month.
class BudgetGovernanceService {
  /// Creates a [BudgetGovernanceService].
  BudgetGovernanceService({
    required BudgetPolicyRepository budgetRepository,
    required WorkspaceSpendReader spendReader,
    this._eventBus,
    ActivityLogger? activityLogger,
    DateTime Function()? clock,
  }) : _budgets = budgetRepository,
       _spend = spendReader,
       _audit = activityLogger,
       _clock = clock ?? DateTime.now;

  final BudgetPolicyRepository _budgets;
  final WorkspaceSpendReader _spend;
  final DomainEventBus? _eventBus;
  final ActivityLogger? _audit;
  final DateTime Function() _clock;

  static const _uuid = Uuid();
  static const _tag = 'BudgetGovernanceService';

  /// Reason of a [BudgetBlock] for a spent budget.
  static const String budgetExhausted = 'budget_exhausted';

  /// The start of the current UTC month.
  DateTime monthStart() {
    final now = _clock().toUtc();
    return DateTime.utc(now.year, now.month);
  }

  /// Micro-dollars [workspaceId] has spent since the start of the current
  /// UTC month.
  Future<int> spentThisMonthMicros(String workspaceId) =>
      _spend.spentMicrosSince(workspaceId, monthStart());

  /// The block that refuses a wake or a spawn in [workspaceId], or null when
  /// the workspace may run: no policy, an unlimited or paused one, one that
  /// does not hard-stop, or spend still under the ceiling.
  Future<BudgetBlock?> blockFor(String workspaceId) async {
    final policy = await _budgets.policyForWorkspace(workspaceId);
    if (policy == null ||
        !policy.isActive ||
        policy.isUnlimited ||
        !policy.hardStopEnabled) {
      return null;
    }
    final spent = await spentThisMonthMicros(workspaceId);
    if (spent < policy.monthlyBudgetMicros) {
      return null;
    }
    return BudgetBlock(
      reason: budgetExhausted,
      workspaceId: workspaceId,
      spentMicros: spent,
      budgetMicros: policy.monthlyBudgetMicros,
    );
  }

  /// The highest monthly limit a workspace may set: 1,000,000 USD.
  static const int maxLimitMicros = 1000000 * microsPerDollar;

  /// The soft threshold a new limit gets when none is given.
  static const int defaultSoftThresholdPercent = 80;

  /// [workspaceId]'s budget as a person reads it: the limit (none when the
  /// workspace has no active policy with one), this month's spend and
  /// whether the limit blocks now ([blockFor]).
  Future<WorkspaceBudget> budgetOf(String workspaceId) async {
    final policy = await _budgets.policyForWorkspace(workspaceId);
    final limited = policy != null && policy.isActive && !policy.isUnlimited;
    final spent = await spentThisMonthMicros(workspaceId);
    return WorkspaceBudget(
      limitMicros: limited ? policy.monthlyBudgetMicros : null,
      softThresholdPercent:
          policy?.softThresholdPercent ?? defaultSoftThresholdPercent,
      hardStop: policy?.hardStopEnabled ?? true,
      spentMicros: spent < 0 ? 0 : spent,
      monthStart: monthStart(),
      blocked:
          limited &&
          policy.hardStopEnabled &&
          spent >= policy.monthlyBudgetMicros,
    );
  }

  /// Emits whenever [workspaceId]'s budget policy is written.
  Stream<void> watchPolicy(String workspaceId) =>
      _budgets.watchPolicies(workspaceId).map((_) {});

  /// Sets [workspaceId]'s monthly limit to [limitMicros], or removes the
  /// limit when it is null. [softThresholdPercent] and [hardStop] keep the
  /// stored values when omitted (80 and on for a first limit). Setting a
  /// limit puts the policy in force. Throws [ArgumentError] for a limit that
  /// is not above 0 and at most [maxLimitMicros], or a threshold outside
  /// 0..100.
  Future<WorkspaceBudget> setLimit(
    String workspaceId, {
    required int? limitMicros,
    int? softThresholdPercent,
    bool? hardStop,
  }) async {
    final existing = await _budgets.policyForWorkspace(workspaceId);
    if (limitMicros == null) {
      if (existing != null) {
        await _budgets.deletePolicy(workspaceId, existing.id);
      }
      return budgetOf(workspaceId);
    }
    if (limitMicros <= 0 || limitMicros > maxLimitMicros) {
      throw ArgumentError.value(
        limitMicros,
        'limitMicros',
        'must be above 0 and at most ${formatUsdMicros(maxLimitMicros)}',
      );
    }
    final policy = existing == null
        ? BudgetPolicy(
            id: _uuid.v4(),
            workspaceId: workspaceId,
            monthlyBudgetMicros: limitMicros,
            softThresholdPercent:
                softThresholdPercent ?? defaultSoftThresholdPercent,
            hardStopEnabled: hardStop ?? true,
            periodStart: monthStart(),
            createdAt: _clock(),
          )
        : existing.copyWith(
            monthlyBudgetMicros: limitMicros,
            softThresholdPercent: softThresholdPercent,
            hardStopEnabled: hardStop,
            status: BudgetPolicyStatus.active.wire,
          );
    await _budgets.upsertPolicy(policy);
    return budgetOf(workspaceId);
  }

  /// Evaluates [workspaceId] against its budget and records an incident when
  /// the spend crosses the soft threshold or the ceiling.
  Future<BudgetDecision> evaluate(String workspaceId) async {
    final policy = await _budgets.policyForWorkspace(workspaceId);
    if (policy == null || !policy.isActive || policy.isUnlimited) {
      return BudgetDecision(
        outcome: BudgetOutcome.ok,
        spentMicros: 0,
        budgetMicros: policy?.monthlyBudgetMicros ?? 0,
      );
    }
    final budget = policy.monthlyBudgetMicros;
    final spent = await spentThisMonthMicros(workspaceId);

    if (spent >= budget && policy.hardStopEnabled) {
      final incident = await _record(
        policy: policy,
        spent: spent,
        isHardStop: true,
        reason: budgetExhausted,
      );
      CcDomainLog.warning(
        '$_tag: workspace $workspaceId budget spent '
        '(${formatUsdMicros(spent)}/${formatUsdMicros(budget)})',
      );
      return BudgetDecision(
        outcome: BudgetOutcome.hardStop,
        spentMicros: spent,
        budgetMicros: budget,
        incident: incident,
      );
    }

    if (spent >= budget * policy.softThresholdPercent ~/ 100) {
      final incident = await _record(
        policy: policy,
        spent: spent,
        isHardStop: false,
        reason: 'soft_threshold',
      );
      return BudgetDecision(
        outcome: BudgetOutcome.softWarning,
        spentMicros: spent,
        budgetMicros: budget,
        incident: incident,
      );
    }

    return BudgetDecision(
      outcome: BudgetOutcome.ok,
      spentMicros: spent,
      budgetMicros: budget,
    );
  }

  Future<BudgetIncident> _record({
    required BudgetPolicy policy,
    required int spent,
    required bool isHardStop,
    required String reason,
  }) async {
    final now = _clock();
    final workspaceId = policy.workspaceId;
    final incident = BudgetIncident(
      id: _uuid.v4(),
      workspaceId: workspaceId,
      policyId: policy.id,
      scopeType: BudgetScopeType.workspace.wire,
      scopeId: workspaceId,
      spentMicros: spent,
      budgetMicros: policy.monthlyBudgetMicros,
      isHardStop: isHardStop,
      reason: reason,
      triggeredAt: now,
    );
    await _budgets.recordIncident(incident);
    _eventBus?.publish(
      BudgetThresholdCrossed(
        workspaceId: workspaceId,
        scopeType: BudgetScopeType.workspace.wire,
        scopeId: workspaceId,
        spentMicros: spent,
        budgetMicros: policy.monthlyBudgetMicros,
        isHardStop: isHardStop,
        occurredAt: now,
      ),
    );
    _audit?.log(
      actorType: 'system',
      action: isHardStop ? 'budget_hard_stop' : 'budget_soft_warning',
      entityType: 'workspace',
      entityId: workspaceId,
      workspaceId: workspaceId,
      details:
          '${formatUsdMicros(spent)}/'
          '${formatUsdMicros(policy.monthlyBudgetMicros)}',
    );
    return incident;
  }
}
