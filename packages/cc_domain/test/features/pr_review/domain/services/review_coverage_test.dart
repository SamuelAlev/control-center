import 'package:cc_domain/features/pr_review/domain/services/review_coverage.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:test/test.dart';

void main() {
  const finding = CoverageFinding(
    title: 'Await the write.',
    severity: 'major',
    filePath: 'lib/a.dart',
    line: 12,
  );

  group('computeReviewCoverage', () {
    test('splits changed files into unread, quiet and found-in', () {
      final coverage = computeReviewCoverage(
        changedFiles: ['lib/a.dart', 'lib/b.dart', 'lib/c.dart'],
        reads: const [
          ReviewerReads(
            reviewer: 'eng',
            toolInputs: ['lib/a.dart', 'git show HEAD:lib/b.dart'],
          ),
        ],
        findings: const [finding],
      );
      expect(coverage.openedBy, {
        'eng': ['lib/a.dart', 'lib/b.dart'],
      });
      expect(coverage.unread, ['lib/c.dart']);
      expect(coverage.quiet, ['lib/b.dart']);
    });

    test('an absolute sandbox path counts as opening the file', () {
      final coverage = computeReviewCoverage(
        changedFiles: ['lib/a.dart'],
        reads: const [
          ReviewerReads(
            reviewer: 'eng',
            toolInputs: ['/work/repos/shop-ui/lib/a.dart'],
          ),
        ],
        findings: const [],
      );
      expect(coverage.unread, isEmpty);
    });

    test('a longer or differently rooted path does not', () {
      final coverage = computeReviewCoverage(
        changedFiles: ['lib/a.dart'],
        reads: const [
          ReviewerReads(
            reviewer: 'eng',
            toolInputs: ['lib/a.dart.bak', 'mylib/a.dart', 'lib/a_dart'],
          ),
        ],
        findings: const [],
      );
      expect(coverage.unread, ['lib/a.dart']);
    });

    test('`path:line` in a command names the file', () {
      final coverage = computeReviewCoverage(
        changedFiles: ['lib/a.dart'],
        reads: const [
          ReviewerReads(reviewer: 'eng', toolInputs: ['see lib/a.dart:40']),
        ],
        findings: const [],
      );
      expect(coverage.unread, isEmpty);
    });

    test('lockfiles, generated code and assets are not expected reading', () {
      final coverage = computeReviewCoverage(
        changedFiles: [
          'pubspec.lock',
          'lib/model.g.dart',
          'assets/logo.png',
          'web/node_modules/x/index.js',
          'lib/real.dart',
        ],
        reads: const [],
        findings: const [],
      );
      expect(coverage.reviewableFiles, ['lib/real.dart']);
      expect(coverage.unread, ['lib/real.dart']);
    });

    test('two reviewers reading the same file are both credited', () {
      final coverage = computeReviewCoverage(
        changedFiles: ['lib/a.dart'],
        reads: const [
          ReviewerReads(reviewer: 'eng', toolInputs: ['lib/a.dart']),
          ReviewerReads(reviewer: 'qa', toolInputs: ['lib/a.dart']),
        ],
        findings: const [],
      );
      expect(coverage.openedBy.keys, ['eng', 'qa']);
    });
  });

  group('gapReviewReason', () {
    ReviewCoverage coverage({
      List<CoverageFinding> findings = const [],
      List<String> unread = const [],
    }) => ReviewCoverage(
      reviewableFiles: const ['lib/a.dart'],
      openedBy: const {},
      unread: unread,
      quiet: const [],
      findings: findings,
    );

    test('an empty review is checked again at every level', () {
      for (final level in ReviewLevel.values) {
        expect(coverage().gapReviewReason(level), GapReviewReason.empty);
      }
    });

    test('thorough always takes the extra pass', () {
      expect(
        coverage(
          findings: const [finding],
        ).gapReviewReason(ReviewLevel.thorough),
        GapReviewReason.thorough,
      );
    });

    test('balanced takes it only when changed files went unread', () {
      expect(
        coverage(
          findings: const [finding],
        ).gapReviewReason(ReviewLevel.balanced),
        GapReviewReason.none,
      );
      expect(
        coverage(
          findings: const [finding],
          unread: const ['lib/a.dart'],
        ).gapReviewReason(ReviewLevel.balanced),
        GapReviewReason.unread,
      );
    });

    test('light does not take it for unread files', () {
      expect(
        coverage(
          findings: const [finding],
          unread: const ['lib/a.dart'],
        ).gapReviewReason(ReviewLevel.light),
        GapReviewReason.none,
      );
    });
  });

  group('renderGapBrief', () {
    test('lists findings, unread files and quiet files', () {
      final brief = const ReviewCoverage(
        reviewableFiles: ['lib/a.dart', 'lib/b.dart', 'lib/c.dart'],
        openedBy: {},
        unread: ['lib/c.dart'],
        quiet: ['lib/b.dart'],
        findings: [finding],
      ).renderGapBrief();
      expect(brief, contains('[major] Await the write. (`lib/a.dart:12`)'));
      expect(brief, contains('no reviewer opened'));
      expect(brief, contains('- `lib/c.dart`'));
      expect(brief, contains('- `lib/b.dart`'));
    });

    test('says so when nothing was filed', () {
      final brief = const ReviewCoverage(
        reviewableFiles: [],
        openedBy: {},
        unread: [],
        quiet: [],
        findings: [],
      ).renderGapBrief();
      expect(brief, contains('No finding was filed'));
    });
  });
}
