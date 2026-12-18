import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        NotFoundException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_authoring_port.dart'
    show kSelfModifyingAutomationKind;
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_run_control_port.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart'
    show PipelineNotFoundError, PipelineRepository;
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_start.dart'
    show missingRequiredPipelineInputs;
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';
import 'package:cc_server_core/src/pipelines/control_plane_caller.dart';

/// Pipeline runs, seen and driven as one person: the implementation of
/// [PipelineRunControlPort] behind `pipeline.start`, `.cancel`, `.retry`,
/// `pipeline_run.deleteRun` and the gate every other run op shares
/// ([readableRun]), and the agent tools.
///
/// A run id is not a boundary: every run is loaded, checked to be the
/// workspace's, and passed through [PrDataGate.requireRun] (a run about a
/// pull request, repository or space the person may not see is not theirs
/// to read or drive). The engine is read at each call: it is built after the
/// tools that hold this service, and a host without one starts nothing.
class PipelineRunControlService implements PipelineRunControlPort {
  /// Creates the service.
  PipelineRunControlService({
    required this._runs,
    required this._runData,
    required this._engine,
    required this._pipelines,
    required this._runLogs,
    required this._roleOf,
  });

  final PipelineRunRepository _runs;
  final PrDataGate _runData;
  final PipelineEnginePort? Function() _engine;
  final PipelineRepository _pipelines;
  final AgentRunLogRepository _runLogs;
  final WorkspaceRoleOf _roleOf;

  PipelineEnginePort get _running =>
      _engine() ??
      (throw const ValidationException('This server runs no pipelines.'));

  Future<void> _caller(
    String workspaceId,
    String userId,
    GatedRole? gated, {
    required bool write,
  }) => controlPlaneRole(
    _roleOf,
    workspaceId: workspaceId,
    userId: userId,
    gated: gated,
    write: write,
  );

  /// Refuses a run a pipeline started starting or retrying a run of that
  /// pipeline, which would loop with nobody deciding.
  Future<void> _refuseSelfStart({
    required String workspaceId,
    required String? callerRunLogId,
    required String pipelineId,
  }) async {
    final own = await pipelinesOfRun(
      runLogs: _runLogs,
      runs: _runs,
      workspaceId: workspaceId,
      runLogId: callerRunLogId,
    );
    if (own.contains(pipelineId)) {
      throw AuthException(
        'This run was started by the pipeline "$pipelineId", and a pipeline '
        'does not start itself again. A person can, from the pipeline page.',
        code: kSelfModifyingAutomationKind,
      );
    }
  }

  @override
  Future<PipelineRun> readableRun({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async {
    final run = await _runs.getRun(runId);
    if (run == null) {
      throw const NotFoundException('Pipeline run not found');
    }
    // ID-only lookup is not a boundary: reject a foreign run.
    if (run.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Pipeline run belongs to a different workspace',
      );
    }
    await _runData.requireRun(workspaceId, userId, run);
    return run;
  }

  /// [readableRun] for a call: an agent tool's call (no [gated]) reads a
  /// run hidden from the person as a missing one, so the difference
  /// confirms nothing; a person's own client keeps the gate's reason.
  Future<PipelineRun> _run(
    String workspaceId,
    String userId,
    String runId,
    GatedRole? gated,
  ) async {
    try {
      return await readableRun(
        workspaceId: workspaceId,
        userId: userId,
        runId: runId,
      );
    } on AuthException {
      if (gated != null) {
        rethrow;
      }
      throw const NotFoundException('Pipeline run not found');
    }
  }

  @override
  Future<List<PipelineRun>> listRuns({
    required String workspaceId,
    required String userId,
    String? pipelineId,
    Set<PipelineRunStatus> statuses = const {},
    int limit = 50,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated, write: false);
    final view = await _runData.view(workspaceId, userId);
    final runs = <PipelineRun>[];
    for (final run in await _runs.watchForWorkspace(workspaceId).first) {
      if (runs.length >= limit) {
        break;
      }
      if (run.workspaceId == workspaceId &&
          (pipelineId == null || run.pipelineId == pipelineId) &&
          (statuses.isEmpty || statuses.contains(run.status)) &&
          view.canSeeRun(run)) {
        runs.add(run);
      }
    }
    return runs;
  }

  @override
  Future<PipelineRunDetail> runDetail({
    required String workspaceId,
    required String userId,
    required String runId,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated, write: false);
    final run = await _run(workspaceId, userId, runId, gated);
    return PipelineRunDetail(
      run: run,
      steps: await _runs.stepRunsForPipeline(run.id),
    );
  }

  @override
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
  }) async {
    await _caller(workspaceId, userId, gated, write: true);
    await _refuseSelfStart(
      workspaceId: workspaceId,
      callerRunLogId: callerRunLogId,
      pipelineId: pipelineId,
    );
    // A run started by hand gives every input the pipeline requires. The run
    // form checks this before it sends; an agent's tool or another client
    // sends what it likes, and a step reading an input nobody gave fails on
    // the unresolved placeholder well into the run. An event, a schedule or
    // a parent run brings its own payload, not the form's.
    final byHand =
        parentPipelineRunId == null &&
        (triggerEventType == null ||
            triggerEventType == PipelineTrigger.manualEventType);
    if (byHand) {
      final pipeline = await _pipelines.getById(workspaceId, pipelineId);
      if (pipeline == null) {
        throw const NotFoundException('Pipeline not found');
      }
      final missing = missingRequiredPipelineInputs(
        pipeline.inputs,
        triggerPayload,
      );
      if (missing.isNotEmpty) {
        throw ValidationException(
          'This pipeline needs these inputs to start: '
          '${missing.map((i) => i.key).join(', ')}.',
        );
      }
    }
    try {
      // The workspace is the bound one, never an argument's; the caller is
      // the run's requester, so the agents it dispatches are bounded by
      // their access. The engine checks a parent link itself.
      return await _running.start(
        pipelineId,
        workspaceId: workspaceId,
        triggerEventType: triggerEventType,
        triggerPayload: triggerPayload,
        dedupKey: dedupKey,
        parentPipelineRunId: parentPipelineRunId,
        parentStepId: parentStepId,
        dryRun: dryRun,
        requestedByUserId: userId,
      );
    } on PipelineNotFoundError {
      throw const NotFoundException('Pipeline not found');
    }
  }

  @override
  Future<void> cancel({
    required String workspaceId,
    required String userId,
    required String runId,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated, write: true);
    await _run(workspaceId, userId, runId, gated);
    await _running.cancel(workspaceId, runId);
  }

  @override
  Future<void> retry({
    required String workspaceId,
    required String userId,
    required String runId,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated, write: true);
    final run = await _run(workspaceId, userId, runId, gated);
    await _refuseSelfStart(
      workspaceId: workspaceId,
      callerRunLogId: callerRunLogId,
      pipelineId: run.pipelineId,
    );
    await _running.retry(workspaceId, runId);
  }

  @override
  Future<void> deleteRun({
    required String workspaceId,
    required String userId,
    required String runId,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated, write: true);
    // Removing a FINISHED run from history. A live run belongs to the
    // engine: deleting its row would strand whatever it is executing.
    final run = await _run(workspaceId, userId, runId, gated);
    if (!run.isTerminal) {
      throw const ValidationException(
        'Cancel the pipeline run before deleting it',
      );
    }
    await _runs.deleteRun(workspaceId, run.id);
  }
}
