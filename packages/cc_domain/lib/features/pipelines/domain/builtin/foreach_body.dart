import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/dispatch_conversation_step.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_result.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_agent.dart';
import 'package:cc_domain/features/pipelines/domain/services/step_process_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/template_renderer.dart';

/// Registers the `flow.forEach` body — map/fan-out over a state collection.
///
/// Reads `extras.iterableKey` from state (a list), renders the prompt once per
/// item with the item bound to `extras.itemKey` (default `item`) and
/// dispatches one run of the step's agent with every rendered item. Suspends
/// until the run finishes; the engine harvests its output under `outputKey`.
void registerForEachBody(
  PipelineBodyRegistry registry, {
  required PipelineRepository pipelineRepository,
  required MessagingPort messagingPort,
  required StepProcessRegistry stepProcessRegistry,
  required PipelineRunRepository runRepository,
}) {
  const renderer = TemplateRenderer();

  registry.registerBody(BuiltInBodyKeys.forEach, (ctx) async {
    final lookup = await pipelineStepAgentOf(ctx, pipelineRepository);
    if (lookup == null) {
      return StepResult.failed('forEach: step "${ctx.stepId}" missing config');
    }
    final (step, agent) = lookup;
    final config = step.config;
    if (!pipelineStepNamesAgent(step)) {
      return StepResult.failed('forEach: step "${ctx.stepId}" names no agent');
    }
    if (config.prompt == null || config.prompt!.isEmpty) {
      return StepResult.failed('forEach: step "${ctx.stepId}" missing prompt');
    }
    final iterableKey = config.extras['iterableKey'] as String?;
    if (iterableKey == null || iterableKey.isEmpty) {
      return StepResult.failed(
        'forEach: step "${ctx.stepId}" missing extras.iterableKey',
      );
    }
    final itemKey = config.extras['itemKey'] as String? ?? 'item';

    final raw = ctx.state[iterableKey] ?? ctx.triggerPayload?[iterableKey];
    final items = raw is List ? raw : (raw == null ? const <Object?>[] : [raw]);
    if (items.isEmpty) {
      // Nothing to iterate — complete immediately with an empty list.
      return StepResult.ok(
        mutatedState: {
          if (config.outputKey != null) config.outputKey!: <dynamic>[],
        },
      );
    }

    final renderedPrompts = <String>[];
    for (var i = 0; i < items.length; i++) {
      final perItemState = <String, dynamic>{
        ...ctx.renderState,
        itemKey: items[i],
      };
      final rendered = renderer
          .render(
            config.prompt!,
            state: perItemState,
            trigger: ctx.triggerPayload,
          )
          .text;
      renderedPrompts.add(rendered);
    }

    final result = await dispatchConversationStep(
      ctx: ctx,
      messagingPort: messagingPort,
      stepProcessRegistry: stepProcessRegistry,
      runRepository: runRepository,
      agent: agent,
      prompt: renderedPrompts.join('\n\n---\n\n'),
      label: config.label ?? ctx.stepId,
      outputSchema: config.outputSchema,
      spaceId: config.spaceId,
      conversationTitle: config.conversationTitle,
      modeName: config.modeName,
    );
    return result;
  });
}
