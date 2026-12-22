import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';

/// The reason a run is held when it reached its cost cap
/// (`pipeline_runs.max_cost_micros`).
const String kBudgetCapHoldReason = 'budget_cap';

/// The reserved state key a held run carries while it is held: the
/// [PipelineBudgetHold] as JSON (`reason`, `cap_micros`, `spent_micros`,
/// `held_at`). Written and removed only by the engine.
const String kBudgetHoldStateKey = '__hold__';

/// The highest cost cap a pipeline or a raise may set: 1,000 USD in
/// micro-dollars.
const int kPipelineCapMaxMicros = 1000 * 1000000;

/// Why the engine holds the remaining steps of a run: what it may spend and
/// what it has spent.
class PipelineBudgetHold {
  /// Creates a hold. Throws [ArgumentError] for an empty [reason] or a
  /// negative amount.
  PipelineBudgetHold({
    required this.reason,
    required this.capMicros,
    required this.spentMicros,
    required this.heldAt,
  }) {
    if (reason.isEmpty) {
      throw ArgumentError('A hold needs a reason');
    }
    if (capMicros < 0 || spentMicros < 0) {
      throw ArgumentError('A hold has no negative amounts');
    }
  }

  /// [kBudgetCapHoldReason].
  final String reason;

  /// The run's `maxCostMicros`.
  final int capMicros;

  /// What the run has spent, in micro-dollars.
  final int spentMicros;

  /// When the hold was found.
  final DateTime heldAt;

  /// The state value under [kBudgetHoldStateKey].
  Map<String, Object?> toJson() => {
    'reason': reason,
    'cap_micros': capMicros,
    'spent_micros': spentMicros,
    'held_at': heldAt.toUtc().toIso8601String(),
  };
}

/// Decides, before the engine dispatches a step, whether the run must hold
/// its remaining steps: bound on the server to the run's own cap
/// (`PipelineRunCapGate`, reading `pipeline_runs.max_cost_micros` and the
/// run's spend). A run with no cap is never held.
abstract interface class PipelineBudgetGate {
  /// The hold for [run] now, or null when it may continue.
  Future<PipelineBudgetHold?> check(PipelineRun run);

  /// Called once per hold, after the engine suspended [run] and recorded
  /// [hold]: the person is told here.
  Future<void> onHeld(PipelineRun run, PipelineBudgetHold hold);
}

/// Raises a pipeline run's cost cap (`pipeline_run.raiseCap`) in one
/// conditional write.
abstract interface class PipelineRunCapStore {
  /// Moves the cap of run [pipelineRunId] in [workspaceId] from [fromMicros]
  /// to [toMicros]. Returns false, writing nothing, when the run is gone or
  /// its cap is no longer [fromMicros] (someone raised it first).
  Future<bool> raiseCap(
    String workspaceId,
    String pipelineRunId, {
    required int fromMicros,
    required int toMicros,
  });
}
