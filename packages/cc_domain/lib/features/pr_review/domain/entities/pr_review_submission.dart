import 'package:cc_domain/features/pr_review/domain/entities/pr_comment_hidden_reason.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/reaction_group.dart';

/// Pr review submission state.
enum PrReviewSubmissionState {
  /// Approved.
  approved,

  /// Changes requested.
  changesRequested,

  /// Commented.
  commented,

  /// Awaiting review (requested reviewer who has not yet submitted).
  pending,
}

/// Pr review submission.
class PrReviewSubmission {
  /// PrReviewSubmission.
  const PrReviewSubmission({
    required this.state,
    required this.author,
    required this.body,
    this.id = 0,
    this.submittedAt,
    this.reactions = const [],
    this.bodyHtml,
    this.hiddenReason,
  });

  /// GitHub review id (0 when unknown).
  final int id;

  /// State.
  final PrReviewSubmissionState state;

  /// Author of the submission.
  final PrUser? author;

  /// Body.
  final String body;

  /// The forge's own HTML rendering of [body], kept only when it carries
  /// pre-signed attachment URLs: a private repository's `user-attachments`
  /// image is fetchable through no other form. Null otherwise.
  final String? bodyHtml;

  /// When the review was submitted (null when unknown).
  final DateTime? submittedAt;

  /// Reactions on the review summary (GitHub renders the summary as a
  /// comment card, and it can be reacted to like one).
  final List<ReactionGroup> reactions;

  /// Why the review summary is hidden on the forge, or null while it is
  /// shown. A hidden summary folds to one line the reader can open.
  final PrCommentHiddenReason? hiddenReason;

  /// Returns a copy with the enrichment-owned reactions replaced. GitHub's
  /// REST review payload carries no reaction data at all — the adapter joins
  /// per-user reactions in from GraphQL after the fact, and the viewer flag
  /// is stamped on top of that. Whether the summary is hidden comes from
  /// the same lane; [hiddenReason] can only be set here, never cleared.
  PrReviewSubmission copyWith({
    List<ReactionGroup>? reactions,
    PrCommentHiddenReason? hiddenReason,
  }) => PrReviewSubmission(
    id: id,
    state: state,
    author: author,
    body: body,
    submittedAt: submittedAt,
    reactions: reactions ?? this.reactions,
    bodyHtml: bodyHtml,
    hiddenReason: hiddenReason ?? this.hiddenReason,
  );

  /// Equality comparison.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrReviewSubmission &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          state == other.state &&
          author == other.author &&
          body == other.body &&
          bodyHtml == other.bodyHtml &&
          hiddenReason == other.hiddenReason &&
          submittedAt == other.submittedAt &&
          _listEquals(reactions, other.reactions);

  /// Hash code.
  @override
  int get hashCode => Object.hash(
    id,
    state,
    author,
    body,
    bodyHtml,
    hiddenReason,
    submittedAt,
    Object.hashAll(reactions),
  );

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }
}
