import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';

// The one reading order of a review's findings, most important first.
//
// What still needs a decision comes before what is settled, whatever its
// severity: a resolved critical finding asks nothing of the reader, an open
// minor one does. Inside each of those groups the order is severity, then a
// peer-confirmed finding before an unconfirmed one, then the reviewer's
// confidence. The findings list and the review published to the forge both
// sort with this, so the two never disagree about what matters most.

/// Compares two findings' payloads; negative when [a] reads first. Zero
/// means the payloads do not decide it and the caller breaks the tie (by
/// filing time, by position).
int compareReviewFindings(ReviewNodePayload a, ReviewNodePayload b) {
  final byState = _stateRank(a.status).compareTo(_stateRank(b.status));
  if (byState != 0) {
    return byState;
  }
  final bySeverity = a.effectiveSeverity.index.compareTo(
    b.effectiveSeverity.index,
  );
  if (bySeverity != 0) {
    return bySeverity;
  }
  final byConsensus = _consensusRank(
    a.status,
  ).compareTo(_consensusRank(b.status));
  if (byConsensus != 0) {
    return byConsensus;
  }
  return b.confidence.compareTo(a.confidence);
}

/// [items] in reading order. Items the payloads rank equal keep the order
/// they came in.
List<T> sortReviewFindings<T>(
  Iterable<T> items,
  ReviewNodePayload Function(T item) payloadOf,
) {
  final indexed = items.indexed.toList()
    ..sort((a, b) {
      final byPayload = compareReviewFindings(payloadOf(a.$2), payloadOf(b.$2));
      return byPayload != 0 ? byPayload : a.$1.compareTo(b.$1);
    });
  return [for (final entry in indexed) entry.$2];
}

int _stateRank(ReviewNodeStatus status) => switch (status) {
  ReviewNodeStatus.open || ReviewNodeStatus.consensusReady => 0,
  ReviewNodeStatus.resolved => 1,
  ReviewNodeStatus.dismissed => 2,
};

int _consensusRank(ReviewNodeStatus status) =>
    status == ReviewNodeStatus.consensusReady ? 0 : 1;
