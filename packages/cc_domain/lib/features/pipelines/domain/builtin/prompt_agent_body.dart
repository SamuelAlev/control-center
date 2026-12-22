import 'package:cc_domain/core/logging/cc_domain_log.dart';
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

/// Registers `conversation.promptAgent` for all prompt-style nodes.
///
/// Renders `config.prompt`, resolves the agent the step runs from its linked
/// Agent nodes and inline block ([resolvePipelineStepAgent]), dispatches via
/// [dispatchConversationStep] (`extras['spaceId']` or the run's room) and
/// suspends until done. Engine harvests `submit_output` into
/// `config.outputKey`.
void registerPromptAgentBody(
  PipelineBodyRegistry registry, {
  required PipelineRepository pipelineRepository,
  required MessagingPort messagingPort,
  required StepProcessRegistry stepProcessRegistry,
  required PipelineRunRepository runRepository,
}) {
  registry.registerBody(BuiltInBodyKeys.promptAgent, (ctx) async {
    final lookup = await pipelineStepAgentOf(ctx, pipelineRepository);
    if (lookup == null) {
      return StepResult.failed(
        'promptAgent: step "${ctx.stepId}" missing config',
      );
    }
    final (step, agent) = lookup;
    final stepConfig = step.config;
    if (stepConfig.prompt == null || stepConfig.prompt!.isEmpty) {
      return StepResult.failed(
        'promptAgent: step "${ctx.stepId}" missing prompt template',
      );
    }
    if (!pipelineStepNamesAgent(step)) {
      return StepResult.failed(
        'promptAgent: step "${ctx.stepId}" names no agent',
      );
    }

    final renderResult = _renderer.render(
      stepConfig.prompt!,
      state: ctx.renderState,
      trigger: ctx.triggerPayload,
    );
    if (!renderResult.isComplete) {
      final allowUnresolved =
          stepConfig.extras['allowUnresolvedPlaceholders'] == true;
      if (!allowUnresolved) {
        return StepResult.failed(
          'promptAgent: step "${ctx.stepId}" prompt has unresolved '
          'placeholders: ${renderResult.unresolved.join(', ')}',
        );
      }
      CcDomainLog.warning(
        'promptAgent: Step "${ctx.stepId}" prompt has unresolved placeholders: '
        '${renderResult.unresolved.join(', ')} — rendering empty '
        '(allowUnresolvedPlaceholders is set).',
      );
    }
    final rendered = renderResult.text;

    return dispatchConversationStep(
      ctx: ctx,
      messagingPort: messagingPort,
      stepProcessRegistry: stepProcessRegistry,
      runRepository: runRepository,
      agent: agent,
      prompt: rendered,
      label: stepConfig.label,
      outputSchema: stepConfig.outputSchema,
      spaceId: stepConfig.spaceId,
      conversationTitle: stepConfig.conversationTitle,
      modeName: stepConfig.modeName,
    );
  });
}

const TemplateRenderer _renderer = TemplateRenderer();
