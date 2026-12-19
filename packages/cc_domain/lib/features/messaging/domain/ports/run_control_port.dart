import 'package:cc_domain/core/domain/entities/agent_run_log.dart';

/// Seeing and controlling the agent runs of a space as one person.
///
/// The one implementation behind `dispatch.stopRun`, `.pauseRun` and
/// `.resumeRun` and the agent tools: a run's controls act in its space, so
/// every method passes the space's read gate for `userId`. A run of another
/// workspace answers as a missing one (`WorkspaceMismatchException`).
abstract interface class RunControlPort {
  /// The runs in progress in [spaceId], newest first.
  Future<List<AgentRunLog>> activeRuns({
    required String workspaceId,
    required String userId,
    required String spaceId,
  });

  /// How many runs are in progress in [spaceId], with no gate: a count for
  /// the server's own decisions (a space with a live run is not deleted).
  Future<int> activeRunCount({
    required String workspaceId,
    required String spaceId,
  });

  /// The run, after its space's read gate.
  Future<AgentRunLog> readableRun({
    required String workspaceId,
    required String userId,
    required String runId,
  });

  /// Stops a run and finalizes it as interrupted. A no-op for a finished one.
  Future<void> stop({
    required String workspaceId,
    required String userId,
    required String runId,
  });

  /// Pauses a run at its next clean turn boundary. False when it has no live
  /// pausable dispatch (finished, or a transport with no safe boundary).
  Future<bool> pause({
    required String workspaceId,
    required String userId,
    required String runId,
  });

  /// Releases a paused run. False when no live paused run received it.
  Future<bool> resume({
    required String workspaceId,
    required String userId,
    required String runId,
  });
}
