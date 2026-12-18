import 'package:cc_domain/features/rigs/domain/entities/rig.dart';

/// What an open does when the host's rig memory budget has no room left.
enum RigBudgetPolicy {
  /// Close the least recently used machines nobody is using until the new one
  /// fits. What a person's open does: they asked for a machine in front of
  /// them, and an idle one somewhere else is the cheaper loss.
  evictIdle,

  /// Close nothing and refuse with [RigBudgetFullException]. What an agent
  /// tool's open does: a model must not close somebody's idle machine as a
  /// side effect of wanting its own, so it is told which machines it could
  /// close itself and decides.
  refuse,
}

/// An open refused because the rig memory budget is full
/// ([RigBudgetPolicy.refuse]).
///
/// [idleRigs] are the machines the evicting policy would have closed, least
/// recently used first. They may belong to any space of any workspace, so a
/// caller names only those its own caller may reach.
class RigBudgetFullException implements Exception {
  /// Creates a [RigBudgetFullException].
  const RigBudgetFullException({
    required this.wantedMb,
    required this.committedMb,
    required this.budgetMb,
    required this.idleRigs,
  });

  /// The `data.kind` a refusal built from this carries.
  static const String kind = 'rig_budget_full';

  /// What the refused machine needed.
  final int wantedMb;

  /// What live machines and in-flight opens already hold.
  final int committedMb;

  /// The host's ceiling.
  final int budgetMb;

  /// Machines nobody is driving, watching or typing in, least recently used
  /// first: closing them would make room.
  final List<Rig> idleRigs;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! RigBudgetFullException ||
        other.wantedMb != wantedMb ||
        other.committedMb != committedMb ||
        other.budgetMb != budgetMb ||
        other.idleRigs.length != idleRigs.length) {
      return false;
    }
    for (var i = 0; i < idleRigs.length; i++) {
      if (other.idleRigs[i] != idleRigs[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode =>
      Object.hash(wantedMb, committedMb, budgetMb, Object.hashAll(idleRigs));

  @override
  String toString() =>
      'RigBudgetFullException: a ${wantedMb}MB rig does not fit '
      '(${committedMb}MB of ${budgetMb}MB committed)';
}
