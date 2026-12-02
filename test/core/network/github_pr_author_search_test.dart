import 'package:cc_infra/src/network/github_pr_client.dart';
import 'package:cc_infra/testing/http_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GitHubPrClient.searchClosedPullRequestsByAuthor', () {
    test('decodes items and reports hasMore from the Link header', () async {
      final fake = TestHttpClient(
        handler: (request) => httpTextResponse(
          request,
          {
            'total_count': 250,
            'items': [
              {
                'number': 1,
                'title': 'merged one',
                'state': 'closed',
                // `/search/issues` nests the merge timestamp under
                // `pull_request`; the model recovers it so this reads as merged.
                'pull_request': {'merged_at': '2024-01-01T00:00:00Z'},
              },
              {'number': 2, 'title': 'closed one', 'state': 'closed'},
            ],
          },
          headers: {'link': '<https://api.github.com/x?page=2>; rel="next"'},
        ),
      );

      final page = await GitHubPrClient(
        fake,
        redirectlessHttpClient: fake,
      ).searchClosedPullRequestsByAuthor('o', 'r', 'octocat');

      expect(page.items.length, 2);
      expect(page.hasMore, isTrue);
      expect(page.items.first.mergedAt, isNotNull, reason: 'merged hit');
      expect(page.items[1].mergedAt, isNull, reason: 'plain closed hit');
    });

    test('hasMore is false on the last page (no Link header)', () async {
      final fake = TestHttpClient(
        handler: (request) => httpTextResponse(request, const {
          'total_count': 1,
          'items': <dynamic>[],
        }),
      );

      final page = await GitHubPrClient(
        fake,
        redirectlessHttpClient: fake,
      ).searchClosedPullRequestsByAuthor('o', 'r', 'octocat', page: 3);

      expect(page.items, isEmpty);
      expect(page.hasMore, isFalse);
    });
  });
}
