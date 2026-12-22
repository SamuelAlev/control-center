/// A durable record of a workspace's budget threshold being crossed.
///
/// A soft incident ([isHardStop] is false) records a warning; a hard incident
/// records that the budget is spent, from when on wakes and spawns of the
/// workspace are refused until the month turns or the budget is raised.
class BudgetIncident {
  /// Creates a [BudgetIncident].
  const BudgetIncident({
    required this.id,
    required this.workspaceId,
    this.policyId,
    required this.scopeType,
    required this.scopeId,
    required this.spentMicros,
    required this.budgetMicros,
    this.isHardStop = false,
    required this.reason,
    required this.triggeredAt,
  });

  /// Unique incident identifier.
  final String id;

  /// Owning workspace.
  final String workspaceId;

  /// Budget policy that triggered the incident, if any.
  final String? policyId;

  /// Scope type, always `workspace`.
  final String scopeType;

  /// Identifier within the scope: the workspace id.
  final String scopeId;

  /// Micro-dollars spent when the incident fired.
  final int spentMicros;

  /// Budget ceiling in micro-dollars when the incident fired.
  final int budgetMicros;

  /// Whether this incident hard-stopped the scope.
  final bool isHardStop;

  /// Human-readable reason.
  final String reason;

  /// When the incident fired.
  final DateTime triggeredAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BudgetIncident &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          workspaceId == other.workspaceId &&
          policyId == other.policyId &&
          scopeType == other.scopeType &&
          scopeId == other.scopeId &&
          spentMicros == other.spentMicros &&
          budgetMicros == other.budgetMicros &&
          isHardStop == other.isHardStop &&
          reason == other.reason &&
          triggeredAt == other.triggeredAt;

  @override
  int get hashCode => Object.hash(
    id,
    workspaceId,
    policyId,
    scopeType,
    scopeId,
    spentMicros,
    budgetMicros,
    isHardStop,
    reason,
    triggeredAt,
  );
}
