import 'package:cc_domain/core/domain/value_objects/app_locale.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart';
import 'package:cc_harness/context.dart' show plainToolForm;
import 'package:test/test.dart';

// ── Helpers ──────────────────────────────────────────────────────────────

RunActor _actor() => RunActor(
  workspaceId: 'ws-1',
  conversationId: 'conv-1',
  settings: RunSettings(adapterId: 'cc-harness', modelId: 'model-a'),
);

void main() {
  group('PromptBuilder', () {
    test('buildPersistentBrief returns empty string for fresh builder', () {
      final builder = PromptBuilder();

      expect(builder.buildPersistentBrief(), isEmpty);
    });

    test(
      'run scope names the workspace and the conversation, never a handle',
      () {
        final result = PromptBuilder()
            .runScope(_actor())
            .buildPersistentBrief();

        expect(result, contains('workspace_id: ws-1'));
        expect(result, contains('conversation_id: conv-1'));
        expect(result, isNot(contains('handle')));
      },
    );

    test('instructions with content includes them in output', () {
      final result = PromptBuilder()
          .instructions('Always be concise.')
          .buildPersistentBrief();

      expect(result, contains('## Instructions'));
      expect(result, contains('Always be concise.'));
    });

    test('instructions with null returns this (no crash)', () {
      final result = PromptBuilder().instructions(null).buildPersistentBrief();

      expect(result, isEmpty);
    });

    test('instructions with empty string returns this (no addition)', () {
      final result = PromptBuilder().instructions('').buildPersistentBrief();

      expect(result, isEmpty);
    });

    test('skills section lists skills', () {
      final result = PromptBuilder().skills(const [
        PromptSkill(ref: 'coding'),
        PromptSkill(ref: 'repo:r1:testing'),
      ]).buildPersistentBrief();

      expect(result, contains('coding'));
      expect(result, contains('testing'));
    });

    test('skills with an empty selection adds nothing', () {
      final result = PromptBuilder().skills(const []).buildPersistentBrief();

      expect(result, isEmpty);
    });

    test('executionContract includes all rules', () {
      final result = PromptBuilder().executionContract().buildPersistentBrief();

      expect(result, contains('## Execution Contract'));
      expect(result, contains('1.'));
      expect(result, contains('2.'));
      expect(result, contains('7.'));
      expect(result, contains('8.'));
      expect(result, contains('`ask_user`'));
    });

    test('executionContract for chat includes memory instruction (rule 7)', () {
      final result = PromptBuilder()
          .executionContract(mode: Mode.chat)
          .buildPersistentBrief();

      // Chat-mode rule 7 tells agent to save durable facts proactively.
      expect(result, contains('save durable facts'));
      expect(result, contains('do not wait to be asked'));
    });

    test(
      'executionContract for review/plan omits memory-write instruction',
      () {
        final result = PromptBuilder()
            .executionContract(mode: Mode.review)
            .buildPersistentBrief();

        // Review-mode rule 7 should NOT say "save durable facts".
        expect(result, isNot(contains('do not wait to be asked')));
        expect(result, isNot(contains('save durable facts')));
      },
    );

    test('locale with english returns this (no change)', () {
      final base = PromptBuilder().runScope(_actor()).buildPersistentBrief();

      final withLocale = PromptBuilder()
          .runScope(_actor())
          .locale(const AppLocale('en'))
          .buildPersistentBrief();

      expect(withLocale, equals(base));
    });

    test('locale with non-english adds language section', () {
      final result = PromptBuilder()
          .locale(const AppLocale('fr'))
          .buildPersistentBrief();

      expect(result, contains('## Language'));
      expect(result, contains('French'));
    });

    test('locale with null returns this', () {
      final result = PromptBuilder().locale(null).buildPersistentBrief();

      expect(result, isEmpty);
    });

    test('memoryContext appends content', () {
      final result = PromptBuilder()
          .memoryContext('Remember: always test your code.')
          .buildPersistentBrief();

      expect(result, contains('Remember: always test your code.'));
    });

    test('conversationContext appends content', () {
      final result = PromptBuilder()
          .conversationContext('User said: fix the bug.')
          .buildPersistentBrief();

      expect(result, contains('User said: fix the bug.'));
    });

    test('memoryContext with null returns this', () {
      final result = PromptBuilder().memoryContext(null).buildPersistentBrief();

      expect(result, isEmpty);
    });

    test('wakeContext renders the wakes of a wake-started run', () {
      final wc = WakeContext.fromWakes([
        Wake(
          id: 'wk-1',
          workspaceId: 'ws-1',
          spaceId: 'ch-general',
          conversationId: 'conv-1',
          reason: WakeReason.goalContinuation,
          payload: 'keep going',
          dedupKey: 'goal:wk-1',
          notBefore: DateTime.utc(2026, 1, 1, 7, 5),
          createdAt: DateTime.utc(2026, 1, 1, 7, 5),
        ),
      ], nonce: 'abcde123');

      final result = PromptBuilder()
          .wakeContext(wc, forms: plainToolForm)
          .parts('go')
          .turnContext;

      expect(result, contains('- [goal] your goal continues · 07:05'));
      expect(
        result,
        contains(
          '<wake-data id="abcde123">keep going</wake-data id="abcde123">',
        ),
      );
    });

    test('wakeContext renders nothing without wakes', () {
      for (final wc in [
        const WakeContext.userMessage(),
        const WakeContext(
          wakeReason: WakeReason.assignment,
          startedByRunId: null,
          ticketId: 't-1',
        ),
      ]) {
        expect(
          PromptBuilder()
              .wakeContext(wc, forms: plainToolForm)
              .parts('go')
              .turnContext,
          isEmpty,
        );
      }
    });

    test('wakeContext with null returns this', () {
      final result = PromptBuilder()
          .wakeContext(null, forms: plainToolForm)
          .buildPersistentBrief();

      expect(result, isEmpty);
    });

    test('build() wraps content in <context> tags and appends prompt', () {
      final result = PromptBuilder().runScope(_actor()).build('Do the thing.');

      expect(result, contains('<context>'));
      expect(result, contains('</context>'));
      expect(result, contains('Do the thing.'));
      // The prompt should come after the closing tag.
      expect(
        result.indexOf('</context>'),
        lessThan(result.indexOf('Do the thing.')),
      );
    });

    test('build() with no content returns prompt directly', () {
      final result = PromptBuilder().build('Just the prompt.');

      expect(result, equals('Just the prompt.'));
      expect(result, isNot(contains('<context>')));
    });

    test(
      'buildPersistentBrief returns accumulated content without wrapping',
      () {
        final builder = PromptBuilder()
            .runScope(_actor())
            .instructions('Always be concise.');

        final brief = builder.buildPersistentBrief();
        final full = builder.build('Do the thing.');

        // The brief should NOT have <context> tags.
        expect(brief, isNot(contains('<context>')));
        expect(brief, contains('conversation_id: conv-1'));
        expect(brief, contains('Always be concise.'));

        // The full build SHOULD have <context> tags.
        expect(full, contains('<context>'));
      },
    );

    test(
      'Chained calls accumulate content: run scope→instructions→skills produces combined output',
      () {
        final result = PromptBuilder()
            .runScope(_actor())
            .instructions('helpful assistant')
            .skills(const [PromptSkill(ref: 'coding')])
            .buildPersistentBrief();

        // All three sections present.
        expect(result, contains('conversation_id: conv-1'));
        expect(result, contains('helpful assistant'));
        expect(result, contains('coding'));
      },
    );

    test(
      'resourceProtocols for chat includes memoryManagementInstructions',
      () {
        final result = PromptBuilder()
            .resourceProtocols(mode: Mode.chat)
            .buildPersistentBrief();

        expect(result, contains('Memory Management'));
        expect(result, contains('propose_fact'));
      },
    );

    test(
      'resourceProtocols for review now includes memory + uncertainty protocol',
      () {
        final result = PromptBuilder()
            .resourceProtocols(mode: Mode.review)
            .buildPersistentBrief();

        expect(result, contains('Reading files and resources'));
        expect(result, contains('Search discipline'));
        // Memory contribution is now expected in every mode (knowledge writes
        // are allowed in review/plan/orchestrate), plus the uncertainty protocol.
        expect(result, contains('Memory Management'));
        expect(result, contains('Uncertainty protocol'));
      },
    );
  });
}
