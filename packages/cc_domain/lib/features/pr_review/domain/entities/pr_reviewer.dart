import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';

/// An enriched reviewer row for the PR detail rail.
///
/// Unlike the raw `requestedReviewers` on `PullRequest` (users only, from
/// REST), this models a reviewer as either an individual [PrUserReviewer] or a
/// [PrTeamReviewer], carries whether it is a CODEOWNERS-required reviewer
/// ([isCodeOwner] — shield + non-removable), its review [state] and — for a
/// team — every member who reviewed on its behalf.
sealed class PrReviewer {
  /// Creates a [PrReviewer].
  const PrReviewer({
    required this.isCodeOwner,
    required this.awaitsReady,
    required this.state,
  });

  /// Whether this reviewer/team is required by CODEOWNERS. Drives the shield
  /// badge and the non-removable rule.
  final bool isCodeOwner;

  /// Whether no review is requested from this reviewer yet: a code owner of
  /// a file the draft touches, whom the forge requests once the draft is
  /// marked ready. Such a row is a forecast, not a request: there is nothing
  /// to remove or re-request, and it never counts as a requested reviewer.
  final bool awaitsReady;

  /// Review verdict for this row.
  final PrReviewSubmissionState state;

  /// Stable identity used for add/remove diffing and dedupe:
  /// `user:<login>` or `team:<slug>` (lowercased).
  String get identity;

  /// Returns this reviewer with [isCodeOwner] forced on.
  ///
  /// Forges report code ownership only while the review request is still
  /// outstanding and drop the flag once the owner actually reviews, so the
  /// caller remembers every identity it has seen owning a PR and re-applies it.
  /// Without that, the shield disappears at exactly the moment it was earned.
  PrReviewer asCodeOwner();
}

/// An individual reviewer account: a person, or a bot/app (GitHub App,
/// Bitbucket app user) when [isBot].
class PrUserReviewer extends PrReviewer {
  /// Creates a [PrUserReviewer].
  const PrUserReviewer({
    required this.user,
    required this.isBot,
    required super.isCodeOwner,
    required super.awaitsReady,
    required super.state,
  });

  /// The reviewer.
  final PrUser user;

  /// Whether this reviewer is a bot/app account rather than a person, as the
  /// forge reported it. The one predicate the rail groups by and the hover
  /// card trusts: GitHub's GraphQL reports a bot's login without the `[bot]`
  /// suffix, so the login alone cannot tell.
  final bool isBot;

  @override
  String get identity => 'user:${user.login.toLowerCase()}';

  @override
  PrUserReviewer asCodeOwner() => PrUserReviewer(
    user: user,
    isBot: isBot,
    isCodeOwner: true,
    awaitsReady: awaitsReady,
    state: state,
  );

  /// Returns this reviewer with its verdict replaced by [state]. A verdict
  /// is a review, so the row no longer awaits anything.
  PrUserReviewer withState(PrReviewSubmissionState state) => PrUserReviewer(
    user: user,
    isBot: isBot,
    isCodeOwner: isCodeOwner,
    awaitsReady: false,
    state: state,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrUserReviewer &&
          runtimeType == other.runtimeType &&
          user == other.user &&
          isBot == other.isBot &&
          isCodeOwner == other.isCodeOwner &&
          awaitsReady == other.awaitsReady &&
          state == other.state;

  @override
  int get hashCode => Object.hash(user, isBot, isCodeOwner, awaitsReady, state);
}

/// One member's review submitted on a team's behalf.
class PrTeamMemberReview {
  /// Creates a [PrTeamMemberReview].
  const PrTeamMemberReview({required this.user, required this.state});

  /// The member who reviewed.
  final PrUser user;

  /// That member's own verdict.
  final PrReviewSubmissionState state;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrTeamMemberReview && user == other.user && state == other.state;

  @override
  int get hashCode => Object.hash(user, state);
}

/// A team reviewer. Every member who reviewed on the team's behalf is kept in
/// [reviews], each with their own verdict; [state] is the team's combined
/// verdict (see [combinedState]).
class PrTeamReviewer extends PrReviewer {
  /// Creates a [PrTeamReviewer].
  const PrTeamReviewer({
    required this.name,
    required this.slug,
    required super.isCodeOwner,
    required super.awaitsReady,
    required super.state,
    this.avatarUrl = '',
    this.reviews = const [],
  });

  /// The team's verdict from its members' [reviews]: a change request
  /// outweighs an approval, which outweighs a comment. `pending` when no
  /// member has reviewed.
  static PrReviewSubmissionState combinedState(
    Iterable<PrTeamMemberReview> reviews,
  ) {
    var combined = PrReviewSubmissionState.pending;
    for (final review in reviews) {
      switch (review.state) {
        case PrReviewSubmissionState.changesRequested:
          return PrReviewSubmissionState.changesRequested;
        case PrReviewSubmissionState.approved:
          combined = PrReviewSubmissionState.approved;
        case PrReviewSubmissionState.commented:
          if (combined == PrReviewSubmissionState.pending) {
            combined = PrReviewSubmissionState.commented;
          }
        case PrReviewSubmissionState.pending:
          break;
      }
    }
    return combined;
  }

  /// Display name (e.g. "Frontend platform").
  final String name;

  /// Team slug (the identity for review requests + on-behalf matching).
  final String slug;

  /// Team logo URL. Empty when the forge omitted it.
  final String avatarUrl;

  /// The members who reviewed on the team's behalf, in the order the forge
  /// reported them. Empty while the team's request is still outstanding.
  final List<PrTeamMemberReview> reviews;

  @override
  String get identity => 'team:${slug.toLowerCase()}';

  @override
  PrTeamReviewer asCodeOwner() => PrTeamReviewer(
    name: name,
    slug: slug,
    isCodeOwner: true,
    awaitsReady: awaitsReady,
    state: state,
    avatarUrl: avatarUrl,
    reviews: reviews,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrTeamReviewer &&
          runtimeType == other.runtimeType &&
          slug == other.slug &&
          name == other.name &&
          avatarUrl == other.avatarUrl &&
          isCodeOwner == other.isCodeOwner &&
          awaitsReady == other.awaitsReady &&
          state == other.state &&
          _sameReviews(reviews, other.reviews);

  @override
  int get hashCode => Object.hash(
    slug,
    name,
    avatarUrl,
    isCodeOwner,
    awaitsReady,
    state,
    Object.hashAll(reviews),
  );

  static bool _sameReviews(
    List<PrTeamMemberReview> a,
    List<PrTeamMemberReview> b,
  ) {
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

/// Whether a [PrReviewerCandidate] is an individual user or a team.
enum ReviewerKind {
  /// An individual user.
  user,

  /// A team.
  team,
}

/// A selectable candidate for the reviewer/assignee pickers — either a user
/// (keyed by login) or a team (keyed by slug).
class PrReviewerCandidate {
  /// Creates a [PrReviewerCandidate].
  const PrReviewerCandidate({
    required this.kind,
    required this.key,
    required this.label,
    this.avatarUrl,
  });

  /// Builds a user candidate from a [PrUser].
  factory PrReviewerCandidate.user(PrUser u) => PrReviewerCandidate(
    kind: ReviewerKind.user,
    key: u.login,
    label: u.displayLabel,
    avatarUrl: u.avatarUrl,
  );

  /// Whether this candidate is a user or a team.
  final ReviewerKind kind;

  /// The user login (users) or team slug (teams).
  final String key;

  /// Display label.
  final String label;

  /// Avatar URL for a user, or the team logo URL for a team. Null/empty
  /// falls back to initials (users) or the team glyph (teams).
  final String? avatarUrl;

  /// The picker selection key: `user:<login>` / `team:<slug>` (lowercased).
  String get selectionKey =>
      '${kind == ReviewerKind.user ? 'user' : 'team'}:${key.toLowerCase()}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrReviewerCandidate &&
          runtimeType == other.runtimeType &&
          kind == other.kind &&
          key.toLowerCase() == other.key.toLowerCase();

  @override
  int get hashCode => Object.hash(kind, key.toLowerCase());
}
