import 'package:cc_domain/features/pr_review/domain/services/review_routing_policy.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:test/test.dart';

void main() {
  group('computeReviewRouting', () {
    test('light runs only engineer regardless of paths', () {
      final routing = computeReviewRouting(
        level: ReviewLevel.light,
        changedFiles: ['lib/auth/token_service.dart', 'lib/db/dao.dart'],
      );
      expect(routing.qaLevel, 'light');
      expect(routing.architectLevel, 'light');
      expect(routing.securityLevel, 'light');
      expect(routing.perfLevel, 'light');
    });

    test('thorough activates every specialist regardless of paths', () {
      final routing = computeReviewRouting(
        level: ReviewLevel.thorough,
        changedFiles: ['README.md'],
      );
      expect(routing.qaLevel, 'thorough');
      expect(routing.architectLevel, 'thorough');
      expect(routing.securityLevel, 'thorough');
      expect(routing.perfLevel, 'thorough');
    });

    test('balanced skips QA and architect on docs-only PRs', () {
      final routing = computeReviewRouting(
        level: ReviewLevel.balanced,
        changedFiles: ['README.md', 'docs/guide.mdx'.replaceAll('.mdx', '.md')],
      );
      expect(routing.qaLevel, 'skip');
      expect(routing.architectLevel, 'skip');
      expect(routing.securityLevel, 'balanced');
      expect(routing.perfLevel, 'balanced');
    });

    test('balanced auto-elevates security and perf specialists on matching paths', () {
      final routing = computeReviewRouting(
        level: ReviewLevel.balanced,
        changedFiles: [
          'packages/cc_server_core/lib/src/auth/token_guard.dart',
          'packages/cc_persistence/lib/database/daos/review_studio_dao.dart',
        ],
      );
      expect(routing.qaLevel, 'balanced');
      expect(routing.architectLevel, 'balanced');
      expect(routing.securityLevel, 'thorough');
      expect(routing.perfLevel, 'thorough');
    });
  });
}
