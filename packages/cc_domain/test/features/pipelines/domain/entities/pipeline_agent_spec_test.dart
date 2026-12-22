import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:test/test.dart';

void main() {
  const full = PipelineAgentSpec(
    prompt: 'You review security.',
    skills: ['architecture', 'repo:r1:threat-model'],
    adapterId: 'cc-harness',
    modelId: 'm1',
    effort: 'high',
    label: 'Security',
  );

  group('PipelineAgentSpec', () {
    test('round-trips every field through JSON', () {
      final json = full.toJson();
      expect(json, {
        'prompt': 'You review security.',
        'skills': ['architecture', 'repo:r1:threat-model'],
        'adapterId': 'cc-harness',
        'modelId': 'm1',
        'effort': 'high',
        'label': 'Security',
      });
      expect(PipelineAgentSpec.fromJson(json), full);
      expect(PipelineAgentSpec.fromJson(json).hashCode, full.hashCode);
    });

    test('an empty spec writes nothing and reads back empty', () {
      expect(const PipelineAgentSpec().toJson(), isEmpty);
      expect(PipelineAgentSpec.fromJson(const {}), const PipelineAgentSpec());
    });

    test('an empty skills list is kept, not dropped', () {
      const spec = PipelineAgentSpec(skills: []);
      expect(spec.toJson(), {'skills': <String>[]});
      expect(PipelineAgentSpec.fromJson(spec.toJson()).skills, isEmpty);
    });

    test('fromJson keeps only string skills', () {
      final spec = PipelineAgentSpec.fromJson({
        'skills': [1, 'ok', null],
      });
      expect(spec.skills, ['ok']);
    });

    test('settings need both the lane and the model', () {
      expect(full.settings?.adapterId, 'cc-harness');
      expect(full.settings?.modelId, 'm1');
      expect(full.settings?.effort, 'high');
      expect(const PipelineAgentSpec(modelId: 'm1').settings, isNull);
      expect(const PipelineAgentSpec(adapterId: 'cc-harness').settings, isNull);
    });

    test('definesAnything is a prompt, a model or a skill', () {
      expect(const PipelineAgentSpec().definesAnything, isFalse);
      expect(const PipelineAgentSpec(prompt: '   ').definesAnything, isFalse);
      expect(const PipelineAgentSpec(skills: []).definesAnything, isFalse);
      expect(const PipelineAgentSpec(label: 'x').definesAnything, isFalse);
      expect(const PipelineAgentSpec(modelId: 'm1').definesAnything, isFalse);
      expect(const PipelineAgentSpec(prompt: 'p').definesAnything, isTrue);
      expect(const PipelineAgentSpec(skills: ['s']).definesAnything, isTrue);
      expect(
        const PipelineAgentSpec(
          adapterId: 'cc-harness',
          modelId: 'm1',
        ).definesAnything,
        isTrue,
      );
    });

    test('promptText trims and treats blank as none', () {
      expect(const PipelineAgentSpec(prompt: '  hi \n').promptText, 'hi');
      expect(const PipelineAgentSpec(prompt: ' ').promptText, isNull);
    });

    test('copyWith replaces and clears', () {
      final next = full.copyWith(prompt: 'New', label: 'Sec');
      expect(next.prompt, 'New');
      expect(next.label, 'Sec');
      expect(next.modelId, 'm1');

      final cleared = full.copyWith(
        clearPrompt: true,
        clearSkills: true,
        clearSettings: true,
        clearLabel: true,
      );
      expect(cleared, const PipelineAgentSpec());

      final noEffort = full.copyWith(clearEffort: true);
      expect(noEffort.effort, isNull);
      expect(noEffort.modelId, 'm1');
    });

    test('equality compares skills by value', () {
      expect(
        const PipelineAgentSpec(skills: ['a']),
        PipelineAgentSpec(skills: List.of(['a'])),
      );
      expect(
        const PipelineAgentSpec(skills: ['a']),
        isNot(const PipelineAgentSpec(skills: ['b'])),
      );
      expect(
        const PipelineAgentSpec(skills: []),
        isNot(const PipelineAgentSpec()),
      );
    });
  });

  group('PipelineNodeConfig agent fields', () {
    test('agentRefs and the inline block round-trip', () {
      const config = PipelineNodeConfig(
        label: 'Review',
        prompt: 'Review {{pr}}',
        agentRefs: ['agent_qa', 'agent_security'],
        agent: full,
      );
      final json = config.toJson();
      expect(json['agentRefs'], ['agent_qa', 'agent_security']);
      expect(json['agent'], full.toJson());
      final rebuilt = PipelineNodeConfig.fromJson(json);
      expect(rebuilt.agentRefs, ['agent_qa', 'agent_security']);
      expect(rebuilt.agent, full);
      expect(rebuilt, config);
      expect(rebuilt.hashCode, config.hashCode);
    });

    test('no refs and no block write neither key', () {
      final json = const PipelineNodeConfig(label: 'x').toJson();
      expect(json.containsKey('agentRefs'), isFalse);
      expect(json.containsKey('agent'), isFalse);
      final rebuilt = PipelineNodeConfig.fromJson(json);
      expect(rebuilt.agentRefs, isEmpty);
      expect(rebuilt.agent, isNull);
    });

    test('copyWith sets and clears the agent fields', () {
      const base = PipelineNodeConfig(agentRefs: ['agent_qa'], agent: full);
      expect(base.copyWith(agentRefs: const []).agentRefs, isEmpty);
      expect(base.copyWith(clearAgent: true).agent, isNull);
      expect(base.copyWith(clearAgent: true).agentRefs, ['agent_qa']);
      expect(
        base.copyWith(agent: const PipelineAgentSpec(prompt: 'p')).agent,
        const PipelineAgentSpec(prompt: 'p'),
      );
      expect(base, isNot(base.copyWith(agentRefs: const ['agent_lead'])));
    });
  });
}
