import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/pr_review/domain/entities/issue_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_comment_hidden_reason.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_thread_state.dart';
import 'package:test/test.dart';

void main() {
  test('reads the words GitHub sends for a hidden comment', () {
    expect(
      PrCommentHiddenReason.fromForge('outdated'),
      PrCommentHiddenReason.outdated,
    );
    expect(
      PrCommentHiddenReason.fromForge('off-topic'),
      PrCommentHiddenReason.offTopic,
    );
    expect(
      PrCommentHiddenReason.fromForge('OFF_TOPIC'),
      PrCommentHiddenReason.offTopic,
    );
    expect(
      PrCommentHiddenReason.fromForge('abuse'),
      PrCommentHiddenReason.abuse,
    );
    expect(
      PrCommentHiddenReason.fromForge('resolved'),
      PrCommentHiddenReason.resolved,
    );
    expect(
      PrCommentHiddenReason.fromForge('duplicate'),
      PrCommentHiddenReason.duplicate,
    );
    expect(PrCommentHiddenReason.fromForge('spam'), PrCommentHiddenReason.spam);
  });

  test('reads low quality in either spelling', () {
    expect(
      PrCommentHiddenReason.fromForge('low-quality'),
      PrCommentHiddenReason.lowQuality,
    );
    expect(
      PrCommentHiddenReason.fromForge('LOW_QUALITY'),
      PrCommentHiddenReason.lowQuality,
    );
  });

  test('a reason it does not know still hides the comment', () {
    expect(
      PrCommentHiddenReason.fromForge('brand-new'),
      PrCommentHiddenReason.other,
    );
    expect(PrCommentHiddenReason.fromForge(null), PrCommentHiddenReason.other);
  });

  test('a stored name reads back, and an unknown one is not hidden', () {
    for (final reason in PrCommentHiddenReason.values) {
      expect(PrCommentHiddenReason.fromName(reason.name), reason);
    }
    expect(PrCommentHiddenReason.fromName(null), isNull);
    expect(PrCommentHiddenReason.fromName('nope'), isNull);
  });

  test('a thread stamps only its hidden comments, and copies keep it', () {
    PrCodeReviewComment comment(int id) => PrCodeReviewComment(
      id: id,
      body: 'b',
      user: null,
      path: 'a.dart',
      position: 1,
      createdAt: null,
      diffHunk: '@@',
    );
    final out = withReviewThreadState(
      [comment(1), comment(2)],
      const [
        PrReviewThreadState(
          id: 'T',
          commentIds: [1, 2],
          hiddenComments: {2: PrCommentHiddenReason.outdated},
        ),
      ],
    );
    expect(out[0].hiddenReason, isNull);
    expect(out[1].hiddenReason, PrCommentHiddenReason.outdated);
    // The hunk-less copy the timeline asks for must not show it again.
    expect(
      out[1].copyWith(diffHunk: '').hiddenReason,
      PrCommentHiddenReason.outdated,
    );
  });

  test('the wire carries the reason for each comment kind', () {
    const comment = IssueComment(
      id: 7,
      body: 'b',
      user: null,
      createdAt: null,
      hiddenReason: PrCommentHiddenReason.spam,
    );
    expect(
      comment.copyWith(reactions: const []).hiddenReason,
      PrCommentHiddenReason.spam,
    );
    final issue = IssueCommentDto.fromJson(
      IssueCommentDto(id: 7, body: 'b', hiddenReason: 'spam').toJson(),
    );
    expect(issue.hiddenReason, 'spam');
    final review = PrReviewSubmissionDto.fromJson(
      PrReviewSubmissionDto(
        state: 'commented',
        hiddenReason: 'outdated',
      ).toJson(),
    );
    expect(review.hiddenReason, 'outdated');
    final inline = PrCodeReviewCommentDto.fromJson(
      PrCodeReviewCommentDto(
        id: 1,
        body: 'b',
        path: 'a',
        hiddenReason: 'abuse',
      ).toJson(),
    );
    expect(inline.hiddenReason, 'abuse');
    expect(
      IssueCommentDto.fromJson(
        IssueCommentDto(id: 1, body: '').toJson(),
      ).hiddenReason,
      isNull,
    );
  });
}
