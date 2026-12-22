import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_agent_validation.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/agent_skill_catalog.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/pipeline_agent_issues.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/pipeline_agent_links.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/pipeline_agent_node_inspector.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/pipeline_issues_chip.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/pipeline_node_agents_section.dart';
import 'package:control_center/features/settings/presentation/widgets/run_settings_field.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/test_wrap.dart';

const _ws = 'ws-1';

PipelineStepDefinition _agentNode(
  String id, {
  String label = 'Reviewer',
  PipelineAgentSpec spec = const PipelineAgentSpec(prompt: 'You review.'),
}) => PipelineStepDefinition(
  id: id,
  kind: StepKind.resource,
  bodyKey: BuiltInBodyKeys.agentDefine,
  config: PipelineNodeConfig(label: label, agent: spec),
);

PipelineStepDefinition _runner(
  String id, {
  String label = 'Review',
  List<String> refs = const [],
  PipelineAgentSpec? agent,
  String bodyKey = BuiltInBodyKeys.promptAgent,
}) => PipelineStepDefinition(
  id: id,
  kind: StepKind.listen,
  bodyKey: bodyKey,
  config: PipelineNodeConfig(
    label: label,
    prompt: 'Do it',
    agentRefs: refs,
    agent: agent,
  ),
);

PipelineDefinition _def(List<PipelineStepDefinition> steps) =>
    PipelineDefinition(
      pipelineId: 'p',
      workspaceId: _ws,
      name: 'Pipeline',
      steps: steps,
    );

final _models = [
  RunModelOption(
    adapterId: 'claude-code',
    adapterName: 'Claude Code',
    modelId: 'sonnet',
    name: 'Sonnet',
    effortLevels: const [
      ThinkingLevel(id: 'low', label: 'Low'),
      ThinkingLevel(id: 'high', label: 'High'),
    ],
    defaultEffort: 'low',
  ),
];

const _skills = [
  AgentSkillGroup(
    repoName: null,
    options: [
      AgentSkillOption(ref: 'triage', name: 'triage', description: 'Sorts'),
      AgentSkillOption(ref: 'release-notes', name: 'release-notes'),
    ],
  ),
  AgentSkillGroup(
    repoName: 'acme/web',
    options: [AgentSkillOption(ref: 'repo:r1:lint', name: 'lint')],
  ),
];

/// Pumps [child] with the models and skills above, in a tall viewport.
Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  TextDirection? textDirection,
}) async {
  tester.view.physicalSize = Size(
    480 * tester.view.devicePixelRatio,
    3000 * tester.view.devicePixelRatio,
  );
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        runModelOptionsProvider.overrideWith((ref, _) async => _models),
        agentSkillCatalogProvider.overrideWith((ref, _) async => _skills),
      ],
      child: testWrap(child, textDirection: textDirection),
    ),
  );
  await tester.pumpAndSettle();
}

/// Hosts the Agent node inspector and feeds every edit back into it.
class _InspectorHost extends StatefulWidget {
  const _InspectorHost({
    required this.definition,
    required this.onStep,
    this.onUnlink,
    this.onOpen,
  });

  final PipelineDefinition definition;
  final ValueChanged<PipelineStepDefinition> onStep;
  final ValueChanged<String>? onUnlink;
  final ValueChanged<String>? onOpen;

  @override
  State<_InspectorHost> createState() => _InspectorHostState();
}

class _InspectorHostState extends State<_InspectorHost> {
  late PipelineStepDefinition _step = widget.definition.steps.first;

  @override
  Widget build(BuildContext context) => PipelineAgentNodeInspector(
    workspaceId: _ws,
    step: _step,
    nodeType: null,
    definition: widget.definition,
    issues: const [],
    onChange: (step) {
      widget.onStep(step);
      setState(() => _step = step);
    },
    onUnlink: widget.onUnlink ?? (_) {},
    onOpenStep: widget.onOpen ?? (_) {},
    onDelete: () {},
  );
}

void main() {
  group('Agent node inspector', () {
    testWidgets('groups skills by workspace and repository', (tester) async {
      PipelineStepDefinition? last;
      await _pump(
        tester,
        _InspectorHost(
          definition: _def([
            _agentNode(
              'agent_a',
              spec: const PipelineAgentSpec(prompt: 'p', skills: ['triage']),
            ),
          ]),
          onStep: (s) => last = s,
        ),
      );

      expect(find.text('Workspace'), findsOneWidget);
      expect(find.text('acme/web'), findsOneWidget);
      expect(find.text('1 of 3 selected'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('agent-skill-repo:r1:lint')));
      await tester.pumpAndSettle();
      expect(last!.config.agent!.skills, ['triage', 'repo:r1:lint']);

      await tester.tap(find.byKey(const ValueKey('agent-skill-triage')));
      await tester.pumpAndSettle();
      expect(last!.config.agent!.skills, ['repo:r1:lint']);

      await tester.tap(find.text('Select none'));
      await tester.pumpAndSettle();
      expect(last!.config.agent!.skills, isEmpty);

      await tester.tap(find.text('Select all'));
      await tester.pumpAndSettle();
      expect(last!.config.agent!.skills, [
        'triage',
        'release-notes',
        'repo:r1:lint',
      ]);
    });

    testWidgets('offering every skill stores no list; turning it off picks '
        'every listed skill', (tester) async {
      PipelineStepDefinition? last;
      await _pump(
        tester,
        _InspectorHost(
          definition: _def([_agentNode('agent_a')]),
          onStep: (s) => last = s,
        ),
      );

      expect(find.text('Offer every skill'), findsOneWidget);
      expect(find.byType(CcCheckbox), findsNothing);

      await tester.tap(find.byType(CcSwitch));
      await tester.pumpAndSettle();
      expect(last!.config.agent!.skills, [
        'triage',
        'release-notes',
        'repo:r1:lint',
      ]);
      expect(find.byType(CcCheckbox), findsNWidgets(3));

      await tester.tap(find.byType(CcSwitch));
      await tester.pumpAndSettle();
      expect(last!.config.agent!.skills, isNull);
    });

    testWidgets('a skill the catalog no longer lists stays until unchecked', (
      tester,
    ) async {
      await _pump(
        tester,
        _InspectorHost(
          definition: _def([
            _agentNode(
              'agent_a',
              spec: const PipelineAgentSpec(prompt: 'p', skills: ['gone']),
            ),
          ]),
          onStep: (_) {},
        ),
      );

      expect(find.text('No longer available'), findsOneWidget);
      expect(find.byKey(const ValueKey('agent-skill-gone')), findsOneWidget);
    });

    testWidgets('picks a model, then its effort', (tester) async {
      PipelineStepDefinition? last;
      await _pump(
        tester,
        _InspectorHost(
          definition: _def([_agentNode('agent_a')]),
          onStep: (s) => last = s,
        ),
      );

      expect(find.text('Workspace default model'), findsOneWidget);
      expect(find.byType(RunEffortSlider), findsNothing);

      await tester.tap(find.byType(CcSelect<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sonnet · Claude Code').last);
      await tester.pumpAndSettle();
      final spec = last!.config.agent!;
      expect((spec.adapterId, spec.modelId), ('claude-code', 'sonnet'));

      tester.widget<CcSlider>(find.byType(CcSlider)).onChanged!(1);
      await tester.pumpAndSettle();
      expect(last!.config.agent!.effort, 'high');
    });

    testWidgets('lists, opens and unlinks the nodes that run it', (
      tester,
    ) async {
      final opened = <String>[];
      final unlinked = <String>[];
      await _pump(
        tester,
        _InspectorHost(
          definition: _def([
            _agentNode('agent_a'),
            _runner('review', label: 'Review PR', refs: ['agent_a']),
            _runner('other', label: 'Unrelated'),
          ]),
          onStep: (_) {},
          onOpen: opened.add,
          onUnlink: unlinked.add,
        ),
      );

      expect(find.text('Review PR'), findsOneWidget);
      expect(find.text('Unrelated'), findsNothing);
      final row = find.byKey(const ValueKey('agent-user-review'));
      await tester.tap(
        find.descendant(of: row, matching: find.byType(CcIconButton)).first,
      );
      await tester.tap(
        find.descendant(of: row, matching: find.byType(CcIconButton)).last,
      );
      expect(opened, ['review']);
      expect(unlinked, ['review']);
    });

    testWidgets('lays out right to left', (tester) async {
      await _pump(
        tester,
        _InspectorHost(
          definition: _def([
            _agentNode(
              'agent_a',
              spec: const PipelineAgentSpec(prompt: 'p', skills: ['triage']),
            ),
          ]),
          onStep: (_) {},
        ),
        textDirection: TextDirection.rtl,
      );

      expect(tester.takeException(), isNull);
      final box = tester.getRect(
        find.byKey(const ValueKey('agent-skill-triage')),
      );
      final label = tester.getRect(find.text('triage'));
      // The box sits at the start (right), so its label ends short of it.
      expect(label.right, lessThan(box.right));
    });
  });

  group('Agents section of a node that runs an agent', () {
    testWidgets('lists linked agents in order, reorders, opens and unlinks', (
      tester,
    ) async {
      final configs = <PipelineNodeConfig>[];
      final opened = <String>[];
      final step = _runner('review', refs: ['agent_a', 'agent_b']);
      await _pump(
        tester,
        SingleChildScrollView(
          child: PipelineNodeAgentsSection(
            workspaceId: _ws,
            step: step,
            definition: _def([
              step,
              _agentNode('agent_a', label: 'Security'),
              _agentNode('agent_b', label: 'Style'),
            ]),
            onConfig: configs.add,
            onOpenStep: opened.add,
          ),
        ),
      );

      final security = find.byKey(const ValueKey('linked-agent-agent_a'));
      final style = find.byKey(const ValueKey('linked-agent-agent_b'));
      expect(find.text('Security'), findsOneWidget);
      expect(
        tester.getTopLeft(security).dy,
        lessThan(tester.getTopLeft(style).dy),
      );

      await tester.tap(
        find.descendant(of: style, matching: _button('Move up')),
      );
      expect(configs.last.agentRefs, ['agent_b', 'agent_a']);

      await tester.tap(
        find.descendant(of: security, matching: _button('Show node')),
      );
      expect(opened, ['agent_a']);

      await tester.tap(
        find.descendant(of: security, matching: _button('Unlink')),
      );
      expect(configs.last.agentRefs, ['agent_b']);
    });

    testWidgets('"Define here" writes an agent of its own and clears it when '
        'emptied', (tester) async {
      final configs = <PipelineNodeConfig>[];
      final step = _runner('review');
      await _pump(
        tester,
        SingleChildScrollView(
          child: PipelineNodeAgentsSection(
            workspaceId: _ws,
            step: step,
            definition: _def([step]),
            onConfig: configs.add,
            onOpenStep: (_) {},
          ),
        ),
      );

      expect(find.textContaining('No Agent node is linked'), findsOneWidget);
      expect(find.text('Define here'), findsOneWidget);
      // An agent a node defines for itself has no name of its own.
      expect(find.byKey(const ValueKey('pipeline-agent-name')), findsNothing);

      final prompt = find.byKey(const ValueKey('pipeline-agent-prompt'));
      await tester.enterText(
        find.descendant(of: prompt, matching: find.byType(EditableText)),
        'Check the tests.',
      );
      expect(configs.last.agent!.prompt, 'Check the tests.');

      await tester.enterText(
        find.descendant(of: prompt, matching: find.byType(EditableText)),
        '',
      );
      expect(configs.last.agent, isNull);
    });

    testWidgets('says what the node resolves to', (tester) async {
      final step = _runner(
        'review',
        refs: ['agent_a'],
        agent: const PipelineAgentSpec(skills: ['triage', 'release-notes']),
      );
      await _pump(
        tester,
        SingleChildScrollView(
          child: PipelineNodeAgentsSection(
            workspaceId: _ws,
            step: step,
            definition: _def([step, _agentNode('agent_a')]),
            onConfig: (_) {},
            onOpenStep: (_) {},
          ),
        ),
      );

      expect(
        find.text('Runs with: workspace default model · 2 skills'),
        findsOneWidget,
      );
      // With a linked agent, an unset model is the linked agents' model.
      expect(find.text('Model of the linked agents'), findsOneWidget);
    });
  });

  group('canvas link rule', () {
    final agent = _agentNode('agent_a');
    final runner = _runner('review');
    final gate = _runner('gate', bodyKey: BuiltInBodyKeys.humanGate);
    final script = PipelineStepDefinition(
      id: 'script',
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.bashScript,
      config: const PipelineNodeConfig(script: 'true'),
    );
    final trigger = PipelineStepDefinition(
      id: 'start',
      kind: StepKind.trigger,
      bodyKey: BuiltInBodyKeys.trigger,
      config: PipelineNodeConfig.empty,
    );

    test('an Agent node links only to nodes that run an agent', () {
      expect(pipelineEditorCanConnect(agent, runner), isTrue);
      expect(pipelineEditorCanConnect(agent, gate), isTrue);
      expect(pipelineEditorCanConnect(agent, script), isFalse);
      expect(pipelineEditorCanConnect(agent, trigger), isFalse);
      expect(pipelineEditorCanConnect(agent, _agentNode('agent_b')), isFalse);
      expect(pipelineEditorCanConnect(agent, agent), isFalse);
    });

    test('an Agent node links to a node once', () {
      expect(
        pipelineEditorCanConnect(agent, _runner('r', refs: ['agent_a'])),
        isFalse,
      );
    });

    test('no flow link starts or ends at an Agent node', () {
      expect(pipelineEditorCanConnect(runner, agent), isFalse);
      expect(pipelineEditorCanConnect(script, runner), isTrue);
      expect(pipelineEditorCanConnect(runner, trigger), isFalse);
    });

    test('the dashed links are one per linked pair', () {
      final links = pipelineAgentLinks([
        agent,
        _agentNode('agent_b'),
        _runner('r1', refs: ['agent_a', 'agent_b']),
        _runner('r2', refs: ['agent_a', 'missing']),
      ]);
      expect(links, [
        (agentId: 'agent_a', targetId: 'r1'),
        (agentId: 'agent_b', targetId: 'r1'),
        (agentId: 'agent_a', targetId: 'r2'),
      ]);
    });
  });

  group('validation messages', () {
    testWidgets('words each Agent node issue with its severity', (
      tester,
    ) async {
      final definition = _def([
        _agentNode('agent_a', spec: const PipelineAgentSpec()),
        _runner('review', refs: ['ghost']),
        _runner('bare'),
      ]);
      final issues = pipelineAgentIssues(definition);
      final names = {'ghost': 'Ghost'};
      await _pump(
        tester,
        Column(
          children: [
            for (final id in ['agent_a', 'review', 'bare'])
              PipelineNodeIssues(
                key: ValueKey('issues-$id'),
                issues: [
                  for (final issue in issues)
                    if (issue.stepId == id) issue,
                ],
                nameOf: (id) => names[id] ?? id,
              ),
          ],
        ),
      );

      expect(
        find.text(
          'This Agent node defines nothing. Give it instructions, a model or '
          'skills.',
        ),
        findsOneWidget,
      );
      expect(
        find.text(
          'Links “Ghost”, which is not an Agent node of this pipeline.',
        ),
        findsOneWidget,
      );
      expect(
        find.text(
          'This node runs an agent but names none. Link an Agent node or '
          'define one here.',
        ),
        findsOneWidget,
      );
      expect(
        find.byWidgetPredicate((w) => w is Icon && w.semanticLabel == 'Error'),
        findsNWidgets(3),
      );
    });

    testWidgets('the header chip counts nodes and opens the first error', (
      tester,
    ) async {
      final opened = <String>[];
      const issues = [
        PipelineIssue(
          severity: PipelineIssueSeverity.warning,
          message: 'w',
          stepId: 'a',
        ),
        PipelineIssue(
          severity: PipelineIssueSeverity.error,
          message: 'e',
          stepId: 'b',
        ),
        PipelineIssue(
          severity: PipelineIssueSeverity.error,
          message: 'e2',
          stepId: 'b',
        ),
      ];
      await _pump(
        tester,
        Center(
          child: PipelineIssuesChip(issues: issues, onOpenStep: opened.add),
        ),
      );

      expect(find.text('2 nodes to fix'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('pipeline-issues-chip')));
      expect(opened, ['b']);
    });

    testWidgets('warnings alone read as nodes to check; none hides the chip', (
      tester,
    ) async {
      await _pump(
        tester,
        const Center(
          child: PipelineIssuesChip(
            issues: [
              PipelineIssue(
                severity: PipelineIssueSeverity.warning,
                message: 'w',
                stepId: 'a',
              ),
            ],
            onOpenStep: _ignore,
          ),
        ),
      );
      expect(find.text('1 node to check'), findsOneWidget);

      await _pump(
        tester,
        const Center(
          child: PipelineIssuesChip(issues: [], onOpenStep: _ignore),
        ),
      );
      expect(find.byKey(const ValueKey('pipeline-issues-chip')), findsNothing);
    });
  });
}

void _ignore(String _) {}

Finder _button(String tooltip) =>
    find.byWidgetPredicate((w) => w is CcIconButton && w.tooltip == tooltip);
