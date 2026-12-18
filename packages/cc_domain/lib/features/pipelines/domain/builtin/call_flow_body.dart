import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_result.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_context.dart';
import 'package:cc_domain/features/pipelines/domain/services/sub_pipeline_launcher.dart';
import 'package:cc_domain/features/pipelines/domain/services/template_renderer.dart';

/// How deep `flow.callPipeline` may nest: a run plus this many ancestors. A
/// cycle across pipelines (A calls B calls A) is refused outright; this bounds
/// a legitimate but runaway chain of distinct pipelines.
const int kMaxSubPipelineDepth = 8;

/// The dedup key a `flow.callPipeline` step starts its child with. One active
/// child per calling step: a crash-resume or retry that re-fires the step
/// re-attaches to the child already running instead of starting a second one.
String callFlowDedupKey(String parentRunId, String parentStepId) =>
    'callFlow:$parentRunId:$parentStepId';

/// The values a `flow.callPipeline` node gives the child run, by the child's
/// input key (`extras['inputs']`): each a template that may hold
/// `{{placeholders}}`. Entries that are not a non-empty string are dropped.
Map<String, String> callFlowInputTemplates(PipelineNodeConfig config) {
  final raw = config.extras['inputs'];
  if (raw is! Map) {
    return const {};
  }
  return {
    for (final MapEntry(:key, :value) in raw.entries)
      if (key is String && key.isNotEmpty && value is String && value.isNotEmpty)
        key: value,
  };
}

/// Renders [callFlowInputTemplates] against the parent run.
///
/// A value that is exactly one placeholder passes the referenced value as it
/// is (a number stays a number, a list a list) and is left out when nothing
/// resolves it, as an absent input key is. Any other value renders to text,
/// an unresolved placeholder becoming empty.
Map<String, dynamic> renderCallFlowInputs(
  PipelineNodeConfig config, {
  required Map<String, dynamic> state,
  Map<String, dynamic>? trigger,
}) {
  const renderer = TemplateRenderer();
  final out = <String, dynamic>{};
  for (final MapEntry(:key, value: template) in callFlowInputTemplates(
    config,
  ).entries) {
    final parts = renderer.parts(template.trim());
    if (parts.length == 1 && renderer.containsPlaceholders(template)) {
      final value = renderer.resolve(
        renderer.placeholders(template).single,
        state: state,
        trigger: trigger,
      );
      if (value != null) {
        out[key] = value;
      }
      continue;
    }
    out[key] = renderer.render(template, state: state, trigger: trigger).text;
  }
  return out;
}

/// Registers the `flow.callPipeline` body — runs another pipeline as a
/// nested sub-step and merges its final state back under `outputKey`.
///
/// Config: `extras.pipelineId` names the child pipeline; `inputKeys` are copied
/// from this run's state into the child's trigger payload, and `extras.inputs`
/// sets child inputs from templates ([renderCallFlowInputs]). The step suspends
/// until the child reaches a terminal state, at which point the
/// `SubPipelineResumeListener` calls back into the engine to merge the child's
/// final state and continue.
///
/// The config is the pinned step's (`PipelineContext.step`). A call whose
/// target already runs somewhere up this run's ancestry is a cycle and fails,
/// as does nesting deeper than [kMaxSubPipelineDepth].
void registerCallFlowBody(
  PipelineBodyRegistry registry, {
  required PipelineRepository pipelineRepository,
  required PipelineRunReader runRepository,
  required SubPipelineLauncher launcher,
}) {
  registry.registerBody(BuiltInBodyKeys.callFlow, (ctx) async {
    final workspaceId = ctx.workspaceId;
    final config = await ctx.pinnedStepConfig(pipelineRepository);
    if (config == null) {
      return StepResult.failed('callFlow: step "${ctx.stepId}" missing config');
    }
    final targetPipelineId = config.extras['pipelineId'] as String?;
    if (targetPipelineId == null || targetPipelineId.isEmpty) {
      return StepResult.failed(
        'callFlow: step "${ctx.stepId}" missing extras.pipelineId',
      );
    }
    if (targetPipelineId == ctx.pipelineId) {
      return StepResult.failed('callFlow: a pipeline cannot call itself');
    }

    // Walk the ancestry: the target must not already be running above us.
    var depth = 1;
    String? ancestorId = (await runRepository.getRun(
      ctx.pipelineRunId,
    ))?.parentPipelineRunId;
    while (ancestorId != null) {
      final ancestor = await runRepository.getRun(ancestorId);
      if (ancestor == null || ancestor.workspaceId != workspaceId) {
        break;
      }
      if (ancestor.pipelineId == targetPipelineId) {
        return StepResult.failed(
          'callFlow: "$targetPipelineId" is already running above this step '
          '(${ctx.pipelineId} is its descendant) — a sub-pipeline cycle',
        );
      }
      depth++;
      if (depth >= kMaxSubPipelineDepth) {
        return StepResult.failed(
          'callFlow: sub-pipelines nest more than $kMaxSubPipelineDepth deep',
        );
      }
      ancestorId = ancestor.parentPipelineRunId;
    }

    final dedupKey = callFlowDedupKey(ctx.pipelineRunId, ctx.stepId);
    final existing = await runRepository.activeForDedupKey(
      pipelineId: targetPipelineId,
      workspaceId: workspaceId,
      dedupKey: dedupKey,
    );
    if (existing != null) {
      // Re-fired (resume / retry) while the child is still going: wait on it.
      return StepResult.suspendUntilEvent('childFlow:${existing.id}');
    }

    // Build the child trigger payload: the declared input keys as they are,
    // then the node's own input values, which win.
    final childPayload = <String, dynamic>{};
    for (final key in config.inputKeys) {
      final v = ctx.state[key] ?? ctx.triggerPayload?[key];
      if (v != null) {
        childPayload[key] = v;
      }
    }
    childPayload.addAll(
      renderCallFlowInputs(
        config,
        state: ctx.renderState,
        trigger: ctx.triggerPayload,
      ),
    );

    final child = await launcher.startChild(
      targetPipelineId,
      workspaceId: workspaceId,
      triggerPayload: childPayload,
      parentPipelineRunId: ctx.pipelineRunId,
      parentStepId: ctx.stepId,
      dedupKey: dedupKey,
      dryRun: ctx.dryRun,
    );
    if (child == null) {
      return StepResult.failed(
        'callFlow: child pipeline "$targetPipelineId" could not start '
        '(disabled or deduplicated)',
      );
    }

    // Suspend; SubPipelineResumeListener resumes via engine.resumeChildFlow
    // when the child run reaches a terminal state.
    return StepResult.suspendUntilEvent('childFlow:${child.id}');
  });
}
