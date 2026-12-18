import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';

/// A pipeline's copy and the trigger rows that go with it.
class PipelineCopy {
  /// Creates a [PipelineCopy].
  const PipelineCopy({required this.pipeline, required this.triggers});

  /// The copy, never built-in.
  final PipelineDefinition pipeline;

  /// One row per trigger of the source, under new ids.
  final List<PipelineTrigger> triggers;
}

/// Copies [source] and its [triggers] under [pipelineId] and [name].
///
/// The copy is the member's own (`isBuiltIn` false), so it can be edited and
/// deleted where a built-in cannot.
///
/// Trigger rows get new ids from [newTriggerId]. A trigger graph node carries
/// its row's id, so those nodes and every edge leaving them are renamed with
/// the rows; the shared `trigger` entry of a built-in names no row and stays.
///
/// Only the manual trigger keeps its switch. An event, schedule or webhook
/// trigger is copied off: left on, the copy would run beside its source on
/// every event, and arming is a decision with its own authority.
PipelineCopy duplicatePipeline({
  required PipelineDefinition source,
  required Iterable<PipelineTrigger> triggers,
  required String pipelineId,
  required String name,
  required String Function() newTriggerId,
}) {
  final rows = [
    for (final t in triggers)
      if (t.pipelineId == source.pipelineId &&
          t.workspaceId == source.workspaceId)
        t,
  ];
  final renamed = {for (final t in rows) t.id: newTriggerId()};
  String rename(String id) => renamed[id] ?? id;

  final steps = [
    for (final s in source.steps)
      PipelineStepDefinition(
        id: rename(s.id),
        kind: s.kind,
        bodyKey: s.bodyKey,
        triggers: [
          for (final t in s.triggers)
            StepTrigger(
              sourceStepIds: [for (final id in t.sourceStepIds) rename(id)],
              routeKey: t.routeKey,
            ),
        ],
        waitForStepIds: [for (final id in s.waitForStepIds) rename(id)],
        config: s.config,
        x: s.x,
        y: s.y,
      ),
  ];

  return PipelineCopy(
    pipeline: PipelineDefinition(
      pipelineId: pipelineId,
      workspaceId: source.workspaceId,
      name: name,
      description: source.description,
      steps: steps,
      inputs: source.inputs,
      maxParallelRuns: source.maxParallelRuns,
    ),
    triggers: [
      for (final t in rows)
        PipelineTrigger(
          id: renamed[t.id]!,
          eventType: t.eventType,
          pipelineId: pipelineId,
          workspaceId: t.workspaceId,
          enabled: t.eventType == PipelineTrigger.manualEventType && t.enabled,
          cronExpression: t.cronExpression,
          timezone: t.timezone,
          eventFilters: t.eventFilters,
          match: t.match,
          catchUpPolicy: t.catchUpPolicy,
        ),
    ],
  );
}
