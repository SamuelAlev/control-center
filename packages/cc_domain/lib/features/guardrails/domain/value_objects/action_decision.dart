/// A guardrail decision (PRD 24). Ordered by restrictiveness so conflicts
/// resolve most-restrictive: `deny > prompt > allow`.
enum ActionDecision {
  /// Allow without asking.
  allow('allow', 0),

  /// Ask the operator once (fail-closed if no approver).
  prompt('prompt', 1),

  /// Refuse, terminally, with an informative reason.
  deny('deny', 2);

  const ActionDecision(this.wire, this.restrictiveness);

  /// Stable wire/storage string.
  final String wire;

  /// Higher = more restrictive (used for most-restrictive combination).
  final int restrictiveness;

  /// Parses an [ActionDecision] from its [wire] string, defaulting to [prompt]
  /// (the safe middle when a stored value is unrecognized).
  static ActionDecision fromWire(String value) => ActionDecision.values
      .firstWhere((d) => d.wire == value, orElse: () => ActionDecision.prompt);

  /// Whether this decision is strictly more restrictive than [other].
  bool isMoreRestrictiveThan(ActionDecision other) =>
      restrictiveness > other.restrictiveness;

  /// The more restrictive of two decisions (deny > prompt > allow).
  static ActionDecision mostRestrictive(ActionDecision a, ActionDecision b) =>
      a.restrictiveness >= b.restrictiveness ? a : b;
}

/// The scope a rule applies at (PRD 24 §2). Precedence when resolving:
/// `space > workspace`.
enum ActionScopeType {
  /// Applies to a whole workspace (least specific).
  workspace('workspace'),

  /// Applies to a single space (most specific).
  space('space');

  const ActionScopeType(this.wire);

  /// Stable wire/storage string.
  final String wire;

  /// Parses an [ActionScopeType] from its [wire] string. Throws
  /// [ArgumentError] for any other value: reading an unknown scope as the
  /// workspace would widen a rule meant for something narrower.
  static ActionScopeType fromWire(String value) =>
      ActionScopeType.values.firstWhere(
        (s) => s.wire == value,
        orElse: () =>
            throw ArgumentError.value(value, 'value', 'not an ActionScopeType'),
      );
}

/// Where a stored guardrail rule came from.
enum ActionPolicyProvenance {
  /// A rule a person set on the policy surface (or a template applied).
  user('user'),

  /// A materialized "remember this decision" answer: a standing approval.
  remembered('remembered');

  const ActionPolicyProvenance(this.wire);

  /// Stable wire/storage string (`ActionPolicyRule.provenance`).
  final String wire;

  /// The stored provenance spelled [value]; throws [ArgumentError] for any
  /// other string. A `managed` rule is resolved from the managed policies and
  /// never stored as a workspace rule.
  static ActionPolicyProvenance parse(String value) => values.firstWhere(
    (v) => v.wire == value,
    orElse: () => throw ArgumentError.value(
      value,
      'value',
      'not a stored rule provenance',
    ),
  );
}
