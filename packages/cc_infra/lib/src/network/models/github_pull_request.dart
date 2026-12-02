import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_infra/src/network/models/date_parser.dart';
import 'package:cc_infra/src/network/models/github_label.dart';
import 'package:cc_infra/src/network/models/github_reaction.dart';

/// Typed representation of a GitHub pull request.
class GitHubPullRequest {
  /// Creates a [GitHubPullRequest].
  const GitHubPullRequest({
    required this.number,
    required this.title,
    required this.body,
    required this.state,
    required this.isDraft,
    required this.userLogin,
    required this.htmlUrl,
    required this.externalId,
    this.author,
    this.createdAt,
    this.updatedAt,
    this.mergedAt,
    this.headSha = '',
    this.baseRef = '',
    this.baseSha = '',
    this.headRef = '',
    this.headRepoFullName,
    this.baseRepoFullName,
    this.headRepoId = '',
    this.baseRepoId = '',
    this.requestedReviewers = const <GitHubUser>[],
    this.assignees = const <GitHubUser>[],
    this.labels = const <GitHubLabel>[],
    this.reactions,
    this.bodyHtml,
    this.changedFiles = 0,
    this.additions = 0,
    this.deletions = 0,
    this.commitsCount = 0,
    this.mergeableState = '',
  });

  /// Creates a [GitHubPullRequest] from a JSON map.
  factory GitHubPullRequest.fromJson(Map<String, dynamic> json) {
    final user = json['user'];
    final head = json['head'];
    final base = json['base'];
    // `/search/issues` returns PRs in issue shape: the merge timestamp lives
    // under a nested `pull_request` object, not at the top level. Fall back to
    // it so merged hits (which carry `state: closed`) still surface a
    // `mergedAt` and render as merged rather than plain closed.
    final pullRequest = json['pull_request'];
    final nestedMergedAt = pullRequest is Map<String, dynamic>
        ? pullRequest['merged_at']
        : null;
    return GitHubPullRequest(
      number: (json['number'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      state: json['state'] as String? ?? '',
      isDraft: json['draft'] as bool? ?? false,
      userLogin:
          (user is Map<String, dynamic> ? user['login'] as String? : null) ??
          '',
      htmlUrl: json['html_url'] as String? ?? '',
      // GitHub's REST payloads call the forge id `node_id`; `external_id` is
      // OUR name for it, and only [toJson] ever writes that key. Reading only
      // `external_id` meant every PR fetched from the API carried an EMPTY
      // forge id — so a review space keyed on it was keyed on '', the PR page
      // looked its review up by '' and found either nothing or another PR's
      // row, and the review tab reported "no review yet" for a PR that had one.
      // Ours first so a re-decoded [toJson] payload round-trips unchanged.
      externalId:
          json['external_id'] as String? ?? json['node_id'] as String? ?? '',
      author: user is Map<String, dynamic> ? GitHubUser.fromJson(user) : null,
      createdAt: parseDate(json['created_at']),
      updatedAt: parseDate(json['updated_at']),
      mergedAt: parseDate(json['merged_at'] ?? nestedMergedAt),
      headSha:
          (head is Map<String, dynamic> ? head['sha'] as String? : null) ?? '',
      baseRef:
          (base is Map<String, dynamic> ? base['ref'] as String? : null) ?? '',
      baseSha:
          (base is Map<String, dynamic> ? base['sha'] as String? : null) ?? '',
      headRef:
          (head is Map<String, dynamic> ? head['ref'] as String? : null) ?? '',
      headRepoFullName: _repoFullName(head),
      baseRepoFullName: _repoFullName(json['base']),
      headRepoId: _repoId(head),
      baseRepoId: _repoId(base),
      requestedReviewers: _parseUsers(json['requested_reviewers']),
      assignees: _parseUsers(json['assignees']),
      labels: _parseLabels(json['labels']),
      reactions: json['reactions'] is Map<String, dynamic>
          ? GitHubReactionSummary.fromJson(
              json['reactions'] as Map<String, dynamic>,
            )
          : null,
      bodyHtml: json['body_html'] as String?,
      changedFiles: (json['changed_files'] as num?)?.toInt() ?? 0,
      additions: (json['additions'] as num?)?.toInt() ?? 0,
      deletions: (json['deletions'] as num?)?.toInt() ?? 0,
      commitsCount: (json['commits'] as num?)?.toInt() ?? 0,
      mergeableState: json['mergeable_state'] as String? ?? '',
    );
  }

  static List<GitHubUser> _parseUsers(Object? raw) {
    if (raw is! List) {
      return <GitHubUser>[];
    }

    return raw
        .whereType<Map<String, dynamic>>()
        .map(GitHubUser.fromJson)
        .toList(growable: false);
  }

  static List<GitHubLabel> _parseLabels(Object? raw) {
    if (raw is! List) {
      return const <GitHubLabel>[];
    }
    return raw
        .whereType<Map<String, dynamic>>()
        .map(GitHubLabel.fromJson)
        .where((l) => l.name.isNotEmpty)
        .toList(growable: false);
  }

  /// Serializes this PR back to a JSON shape that [GitHubPullRequest.fromJson]
  /// can re-read. Used by the SWR cache to round-trip the model.
  Map<String, dynamic> toJson() => <String, dynamic>{
    'number': number,
    'title': title,
    'body': body,
    'state': state,
    'draft': isDraft,
    'user':
        author?.toJson() ??
        <String, dynamic>{'login': userLogin, 'avatar_url': ''},
    'html_url': htmlUrl,
    'external_id': externalId,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'merged_at': mergedAt?.toIso8601String(),
    'head': <String, dynamic>{
      'sha': headSha,
      'ref': headRef,
      if (headRepoFullName != null || headRepoId.isNotEmpty)
        'repo': {
          'full_name': ?headRepoFullName,
          if (headRepoId.isNotEmpty) 'id': int.tryParse(headRepoId),
        },
    },
    'base': <String, dynamic>{
      'ref': baseRef,
      'sha': baseSha,
      if (baseRepoFullName != null || baseRepoId.isNotEmpty)
        'repo': {
          'full_name': ?baseRepoFullName,
          if (baseRepoId.isNotEmpty) 'id': int.tryParse(baseRepoId),
        },
    },
    'requested_reviewers': requestedReviewers
        .map((u) => u.toJson())
        .toList(growable: false),
    'assignees': assignees.map((u) => u.toJson()).toList(growable: false),
    'labels': labels.map((l) => l.toJson()).toList(growable: false),
    if (reactions != null) 'reactions': reactions!.toJson(),
    if (bodyHtml != null) 'body_html': bodyHtml,
    if (changedFiles > 0) 'changed_files': changedFiles,
    if (additions > 0) 'additions': additions,
    if (deletions > 0) 'deletions': deletions,
    if (commitsCount > 0) 'commits': commitsCount,
    if (mergeableState.isNotEmpty) 'mergeable_state': mergeableState,
  };

  /// PR number.

  final int number;

  /// PR title.
  final String title;

  /// PR body/description (raw markdown).
  final String body;

  /// PR body rendered to HTML by GitHub. Returned by the `full+json` media
  /// type. Used to recover self-signed `private-user-images.*` JWT URLs for
  /// private user-attachments, which the raw `body` references as
  /// `github.com/user-attachments/assets/<uuid>` (web-only, requires session
  /// cookies). Null when the body was fetched without the `full+json` header.
  final String? bodyHtml;

  /// PR state (open, closed).
  final String state;

  /// Whether this is a draft PR.
  final bool isDraft;

  /// Login of the PR author.
  final String userLogin;

  /// HTML URL of the PR.
  final String htmlUrl;

  /// GraphQL node ID, used for mutations like markFileAsViewed.
  final String externalId;

  /// Full author profile (login + avatar).
  final GitHubUser? author;

  /// Creation timestamp.
  final DateTime? createdAt;

  /// Last update timestamp.
  final DateTime? updatedAt;

  /// Merge timestamp (null if not merged).
  final DateTime? mergedAt;

  /// SHA of the head commit, used for fetching check runs.
  final String headSha;

  /// SHA of the base branch tip. Captured so cache freshness can detect the
  /// base branch advancing (which changes the three-dot diff GitHub renders)
  /// even when the head SHA is unchanged.
  final String baseSha;

  /// Base branch ref (e.g. `main`).
  final String baseRef;

  /// Head branch ref (e.g. `feature/auth`).
  final String headRef;

  /// `owner/name` of the head repo. Null when GitHub reports none, which is
  /// what a deleted fork looks like.
  final String? headRepoFullName;

  /// `owner/name` of the base repo.
  final String? baseRepoFullName;

  /// GitHub's numeric id of the head repo ('' when GitHub reports none).
  final String headRepoId;

  /// GitHub's numeric id of the base repo: durable across renames and
  /// transfers ('' when the payload carried none).
  final String baseRepoId;

  /// Whether this pull request's code comes from outside the base repo.
  ///
  /// Anything short of a positive match counts as a fork: this gates what runs
  /// on the host, so an unknown head must not read as trusted.
  bool get isFork {
    final headName = headRepoFullName;
    final baseName = baseRepoFullName;
    return headName == null ||
        baseName == null ||
        headName.toLowerCase() != baseName.toLowerCase();
  }

  static String? _repoFullName(Object? side) {
    if (side is! Map<String, dynamic>) {
      return null;
    }
    final repo = side['repo'];
    return repo is Map<String, dynamic> ? repo['full_name'] as String? : null;
  }

  static String _repoId(Object? side) {
    if (side is! Map<String, dynamic>) {
      return '';
    }
    final repo = side['repo'];
    final id = repo is Map<String, dynamic> ? repo['id'] : null;
    return id is num ? '${id.toInt()}' : '';
  }

  /// Reviewers that have been requested but have not yet reviewed.
  final List<GitHubUser> requestedReviewers;

  /// Users assigned to the PR.
  final List<GitHubUser> assignees;

  /// Labels currently on the PR.
  final List<GitHubLabel> labels;

  /// Reaction summary counts.
  final GitHubReactionSummary? reactions;

  /// Number of files changed in this PR. 0 if not fetched (e.g. list endpoint).
  final int changedFiles;

  /// Lines added across the whole PR. 0 if not fetched (e.g. list endpoint).
  final int additions;

  /// Lines removed across the whole PR. 0 if not fetched.
  final int deletions;

  /// Number of commits in this PR. 0 if not fetched.
  final int commitsCount;

  /// GitHub's `mergeable_state` from the REST API. Empty when not fetched.
  /// Values: `clean`, `dirty`, `unknown`, `blocked`, `behind`, `unstable`,
  /// `has_hooks`.
  final String mergeableState;
}
