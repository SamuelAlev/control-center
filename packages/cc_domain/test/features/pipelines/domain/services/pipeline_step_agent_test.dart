import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/goal_pursue_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_agent.dart';
import 'package:test/test.dart';

PipelineStepDefinition agentNode(String id, PipelineAgentSpec spec) =>
    PipelineStepDefinition(
      id: id,
      kind: StepKind.resource,
      bodyKey: BuiltInBodyKeys.agentDefine,
      config: PipelineNodeConfig(label: id, agent: spec),
    );

PipelineStepDefinition promptStep(
  String id, {
  List<String> refs = const [],
  PipelineAgentSpec? inline,
  String bodyKey = BuiltInBodyKeys.promptAgent,
}) => PipelineStepDefinition(
  id: id,
  kind: StepKind.listen,
  bodyKey: bodyKey,
  triggers: const [
    StepTrigger(sourceStepIds: ['trigger']),
  ],
  config: PipelineNodeConfig(prompt: 'Do it', agentRefs: refs, agent: inline),
);

PipelineDefinition pipeline(List<PipelineStepDefinition> steps) =>
    PipelineDefinition(
      pipelineId: 'p',
      workspaceId: 'ws',
      name: 'P',
      steps: [
        PipelineStepDefinition(
          id: 'trigger',
          kind: StepKind.trigger,
          bodyKey: BuiltInBodyKeys.trigger,
        ),
        ...steps,
      ],
    );

void main() {
  const qa = PipelineAgentSpec(
    prompt: 'You test.',
    skills: ['testing', 'coverage'],
    adapterId: 'cc-harness',
    modelId: 'qa-model',
  );
  const sec = PipelineAgentSpec(
    prompt: 'You audit.',
    skills: ['coverage', 'repo:r1:threats'],
    adapterId: 'claude-code',
    modelId: 'sec-model',
    effort: 'high',
  );

  group('resolvePipelineStepAgent', () {
    test('prompts join in link order, then the inline prompt', () {
      final step = promptStep(
        's',
        refs: ['agent_sec', 'agent_qa'],
        inline: const PipelineAgentSpec(prompt: ' Be brief. '),
      );
      final def = pipeline([
        agentNode('agent_qa', qa),
        agentNode('agent_sec', sec),
        step,
      ]);
      final resolved = resolvePipelineStepAgent(step, def);
      expect(resolved.instructions, 'You audit.\n\nYou test.\n\nBe brief.');
    });

    test('skills are the union of every stated list, first seen first', () {
      final step = promptStep(
        's',
        refs: ['agent_qa', 'agent_sec'],
        inline: const PipelineAgentSpec(skills: [' testing ', 'extra']),
      );
      final def = pipeline([
        agentNode('agent_qa', qa),
        agentNode('agent_sec', sec),
        step,
      ]);
      expect(resolvePipelineStepAgent(step, def).skills, [
        'testing',
        'coverage',
        'repo:r1:threats',
        'extra',
      ]);
    });

    test('skills stay null when no source states a list', () {
      final step = promptStep('s', refs: ['agent_a']);
      final def = pipeline([
        agentNode('agent_a', const PipelineAgentSpec(prompt: 'x')),
        step,
      ]);
      expect(resolvePipelineStepAgent(step, def).skills, isNull);
    });

    test('an empty stated list restricts to no skills', () {
      final step = promptStep(
        's',
        refs: ['agent_a'],
        inline: const PipelineAgentSpec(skills: []),
      );
      final def = pipeline([
        agentNode('agent_a', const PipelineAgentSpec(prompt: 'x')),
        step,
      ]);
      expect(resolvePipelineStepAgent(step, def).skills, isEmpty);
    });

    test('inline settings win over linked ones', () {
      final step = promptStep(
        's',
        refs: ['agent_qa'],
        inline: const PipelineAgentSpec(
          adapterId: 'cc-harness',
          modelId: 'inline-model',
        ),
      );
      final def = pipeline([agentNode('agent_qa', qa), step]);
      expect(
        resolvePipelineStepAgent(step, def).settings,
        RunSettings(adapterId: 'cc-harness', modelId: 'inline-model'),
      );
    });

    test('settings fall back to the first linked node that sets them', () {
      final step = promptStep(
        's',
        refs: ['agent_plain', 'agent_sec', 'agent_qa'],
        // Half a model is no model: the linked one applies.
        inline: const PipelineAgentSpec(modelId: 'orphan'),
      );
      final def = pipeline([
        agentNode('agent_plain', const PipelineAgentSpec(prompt: 'p')),
        agentNode('agent_qa', qa),
        agentNode('agent_sec', sec),
        step,
      ]);
      expect(
        resolvePipelineStepAgent(step, def).settings,
        RunSettings(
          adapterId: 'claude-code',
          modelId: 'sec-model',
          effort: 'high',
        ),
      );
    });

    test('settings are null when nothing names a model', () {
      final step = promptStep(
        's',
        inline: const PipelineAgentSpec(prompt: 'p'),
      );
      final resolved = resolvePipelineStepAgent(step, pipeline([step]));
      expect(resolved.settings, isNull);
      expect(resolved.instructions, 'p');
    });

    test('a ref to a missing or non-Agent step contributes nothing', () {
      final other = promptStep('other');
      final step = promptStep('s', refs: ['nope', 'other']);
      final resolved = resolvePipelineStepAgent(step, pipeline([other, step]));
      expect(resolved, const ResolvedStepAgent());
    });
  });

  group('pipelineLinkAllowed', () {
    final agent = agentNode('agent_qa', qa);
    final runner = promptStep('run');
    final shell = PipelineStepDefinition(
      id: 'sh',
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.bashScript,
    );

    test('an Agent node links to the agent input of an agent step', () {
      for (final body in [
        BuiltInBodyKeys.promptAgent,
        BuiltInBodyKeys.forEach,
        BuiltInBodyKeys.humanGate,
        kGoalPursueBodyKey,
      ]) {
        expect(
          pipelineLinkAllowed(
            source: agent,
            target: promptStep('t', bodyKey: body),
            toAgentInput: true,
          ),
          isTrue,
          reason: body,
        );
      }
    });

    test('an Agent node never links to a flow input or a non-agent step', () {
      expect(
        pipelineLinkAllowed(source: agent, target: runner, toAgentInput: false),
        isFalse,
      );
      expect(
        pipelineLinkAllowed(source: agent, target: shell, toAgentInput: true),
        isFalse,
      );
      expect(
        pipelineLinkAllowed(
          source: agent,
          target: agentNode('agent_b', qa),
          toAgentInput: true,
        ),
        isFalse,
      );
    });

    test('the same pair links once', () {
      expect(
        pipelineLinkAllowed(
          source: agent,
          target: promptStep('t', refs: ['agent_qa']),
          toAgentInput: true,
        ),
        isFalse,
      );
    });

    test('flow links never touch an Agent node or an agent input', () {
      expect(
        pipelineLinkAllowed(source: runner, target: agent, toAgentInput: false),
        isFalse,
      );
      expect(
        pipelineLinkAllowed(source: shell, target: runner, toAgentInput: true),
        isFalse,
      );
      expect(
        pipelineLinkAllowed(source: shell, target: runner, toAgentInput: false),
        isTrue,
      );
    });

    test('nothing links to itself', () {
      expect(
        pipelineLinkAllowed(
          source: runner,
          target: runner,
          toAgentInput: false,
        ),
        isFalse,
      );
    });
  });

  group('link, unlink and strip', () {
    final def = pipeline([
      agentNode('agent_qa', qa),
      agentNode('agent_sec', sec),
      promptStep('a', refs: ['agent_qa']),
      promptStep('b', refs: ['agent_qa', 'agent_sec']),
    ]);

    test('linkPipelineAgent appends the ref last', () {
      final next = linkPipelineAgent(
        def,
        agentStepId: 'agent_sec',
        targetStepId: 'a',
      );
      expect(next.step('a')!.config.agentRefs, ['agent_qa', 'agent_sec']);
    });

    test('linkPipelineAgent leaves a refused link unchanged', () {
      expect(
        linkPipelineAgent(def, agentStepId: 'agent_qa', targetStepId: 'a'),
        same(def),
      );
      expect(
        linkPipelineAgent(def, agentStepId: 'a', targetStepId: 'b'),
        same(def),
      );
      expect(
        linkPipelineAgent(def, agentStepId: 'agent_qa', targetStepId: 'zz'),
        same(def),
      );
    });

    test('unlinkPipelineAgent drops one ref', () {
      final next = unlinkPipelineAgent(
        def,
        agentStepId: 'agent_qa',
        targetStepId: 'b',
      );
      expect(next.step('b')!.config.agentRefs, ['agent_sec']);
      expect(next.step('a')!.config.agentRefs, ['agent_qa']);
      expect(
        unlinkPipelineAgent(def, agentStepId: 'agent_sec', targetStepId: 'a'),
        same(def),
      );
    });

    test('stripPipelineAgentRefs drops every link to removed nodes', () {
      final next = stripPipelineAgentRefs(def, {'agent_qa'});
      expect(next.step('a')!.config.agentRefs, isEmpty);
      expect(next.step('b')!.config.agentRefs, ['agent_sec']);
      expect(stripPipelineAgentRefs(def, {'gone'}), same(def));
    });
  });

  test('StepKind.resource does no work and Agent nodes are resources', () {
    expect(StepKind.resource.doesWork, isFalse);
    expect(StepKind.trigger.doesWork, isFalse);
    expect(StepKind.terminal.doesWork, isFalse);
    expect(StepKind.listen.doesWork, isTrue);
    expect(isPipelineAgentNode(agentNode('agent_qa', qa)), isTrue);
    expect(isPipelineAgentNode(promptStep('x')), isFalse);
    expect(pipelineStepRunsAgent(promptStep('x')), isTrue);
    expect(pipelineStepRunsAgent(agentNode('agent_qa', qa)), isFalse);
  });
}
