import 'package:cc_domain/features/pr_review/domain/services/review_finding_order.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:test/test.dart';

ReviewNodePayload _payload({
  ReviewNodePriority priority = ReviewNodePriority.p2,
  ReviewNodeStatus status = ReviewNodeStatus.open,
  ReviewFindingSeverity? severity,
  double confidence = 0.8,
}) => ReviewNodePayload(
  kind: ReviewNodeKind.bug,
  priority: priority,
  confidence: confidence,
  anchor: const ReviewNodeAnchor(),
  status: status,
  severity: severity,
);

void main() {
  test('an open minor finding reads before a resolved critical one', () {
    final openMinor = _payload();
    final resolvedCritical = _payload(
      priority: ReviewNodePriority.p0,
      status: ReviewNodeStatus.resolved,
    );
    final dismissedCritical = _payload(
      priority: ReviewNodePriority.p0,
      status: ReviewNodeStatus.dismissed,
    );

    expect(compareReviewFindings(openMinor, resolvedCritical), isNegative);
    expect(
      compareReviewFindings(resolvedCritical, dismissedCritical),
      isNegative,
    );
  });

  test('severity outranks peer confirmation, which outranks confidence', () {
    final openCritical = _payload(priority: ReviewNodePriority.p0);
    final confirmedMajor = _payload(
      priority: ReviewNodePriority.p1,
      status: ReviewNodeStatus.consensusReady,
      confidence: 0.5,
    );
    final openMajor = _payload(priority: ReviewNodePriority.p1, confidence: 1);
    final unsureMajor = _payload(
      priority: ReviewNodePriority.p1,
      confidence: 0.4,
    );

    final sorted = sortReviewFindings([
      unsureMajor,
      openMajor,
      confirmedMajor,
      openCritical,
    ], (p) => p);

    expect(sorted, [openCritical, confirmedMajor, openMajor, unsureMajor]);
  });

  test('the reader-facing severity decides inside one priority', () {
    final info = _payload(
      priority: ReviewNodePriority.p3,
      severity: ReviewFindingSeverity.info,
    );
    final trivial = _payload(priority: ReviewNodePriority.p3);

    expect(compareReviewFindings(trivial, info), isNegative);
  });

  test('findings that rank equal keep the order they came in', () {
    final items = [for (var i = 0; i < 40; i++) (i, _payload())];

    expect(sortReviewFindings(items, (e) => e.$2), items);
  });
}
