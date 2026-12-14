import 'package:cc_domain/core/domain/entities/github_user.dart';

/// Raw review-state of a single PR as returned by the GraphQL detail query
/// (`reviewRequests` + `latestReviews`). Deliberately holds undecoded,
/// network-shaped values so this model stays free of feature-domain types —
/// the pr_review mapper turns it into the enriched `PrReviewer` list.
///
/// This data is unavailable over REST: the REST `GET /pulls/{n}` only returns
/// *user* `requested_reviewers` (never teams) and exposes neither the
/// `asCodeOwner` flag nor `onBehalfOf` (which team a completed review counts
/// for). Both are needed to render team reviewers, code-owner shields and the
/// team↔member review merge.
class GitHubPrReviewState {
  /// Creates a [GitHubPrReviewState].
  const GitHubPrReviewState({
    this.pendingUsers = const [],
    this.pendingTeams = const [],
    this.completedReviews = const [],
    this.prState = '',
    this.isDraft = false,
    this.baseSha = '',
    this.baseHeadSha = '',
    this.mergeParentSha = '',
    this.authorLogin = '',
  });

  /// Individual users requested for review who have not yet submitted.
  final List<GitHubPendingUserRequest> pendingUsers;

  /// Teams requested for review that have not yet been satisfied by a member.
  final List<GitHubPendingTeamRequest> pendingTeams;

  /// The latest review per reviewer (approved / changes requested / commented /
  /// dismissed), each carrying the teams it was submitted on behalf of.
  final List<GitHubCompletedReview> completedReviews;

  /// The PR's lifecycle state: GitHub's enum string `OPEN` / `CLOSED` /
  /// `MERGED` (empty when the PR could not be resolved).
  final String prState;

  /// Whether the PR is still a draft. Drafts are not reviewable yet —
  /// GitHub itself withholds review-request notifications until the PR is
  /// marked ready, even when CODEOWNERS already listed the viewer.
  final bool isDraft;

  /// The base commit GitHub recorded for the PR (empty when unresolved). It
  /// is set when the PR is opened and does not follow the base branch.
  final String baseSha;

  /// The base branch's tip right now (empty when the branch is gone).
  final String baseHeadSha;

  /// The first parent of the merge commit: the base branch as the PR merged
  /// into it. Empty unless the PR is merged.
  final String mergeParentSha;

  /// The commit whose CODEOWNERS decides this PR's code owners.
  ///
  /// GitHub reads the file from the base branch, which moves: an open PR
  /// follows the branch tip, a merged one keeps the commit it merged into,
  /// and a closed one keeps its recorded base. Each is a commit, never a
  /// remembered answer, so the owners can always be worked out again. Empty
  /// when none is known.
  String get codeOwnersSha {
    final recent = switch (prState.toUpperCase()) {
      'OPEN' => baseHeadSha,
      'MERGED' => mergeParentSha,
      _ => '',
    };
    return recent.isNotEmpty ? recent : baseSha;
  }

  /// The PR author's login (empty for a deleted account).
  final String authorLogin;

  /// Whether this is an open draft: the one state in which GitHub has not
  /// requested the code owners yet.
  bool get isOpenDraft => isDraft && prState.toUpperCase() == 'OPEN';
}

/// Whether a GraphQL actor node (`{__typename, login, …}`) is a GitHub App
/// bot rather than a person. GraphQL reports a `Bot`'s login without the
/// `[bot]` suffix REST uses, so the type name is the real signal; the suffix is
/// still honoured for payloads that carry it.
bool githubActorIsBot(Map<String, dynamic> node) =>
    node['__typename'] == 'Bot' ||
    isGitHubBotLogin(node['login'] as String? ?? '');

/// A pending user review request.
class GitHubPendingUserRequest {
  /// Creates a [GitHubPendingUserRequest].
  const GitHubPendingUserRequest({
    required this.login,
    required this.avatarUrl,
    required this.asCodeOwner,
    required this.isBot,
  });

  /// The requested user's login.
  final String login;

  /// Whether the requested account is a GitHub App bot (GraphQL `Bot`), not a
  /// person. GraphQL reports a bot's login without the `[bot]` suffix, so the
  /// login alone cannot tell.
  final bool isBot;

  /// The requested user's avatar URL.
  final String avatarUrl;

  /// Whether GitHub flagged this request as coming from CODEOWNERS.
  final bool asCodeOwner;
}

/// A pending team review request.
class GitHubPendingTeamRequest {
  /// Creates a [GitHubPendingTeamRequest].
  const GitHubPendingTeamRequest({
    required this.name,
    required this.slug,
    required this.asCodeOwner,
    this.avatarUrl = '',
  });

  /// The requested team's display name.
  final String name;

  /// The requested team's slug (the identity used for add/remove + merge).
  final String slug;

  /// Whether GitHub flagged this request as coming from CODEOWNERS.
  final bool asCodeOwner;

  /// Team logo URL. Empty when the forge omitted it.
  final String avatarUrl;
}

/// A completed review (the latest one per reviewer).
class GitHubCompletedReview {
  /// Creates a [GitHubCompletedReview].
  const GitHubCompletedReview({
    required this.authorLogin,
    required this.authorAvatarUrl,
    required this.authorIsBot,
    required this.state,
    this.onBehalfOf = const [],
  });

  /// Login of the reviewer who submitted this review.
  final String authorLogin;

  /// Whether the reviewer is a GitHub App bot (GraphQL `Bot`), not a person.
  final bool authorIsBot;

  /// Avatar URL of the reviewer.
  final String authorAvatarUrl;

  /// Raw GraphQL `PullRequestReviewState` enum string: `APPROVED`,
  /// `CHANGES_REQUESTED`, `COMMENTED`, `DISMISSED`, or `PENDING`.
  final String state;

  /// Teams this review was submitted on behalf of (drives the team↔member
  /// merge — a team's required-review row collapses with the member's review).
  final List<GitHubReviewTeamRef> onBehalfOf;
}

/// A lightweight team reference (name + slug) used inside review state.
class GitHubReviewTeamRef {
  /// Creates a [GitHubReviewTeamRef].
  const GitHubReviewTeamRef({
    required this.name,
    required this.slug,
    this.avatarUrl = '',
  });

  /// The team's display name.
  final String name;

  /// The team's slug.
  final String slug;

  /// Team logo URL. Empty when the forge omitted it.
  final String avatarUrl;
}
