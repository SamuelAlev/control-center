/// A workspace's monthly budget as a person reads it: the limit, what the
/// workspace spent this month, and whether the limit now blocks.
///
/// Money is in micro-dollars (1 USD = 1,000,000). The month is the UTC
/// calendar month that starts at [monthStart]; spend is the cost of every run
/// of the workspace that started in it.
class WorkspaceBudget {
  /// Creates a [WorkspaceBudget].
  WorkspaceBudget({
    required this.limitMicros,
    required this.softThresholdPercent,
    required this.hardStop,
    required this.spentMicros,
    required this.monthStart,
    required this.blocked,
  }) {
    final limit = limitMicros;
    if (limit != null && limit <= 0) {
      throw ArgumentError.value(limit, 'limitMicros', 'must be positive');
    }
    if (softThresholdPercent < 0 || softThresholdPercent > 100) {
      throw ArgumentError.value(
        softThresholdPercent,
        'softThresholdPercent',
        'must be 0..100',
      );
    }
    if (spentMicros < 0) {
      throw ArgumentError.value(spentMicros, 'spentMicros', 'must be >= 0');
    }
  }

  /// Decodes the wire shape of [toJson]. Throws [FormatException] on a
  /// malformed value.
  factory WorkspaceBudget.fromJson(Map<String, Object?> json) {
    final limit = json['monthly_micros'];
    final soft = json['soft_threshold_percent'];
    final hardStop = json['hard_stop'];
    final spent = json['spent_micros'];
    final monthStart = json['month_start'];
    final blocked = json['blocked'];
    if ((limit != null && limit is! num) ||
        soft is! num ||
        hardStop is! bool ||
        spent is! num ||
        monthStart is! String ||
        blocked is! bool) {
      throw FormatException('Not a workspace budget: $json');
    }
    try {
      return WorkspaceBudget(
        limitMicros: (limit as num?)?.toInt(),
        softThresholdPercent: soft.toInt(),
        hardStop: hardStop,
        spentMicros: spent.toInt(),
        monthStart: DateTime.parse(monthStart),
        blocked: blocked,
      );
    } on ArgumentError catch (e) {
      throw FormatException('Not a workspace budget: ${e.message}');
    }
  }

  /// The monthly limit, or null when the workspace has none.
  final int? limitMicros;

  /// The share of the limit at which spend counts as near the limit.
  final int softThresholdPercent;

  /// Whether reaching the limit holds unattended runs and refuses
  /// child-conversation spawns. Without it the limit only records a warning.
  final bool hardStop;

  /// Micro-dollars spent since [monthStart].
  final int spentMicros;

  /// The start of the current UTC month, when spend is counted from.
  final DateTime monthStart;

  /// Whether the limit blocks right now (a limit with the hard stop, reached).
  final bool blocked;

  /// Whether the workspace has a limit.
  bool get hasLimit => limitMicros != null;

  /// Spend as a share of the limit, 0 to 100; 0 without a limit.
  int get spentPercent {
    final limit = limitMicros;
    if (limit == null) {
      return 0;
    }
    return ((spentMicros * 100) ~/ limit).clamp(0, 100);
  }

  /// Whether spend reached the soft threshold of the limit.
  bool get nearLimit {
    final limit = limitMicros;
    return limit != null && spentMicros >= limit * softThresholdPercent ~/ 100;
  }

  /// The wire shape (`budget.getForWorkspace` and its neighbours).
  Map<String, Object?> toJson() => {
    'monthly_micros': limitMicros,
    'soft_threshold_percent': softThresholdPercent,
    'hard_stop': hardStop,
    'spent_micros': spentMicros,
    'month_start': monthStart.toUtc().toIso8601String(),
    'blocked': blocked,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkspaceBudget &&
          limitMicros == other.limitMicros &&
          softThresholdPercent == other.softThresholdPercent &&
          hardStop == other.hardStop &&
          spentMicros == other.spentMicros &&
          monthStart == other.monthStart &&
          blocked == other.blocked;

  @override
  int get hashCode => Object.hash(
    limitMicros,
    softThresholdPercent,
    hardStop,
    spentMicros,
    monthStart,
    blocked,
  );

  @override
  String toString() =>
      'WorkspaceBudget(limit: $limitMicros, spent: $spentMicros, '
      'blocked: $blocked)';
}
