import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_infra/src/git/github_profile_activity_adapter.dart';
import 'package:cc_infra/src/network/github_api_client.dart';
import 'package:cc_infra/testing/http_client.dart';
import 'package:rhttp/rhttp.dart';
import 'package:test/test.dart';

/// Serves the single profile PR search query the adapter issues and records
/// every request.
TestHttpClient _fake() => TestHttpClient(
  handler: (request) => httpTextResponse(request, {
    'data': {
      'search': {
        'issueCount': 1001,
        'nodes': [
          _node(number: 1, state: 'OPEN', additions: 8, deletions: 2),
          _node(
            number: 2,
            state: 'OPEN',
            isDraft: true,
            additions: 4,
            deletions: 1,
          ),
          _node(
            number: 3,
            state: 'MERGED',
            additions: 15,
            deletions: 5,
            mergedAt: '2026-01-01T04:00:00Z',
          ),
          _node(
            number: 4,
            state: 'CLOSED',
            additions: 60,
            deletions: 40,
          ),
        ],
        'pageInfo': {'hasNextPage': false},
      },
    },
  }),
);

Map<String, dynamic> _node({
  required int number,
  required String state,
  required int additions,
  required int deletions,
  bool isDraft = false,
  String? mergedAt,
}) => {
  'number': number,
  'title': 'PR $number',
  'state': state,
  'isDraft': isDraft,
  'createdAt': '2026-01-01T00:00:00Z',
  'updatedAt': mergedAt ?? '2026-01-01T02:00:0${number % 10}Z',
  'mergedAt': mergedAt,
  'url': 'https://github.com/acme/app/pull/$number',
  'id': 'PR_$number',
  'baseRefName': 'main',
  'headRefName': 'change-$number',
  'headRefOid': 'sha-$number',
  'author': {'login': 'ada', 'avatarUrl': ''},
  'additions': additions,
  'deletions': deletions,
  'comments': {'totalCount': 0},
  'repository': {'nameWithOwner': 'acme/app'},
};

void main() {
  test(
    'fetches PRs in one search pass and summarizes counts without percentile queries',
    () async {
      final fake = _fake();
      final adapter = GitHubProfileActivityAdapter(GitHubApiClient(fake));
      final repo = Repo(
        id: 'repo-1',
        name: 'acme/app',
        path: '/repos/acme/app',
        remoteOwner: 'acme',
        remoteName: 'app',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      );

      final activity = await adapter.fetch(repos: [repo], logins: ['ada']);

      expect(fake.requests, hasLength(1));
      expect(activity.repos.single.repoId, 'repo-1');
      expect(activity.repos.single.prs.map((pr) => pr.number), [3, 4, 2, 1]);
      expect(
        activity.repos.single.prs.map((pr) => pr.state),
        [PrState.merged, PrState.closed, PrState.open, PrState.open],
      );
      expect(activity.repos.single.prs[2].isDraft, isTrue);
    },
  );

  test(
    'searches all repo chunks concurrently without running count queries',
    () async {
      final fake = TestHttpClient(
        handler: (request) {
          final body =
              (request.body! as HttpBodyJson).json as Map<String, dynamic>;
          final variables = body['variables'] as Map;
          expect(variables.containsKey('open'), isFalse);
          final q = variables['q'] as String;
          final fromSecondChunk = q.contains('repo:acme/repo-10');
          return httpTextResponse(request, {
            'data': {
              'search': {
                'nodes': [
                  {
                    ..._node(
                      number: fromSecondChunk ? 10 : 9,
                      state: 'OPEN',
                      additions: 4,
                      deletions: 1,
                    ),
                    'repository': {
                      'nameWithOwner':
                          fromSecondChunk ? 'acme/repo-10' : 'acme/repo-0',
                    },
                  },
                ],
              },
            },
          });
        },
      );
      final adapter = GitHubProfileActivityAdapter(GitHubApiClient(fake));
      final repos = [
        for (var i = 0; i < 11; i++)
          Repo(
            id: 'repo-$i',
            name: 'acme/repo-$i',
            path: '/repos/acme/repo-$i',
            remoteOwner: 'acme',
            remoteName: 'repo-$i',
            createdAt: DateTime(2026),
            updatedAt: DateTime(2026),
          ),
      ];

      final activity = await adapter.fetch(repos: repos, logins: ['ada']);

      // 2 search queries (11 repos = 2 chunks) and 0 count queries.
      expect(fake.requests, hasLength(2));
      expect(activity.repos.map((g) => g.repoId), ['repo-0', 'repo-10']);
    },
  );

  test(
    'returns empty activity when search returns no PRs',
    () async {
      final fake = TestHttpClient(
        handler: (request) {
          final body =
              (request.body! as HttpBodyJson).json as Map<String, dynamic>;
          final variables = body['variables'] as Map;
          expect(variables.containsKey('open'), isFalse);
          return httpTextResponse(request, {
            'data': {
              'search': {
                'nodes': const <Map<String, dynamic>>[],
              },
            },
          });
        },
      );
      final adapter = GitHubProfileActivityAdapter(GitHubApiClient(fake));
      final repos = [
        for (var i = 0; i < 11; i++)
          Repo(
            id: 'repo-$i',
            name: 'acme/repo-$i',
            path: '/repos/acme/repo-$i',
            remoteOwner: 'acme',
            remoteName: 'repo-$i',
            createdAt: DateTime(2026),
            updatedAt: DateTime(2026),
          ),
      ];

      final activity = await adapter.fetch(repos: repos, logins: ['ada']);

      expect(fake.requests, hasLength(2));
      expect(activity.repos, isEmpty);
    },
  );
}
