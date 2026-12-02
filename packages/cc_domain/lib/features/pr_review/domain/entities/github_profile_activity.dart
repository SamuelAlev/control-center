import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';

/// Detailed PRs for one linked workspace repository.
class GitHubProfileRepoPullRequests {
  /// Creates a per-repository profile group.
  GitHubProfileRepoPullRequests({required this.repoId, required this.prs}) {
    if (repoId.trim().isEmpty) {
      throw ArgumentError.value(repoId, 'repoId', 'must not be empty');
    }
  }

  /// Linked workspace repository id.
  final String repoId;

  /// Authored PRs in all GitHub states, newest activity first.
  final List<PullRequest> prs;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GitHubProfileRepoPullRequests &&
          other.repoId == repoId &&
          _listsEqual(other.prs, prs);

  @override
  int get hashCode => Object.hash(repoId, Object.hashAll(prs));
}

/// Workspace-scoped GitHub profile PR activity grouped by repository.
class GitHubProfileActivity {
  /// Creates profile activity.
  const GitHubProfileActivity({required this.repos});

  /// Empty activity for an unavailable GitHub connection.
  static const GitHubProfileActivity empty = GitHubProfileActivity(repos: []);

  /// Detailed PRs grouped by linked workspace repository.
  final List<GitHubProfileRepoPullRequests> repos;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GitHubProfileActivity && _listsEqual(other.repos, repos);

  @override
  int get hashCode => Object.hashAll(repos);
}

bool _listsEqual<T>(List<T> a, List<T> b) {
  if (identical(a, b)) {
    return true;
  }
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
