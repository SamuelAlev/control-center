import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show AppException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart'
    show splitModelRef;
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/ports/run_control_port.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/control_plane_tool.dart';

/// The `adapter/model` id of [run], or null when it recorded neither.
String? _modelOf(AgentRunLog run) {
  final adapter = run.adapter;
  final model = run.modelId;
  if (adapter == null || adapter.isEmpty || model == null || model.isEmpty) {
    return null;
  }
  return '$adapter/$model';
}

Map<String, dynamic> _runJson(AgentRunLog run) => {
  'run_id': run.id,
  'conversation_id': run.conversationId,
  'run_role': run.runRole.wire,
  'space_id': run.spaceId,
  'model': _modelOf(run),
  'effort': run.effort,
  'status': run.status.name,
  'started_at': run.startedAt.toUtc().toIso8601String(),
  // Whether a person asked for this run; never who.
  'started_by_person': run.requestedByUserId != null,
};

const Map<String, dynamic> _runIdProperty = {
  'type': 'string',
  'description': 'The run, by id (see list_runs).',
};

/// Lists the runs in progress in a space, optionally only those of one run
/// role or one model.
class ListRunsTool extends ControlPlaneTool {
  /// Creates a [ListRunsTool].
  ListRunsTool({required this._runs});

  final RunControlPort _runs;

  @override
  String get name => 'list_runs';

  @override
  String get description =>
      'Lists the agent runs in progress in a space the person this run acts '
      'for can read: which conversation, whether the run is its agent or '
      'its checker, which model, since when. Filter with `run_role` or '
      '`model`. Use it before stop_run, pause_run or resume_run.';

  @override
  String get resultNote =>
      'JSON {runs: [{run_id, conversation_id, run_role, space_id, model, '
      'effort, status, started_at, started_by_person}]}, newest first.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'space_id': {
        'type': 'string',
        'description': 'The space, by id (see list_spaces).',
      },
      'run_role': {
        'type': 'string',
        'enum': ['agent', 'checker'],
        'description':
            'Only runs in this role: `agent` (the conversation\'s own runs) '
            'or `checker` (a goal\'s read-only review).',
      },
      'model': {
        'type': 'string',
        'description':
            'Only runs on this model, as `adapter/model` (see list_models).',
      },
    },
    'required': ['workspace_id', 'space_id'],
  };

  /// `space_id` is a target here: the model names it.
  @override
  Set<String> get forcedScopeKeys => const {};

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final spaceId = call.string('space_id');
    if (spaceId == null) {
      return CallResult.error(McpTool.missingArgument('space_id'));
    }
    final role = RunRole.tryParse(call.string('run_role'));
    final model = call.string('model');
    if (model != null && splitModelRef(model) == null) {
      return CallResult.error(
        'model must be `adapter/model`, as list_models prints it.',
      );
    }
    try {
      final runs = await _runs.activeRuns(
        workspaceId: call.workspaceId,
        userId: call.person!,
        spaceId: spaceId,
      );
      return CallResult.success(
        jsonEncode({
          'runs': [
            for (final run in runs)
              if ((role == null || run.runRole == role) &&
                  (model == null || _modelOf(run) == model))
                _runJson(run),
          ],
        }),
      );
    } on AppException {
      return CallResult.error(ControlPlaneTool.unknown('space', spaceId));
    }
  }
}

/// ` on <adapter/model>` for [run], or nothing when it recorded no model.
String _onModel(AgentRunLog run) {
  final model = _modelOf(run);
  return model == null ? '' : ' on $model';
}

/// What a run control tool does to a run.
enum _RunControl { stop, pause, resume }

abstract class _RunControlTool extends ControlPlaneTool {
  _RunControlTool(this._runs, this._control);

  final RunControlPort _runs;
  final _RunControl _control;

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'run_id': _runIdProperty,
    },
    'required': ['workspace_id', 'run_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final runId = arguments['run_id'];
    final workspaceId = arguments['workspace_id'];
    final person = scope?.actingUserId;
    if (runId is! String || workspaceId is! String || person == null) {
      return null;
    }
    try {
      final run = await _runs.readableRun(
        workspaceId: workspaceId,
        userId: person,
        runId: runId,
      );
      final verb = switch (_control) {
        _RunControl.stop => 'Stop',
        _RunControl.pause => 'Pause',
        _RunControl.resume => 'Resume',
      };
      return ApprovalPayload(
        title: '$verb the ${run.runRole.wire} run${_onModel(run)}?',
        detail: switch (_control) {
          _RunControl.stop =>
            'The run ends now and is recorded as interrupted. Work it has '
                'not committed stays in its worktree.',
          _RunControl.pause =>
            'The run waits at its next turn boundary until it is resumed.',
          _RunControl.resume => 'The paused run continues and spends again.',
        },
        isDestructive: _control == _RunControl.stop,
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final runId = call.string('run_id');
    if (runId == null) {
      return CallResult.error(McpTool.missingArgument('run_id'));
    }
    if (runId == call.scope?.runLogId) {
      return CallResult.error(
        'This is the run you are in. End your turn to stop; a run does not '
        '${_control.name} itself through this tool.',
      );
    }
    try {
      await _runs.readableRun(
        workspaceId: call.workspaceId,
        userId: call.person!,
        runId: runId,
      );
    } on AppException {
      return CallResult.error(ControlPlaneTool.unknown('run', runId));
    }
    switch (_control) {
      case _RunControl.stop:
        await _runs.stop(
          workspaceId: call.workspaceId,
          userId: call.person!,
          runId: runId,
        );
        return CallResult.success(
          jsonEncode({'run_id': runId, 'stopped': true}),
        );
      case _RunControl.pause:
        final paused = await _runs.pause(
          workspaceId: call.workspaceId,
          userId: call.person!,
          runId: runId,
        );
        return CallResult.success(
          jsonEncode({
            'run_id': runId,
            'paused': paused,
            if (!paused)
              'note':
                  'This run cannot be paused (it finished, or its agent '
                  'has no safe point to wait at). Use stop_run to end it.',
          }),
        );
      case _RunControl.resume:
        final resumed = await _runs.resume(
          workspaceId: call.workspaceId,
          userId: call.person!,
          runId: runId,
        );
        return CallResult.success(
          jsonEncode({
            'run_id': runId,
            'resumed': resumed,
            if (!resumed) 'note': 'No paused run with this id is waiting.',
          }),
        );
    }
  }
}

/// Stops a run in a space the acting person can read.
class StopRunTool extends _RunControlTool {
  /// Creates a [StopRunTool].
  StopRunTool({required RunControlPort runs}) : super(runs, _RunControl.stop);

  @override
  String get name => 'stop_run';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      "Stops another agent's run in a space the person this run acts for "
      'can read. The run ends now and is recorded as interrupted; what it '
      'had not committed stays in its worktree. The person is asked to '
      'approve. Not for your own run.';

  @override
  String get resultNote => 'JSON {run_id, stopped: true}.';
}

/// Pauses a run at its next turn boundary.
class PauseRunTool extends _RunControlTool {
  /// Creates a [PauseRunTool].
  PauseRunTool({required RunControlPort runs}) : super(runs, _RunControl.pause);

  @override
  String get name => 'pause_run';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      "Pauses another agent's run at its next clean turn boundary, in a "
      'space the person this run acts for can read. It waits until '
      'resume_run. Only runs on the built-in harness can pause; the result '
      'says when a run cannot. The person is asked to approve.';

  @override
  String get resultNote =>
      'JSON {run_id, paused: bool, note?}: paused is false when the run has '
      'no point to wait at.';
}

/// Releases a paused run, which spends again.
class ResumeRunTool extends _RunControlTool {
  /// Creates a [ResumeRunTool].
  ResumeRunTool({required RunControlPort runs})
    : super(runs, _RunControl.resume);

  @override
  String get name => 'resume_run';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.runStart};

  /// Not for scripts: it sets another agent run going again.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Resumes a run paused with pause_run, in a space the person this run '
      'acts for can read. The run continues from where it waited and spends '
      'again. The person is asked to approve.';

  @override
  String get resultNote => 'JSON {run_id, resumed: bool, note?}.';
}
