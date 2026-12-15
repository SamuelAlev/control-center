import 'package:cc_domain/features/pr_review/domain/services/review_walkthrough_parser.dart';
import 'package:test/test.dart';

void main() {
  group('parseReviewWalkthrough', () {
    test('returns null on null or blank markdown', () {
      expect(parseReviewWalkthrough(null), isNull);
      expect(parseReviewWalkthrough('   \n  '), isNull);
    });

    test('parses headline, concern areas, files, and risk notes while skipping mermaid fences', () {
      const md = '''
# Review: PR #42

This PR hardens review persistence and avoids noisy sidebar entries.

## Hidden review spaces
- Marks PR review spaces hidden via `packages/cc_server_core/lib/src/runtime/server_pr_space_wiring.dart`.
- Streams run transcript updates inline inside `lib/features/pipelines/presentation/widgets/pipeline_step_activity_view.dart`.

## Cross-cutting risks
- Direct URL deep-links redirect away from hidden spaces.

## How the pieces talk
```mermaid
sequenceDiagram
  A->>B: ping
```
''';

      final summary = parseReviewWalkthrough(md, headSha: 'abc123');
      expect(summary, isNotNull);
      expect(
        summary!.headline,
        'This PR hardens review persistence and avoids noisy sidebar entries.',
      );
      expect(summary.headSha, 'abc123');
      expect(summary.areas, hasLength(1));
      expect(summary.areas.single.cohortKey, 'hidden-review-spaces');
      expect(summary.areas.single.title, 'Hidden review spaces');
      expect(summary.areas.single.bullets, hasLength(2));
      expect(summary.areas.single.files, [
        'packages/cc_server_core/lib/src/runtime/server_pr_space_wiring.dart',
        'lib/features/pipelines/presentation/widgets/pipeline_step_activity_view.dart',
      ]);
      expect(summary.riskNotes, [
        'Direct URL deep-links redirect away from hidden spaces.',
      ]);
    });
  });

  group('a reply that wraps the walkthrough in chat', () {
    const reply = '''
Still writing the walkthrough. Checking which flows emit the new events.

The walkthrough is published as the report. Here is the same text.

---

**Rows can be added from the topbar.**

## What changed

- The button moved out of the filters bar.
''';

    test('the headline is the walkthrough, not the progress note', () {
      final summary = parseReviewWalkthrough(reply)!;
      expect(summary.headline, 'Rows can be added from the topbar.');
      expect(summary.areas.single.title, 'What changed');
    });

    test('a progress note above the report title is not the headline', () {
      const titled = '''
I'm checking one last unfiled point, then I'll publish the walkthrough.

# Review: PR #7, render the view layer in React

**In one line:** the view mode moves from jQuery to React.

## What changed

- The legacy layer becomes a mount point.
''';
      final summary = parseReviewWalkthrough(titled)!;
      expect(
        summary.headline,
        '**In one line:** the view mode moves from jQuery to React.',
      );
      expect(reviewWalkthroughBody(titled), startsWith('# Review: PR #7'));
    });

    test('a rule after the first heading is part of the walkthrough', () {
      const markdown = 'Adds refresh.\n\n## Auth\n\n- One.\n\n---\n\n- Two.';
      expect(reviewWalkthroughBody(markdown), markdown);
    });

    test('a leading rule with nothing before it cuts nothing', () {
      expect(reviewWalkthroughBody('---\n\nAdds refresh.'), '---\n\nAdds refresh.');
    });

    test('a paragraph that only introduces the walkthrough is not its '
        'headline', () {
      const reply =
          'The walkthrough is published as the `Review: PR #114` artifact. '
          'Here it is:\n\n'
          '**The translate action now gives up at once on a refused '
          'request.**\n\n'
          '### Deciding what counts as permanent\n\n'
          '- `ApiError::isPermanent` is new.\n';

      final summary = parseReviewWalkthrough(reply)!;
      expect(
        summary.headline,
        'The translate action now gives up at once on a refused request.',
      );
      expect(reviewWalkthroughBody(reply), isNot(contains('Here it is')));
    });

    test('a summary ending in a colon stays when nothing follows it', () {
      expect(reviewWalkthroughBody('Two things changed:'), 'Two things changed:');
    });
  });
}
