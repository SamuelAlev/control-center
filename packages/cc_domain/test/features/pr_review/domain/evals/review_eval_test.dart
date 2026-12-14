import 'package:cc_domain/features/pr_review/domain/evals/review_eval.dart';
import 'package:test/test.dart';

void main() {
  ReviewTraceFinding finding(
    String id, {
    String file = 'lib/a.dart',
    int? line = 10,
    String text = 'Await the write before closing the transaction.',
    ReviewTraceOutcome outcome = ReviewTraceOutcome.reported,
  }) => ReviewTraceFinding(
    id: id,
    text: text,
    outcome: outcome,
    severity: 'major',
    confidence: 0.9,
    filePath: file,
    line: line,
  );

  ReviewEvalExpectation expect_(
    String id, {
    ReviewEvalLabel label = ReviewEvalLabel.must,
    String? file = 'lib/a.dart',
    int? line = 12,
    String description =
        'The write is not awaited before the transaction closes.',
  }) => ReviewEvalExpectation(
    id: id,
    label: label,
    description: description,
    filePath: file,
    lineStart: line,
  );

  ReviewEvalScore score(
    List<ReviewEvalExpectation> expectations,
    List<ReviewTraceFinding> findings, {
    List<String> unread = const [],
    List<String> opened = const [],
  }) => scoreReview(
    evalCase: ReviewEvalCase(id: 'c1', expectations: expectations),
    trace: ReviewTrace(
      findings: findings,
      openedFiles: opened,
      unreadFiles: unread,
    ),
  );

  test('a finding near the expected lines in the same file is a match', () {
    final s = score([expect_('e1')], [finding('f1')]);
    expect(s.mustFound, 1);
    expect(s.mustRecall, 1);
    expect(s.misses, isEmpty);
    expect(s.unlabeled, isEmpty);
  });

  test('the same file far away with unrelated text is not', () {
    final s = score(
      [expect_('e1')],
      [finding('f1', line: 400, text: 'Rename the helper for clarity.')],
    );
    expect(s.mustFound, 0);
    expect(s.misses.single.missStage, ReviewMissStage.notFiled);
    expect(s.unlabeled.single.id, 'f1');
  });

  test('a finding with no line matches on its text', () {
    final s = score([expect_('e1')], [finding('f1', line: null)]);
    expect(s.mustFound, 1);
  });

  test('a miss in a file nobody opened is traced to not read', () {
    final s = score([expect_('e1')], const [], unread: ['lib/a.dart']);
    expect(s.misses.single.missStage, ReviewMissStage.notRead);
  });

  test('a miss the verifier dismissed is traced to the verifier', () {
    final s = score(
      [expect_('e1')],
      [finding('f1', outcome: ReviewTraceOutcome.dismissedByVerifier)],
    );
    expect(s.mustFound, 0);
    expect(s.misses.single.missStage, ReviewMissStage.dismissedByVerifier);
    expect(s.misses.single.finding?.id, 'f1');
    // A dismissed finding is not shown, so it is not an unlabeled report.
    expect(s.unlabeled, isEmpty);
  });

  test('a surfaced copy is preferred to a dismissed one', () {
    final s = score(
      [expect_('e1')],
      [
        finding('gone', outcome: ReviewTraceOutcome.dismissedByVerifier),
        finding('kept'),
      ],
    );
    expect(s.mustFound, 1);
    expect(s.matches.single.finding?.id, 'kept');
  });

  test('a finding merged away as a duplicate is traced as such', () {
    final s = score(
      [expect_('e1')],
      [finding('f1', outcome: ReviewTraceOutcome.duplicate)],
    );
    expect(s.misses.single.missStage, ReviewMissStage.mergedAsDuplicate);
  });

  test('demoted and resolved findings still count as found', () {
    expect(
      score(
        [expect_('e1')],
        [finding('f1', outcome: ReviewTraceOutcome.demoted)],
      ).mustFound,
      1,
    );
    expect(
      score(
        [expect_('e1')],
        [finding('f1', outcome: ReviewTraceOutcome.resolved)],
      ).mustFound,
      1,
    );
  });

  test('a known-wrong claim that is reported counts against precision', () {
    final s = score(
      [
        expect_('e1'),
        expect_(
          'bad',
          label: ReviewEvalLabel.invalid,
          file: 'lib/b.dart',
          line: 5,
          description: 'The cache is never invalidated.',
        ),
      ],
      [
        finding('f1'),
        finding(
          'f2',
          file: 'lib/b.dart',
          line: 6,
          text: 'The cache is never invalidated after a write.',
        ),
      ],
    );
    expect(s.invalidReported, 1);
    expect(s.labelledPrecision, 0.5);
  });

  test('unlabeled findings do not lower precision', () {
    final s = score(
      [expect_('e1')],
      [finding('f1'), finding('f2', file: 'lib/z.dart', text: 'Other thing.')],
    );
    expect(s.unlabeled.single.id, 'f2');
    expect(s.labelledPrecision, 1);
  });

  test('each finding is given to at most one expectation', () {
    final s = score(
      [expect_('e1'), expect_('e2', line: 14)],
      [finding('f1', line: 12)],
    );
    expect(s.mustFound, 1);
    expect(s.misses, hasLength(1));
  });

  test('valid problems are credited when found and not held against', () {
    final s = score([expect_('e1', label: ReviewEvalLabel.valid)], const []);
    expect(s.mustTotal, 0);
    expect(s.mustRecall, isNull);
    expect(s.validFound, 0);
    expect(s.misses, isEmpty);
  });

  test('cases and traces survive a JSON round trip', () {
    final evalCase = ReviewEvalCase(
      id: 'c1',
      repo: 'acme/api-server',
      prNumber: 7,
      headSha: 'abc1234',
      split: ReviewEvalSplit.check,
      expectations: [expect_('e1')],
    );
    final again = ReviewEvalCase.fromJson(evalCase.toJson());
    expect(again.split, ReviewEvalSplit.check);
    expect(again.expectations.single.label, ReviewEvalLabel.must);
    expect(again.expectations.single.lineStart, 12);

    final trace = ReviewTrace(
      repo: 'acme/api-server',
      prNumber: 7,
      findings: [finding('f1', outcome: ReviewTraceOutcome.demoted)],
      openedFiles: const ['lib/a.dart'],
      unreadFiles: const ['lib/b.dart'],
    );
    final traceAgain = ReviewTrace.fromJson(trace.toJson());
    expect(traceAgain.findings.single.outcome, ReviewTraceOutcome.demoted);
    expect(traceAgain.unreadFiles, ['lib/b.dart']);
    expect(traceAgain.coverageKnown, isTrue);
  });

  test('a case with no id is refused', () {
    expect(
      () => ReviewEvalCase.fromJson(const {'expectations': <Object>[]}),
      throwsFormatException,
    );
  });

  test('a case made from a trace lists every finding but duplicates', () {
    final made = reviewCaseFromTrace(
      ReviewTrace(
        findings: [
          finding('f1'),
          finding('f2', outcome: ReviewTraceOutcome.duplicate),
          finding('f3', outcome: ReviewTraceOutcome.dismissedByVerifier),
        ],
        openedFiles: const [],
        unreadFiles: const [],
      ),
      id: 'c9',
    );
    expect(made.expectations, hasLength(2));
    expect(
      made.expectations.every((e) => e.label == ReviewEvalLabel.valid),
      isTrue,
    );
    expect(made.expectations.last.foundBy, contains('dismissedByVerifier'));
  });
}
