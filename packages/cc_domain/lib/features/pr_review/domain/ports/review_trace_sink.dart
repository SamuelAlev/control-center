import 'package:cc_domain/features/pr_review/domain/evals/review_eval.dart';

/// Keeps a record of what each finalized review pass did, so a review can be
/// scored against what is later learned about the change (`cc_eval
/// review-score`).
abstract interface class ReviewTraceSink {
  /// Records [trace] for the pull request [prExternalId] in [workspaceId].
  Future<void> record({
    required String workspaceId,
    required String prExternalId,
    required ReviewTrace trace,
  });
}
