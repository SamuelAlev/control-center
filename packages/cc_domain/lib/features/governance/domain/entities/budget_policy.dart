import 'package:cc_domain/features/governance/domain/value_objects/budget_scope.dart';

/// Why a wake or a spawn is refused for budget: the workspace's monthly
/// budget is spent and its policy hard-stops.
class BudgetBlock {
  /// Creates a budget block.
  const BudgetBlock({
    required this.reason,
    required this.workspaceId,
    required this.spentMicros,
    required this.budgetMicros,
  });

  /// Machine-readable reason (`budget_exhausted`).
  final String reason;

  /// The workspace whose budget is spent.
  final String workspaceId;

  /// Micro-dollars spent in the current month when the check ran.
  final int spentMicros;

  /// The monthly ceiling in micro-dollars.
  final int budgetMicros;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BudgetBlock &&
          reason == other.reason &&
          workspaceId == other.workspaceId &&
          spentMicros == other.spentMicros &&
          budgetMicros == other.budgetMicros;

  @override
  int get hashCode =>
      Object.hash(reason, workspaceId, spentMicros, budgetMicros);
}

/// A workspace's monthly spending limit and thresholds.
///
/// The scope is always the workspace ([scopeType] `workspace`, [scopeId] the
/// workspace id): the budget covers every run of the workspace.
class BudgetPolicy {
  /// Creates a budget policy. [scopeId] must equal [workspaceId].
  BudgetPolicy({
    required this.id,
    required this.workspaceId,
    required this.monthlyBudgetMicros,
    this.scopeType = 'workspace',
    String? scopeId,
    this.softThresholdPercent = 80,
    this.hardStopEnabled = true,
    this.spentMicros = 0,
    this.status = 'active',
    this.periodStart,
    this.periodEnd,
    this.createdAt,
  }) : scopeId = scopeId ?? workspaceId {
    if (id.isEmpty) {
      throw ArgumentError('BudgetPolicy.id must not be empty');
    }
    if (workspaceId.isEmpty) {
      throw ArgumentError('BudgetPolicy.workspaceId must not be empty');
    }
    BudgetScopeType.parse(scopeType);
    if (this.scopeId != workspaceId) {
      throw ArgumentError.value(
        this.scopeId,
        'scopeId',
        'a workspace budget is scoped to its own workspace',
      );
    }
    BudgetPolicyStatus.parse(status);
    if (softThresholdPercent < 0 || softThresholdPercent > 100) {
      throw ArgumentError.value(
        softThresholdPercent,
        'softThresholdPercent',
        'must be 0..100',
      );
    }
  }

  /// Unique identifier for this policy.
  final String id;

  /// Owning workspace (the isolation boundary and the budget's scope).
  final String workspaceId;

  /// Scope type, always `workspace` ([BudgetScopeType.workspace]).
  final String scopeType;

  /// Scope identifier, always [workspaceId].
  final String scopeId;

  /// Monthly budget in micro-dollars (0 or negative means unlimited).
  final int monthlyBudgetMicros;

  /// Percentage of budget at which a soft threshold warning fires.
  final int softThresholdPercent;

  /// Whether to refuse wakes and spawns when the budget is exhausted.
  final bool hardStopEnabled;

  /// Total micro-dollars spent in the current billing period.
  final int spentMicros;

  /// Current status of this budget policy ([BudgetPolicyStatus] wire value).
  final String status;

  /// Start of the current billing period.
  final DateTime? periodStart;

  /// End of the current billing period.
  final DateTime? periodEnd;

  /// When this policy was created.
  final DateTime? createdAt;

  /// Whether this policy has no spending limit.
  bool get isUnlimited => monthlyBudgetMicros <= 0;

  /// Whether the policy is in force.
  bool get isActive => status == BudgetPolicyStatus.active.wire;

  /// Whether the budget has been fully consumed.
  bool get isExhausted =>
      spentMicros >= monthlyBudgetMicros && monthlyBudgetMicros > 0;

  /// Whether spending has crossed the soft threshold.
  bool get isNearLimit =>
      monthlyBudgetMicros > 0 &&
      spentMicros >= (monthlyBudgetMicros * softThresholdPercent ~/ 100);

  /// Micro-dollars remaining before the budget is exhausted.
  int get remainingMicros => monthlyBudgetMicros - spentMicros;

  /// Percentage of the budget that has been spent (0–100).
  int get spentPercent {
    if (monthlyBudgetMicros <= 0) {
      return 0;
    }
    return ((spentMicros * 100) ~/ monthlyBudgetMicros).clamp(0, 100);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BudgetPolicy &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          workspaceId == other.workspaceId &&
          scopeType == other.scopeType &&
          scopeId == other.scopeId &&
          monthlyBudgetMicros == other.monthlyBudgetMicros &&
          softThresholdPercent == other.softThresholdPercent &&
          hardStopEnabled == other.hardStopEnabled &&
          spentMicros == other.spentMicros &&
          status == other.status &&
          periodStart == other.periodStart &&
          periodEnd == other.periodEnd &&
          createdAt == other.createdAt;

  @override
  int get hashCode => Object.hash(
    id,
    workspaceId,
    scopeType,
    scopeId,
    monthlyBudgetMicros,
    softThresholdPercent,
    hardStopEnabled,
    spentMicros,
    status,
    periodStart,
    periodEnd,
    createdAt,
  );

  /// Returns a copy of this policy with the given fields replaced.
  BudgetPolicy copyWith({
    String? id,
    int? monthlyBudgetMicros,
    int? softThresholdPercent,
    bool? hardStopEnabled,
    int? spentMicros,
    String? status,
    DateTime? periodStart,
    bool removePeriodStart = false,
    DateTime? periodEnd,
    bool removePeriodEnd = false,
    DateTime? createdAt,
    bool removeCreatedAt = false,
  }) {
    return BudgetPolicy(
      id: id ?? this.id,
      workspaceId: workspaceId,
      scopeType: scopeType,
      scopeId: scopeId,
      monthlyBudgetMicros: monthlyBudgetMicros ?? this.monthlyBudgetMicros,
      softThresholdPercent: softThresholdPercent ?? this.softThresholdPercent,
      hardStopEnabled: hardStopEnabled ?? this.hardStopEnabled,
      spentMicros: spentMicros ?? this.spentMicros,
      status: status ?? this.status,
      periodStart: removePeriodStart ? null : (periodStart ?? this.periodStart),
      periodEnd: removePeriodEnd ? null : (periodEnd ?? this.periodEnd),
      createdAt: removeCreatedAt ? null : (createdAt ?? this.createdAt),
    );
  }
}
