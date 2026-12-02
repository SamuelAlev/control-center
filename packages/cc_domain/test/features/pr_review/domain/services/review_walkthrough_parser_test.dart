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
}
