import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show AppException;
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show pipelineManualRunDedupKey;
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_authoring_port.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_run_control_port.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/control_plane_tool.dart';
import 'package:cc_mcp/src/tools/pipeline_tool_support.dart';

/// Lists recent pipeline runs.
class ListPipelineRunsTool extends PipelineTool {
  /// Creates a [ListPipelineRunsTool].
  ListPipelineRunsTool({required this._runs});

  final PipelineRunControlPort _runs;

  @override
  String get name => 'list_pipeline_runs';

  @override
  String get description =>
      'Lists recent pipeline runs of the workspace the person this run acts '
      'for may see, newest first: of one pipeline, in some statuses, or '
      'all. Use get_pipeline_run for a run\'s steps and output.';

  @override
  String get resultNote =>
      'JSON {runs: [{id, pipeline_id, status, trigger_event_type, '
      'started_at, finished_at, error, dry_run, attempt_count, '
      'total_cost_micros, parent_pipeline_run_id}]}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'pipeline_id': {
        'type': 'string',
        'description': 'Only runs of this pipeline.',
      },
      'statuses': {
        'type': 'array',
        'items': {
          'type': 'string',
          'enum': [for (final s in PipelineRunStatus.values) s.name],
        },
        'description': 'Only runs in these statuses.',
      },
      'limit': {
        'type': 'integer',
        'description': 'At most this many runs (default 20, at most 100).',
      },
    },
    'required': ['workspace_id'],
  };

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final raw = call.arguments['statuses'];
    final byName = PipelineRunStatus.values.asNameMap();
    final statuses = <PipelineRunStatus>{};
    if (raw is List) {
      for (final name in raw) {
        final status = byName[name];
        if (status == null) {
          return CallResult.error(McpTool.missingArgument('statuses'));
        }
        statuses.add(status);
      }
    }
    final runs = await _runs.listRuns(
      workspaceId: call.workspaceId,
      userId: call.person!,
      pipelineId: call.string('pipeline_id'),
      statuses: statuses,
      limit: McpTool.clampLimit(call.arguments, 20, max: 100),
    );
    return CallResult.success(
      jsonEncode({
        'runs': [for (final r in runs) pipelineRunJson(r)],
      }),
    );
  }
}

/// Reads one pipeline run with its steps and the end of their output.
class GetPipelineRunTool extends PipelineTool {
  /// Creates a [GetPipelineRunTool].
  GetPipelineRunTool({required this._runs});

  final PipelineRunControlPort _runs;

  @override
  String get name => 'get_pipeline_run';

  @override
  String get description =>
      'Reads one pipeline run: its status and error, and each step\'s '
      'status, error and the last $kPipelineStepOutputTail characters of its '
      'output (the latest $kPipelineRunStepsShown steps).';

  @override
  String get resultNote =>
      'JSON {run: {id, pipeline_id, status, trigger_event_type, started_at, '
      'finished_at, error, dry_run, attempt_count, total_cost_micros, '
      'parent_pipeline_run_id}, steps: [{step_id, status, attempt_count, '
      'started_at, finished_at, error, output_tail, output_truncated}], '
      'steps_omitted}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'run_id': pipelineRunIdProperty,
    },
    'required': ['workspace_id', 'run_id'],
  };

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final id = call.string('run_id');
    if (id == null) {
      return CallResult.error(McpTool.missingArgument('run_id'));
    }
    return target('pipeline run', id, () async {
      final detail = await _runs.runDetail(
        workspaceId: call.workspaceId,
        userId: call.person!,
        runId: id,
      );
      final steps = [...detail.steps]
        ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
      final omitted = steps.length > kPipelineRunStepsShown
          ? steps.length - kPipelineRunStepsShown
          : 0;
      return CallResult.success(
        jsonEncode({
          'run': pipelineRunJson(detail.run),
          'steps': [for (final s in steps.skip(omitted)) pipelineStepJson(s)],
          'steps_omitted': omitted,
        }),
      );
    });
  }
}

/// Starts a pipeline run by hand, with its inputs.
class StartPipelineTool extends PipelineTool {
  /// Creates a [StartPipelineTool].
  StartPipelineTool({required this._authoring, required this._runs});

  final PipelineAuthoringPort _authoring;
  final PipelineRunControlPort _runs;

  @override
  String get name => 'start_pipeline';

  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.runStart,
    // As the person's own start and retry declare.
    ActionClass.processSpawn,
  };

  /// A run spends; each one is the person's decision.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Starts a run of an enabled pipeline by hand, as the person this run '
      'acts for, with the inputs the pipeline declares (see get_pipeline). '
      'dry_run walks the graph without doing the work. A pipeline does not '
      'start itself from one of its own runs. The person is asked to '
      'approve.';

  @override
  String get resultNote =>
      'JSON {run: {id, pipeline_id, status, trigger_event_type, started_at, '
      'finished_at, error, dry_run, attempt_count, total_cost_micros, '
      'parent_pipeline_run_id}} or {run: null, reason} when nothing '
      'started.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'pipeline_id': pipelineIdProperty,
      'inputs': {
        'type': 'object',
        'description': 'Values for the pipeline\'s inputs, by key.',
      },
      'dry_run': {
        'type': 'boolean',
        'description': 'True to walk the graph without doing the work.',
      },
    },
    'required': ['workspace_id', 'pipeline_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final workspaceId = arguments['workspace_id'];
    final id = arguments['pipeline_id'];
    final person = scope?.actingUserId;
    if (workspaceId is! String || id is! String || person == null) {
      return null;
    }
    try {
      final entry = await _authoring.getPipeline(
        workspaceId: workspaceId,
        userId: person,
        pipelineId: id,
      );
      final inputs = arguments['inputs'];
      final keys = inputs is Map ? inputs.keys.join(', ') : '';
      return ApprovalPayload(
        title: 'Start the pipeline "${entry.pipeline.name}"?',
        detail: [
          if (arguments['dry_run'] == true)
            'A dry run: the graph is walked, no work is done.'
          else
            [
              'A run of ${entry.pipeline.steps.length}',
              'step${entry.pipeline.steps.length == 1 ? '' : 's'},',
              'started by you.',
            ].join(' '),
          if (keys.isNotEmpty) 'With the inputs $keys.',
          if (!entry.pipeline.isEnabled)
            'The pipeline is disabled, so nothing will start.',
        ].join(' '),
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final id = call.string('pipeline_id');
    if (id == null) {
      return CallResult.error(McpTool.missingArgument('pipeline_id'));
    }
    final raw = call.arguments['inputs'];
    if (raw != null && raw is! Map) {
      return CallResult.error(McpTool.missingArgument('inputs'));
    }
    final inputs = raw is Map
        ? Map<String, dynamic>.from(raw)
        : const <String, dynamic>{};
    final unproven = unprovenRun(call);
    if (unproven != null) {
      return unproven;
    }
    return target('pipeline', id, () async {
      final run = await _runs.start(
        workspaceId: call.workspaceId,
        userId: call.person!,
        pipelineId: id,
        triggerEventType: PipelineTrigger.manualEventType,
        // The workspace is the bound one, after the inputs, never theirs.
        triggerPayload: {...inputs, 'workspace_id': call.workspaceId},
        dedupKey: pipelineManualRunDedupKey(id, inputs),
        dryRun: call.arguments['dry_run'] == true,
        callerRunLogId: runLogOf(call),
      );
      return CallResult.success(
        jsonEncode(
          run == null
              ? {
                  'run': null,
                  'reason':
                      'Nothing started: the pipeline is disabled, or the '
                      'same run is already in progress.',
                }
              : {'run': pipelineRunJson(run)},
        ),
      );
    });
  }
}

/// Acts on one pipeline run.
abstract class _RunActionTool extends PipelineTool {
  _RunActionTool(this._runs);

  final PipelineRunControlPort _runs;

  /// The card's verb, e.g. "Cancel".
  String get verb;

  /// The card's detail for [run].
  String detailFor(PipelineRun run);

  bool get destructive => false;

  /// Whether the action starts work again, so a pipeline's own run may not
  /// take it ([unprovenRun]).
  bool get startsWork => false;

  /// The action on run [id].
  Future<void> act(ControlPlaneCall call, String id);

  @override
  String get resultNote => 'JSON {run_id, done: true}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'run_id': pipelineRunIdProperty,
    },
    'required': ['workspace_id', 'run_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final workspaceId = arguments['workspace_id'];
    final id = arguments['run_id'];
    final person = scope?.actingUserId;
    if (workspaceId is! String || id is! String || person == null) {
      return null;
    }
    try {
      final run = (await _runs.runDetail(
        workspaceId: workspaceId,
        userId: person,
        runId: id,
      )).run;
      return ApprovalPayload(
        title:
            '$verb the ${run.status.name} run of the pipeline '
            '"${run.pipelineSnapshot?.name ?? run.pipelineId}"?',
        detail: detailFor(run),
        isDestructive: destructive,
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final id = call.string('run_id');
    if (id == null) {
      return CallResult.error(McpTool.missingArgument('run_id'));
    }
    if (startsWork) {
      final unproven = unprovenRun(call);
      if (unproven != null) {
        return unproven;
      }
    }
    return target('pipeline run', id, () async {
      await act(call, id);
      return CallResult.success(jsonEncode({'run_id': id, 'done': true}));
    });
  }
}

/// Cancels a pipeline run.
class CancelPipelineRunTool extends _RunActionTool {
  /// Creates a [CancelPipelineRunTool].
  CancelPipelineRunTool({required PipelineRunControlPort runs}) : super(runs);

  @override
  String get name => 'cancel_pipeline_run';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      'Cancels a pipeline run that is queued or in progress: its running '
      'steps are stopped. The person is asked to approve.';

  @override
  String get verb => 'Cancel';

  @override
  String detailFor(PipelineRun run) =>
      'Its running steps are stopped; finished steps keep their results.';

  @override
  Future<void> act(ControlPlaneCall call, String id) => _runs.cancel(
    workspaceId: call.workspaceId,
    userId: call.person!,
    runId: id,
  );
}

/// Retries a failed pipeline run.
class RetryPipelineRunTool extends _RunActionTool {
  /// Creates a [RetryPipelineRunTool].
  RetryPipelineRunTool({required PipelineRunControlPort runs}) : super(runs);

  @override
  String get name => 'retry_pipeline_run';

  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.runStart,
    // As the person's own start and retry declare.
    ActionClass.processSpawn,
  };

  /// A retry spends again; each one is the person's decision.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Retries a failed or cancelled pipeline run from its failed steps. A '
      'pipeline does not retry itself from one of its own runs. The person '
      'is asked to approve.';

  @override
  bool get startsWork => true;

  @override
  String get verb => 'Retry';

  @override
  String detailFor(PipelineRun run) =>
      'Its failed steps run again${run.errorMessage == null ? '' : ' (it failed: ${run.errorMessage})'}.';

  @override
  Future<void> act(ControlPlaneCall call, String id) => _runs.retry(
    workspaceId: call.workspaceId,
    userId: call.person!,
    runId: id,
    callerRunLogId: runLogOf(call),
  );
}

/// Deletes a finished pipeline run from the history.
class DeletePipelineRunTool extends _RunActionTool {
  /// Creates a [DeletePipelineRunTool].
  DeletePipelineRunTool({required PipelineRunControlPort runs}) : super(runs);

  @override
  String get name => 'delete_pipeline_run';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneDelete};

  /// Not for scripts: a deletion is decided one at a time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Deletes a finished pipeline run and its steps from the history. A run '
      'in progress is refused: cancel it first. The person is asked to '
      'approve.';

  @override
  String get verb => 'Delete';

  @override
  bool get destructive => true;

  @override
  String detailFor(PipelineRun run) => run.isTerminal
      ? 'The run and its step results leave the history.'
      : 'It is still in progress, so the delete will be refused.';

  @override
  Future<void> act(ControlPlaneCall call, String id) => _runs.deleteRun(
    workspaceId: call.workspaceId,
    userId: call.person!,
    runId: id,
  );
}
