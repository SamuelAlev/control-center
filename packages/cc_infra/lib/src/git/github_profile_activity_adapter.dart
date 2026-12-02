import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/github_profile_activity.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_infra/src/network/github_api_client.dart';

/// Builds one GitHub profile's workspace-scoped PR history.
class GitHubProfileActivityAdapter {
  /// Creates an adapter backed by [client].
  const GitHubProfileActivityAdapter(this.client);

  /// GitHub API facade.
  final GitHubApiClient client;

  /// Fetches activity authored by any of [logins] across the GitHub subset of
  /// [repos].
  Future<GitHubProfileActivity> fetch({
    required List<Repo> repos,
    required List<String> logins,
  }) async {
    final githubRepos = repos
        .where(
          (repo) =>
              repo.forge == ForgeHost.github &&
              repo.remoteOwner.isNotEmpty &&
              repo.remoteName.isNotEmpty,
        )
        .toList(growable: false);
    final authors = logins
        .map((login) => login.trim())
        .where((login) => login.isNotEmpty)
        .toSet()
        .toList(growable: false);
    if (githubRepos.isEmpty || authors.isEmpty) {
      return GitHubProfileActivity.empty;
    }

    final coordinates = [
      for (final repo in githubRepos)
        (owner: repo.remoteOwner, name: repo.remoteName),
    ];
    final nodes = await client.graphql.searchProfilePullRequestNodes(
      logins: authors,
      repos: coordinates,
    );

    final repoByName = {
      for (final repo in githubRepos) repo.fullName.toLowerCase(): repo,
    };
    final prsByRepo = <String, List<PullRequest>>{};

    for (final node in nodes) {
      final repoFullName =
          (node['repository'] as Map<String, dynamic>?)?['nameWithOwner']
              as String?;
      final repo = repoFullName == null
          ? null
          : repoByName[repoFullName.toLowerCase()];
      final number = (node['number'] as num?)?.toInt() ?? 0;
      final title = node['title'] as String? ?? '';
      if (repo == null || number <= 0 || title.isEmpty) {
        continue;
      }

      final createdAt = DateTime.tryParse(node['createdAt'] as String? ?? '');
      final mergedAt = DateTime.tryParse(node['mergedAt'] as String? ?? '');
      final author = node['author'] as Map<String, dynamic>?;
      final authorLogin = author?['login'] as String? ?? '';
      final additions = (node['additions'] as num?)?.toInt() ?? 0;
      final deletions = (node['deletions'] as num?)?.toInt() ?? 0;
      final isDraft = node['isDraft'] as bool? ?? false;

      final state = mergedAt != null
          ? PrState.merged
          : node['state'] == 'CLOSED'
          ? PrState.closed
          : PrState.open;

      final comments = node['comments'] as Map<String, dynamic>?;
      final pr = PullRequest(
        id: number,
        number: number,
        title: title,
        body: '',
        state: state,
        isDraft: isDraft,
        author: authorLogin.isEmpty
            ? null
            : PrUser(
                login: authorLogin,
                avatarUrl: author?['avatarUrl'] as String? ?? '',
              ),
        createdAt: createdAt,
        updatedAt: DateTime.tryParse(node['updatedAt'] as String? ?? ''),
        repoFullName: repo.fullName,
        htmlUrl: node['url'] as String? ?? '',
        externalId: node['id'] as String? ?? '',
        headSha: node['headRefOid'] as String? ?? '',
        baseRef: node['baseRefName'] as String? ?? '',
        headRef: node['headRefName'] as String? ?? '',
        mergedAt: mergedAt,
        additions: additions,
        deletions: deletions,
        commentsCount: (comments?['totalCount'] as num?)?.toInt() ?? 0,
      );
      (prsByRepo[repo.id] ??= <PullRequest>[]).add(pr);
    }

    final groups = <GitHubProfileRepoPullRequests>[];
    for (final repo in githubRepos) {
      final prs = prsByRepo[repo.id];
      if (prs == null || prs.isEmpty) {
        continue;
      }
      prs.sort((a, b) {
        final left = a.updatedAt ?? a.createdAt ?? DateTime(1970);
        final right = b.updatedAt ?? b.createdAt ?? DateTime(1970);
        return right.compareTo(left);
      });
      groups.add(GitHubProfileRepoPullRequests(repoId: repo.id, prs: prs));
    }

    return GitHubProfileActivity(repos: groups);
  }
}
