import 'package:cc_domain/features/pr_review/domain/entities/issue_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_comment_hidden_reason.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart';
import 'package:cc_infra/cc_infra.dart' show CcInfraLog;

/// Stamps the conversation [comments] that are hidden on the forge with the
/// reason, so the client folds them the way the forge does.
///
/// A separate call because GitHub's REST comment payload does not say a
/// comment is hidden. One round trip per revalidation, not one per comment.
/// Best-effort: when the lookup fails every comment renders in full, which
/// loses no feedback.
Future<List<IssueComment>> withHiddenIssueComments(
  ForgePrClient client,
  List<IssueComment> comments,
  int prNumber,
  ForgeCancelToken? cancelToken,
) async {
  if (comments.isEmpty) {
    return comments;
  }
  final Map<int, PrCommentHiddenReason> hidden;
  try {
    hidden = await client.listHiddenIssueComments(
      prNumber,
      cancelToken: cancelToken,
    );
  } catch (e) {
    CcInfraLog.error('Hidden comments: lookup failed for #$prNumber: $e', e);
    return comments;
  }
  if (hidden.isEmpty) {
    return comments;
  }
  return [
    for (final c in comments)
      if (hidden[c.id] case final reason?)
        c.copyWith(hiddenReason: reason)
      else
        c,
  ];
}

/// Stamps the review summaries in [reviews] that are hidden on the forge with
/// the reason [perReview] carries for them.
List<PrReviewSubmission> withHiddenReviewSummaries(
  List<PrReviewSubmission> reviews,
  List<PrReviewReactions> perReview,
) {
  final hidden = <int, PrCommentHiddenReason>{
    for (final r in perReview) r.reviewId: ?r.hiddenReason,
  };
  if (hidden.isEmpty) {
    return reviews;
  }
  return [
    for (final review in reviews)
      if (hidden[review.id] case final reason?)
        review.copyWith(hiddenReason: reason)
      else
        review,
  ];
}
