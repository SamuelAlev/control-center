/// The observable signals of one eval repetition, graded by `EvalGrader`s
/// (PRD 21 §5).
///
/// Populated by the eval runner after executing the task: intrinsic signals
/// (outcome, cost, turns, tool profile, sandbox violations, files touched) plus
/// named boolean/derived [signals] the runner computed (e.g. `testsPassed`,
/// `planValid`, `diffApplied`, `lintsClean`). Graders are pure functions over
/// this value, so the whole grading layer is deterministic and testable.
class EvalOutcome {
  /// Creates an [EvalOutcome].
  const EvalOutcome({
    required this.completed,
    this.costMicros = 0,
    this.turnCount = 0,
    this.toolCalls = const [],
    this.sandboxViolations = 0,
    this.filesTouched = const [],
    this.durationMs = 0,
    this.signals = const {},
    this.error,
  });

  /// Whether the run reached a clean terminal state (no error).
  final bool completed;

  /// Metered cost in micro-dollars.
  final int costMicros;

  /// Number of agent turns.
  final int turnCount;

  /// Tool names invoked, in order (the tool-call profile).
  final List<String> toolCalls;

  /// Count of sandbox-policy violations observed.
  final int sandboxViolations;

  /// Repo-relative paths the run touched.
  final List<String> filesTouched;

  /// Wall-clock duration in milliseconds.
  final int durationMs;

  /// Named signals the runner computed (bool or scalar), keyed by name.
  final Map<String, Object> signals;

  /// Failure detail when [completed] is false.
  final String? error;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EvalOutcome &&
          completed == other.completed &&
          costMicros == other.costMicros &&
          turnCount == other.turnCount &&
          sandboxViolations == other.sandboxViolations &&
          durationMs == other.durationMs &&
          error == other.error &&
          _listEq(toolCalls, other.toolCalls) &&
          _listEq(filesTouched, other.filesTouched) &&
          _mapEq(signals, other.signals);

  @override
  int get hashCode => Object.hash(
    completed,
    costMicros,
    turnCount,
    sandboxViolations,
    durationMs,
    error,
    toolCalls.length,
    filesTouched.length,
    signals.length,
  );

  /// Reads a boolean signal (missing → false).
  bool signalBool(String key) => signals[key] == true;

  /// Serializes to JSON (for the scorecard's per-rep detail).
  Map<String, dynamic> toJson() => {
    'completed': completed,
    'costMicros': costMicros,
    'turnCount': turnCount,
    'toolCalls': toolCalls,
    'sandboxViolations': sandboxViolations,
    'filesTouched': filesTouched,
    'durationMs': durationMs,
    'signals': signals,
    if (error != null) 'error': error,
  };
}

/// The [EvalOutcome.signals] key meaning "this run delivered its plan".
///
/// Declared as a constant so the grader that reads it and the executor that
/// writes it cannot drift — a signal key that only exists as two string
/// literals silently grades nothing when one of them is edited.
///
/// Its value is the negation of the run's completion contract going unmet: a
/// plan-mode run that ends `contractUnmet` never called `submit_plan`.
const String evalSignalPlanSubmitted = 'planSubmitted';

/// The [EvalOutcome.signals] key meaning "this run started at least two child
/// conversations (`spawn_agent`) and its turn ended with a report": the
/// executor counts the run's child conversations and writes it.
const String evalSignalChildrenSpawned = 'childrenSpawned';

bool _listEq(List<Object?> a, List<Object?> b) {
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}

bool _mapEq(Map<String, Object> a, Map<String, Object> b) {
  if (a.length != b.length) {
    return false;
  }
  for (final e in a.entries) {
    if (b[e.key] != e.value) {
      return false;
    }
  }
  return true;
}
