import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';

/// A run with its steps.
final class PipelineRunDetail {
  /// Creates a [PipelineRunDetail].
  const PipelineRunDetail({required this.run, required this.steps});

  /// The run.
  final PipelineRun run;

  /// Its step runs.
  final List<PipelineStepRun> steps;
}

/// Seeing and driving pipeline runs as one person.
///
/// The one implementation behind `pipeline.start`, `.cancel`, `.retry` and
/// `pipeline_run.deleteRun` and the agent tools. A run of another workspace,
/// or one about a pull request, repository or space `userId` may not see,
/// answers as a missing one (`NotFoundException`,
/// `WorkspaceMismatchException` or the gate's `AuthException`; a tool reads
/// all three alike). Only the engine writes run rows: a person or an agent
/// starts, cancels and retries a run here, and deletes only a finished one.
///
/// `gated` is the role the RPC dispatcher already resolved for a person's own
/// call; an agent tool passes none and the person's membership is read at
/// the call. `callerRunLogId` names the run an agent tool call comes from: a
/// run a pipeline started does not start or retry a run of that pipeline.
abstract interface class PipelineRunControlPort {
  /// The workspace's recent runs the person may see, newest first, narrowed
  /// to [pipelineId] and [statuses] when given, at most [limit].
  Future<List<PipelineRun>> listRuns({
    required String workspaceId,
    required String userId,
    String? pipelineId,
    Set<PipelineRunStatus> statuses = const {},
    int limit = 50,
    GatedRole? gated,
  });

  /// The run, after the workspace check and the visibility gate.
  Future<PipelineRun> readableRun({
    required String workspaceId,
    required String userId,
    required String runId,
  });

  /// The run with its step runs.
  Future<PipelineRunDetail> runDetail({
    required String workspaceId,
    required String userId,
    required String runId,
    GatedRole? gated,
  });

  /// Starts a run of [pipelineId] for [userId], who becomes its requester.
  /// Null when the engine would not start it (a disabled pipeline). The
  /// parent link and [dryRun] are a person's client's; an agent tool sets
  /// neither.
  Future<PipelineRun?> start({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    String? triggerEventType,
    Map<String, dynamic>? triggerPayload,
    String? dedupKey,
    String? parentPipelineRunId,
    String? parentStepId,
    bool dryRun = false,
    String? callerRunLogId,
    GatedRole? gated,
  });

  /// Cancels a run.
  Future<void> cancel({
    required String workspaceId,
    required String userId,
    required String runId,
    GatedRole? gated,
  });

  /// Retries a failed run from its failed steps.
  Future<void> retry({
    required String workspaceId,
    required String userId,
    required String runId,
    String? callerRunLogId,
    GatedRole? gated,
  });

  /// Deletes a finished run from the history. Refused for a run still in
  /// progress.
  Future<void> deleteRun({
    required String workspaceId,
    required String userId,
    required String runId,
    GatedRole? gated,
  });
}
