part of 'github_graphql_client.dart';

/// Why [node] (any GraphQL `Minimizable`: a conversation comment, a review
/// comment, a review summary) is hidden, or null while it is shown.
///
/// GitHub's "Hide comment" is `isMinimized` plus a lower-case
/// `minimizedReason` (`outdated`, `off-topic`, …), and no REST payload carries
/// either.
PrCommentHiddenReason? _hiddenReasonOf(Map<String, dynamic> node) =>
    node['isMinimized'] == true
    ? PrCommentHiddenReason.fromForge(node['minimizedReason'] as String?)
    : null;

/// The hidden ones among the comment [nodes] of one connection, by the
/// numeric id REST knows each comment by.
Map<int, PrCommentHiddenReason> _hiddenReasonsById(Object? nodes) => {
  for (final node
      in (nodes as List? ?? const []).whereType<Map<String, dynamic>>())
    ?_commentDatabaseId(node): ?_hiddenReasonOf(node),
};

/// A comment's numeric id. `fullDatabaseId` (a string, since the ids outgrew
/// GraphQL's 32-bit `Int`) wins over the `databaseId` it replaces.
int? _commentDatabaseId(Map<String, dynamic> node) =>
    int.tryParse('${node['fullDatabaseId'] ?? ''}') ??
    (node['databaseId'] as num?)?.toInt();

/// The body of [GitHubGraphQLClient.listHiddenIssueComments]. Paginates the
/// PR's conversation comments (100/page) and keeps the hidden ones.
extension _HiddenIssueComments on GitHubGraphQLClient {
  Future<Map<int, PrCommentHiddenReason>> _listHiddenIssueComments(
    String owner,
    String repo,
    int number,
    CancelToken? cancelToken,
  ) async {
    const query = r'''
      query($owner: String!, $repo: String!, $number: Int!, $after: String) {
        repository(owner: $owner, name: $repo) {
          pullRequest(number: $number) {
            comments(first: 100, after: $after) {
              pageInfo { hasNextPage endCursor }
              nodes { databaseId fullDatabaseId isMinimized minimizedReason }
            }
          }
        }
      }
    ''';

    final out = <int, PrCommentHiddenReason>{};
    String? cursor;
    while (true) {
      final response = await _runQuery(query, <String, dynamic>{
        'owner': owner,
        'repo': repo,
        'number': number,
        'after': cursor,
      }, cancelToken);
      final data = response?['data'] as Map<String, dynamic>?;
      final repository = data?['repository'] as Map<String, dynamic>?;
      final pullRequest = repository?['pullRequest'] as Map<String, dynamic>?;
      final comments = pullRequest?['comments'] as Map<String, dynamic>?;
      if (comments == null) {
        break;
      }
      out.addAll(_hiddenReasonsById(comments['nodes']));
      final pageInfo = comments['pageInfo'] as Map<String, dynamic>?;
      final hasNext = pageInfo?['hasNextPage'] as bool? ?? false;
      cursor = pageInfo?['endCursor'] as String?;
      if (!hasNext || cursor == null) {
        break;
      }
    }
    return out;
  }
}
