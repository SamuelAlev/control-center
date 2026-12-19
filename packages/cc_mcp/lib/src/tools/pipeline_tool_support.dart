import 'package:cc_domain/cc_domain.dart' show AuthException;
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_authoring_port.dart';
import 'package:cc_mcp/src/tools/control_plane_tool.dart';

/// The characters of a step's output `get_pipeline_run` shows, from its
/// end.
const int kPipelineStepOutputTail = 1500;

/// The steps `get_pipeline_run` shows, the latest.
const int kPipelineRunStepsShown = 60;

/// The schema of a `pipeline_id` argument.
const Map<String, dynamic> pipelineIdProperty = {
  'type': 'string',
  'description': 'The pipeline, by id (see list_pipelines).',
};

/// The schema of a `trigger_id` argument.
const Map<String, dynamic> pipelineTriggerIdProperty = {
  'type': 'string',
  'description': 'The trigger, by id (see get_pipeline).',
};

/// The schema of a pipeline run id argument.
const Map<String, dynamic> pipelineRunIdProperty = {
  'type': 'string',
  'description': 'The pipeline run, by id (see list_pipeline_runs).',
};

/// The schema of a whole pipeline, as an agent writes one.
const Map<String, dynamic> pipelineProperty = {
  'type': 'object',
  'description':
      'The pipeline as get_pipeline returns it under "pipeline": name, '
      'description, steps [{id, kind, body_key, triggers, '
      'wait_for_step_ids, config}], inputs [{key, label, type, required}] '
      'and max_parallel_runs. Whether it is enabled is not set here: use '
      'enable_pipeline and disable_pipeline.',
};

/// [at] in UTC as ISO 8601, empty when there is none.
String pipelineIso(DateTime? at) => at?.toUtc().toIso8601String() ?? '';

/// One trigger as a tool result shows it.
Map<String, dynamic> pipelineTriggerJson(PipelineTriggerView trigger) => {
  'id': trigger.id,
  'pipeline_id': trigger.pipelineId,
  'event_type': trigger.eventType,
  'enabled': trigger.enabled,
  'armed': trigger.armed,
  'has_webhook_url': trigger.hasWebhookToken,
  'cron_expression': ?trigger.cronExpression,
  'timezone': ?trigger.timezone,
  if (trigger.nextRunAt != null) 'next_run_at': pipelineIso(trigger.nextRunAt),
  if (trigger.lastFiredAt != null)
    'last_fired_at': pipelineIso(trigger.lastFiredAt),
  if (trigger.eventFilters.isNotEmpty) 'event_filters': trigger.eventFilters,
};

/// One pipeline of a list: what it is and what starts it, without its steps.
Map<String, dynamic> pipelineSummary(PipelineEntry entry) => {
  'id': entry.pipeline.pipelineId,
  'name': entry.pipeline.name,
  'description': ?entry.pipeline.description,
  'enabled': entry.pipeline.isEnabled,
  'built_in': entry.pipeline.isBuiltIn,
  'steps': entry.pipeline.steps.length,
  'triggers': [for (final t in entry.triggers) pipelineTriggerJson(t)],
};

/// A whole pipeline as a tool result shows it, and as an agent sends it back.
Map<String, dynamic> pipelineJson(PipelineDefinition pipeline) => {
  ...pipeline.toJson()
    ..remove('export_schema')
    ..remove('workspace_id'),
  'is_built_in': pipeline.isBuiltIn,
};

/// One added, removed or changed step.
Map<String, dynamic> pipelineChangeJson(PipelineStepChange change) => {
  'step_id': change.stepId,
  'kind': change.kind,
  'body_key': change.bodyKey,
};

/// What a write changes in a pipeline.
Map<String, dynamic> pipelineDiffJson(PipelineDiff diff) => {
  'pipeline_id': diff.pipelineId,
  'name': diff.name,
  'created': diff.created,
  'previous_name': ?diff.previousName,
  'added_steps': [for (final c in diff.added) pipelineChangeJson(c)],
  'removed_steps': [for (final c in diff.removed) pipelineChangeJson(c)],
  'changed_steps': [for (final c in diff.changed) pipelineChangeJson(c)],
  'other_changes': diff.otherChanges,
};

/// The lines of an approval card for [diff].
List<String> pipelineDiffLines(PipelineDiff diff) {
  String steps(List<PipelineStepChange> changes) =>
      changes.map((c) => '${c.stepId} (${c.bodyKey})').join(', ');
  return [
    if (diff.created)
      'A new pipeline with ${diff.added.length} '
          'step${diff.added.length == 1 ? '' : 's'}: ${steps(diff.added)}.'
    else ...[
      if (diff.previousName != null) 'Renamed from "${diff.previousName}".',
      if (diff.added.isNotEmpty) 'Adds ${steps(diff.added)}.',
      if (diff.removed.isNotEmpty) 'Removes ${steps(diff.removed)}.',
      if (diff.changed.isNotEmpty) 'Changes ${steps(diff.changed)}.',
      if (diff.otherChanges.isNotEmpty)
        'Changes its ${diff.otherChanges.join(', ')}.',
      if (diff.isEmpty) 'Changes nothing.',
    ],
  ];
}

/// One pipeline run, without its steps.
Map<String, dynamic> pipelineRunJson(PipelineRun run) => {
  'id': run.id,
  'pipeline_id': run.pipelineId,
  'status': run.status.name,
  'trigger_event_type': ?run.triggerEventType,
  'started_at': pipelineIso(run.startedAt),
  if (run.finishedAt != null) 'finished_at': pipelineIso(run.finishedAt),
  'error': ?run.errorMessage,
  'dry_run': run.dryRun,
  'attempt_count': run.attemptCount,
  'total_cost_micros': run.totalCostMicros,
  'parent_pipeline_run_id': ?run.parentPipelineRunId,
};

/// One step of a run, with the end of its output.
Map<String, dynamic> pipelineStepJson(PipelineStepRun step) {
  final output = step.outputJson ?? '';
  final truncated = output.length > kPipelineStepOutputTail;
  return {
    'step_id': step.stepId,
    'status': step.status.name,
    'attempt_count': step.attemptCount,
    'started_at': pipelineIso(step.startedAt),
    if (step.finishedAt != null) 'finished_at': pipelineIso(step.finishedAt),
    'error': ?step.errorMessage,
    if (output.isNotEmpty)
      'output_tail': truncated
          ? output.substring(output.length - kPipelineStepOutputTail)
          : output,
    if (truncated) 'output_truncated': true,
  };
}

/// What the model is told about a webhook trigger: never its URL.
const String pipelineWebhookNote =
    'The webhook URL carries its secret, so it is not shown to agents: the '
    "person can copy it from the trigger's page.";

/// The base of the pipeline tools: acts as the run's person, reads a
/// target of another workspace or one hidden from the person as a missing
/// one, and answers a pipeline's own run changing that pipeline with the
/// refusal's kind.
abstract class PipelineTool extends ControlPlaneTool {
  /// The run the call comes from, which a pipeline may have started.
  String? runLogOf(ControlPlaneCall call) => call.scope?.runLogId;

  /// The refusal of a change that decides what runs unattended, from a run
  /// with no run record: nothing shows a pipeline did not start it, so the
  /// self-modification rule could not hold. Null when the run has one.
  CallResult? unprovenRun(ControlPlaneCall call) => runLogOf(call) == null
      ? pipelineKindRefusal(
          kSelfModifyingAutomationKind,
          'This run has no run record, so nothing shows a pipeline did not '
          'start it. A person can do this from the pipeline page.',
        )
      : null;

  /// Runs [body] for the target [kind] [id]: missing and foreign answer
  /// alike, and a self-modification refusal carries its `kind`.
  Future<CallResult> target(
    String kind,
    String id,
    Future<CallResult> Function() body,
  ) async {
    try {
      return await orUnknown(kind, id, body);
    } on AuthException catch (error) {
      if (error.code != kSelfModifyingAutomationKind) {
        rethrow;
      }
      return pipelineKindRefusal(error.code!, error.message);
    }
  }
}

/// An error result that carries its refusal [kind].
CallResult pipelineKindRefusal(String kind, String message) => CallResult(
  content: [CallResultContent(type: 'text', text: message)],
  isError: true,
  structured: {'kind': kind, 'error': message},
);
