import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_agent_prompt_use_case.dart';
import 'package:test/test.dart';

RunActor _actor({String? instructions}) => RunActor(
  workspaceId: 'ws-1',
  conversationId: 'conv-1',
  settings: RunSettings(adapterId: 'cc-harness', modelId: 'model-a'),
  instructions: instructions,
);

void main() {
  const useCase = BuildAgentPromptUseCase();

  String run(
    String prompt, {
    String? instructions,
    List<PromptSkill> skills = const [],
    Mode mode = Mode.chat,
    String? memoryContext,
    String? conversationContext,
  }) => useCase.execute(
    hasRepl: false,
    prompt: prompt,
    actor: _actor(instructions: instructions),
    skills: skills,
    mode: mode,
    memoryContext: memoryContext,
    conversationContext: conversationContext,
  );

  group('execute', () {
    test('wraps the prompt in the context and ends with it', () {
      final result = run('Do this', instructions: 'You are helpful.');
      expect(result, startsWith('<context>'));
      expect(result, endsWith('Do this'));
      expect(
        result.indexOf('Do this') > result.indexOf('You are helpful.'),
        isTrue,
      );
    });

    test('names the run scope: workspace and conversation', () {
      final result = run('test');
      expect(result, contains('## Run scope'));
      expect(result, contains('- workspace_id: ws-1'));
      expect(result, contains('- conversation_id: conv-1'));
      expect(result, isNot(contains('- handle:')));
    });

    test('includes the run instructions when set', () {
      final result = run('test', instructions: 'Always respond in JSON');
      expect(result, contains('## Instructions'));
      expect(result, contains('Always respond in JSON'));
    });

    test('has no instructions section when they are empty or absent', () {
      expect(run('Task', instructions: ''), isNot(contains('## Instructions')));
      expect(
        run('Task', instructions: '   '),
        isNot(contains('## Instructions')),
      );
      expect(run('Task'), isNot(contains('## Instructions')));
    });

    test('keeps multiline instructions and prompts intact', () {
      final result = run('Line 1\nLine 2\nLine 3', instructions: 'A\nB');
      expect(result, contains('Line 1\nLine 2\nLine 3'));
      expect(result, contains('A\nB'));
    });

    test('lists the offered skills, and nothing when none is offered', () {
      final result = run(
        'Build app',
        skills: const [
          PromptSkill(ref: 'dart', summary: 'Dart conventions'),
          PromptSkill(ref: 'repo:r1:flutter'),
        ],
      );
      expect(result, contains('## Skills'));
      expect(result, contains('- `dart`: Dart conventions'));
      expect(result, contains('- `repo:r1:flutter`'));
      expect(run('Build app'), isNot(contains('## Skills')));
    });

    test('carries the memory instructions for every run, before its own '
        'instructions', () {
      final result = run('Test', instructions: 'You are a coder.');
      expect(result, contains('### Memory Management'));
      expect(result, contains('propose_fact'));
      expect(result, contains('search_memory'));
      expect(
        result.indexOf('### Memory Management') <
            result.indexOf('You are a coder.'),
        isTrue,
      );
    });

    test('includes the memory and conversation context when given', () {
      final result = run(
        'test',
        memoryContext: 'Previous conversation summary here',
        conversationContext: 'Recent messages context',
      );
      expect(result, contains('Previous conversation summary here'));
      expect(result, contains('Recent messages context'));
    });

    test('plan mode adds its own contract', () {
      final chat = run('test');
      final plan = run('test', mode: Mode.plan);
      expect(plan, contains('## Mode'));
      expect(plan.length, isNot(chat.length));
    });

    test('the same input builds the same prompt', () {
      expect(run('P', instructions: 'Test'), run('P', instructions: 'Test'));
    });
  });

  group('buildPersistentBrief', () {
    test('holds the run scope and instructions, never a prompt wrapper', () {
      final brief = useCase.buildPersistentBrief(
        actor: _actor(instructions: 'Focus on security issues'),
      );
      expect(brief, contains('- conversation_id: conv-1'));
      expect(brief, contains('Focus on security issues'));
      expect(brief, isNot(contains('<context>')));
    });

    test('changes with the conversation mode', () {
      final chat = useCase.buildPersistentBrief(actor: _actor());
      final plan = useCase.buildPersistentBrief(
        actor: _actor(),
        mode: Mode.plan,
      );
      expect(chat, isNotEmpty);
      expect(plan, isNot(chat));
    });
  });
}
