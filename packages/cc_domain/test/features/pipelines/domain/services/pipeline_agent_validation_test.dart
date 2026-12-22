import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_agent_validation.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:test/test.dart';

PipelineStepDefinition _agentNode(
  String id, {
  PipelineAgentSpec? spec = const PipelineAgentSpec(prompt: 'You test.'),
  List<StepTrigger> triggers = const [],
  String bodyKey = BuiltInBodyKeys.agentDefine,
  StepKind kind = StepKind.resource,
}) => PipelineStepDefinition(
  id: id,
  kind: kind,
  bodyKey: bodyKey,
  triggers: triggers,
  config: PipelineNodeConfig(label: id, agent: spec),
);

PipelineStepDefinition _step(
  String id, {
  String bodyKey = BuiltInBodyKeys.promptAgent,
  List<String> refs = const [],
  PipelineAgentSpec? inline,
  List<String> after = const ['trigger'],
}) => PipelineStepDefinition(
  id: id,
  kind: StepKind.listen,
  bodyKey: bodyKey,
  triggers: [StepTrigger(sourceStepIds: after)],
  config: PipelineNodeConfig(
    prompt: 'Do it',
    script: 'true',
    agentRefs: refs,
    agent: inline,
  ),
);

PipelineDefinition _def(List<PipelineStepDefinition> steps) =>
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

List<(PipelineIssueKind?, String?, String?)> _issues(
  List<PipelineStepDefinition> steps,
) => [
  for (final i in pipelineAgentIssues(_def(steps))) (i.kind, i.stepId, i.key),
];

void main() {
  test('a linked Agent node and an agent step raise nothing', () {
    expect(
      _issues([
        _agentNode('agent_qa'),
        _step('run', refs: ['agent_qa']),
      ]),
      isEmpty,
    );
  });

  test('an inline block that defines something stands in for a link', () {
    expect(
      _issues([
        _step('run', inline: const PipelineAgentSpec(skills: ['testing'])),
      ]),
      isEmpty,
    );
  });

  group('agent_missing', () {
    test('an agent step with no link and no block', () {
      for (final body in kAgentBodies) {
        expect(
          _issues([_step('run', bodyKey: body)]),
          contains((PipelineIssueKind.agentMissing, 'run', null)),
          reason: body,
        );
      }
    });

    test('a block that defines nothing does not count', () {
      expect(
        _issues([
          _step(
            'run',
            inline: const PipelineAgentSpec(label: 'x', skills: []),
          ),
        ]),
        contains((PipelineIssueKind.agentMissing, 'run', null)),
      );
    });
  });

  test('a ref must name an Agent node', () {
    final issues = _issues([
      _agentNode('agent_qa'),
      _step('other'),
      _step('run', refs: ['agent_qa', 'other', 'ghost']),
    ]);
    expect(
      issues,
      contains((PipelineIssueKind.agentRefInvalid, 'run', 'other')),
    );
    expect(
      issues,
      contains((PipelineIssueKind.agentRefInvalid, 'run', 'ghost')),
    );
    expect(
      issues.where((i) => i.$1 == PipelineIssueKind.agentRefInvalid),
      hasLength(2),
    );
  });

  test('an Agent node needs a prompt, a model or skills', () {
    for (final spec in [
      null,
      const PipelineAgentSpec(),
      const PipelineAgentSpec(prompt: '  ', label: 'x'),
      const PipelineAgentSpec(skills: []),
    ]) {
      expect(
        _issues([
          _agentNode('agent_x', spec: spec),
          _step('run', refs: ['agent_x']),
        ]),
        contains((PipelineIssueKind.agentNodeEmpty, 'agent_x', null)),
        reason: '$spec',
      );
    }
    expect(
      _issues([
        _agentNode(
          'agent_x',
          spec: const PipelineAgentSpec(adapterId: 'cc-harness', modelId: 'm'),
        ),
        _step('run', refs: ['agent_x']),
      ]),
      isEmpty,
    );
  });

  test('an unlinked Agent node is a warning, not an error', () {
    final issues = pipelineAgentIssues(_def([_agentNode('agent_qa')]));
    final unlinked = issues.singleWhere(
      (i) => i.kind == PipelineIssueKind.agentNodeUnlinked,
    );
    expect(unlinked.stepId, 'agent_qa');
    expect(unlinked.isError, isFalse);
    expect(unlinked.severity, PipelineIssueSeverity.warning);
  });

  group('agentNodeWired', () {
    test('an Agent node with upstream steps', () {
      expect(
        _issues([
          _agentNode(
            'agent_qa',
            triggers: const [
              StepTrigger(sourceStepIds: ['trigger']),
            ],
          ),
          _step('run', refs: ['agent_qa']),
        ]),
        contains((PipelineIssueKind.agentNodeWired, 'agent_qa', null)),
      );
    });

    test('a step that follows an Agent node', () {
      expect(
        _issues([
          _agentNode('agent_qa'),
          _step('run', refs: ['agent_qa'], after: ['agent_qa']),
        ]),
        contains((PipelineIssueKind.agentNodeWired, 'run', 'agent_qa')),
      );
    });

    test('a resource step that is not an Agent node, and the reverse', () {
      final issues = _issues([
        _agentNode('odd', bodyKey: BuiltInBodyKeys.promptAgent),
        _agentNode('runs', kind: StepKind.listen),
      ]);
      expect(issues, contains((PipelineIssueKind.agentNodeWired, 'odd', null)));
      expect(
        issues,
        contains((PipelineIssueKind.agentNodeWired, 'runs', null)),
      );
    });
  });

  test('refs or a block on a step that runs no agent are misplaced', () {
    final issues = _issues([
      _agentNode('agent_qa'),
      _step('run', refs: ['agent_qa']),
      _step('sh', bodyKey: BuiltInBodyKeys.bashScript, refs: ['agent_qa']),
      _step(
        'sh2',
        bodyKey: BuiltInBodyKeys.bashScript,
        inline: const PipelineAgentSpec(prompt: 'x'),
      ),
    ]);
    expect(
      issues,
      contains((PipelineIssueKind.agentLinkMisplaced, 'sh', null)),
    );
    expect(
      issues,
      contains((PipelineIssueKind.agentLinkMisplaced, 'sh2', null)),
    );
  });

  test('skills must be skill refs', () {
    final issues = _issues([
      _step(
        'run',
        inline: const PipelineAgentSpec(
          skills: ['testing', 'repo:r1:ok', '../etc', 'repo:r1'],
        ),
      ),
    ]);
    expect(issues.where((i) => i.$1 == PipelineIssueKind.agentSkillInvalid), [
      (PipelineIssueKind.agentSkillInvalid, 'run', '../etc'),
      (PipelineIssueKind.agentSkillInvalid, 'run', 'repo:r1'),
    ]);
  });

  test('a model is named whole', () {
    for (final spec in [
      const PipelineAgentSpec(prompt: 'p', modelId: 'm'),
      const PipelineAgentSpec(prompt: 'p', adapterId: 'cc-harness'),
      const PipelineAgentSpec(prompt: 'p', effort: 'high'),
    ]) {
      expect(
        _issues([_step('run', inline: spec)]),
        contains((PipelineIssueKind.agentModelIncomplete, 'run', null)),
        reason: '$spec',
      );
    }
    expect(
      _issues([
        _step(
          'run',
          inline: const PipelineAgentSpec(
            adapterId: 'cc-harness',
            modelId: 'm',
            effort: 'high',
          ),
        ),
      ]),
      isEmpty,
    );
  });

  test('the pipeline validator reports the agent rules', () {
    final issues = const PipelineValidator().validate(
      _def([_step('run'), _agentNode('agent_qa')]),
    );
    expect(
      issues.map((i) => i.kind),
      containsAll([
        PipelineIssueKind.agentMissing,
        PipelineIssueKind.agentNodeUnlinked,
      ]),
    );
  });
}

const kAgentBodies = [
  BuiltInBodyKeys.promptAgent,
  BuiltInBodyKeys.forEach,
  BuiltInBodyKeys.humanGate,
  'goal.pursue',
];
