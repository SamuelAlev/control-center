import 'package:cc_domain/features/pr_review/domain/entities/issue_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_comment_hidden_reason.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart';
import 'package:cc_server_core/src/pr_review/pr_cache_codec.dart';
import 'package:cc_server_core/src/pr_review/pr_hidden_comments.dart';
import 'package:test/test.dart';

class _Client implements ForgePrClient {
  _Client(this.answer);

  final Future<Map<int, PrCommentHiddenReason>> Function() answer;

  @override
  Future<Map<int, PrCommentHiddenReason>> listHiddenIssueComments(
    int prNumber, {
    ForgeCancelToken? cancelToken,
  }) => answer();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

IssueComment _comment(int id) =>
    IssueComment(id: id, body: 'b$id', user: null, createdAt: null);

void main() {
  test('a hidden conversation comment carries its reason', () async {
    final out = await withHiddenIssueComments(
      _Client(() async => {2: PrCommentHiddenReason.outdated}),
      [_comment(1), _comment(2)],
      5,
      null,
    );
    expect(out[0].hiddenReason, isNull);
    expect(out[1].hiddenReason, PrCommentHiddenReason.outdated);
  });

  test('a failed lookup shows every comment', () async {
    final out = await withHiddenIssueComments(
      _Client(() async => throw StateError('graphql down')),
      [_comment(1)],
      5,
      null,
    );
    expect(out.single.hiddenReason, isNull);
  });

  test('a hidden review summary carries its reason without reactions', () {
    const review = PrReviewSubmission(
      id: 9,
      state: PrReviewSubmissionState.commented,
      author: null,
      body: 'summary',
    );
    final out = withHiddenReviewSummaries(
      const [review],
      const [
        PrReviewReactions(
          reviewId: 9,
          reactions: [],
          hiddenReason: PrCommentHiddenReason.outdated,
        ),
      ],
    );
    expect(out.single.hiddenReason, PrCommentHiddenReason.outdated);
    expect(out.single, isNot(review));
  });

  test('the cache keeps the reason for each comment kind', () {
    final issue = PrCacheCodec.issueCommentFromCache(
      PrCacheCodec.issueCommentToCache(
        _comment(1).copyWith(hiddenReason: PrCommentHiddenReason.spam),
      ),
    );
    expect(issue.hiddenReason, PrCommentHiddenReason.spam);
    expect(
      PrCacheCodec.issueCommentFromCache(
        PrCacheCodec.issueCommentToCache(_comment(1)),
      ).hiddenReason,
      isNull,
    );
    final review = PrCacheCodec.reviewFromCache(
      PrCacheCodec.reviewToCache(
        const PrReviewSubmission(
          id: 9,
          state: PrReviewSubmissionState.approved,
          author: null,
          body: 's',
          hiddenReason: PrCommentHiddenReason.resolved,
        ),
      ),
    );
    expect(review.hiddenReason, PrCommentHiddenReason.resolved);
    final inline = PrCacheCodec.reviewCommentFromCache(
      PrCacheCodec.reviewCommentToCache(
        const PrCodeReviewComment(
          id: 3,
          body: 'b',
          user: null,
          path: 'a.dart',
          position: 1,
          createdAt: null,
          hiddenReason: PrCommentHiddenReason.offTopic,
        ),
      ),
    );
    expect(inline.hiddenReason, PrCommentHiddenReason.offTopic);
  });
}
