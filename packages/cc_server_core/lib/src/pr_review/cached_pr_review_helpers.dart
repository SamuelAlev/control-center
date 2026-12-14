part of '../cached_pr_review_repository.dart';

/// Backoff for [_CachedPrReviewHelpers._settleReviewerState]. Three tries over
/// ~8s covers the lag observed in practice without turning one review into an
/// open-ended poll.
const _reviewerSettleBackoff = <Duration>[
  Duration(milliseconds: 700),
  Duration(seconds: 2),
  Duration(seconds: 5),
];

extension _CachedPrReviewHelpers on CachedPrReviewRepository {
  /// Re-validates the reviewer rail until the forge shows the review just
  /// submitted (or timeout).
  ///
  /// Forge list endpoints lag POST; without this the rail flickers "pending"
  /// after a successful submit. Bounded polls; gives up rather than spinning
  /// forever.
  Future<void> _settleReviewerState(int prNumber, String? before) async {
    if (before == null) {
      return;
    }
    for (final delay in _reviewerSettleBackoff) {
      await Future<void>.delayed(delay);
      // This runs unawaited, outliving the RPC that started it: the workspace
      // database or the signal bus can be torn down under it (server shutdown,
      // a workspace closing, a test's tearDown). Nothing here is worth more
      // than the refresh button it replaces, and an unhandled error in the
      // server's root isolate is fatal — so give up quietly.
      try {
        final current = await _cache.read(
          _workspaceId,
          _Kind.prReviewerState,
          _prKey(prNumber),
        );
        if (current != null && current != before) {
          return;
        }
        await _invalidatePrKinds(prNumber, const [
          _Kind.prReviewerState,
          _Kind.prReviews,
          _Kind.prDetail,
        ]);
      } on Object {
        return;
      }
    }
  }

  /// Re-fetches [sha]'s check runs until they no longer show job [jobId] as
  /// finished (GitHub started the new attempt), or the backoff runs out.
  ///
  /// GitHub accepts a re-run before it mints the new attempt's check run, so
  /// the fetch right after the POST still shows the old failure. Same bounds
  /// and the same quiet give-up as [_settleReviewerState].
  Future<void> _settleCheckRuns(int prNumber, String sha, int jobId) async {
    for (final delay in _reviewerSettleBackoff) {
      await Future<void>.delayed(delay);
      try {
        final raw = await _cache.read(
          _workspaceId,
          _Kind.prCheckRuns,
          _shaKey(sha),
        );
        if (raw != null) {
          final checks = (await _decodeJsonList(
            raw,
          )).map(PrCacheCodec.checkRunFromCache);
          final stillFinished = checks.any(
            (c) => c.jobId == jobId && c.isComplete,
          );
          if (!stillFinished) {
            return;
          }
        }
        await _invalidateCheckRuns(prNumber, sha);
      } on Object {
        return;
      }
    }
  }
}
