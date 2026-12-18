import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show AppException;
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_authoring_port.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart'
    show PipelineIssue;
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/control_plane_tool.dart';
import 'package:cc_mcp/src/tools/pipeline_tool_support.dart';
import 'package:uuid/uuid.dart';

/// Lists the workspace's pipelines with their triggers.
class ListPipelinesTool extends PipelineTool {
  /// Creates a [ListPipelinesTool].
  ListPipelinesTool({required this._authoring});

  final PipelineAuthoringPort _authoring;

  @override
  String get name => 'list_pipelines';

  @override
  String get description =>
      'Lists the pipelines of the workspace with their triggers: whether each '
      'pipeline is enabled and which triggers are armed (start it on their '
      'own). Use get_pipeline to read one, list_pipeline_runs for its runs.';

  @override
  String get resultNote =>
      'JSON {pipelines: [{id, name, description, enabled, built_in, steps '
      '(count), triggers: [{id, pipeline_id, event_type, enabled, armed, '
      'has_webhook_url, cron_expression, timezone, next_run_at, '
      'last_fired_at, event_filters}]}]}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {'workspace_id': ControlPlaneTool.workspaceProperty},
    'required': ['workspace_id'],
  };

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final entries = await _authoring.listPipelines(
      workspaceId: call.workspaceId,
      userId: call.person!,
    );
    return CallResult.success(
      jsonEncode({
        'pipelines': [for (final e in entries) pipelineSummary(e)],
      }),
    );
  }
}

/// Reads one pipeline: its steps, inputs and triggers.
class GetPipelineTool extends PipelineTool {
  /// Creates a [GetPipelineTool].
  GetPipelineTool({required this._authoring});

  final PipelineAuthoringPort _authoring;

  @override
  String get name => 'get_pipeline';

  @override
  String get description =>
      'Reads one pipeline: its steps, inputs and triggers. The "pipeline" '
      'object is what save_pipeline takes back after a change.';

  @override
  String get resultNote =>
      'JSON {pipeline: {pipeline_id, name, description, steps, inputs, '
      'is_enabled, is_built_in, max_parallel_runs, version}, triggers: [{id, '
      'event_type, enabled, armed, has_webhook_url, cron_expression, '
      'timezone, next_run_at, last_fired_at, event_filters}]}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'pipeline_id': pipelineIdProperty,
    },
    'required': ['workspace_id', 'pipeline_id'],
  };

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final id = call.string('pipeline_id');
    if (id == null) {
      return CallResult.error(McpTool.missingArgument('pipeline_id'));
    }
    return target('pipeline', id, () async {
      final entry = await _authoring.getPipeline(
        workspaceId: call.workspaceId,
        userId: call.person!,
        pipelineId: id,
      );
      return CallResult.success(
        jsonEncode({
          'pipeline': pipelineJson(entry.pipeline),
          'triggers': [for (final t in entry.triggers) pipelineTriggerJson(t)],
        }),
      );
    });
  }
}

/// Reads a pipeline definition out of a call: the stored pipeline's
/// enabled state is kept (a save never enables or disables).
Future<({PipelineDefinition? definition, String? error})> _definitionOf(
  PipelineAuthoringPort authoring, {
  required String workspaceId,
  required String userId,
  required String pipelineId,
  required Object? raw,
}) async {
  if (raw is! Map) {
    return (definition: null, error: McpTool.missingArgument('pipeline'));
  }
  bool? storedEnabled;
  try {
    storedEnabled = (await authoring.getPipeline(
      workspaceId: workspaceId,
      userId: userId,
      pipelineId: pipelineId,
    )).pipeline.isEnabled;
  } on AppException {
    storedEnabled = null;
  }
  try {
    final parsed = PipelineDefinition.fromJson(
      Map<String, dynamic>.from(raw),
      pipelineId: pipelineId,
      workspaceId: workspaceId,
    );
    // A new pipeline starts disabled: enable_pipeline is its own step.
    return (
      definition: parsed.copyWith(isEnabled: storedEnabled ?? false),
      error: null,
    );
    // The model's JSON may be any shape: a wrong type is its mistake to fix.
    // ignore: avoid_catching_errors
  } on Object catch (error) {
    return (
      definition: null,
      error: 'The pipeline is not a valid definition: $error',
    );
  }
}

/// Checks a pipeline definition the way a save does, saving nothing.
class ValidatePipelineTool extends PipelineTool {
  /// Creates a [ValidatePipelineTool].
  ValidatePipelineTool({required this._authoring});

  final PipelineAuthoringPort _authoring;

  @override
  String get name => 'validate_pipeline';

  @override
  String get description =>
      'Checks a pipeline definition with the same rules a save runs (the '
      'graph, the step bodies this server has, and who may save what) and '
      'says what a save would change, step by step. Writes nothing.';

  @override
  String get resultNote =>
      'JSON {ok, errors: [{message, step_id}], warnings: [{message, '
      'step_id}], diff: {pipeline_id, name, created, previous_name, '
      'added_steps, removed_steps, changed_steps, other_changes}}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'pipeline_id': {
        'type': 'string',
        'description':
            'The pipeline id: an existing one to check an edit, or a new id.',
      },
      'pipeline': pipelineProperty,
    },
    'required': ['workspace_id', 'pipeline_id', 'pipeline'],
  };

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final id = call.string('pipeline_id');
    if (id == null) {
      return CallResult.error(McpTool.missingArgument('pipeline_id'));
    }
    final parsed = await _definitionOf(
      _authoring,
      workspaceId: call.workspaceId,
      userId: call.person!,
      pipelineId: id,
      raw: call.arguments['pipeline'],
    );
    final definition = parsed.definition;
    if (definition == null) {
      return CallResult.error(parsed.error!);
    }
    final report = await _authoring.validatePipeline(
      workspaceId: call.workspaceId,
      userId: call.person!,
      definition: definition,
    );
    Map<String, dynamic> issue(PipelineIssue i) => {
      'message': i.message,
      'step_id': ?i.stepId,
      'kind': ?i.kind?.name,
      'variable': ?i.key,
    };
    return CallResult.success(
      jsonEncode({
        'ok': report.ok,
        'errors': [for (final i in report.errors) issue(i)],
        'warnings': [for (final i in report.warnings) issue(i)],
        'diff': pipelineDiffJson(report.diff),
      }),
    );
  }
}

/// Creates or changes a pipeline.
class SavePipelineTool extends PipelineTool {
  /// Creates a [SavePipelineTool].
  SavePipelineTool({required this._authoring});

  final PipelineAuthoringPort _authoring;

  @override
  String get name => 'save_pipeline';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.automationChange};

  /// What a pipeline runs unattended is a person's decision, each time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Creates a pipeline or replaces one with the definition you pass, as '
      'the person this run acts for, under the same rules as their own save '
      '(shell steps are an admin\'s, and so is adding a step that changes '
      'data while a trigger is armed). Check it first with '
      'validate_pipeline. A new pipeline starts disabled; enabling is '
      'enable_pipeline. A pipeline cannot change itself from one of its own '
      'runs. The person is asked to approve, with the step changes.';

  @override
  String get resultNote =>
      'JSON {saved: {pipeline_id, name, created, previous_name, added_steps, '
      'removed_steps, changed_steps, other_changes}}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'pipeline_id': {
        'type': 'string',
        'description':
            'The pipeline id: an existing one to replace, or a new id '
            '(letters, digits, dashes and underscores) to create one.',
      },
      'pipeline': pipelineProperty,
    },
    'required': ['workspace_id', 'pipeline_id', 'pipeline'],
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
      final parsed = await _definitionOf(
        _authoring,
        workspaceId: workspaceId,
        userId: person,
        pipelineId: id,
        raw: arguments['pipeline'],
      );
      final definition = parsed.definition;
      if (definition == null) {
        return null;
      }
      final report = await _authoring.validatePipeline(
        workspaceId: workspaceId,
        userId: person,
        definition: definition,
      );
      final diff = report.diff;
      return ApprovalPayload(
        title: diff.created
            ? 'Create the pipeline "${diff.name}"?'
            : 'Change the pipeline "${diff.name}"?',
        detail: [
          ...pipelineDiffLines(diff),
          if (!report.ok)
            'The save will be refused: ${report.errors.first.message}',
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
    final parsed = await _definitionOf(
      _authoring,
      workspaceId: call.workspaceId,
      userId: call.person!,
      pipelineId: id,
      raw: call.arguments['pipeline'],
    );
    final definition = parsed.definition;
    if (definition == null) {
      return CallResult.error(parsed.error!);
    }
    final unproven = unprovenRun(call);
    if (unproven != null) {
      return unproven;
    }
    return target('pipeline', id, () async {
      final diff = await _authoring.savePipeline(
        workspaceId: call.workspaceId,
        userId: call.person!,
        definition: definition,
        callerRunLogId: runLogOf(call),
      );
      return CallResult.success(jsonEncode({'saved': pipelineDiffJson(diff)}));
    });
  }
}

/// Enables or disables a pipeline.
abstract class _SetPipelineEnabledTool extends PipelineTool {
  _SetPipelineEnabledTool(this._authoring);

  final PipelineAuthoringPort _authoring;

  bool get enabled;

  @override
  String get resultNote =>
      'JSON {pipeline_id, enabled, changed (false when it already was)}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'pipeline_id': pipelineIdProperty,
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
      final armed = entry.triggers.where((t) => t.armed).length;
      return ApprovalPayload(
        title: enabled
            ? 'Enable the pipeline "${entry.pipeline.name}"?'
            : 'Disable the pipeline "${entry.pipeline.name}"?',
        detail: enabled
            ? armed == 0
                  ? 'It can be started; no armed trigger starts it on its '
                        'own.'
                  : '$armed armed trigger${armed == 1 ? '' : 's'} will '
                        'start it on ${armed == 1 ? 'its' : 'their'} own, '
                        'with nobody starting it.'
            : 'Nothing starts it until it is enabled again. Runs in '
                  'progress continue.',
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
    if (enabled) {
      final unproven = unprovenRun(call);
      if (unproven != null) {
        return unproven;
      }
    }
    return target('pipeline', id, () async {
      final changed = await _authoring.setPipelineEnabled(
        workspaceId: call.workspaceId,
        userId: call.person!,
        pipelineId: id,
        enabled: enabled,
        callerRunLogId: runLogOf(call),
      );
      return CallResult.success(
        jsonEncode({'pipeline_id': id, 'enabled': enabled, 'changed': changed}),
      );
    });
  }
}

/// Enables a pipeline, so it can be started and its armed triggers fire.
class EnablePipelineTool extends _SetPipelineEnabledTool {
  /// Creates an [EnablePipelineTool].
  EnablePipelineTool({required PipelineAuthoringPort authoring})
    : super(authoring);

  @override
  bool get enabled => true;

  @override
  String get name => 'enable_pipeline';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.automationChange};

  /// Turning on what runs unattended is a person's decision, each time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Enables a pipeline: it can be started, and its armed triggers start '
      'it on their own. A pipeline cannot enable itself from one of its own '
      'runs. The person is asked to approve.';
}

/// Disables a pipeline.
class DisablePipelineTool extends _SetPipelineEnabledTool {
  /// Creates a [DisablePipelineTool].
  DisablePipelineTool({required PipelineAuthoringPort authoring})
    : super(authoring);

  @override
  bool get enabled => false;

  @override
  String get name => 'disable_pipeline';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      'Disables a pipeline: nothing starts it, its triggers included, until '
      'it is enabled again. Runs in progress continue (cancel_pipeline_run '
      'stops one). The person is asked to approve.';
}

/// Deletes a pipeline and its triggers.
class DeletePipelineTool extends PipelineTool {
  /// Creates a [DeletePipelineTool].
  DeletePipelineTool({required this._authoring});

  final PipelineAuthoringPort _authoring;

  @override
  String get name => 'delete_pipeline';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneDelete};

  /// Not for scripts: a deletion is decided one at a time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Deletes a pipeline and its triggers (their webhook URLs stop '
      'working). Its past runs stay in the history. Refused while a run of '
      'it is queued or in progress: cancel those first. The person is asked '
      'to approve.';

  @override
  String get resultNote => 'JSON {pipeline_id, deleted (true or false)}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'pipeline_id': pipelineIdProperty,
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
      final impact = await _authoring.pipelineDeletionImpact(
        workspaceId: workspaceId,
        userId: person,
        pipelineId: id,
      );
      return ApprovalPayload(
        title: 'Delete the pipeline "${impact.name}"?',
        detail: [
          impact.triggers == 0
              ? 'It has no triggers.'
              : 'Its ${impact.triggers} '
                    'trigger${impact.triggers == 1 ? '' : 's'} '
                    '(${impact.armedTriggers} armed) are deleted with it.',
          impact.runs == 0
              ? 'It has no recent runs in the history.'
              : 'Its ${impact.runs} recent '
                    'run${impact.runs == 1 ? '' : 's'} stay in the history.',
          if (impact.activeRuns > 0)
            [
              'It has ${impact.activeRuns}',
              'run${impact.activeRuns == 1 ? '' : 's'} in progress, so the',
              'delete will be refused.',
            ].join(' '),
        ].join(' '),
        isDestructive: true,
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
    return target('pipeline', id, () async {
      final deleted = await _authoring.deletePipeline(
        workspaceId: call.workspaceId,
        userId: call.person!,
        pipelineId: id,
      );
      if (deleted == 0) {
        return CallResult.error(ControlPlaneTool.unknown('pipeline', id));
      }
      return CallResult.success(
        jsonEncode({'pipeline_id': id, 'deleted': true}),
      );
    });
  }
}

/// Creates or changes a pipeline trigger, always disarmed.
class SavePipelineTriggerTool extends PipelineTool {
  /// Creates a [SavePipelineTriggerTool]; `newId` names a new trigger.
  SavePipelineTriggerTool({required this._authoring, String Function()? newId})
    : _newId = newId ?? const Uuid().v4;

  final PipelineAuthoringPort _authoring;
  final String Function() _newId;

  @override
  String get name => 'save_pipeline_trigger';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.automationChange};

  /// What starts a pipeline unattended is a person's decision, each time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Adds a trigger to a pipeline, or changes one: a schedule '
      '(event_type "schedule" with cron_expression, a 5-field cron or '
      '"every:<minutes>", and an IANA timezone), a webhook ("webhook"), the '
      'run-by-hand entry ("manual") or a workspace event by its type. A '
      'trigger is always saved disarmed, a changed one included: arming it '
      'is arm_pipeline_trigger. The event type and pipeline of a trigger '
      'are fixed. A webhook URL is never shown to agents; the person copies '
      "it from the trigger's page. The person is asked to approve.";

  @override
  String get resultNote =>
      'JSON {trigger: {id, pipeline_id, event_type, enabled, armed, '
      'has_webhook_url, cron_expression, timezone, next_run_at, '
      'last_fired_at, event_filters}, note}. The trigger is disarmed '
      '(enabled false).';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'pipeline_id': pipelineIdProperty,
      'trigger_id': {
        'type': 'string',
        'description': 'The trigger to change. Omit to add a new one.',
      },
      'event_type': {
        'type': 'string',
        'description':
            'schedule, webhook, manual or a workspace event type. Required '
            'for a new trigger; fixed afterwards.',
      },
      'cron_expression': {
        'type': 'string',
        'description': 'A schedule: 5-field cron or every:<minutes>.',
      },
      'timezone': {
        'type': 'string',
        'description': "A schedule's IANA time zone, e.g. Europe/Berlin.",
      },
      'event_filters': {
        'type': 'object',
        'description': 'Payload fields an event must match to fire it.',
      },
    },
    'required': ['workspace_id', 'pipeline_id'],
  };

  Future<PipelineTrigger?> _incoming(
    String workspaceId,
    String userId,
    Map<String, dynamic> arguments,
  ) async {
    final pipelineId = arguments['pipeline_id'];
    if (pipelineId is! String || pipelineId.isEmpty) {
      return null;
    }
    final triggerId = arguments['trigger_id'];
    final filters = arguments['event_filters'];
    final cron = arguments['cron_expression'];
    final timezone = arguments['timezone'];
    if (triggerId is String && triggerId.isNotEmpty) {
      final stored = (await _authoring.getTrigger(
        workspaceId: workspaceId,
        userId: userId,
        triggerId: triggerId,
      )).toTrigger(workspaceId: workspaceId);
      return stored.copyWith(
        enabled: false,
        cronExpression: cron is String ? cron : null,
        timezone: timezone is String ? timezone : null,
        eventFilters: filters is Map
            ? Map<String, dynamic>.from(filters)
            : null,
      );
    }
    final eventType = arguments['event_type'];
    if (eventType is! String || eventType.isEmpty) {
      return null;
    }
    return PipelineTrigger(
      id: _newId(),
      eventType: eventType,
      pipelineId: pipelineId,
      workspaceId: workspaceId,
      cronExpression: cron is String ? cron : null,
      timezone: timezone is String ? timezone : null,
      eventFilters: filters is Map
          ? Map<String, dynamic>.from(filters)
          : const {},
    );
  }

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final workspaceId = arguments['workspace_id'];
    final person = scope?.actingUserId;
    if (workspaceId is! String || person == null) {
      return null;
    }
    try {
      final trigger = await _incoming(workspaceId, person, arguments);
      if (trigger == null) {
        return null;
      }
      final entry = await _authoring.getPipeline(
        workspaceId: workspaceId,
        userId: person,
        pipelineId: trigger.pipelineId,
      );
      final isNew = arguments['trigger_id'] is! String;
      final what = switch (trigger.eventType) {
        PipelineTrigger.scheduleEventType =>
          'a schedule (${trigger.cronExpression ?? 'no schedule set'}'
              '${trigger.timezone == null ? '' : ', ${trigger.timezone}'})',
        PipelineTrigger.webhookEventType => 'a webhook',
        PipelineTrigger.manualEventType => 'the run-by-hand entry',
        final event => 'the event $event',
      };
      return ApprovalPayload(
        title: isNew
            ? 'Add a trigger to the pipeline "${entry.pipeline.name}"?'
            : 'Change a trigger of the pipeline "${entry.pipeline.name}"?',
        detail:
            'It fires on $what. It is saved disarmed and starts nothing '
            'until it is armed.',
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final pipelineId = call.string('pipeline_id');
    if (pipelineId == null) {
      return CallResult.error(McpTool.missingArgument('pipeline_id'));
    }
    final triggerId = call.string('trigger_id');
    return target(
      triggerId == null ? 'pipeline' : 'trigger',
      triggerId ?? pipelineId,
      () async {
        final trigger = await _incoming(
          call.workspaceId,
          call.person!,
          call.arguments,
        );
        if (trigger == null) {
          return CallResult.error(McpTool.missingArgument('event_type'));
        }
        if (trigger.pipelineId != pipelineId) {
          return CallResult.error(
            ControlPlaneTool.unknown('trigger', triggerId ?? ''),
          );
        }
        final saved = await _authoring.saveTrigger(
          workspaceId: call.workspaceId,
          userId: call.person!,
          trigger: trigger,
          isNew: triggerId == null,
          disarmed: true,
        );
        return CallResult.success(
          jsonEncode({
            'trigger': pipelineTriggerJson(saved),
            'note': saved.hasWebhookToken
                ? 'Saved disarmed. $pipelineWebhookNote'
                : 'Saved disarmed: arm_pipeline_trigger arms it.',
          }),
        );
      },
    );
  }
}

/// Arms or disarms a trigger.
abstract class _SetTriggerArmedTool extends PipelineTool {
  _SetTriggerArmedTool(this._authoring);

  final PipelineAuthoringPort _authoring;

  bool get armed;

  @override
  String get resultNote =>
      'JSON {trigger: {id, pipeline_id, event_type, enabled, armed, '
      'has_webhook_url, cron_expression, timezone, next_run_at, '
      'last_fired_at, event_filters}}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'trigger_id': pipelineTriggerIdProperty,
    },
    'required': ['workspace_id', 'trigger_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final workspaceId = arguments['workspace_id'];
    final id = arguments['trigger_id'];
    final person = scope?.actingUserId;
    if (workspaceId is! String || id is! String || person == null) {
      return null;
    }
    try {
      final trigger = await _authoring.getTrigger(
        workspaceId: workspaceId,
        userId: person,
        triggerId: id,
      );
      final entry = await _authoring.getPipeline(
        workspaceId: workspaceId,
        userId: person,
        pipelineId: trigger.pipelineId,
      );
      final on = trigger.eventType == PipelineTrigger.scheduleEventType
          ? 'on its schedule (${trigger.cronExpression})'
          : 'on ${trigger.eventType}';
      return ApprovalPayload(
        title: armed
            ? 'Arm a trigger of the pipeline "${entry.pipeline.name}"?'
            : 'Disarm a trigger of the pipeline "${entry.pipeline.name}"?',
        detail: armed
            ? 'It will start the pipeline $on, with nobody starting it, and '
                  'you are recorded as having armed it.'
            : 'It stops starting the pipeline $on.',
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final id = call.string('trigger_id');
    if (id == null) {
      return CallResult.error(McpTool.missingArgument('trigger_id'));
    }
    if (armed) {
      final unproven = unprovenRun(call);
      if (unproven != null) {
        return unproven;
      }
    }
    return target('trigger', id, () async {
      final trigger = await _authoring.setTriggerArmed(
        workspaceId: call.workspaceId,
        userId: call.person!,
        triggerId: id,
        armed: armed,
        callerRunLogId: runLogOf(call),
      );
      return CallResult.success(
        jsonEncode({'trigger': pipelineTriggerJson(trigger)}),
      );
    });
  }
}

/// Arms a trigger: it starts its pipeline on its own.
class ArmPipelineTriggerTool extends _SetTriggerArmedTool {
  /// Creates an [ArmPipelineTriggerTool].
  ArmPipelineTriggerTool({required PipelineAuthoringPort authoring})
    : super(authoring);

  @override
  bool get armed => true;

  @override
  String get name => 'arm_pipeline_trigger';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.automationChange};

  /// Arming what runs unattended is a person's decision, each time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Arms a trigger: it starts its pipeline on its own when its event, '
      'schedule or webhook fires. The person this run acts for is recorded '
      'as having armed it, and arming a trigger whose pipeline changes data '
      "is a workspace admin's. A pipeline cannot arm its own triggers from "
      'one of its runs. The person is asked to approve.';
}

/// Disarms a trigger.
class DisarmPipelineTriggerTool extends _SetTriggerArmedTool {
  /// Creates a [DisarmPipelineTriggerTool].
  DisarmPipelineTriggerTool({required PipelineAuthoringPort authoring})
    : super(authoring);

  @override
  bool get armed => false;

  @override
  String get name => 'disarm_pipeline_trigger';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      'Disarms a trigger: it stops starting its pipeline. The trigger stays '
      'and can be armed again. The person is asked to approve.';
}

/// Deletes a trigger.
class DeletePipelineTriggerTool extends PipelineTool {
  /// Creates a [DeletePipelineTriggerTool].
  DeletePipelineTriggerTool({required this._authoring});

  final PipelineAuthoringPort _authoring;

  @override
  String get name => 'delete_pipeline_trigger';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneDelete};

  /// Not for scripts: a deletion is decided one at a time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Deletes a trigger of a pipeline; a webhook trigger\'s URL stops '
      'working. The person is asked to approve.';

  @override
  String get resultNote => 'JSON {trigger_id, deleted: true}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'trigger_id': pipelineTriggerIdProperty,
    },
    'required': ['workspace_id', 'trigger_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final workspaceId = arguments['workspace_id'];
    final id = arguments['trigger_id'];
    final person = scope?.actingUserId;
    if (workspaceId is! String || id is! String || person == null) {
      return null;
    }
    try {
      final trigger = await _authoring.getTrigger(
        workspaceId: workspaceId,
        userId: person,
        triggerId: id,
      );
      final entry = await _authoring.getPipeline(
        workspaceId: workspaceId,
        userId: person,
        pipelineId: trigger.pipelineId,
      );
      return ApprovalPayload(
        title: 'Delete a trigger of the pipeline "${entry.pipeline.name}"?',
        detail: [
          'The ${trigger.armed ? 'armed ' : ''}${trigger.eventType} trigger',
          'is deleted.',
          if (trigger.hasWebhookToken) 'Its webhook URL stops working.',
        ].join(' '),
        isDestructive: true,
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final id = call.string('trigger_id');
    if (id == null) {
      return CallResult.error(McpTool.missingArgument('trigger_id'));
    }
    return target('trigger', id, () async {
      await _authoring.deleteTrigger(
        workspaceId: call.workspaceId,
        userId: call.person!,
        triggerId: id,
      );
      return CallResult.success(
        jsonEncode({'trigger_id': id, 'deleted': true}),
      );
    });
  }
}
