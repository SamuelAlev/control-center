import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/agent_pull_request_requester_repository.dart';
import 'package:cc_infra/cc_infra.dart' show GitHubApiClient;
import 'package:cc_infra/testing/http_client.dart';
import 'package:cc_server_core/src/pr_review/agent_pr_requesters.dart';
import 'package:cc_server_core/src/pr_review/bot_review_verdicts.dart';
import 'package:rhttp/rhttp.dart';
import 'package:test/test.dart';

/// The reviews GitHub lists on the pull request: the bot's and other
/// people's, in every state.
const _reviews = [
  {
    'id': 1,
    'state': 'APPROVED',
    'user': {'login': 'cc-app[bot]'},
  },
  {
    'id': 2,
    'state': 'CHANGES_REQUESTED',
    'user': {'login': 'CC-App[bot]'},
  },
  {
    'id': 3,
    'state': 'APPROVED',
    'user': {'login': 'octo'},
  },
  {
    'id': 4,
    'state': 'COMMENTED',
    'user': {'login': 'cc-app[bot]'},
  },
  {
    'id': 5,
    'state': 'DISMISSED',
    'user': {'login': 'cc-app[bot]'},
  },
  {
    'id': 6,
    'state': 'CHANGES_REQUESTED',
    'user': {'login': 'other[bot]'},
  },
];

void main() {
  late TestHttpClient http;
  late List<Object?> listed;

  BotReviewVerdicts verdicts({
    String botLogin = 'cc-app[bot]',
    bool lane = false,
  }) => BotReviewVerdicts(
    requesters: AgentPrRequesters(
      records: _NoRecords(),
      viewer: (_, _, _) async => null,
    ),
    repoFor: (_, _, _) async => null,
    botLogin: (_) async => botLogin,
    laneWithdraws: (_) async => lane,
    apiFor: (_, _, _, {actingUserId}) => GitHubApiClient(http),
  );

  List<String> dismissed() => [
    for (final r in http.requests)
      if (r.method == HttpMethod.put) r.url,
  ];

  setUp(() {
    listed = _reviews;
    http = TestHttpClient(
      handler: (request) => request.method == HttpMethod.get
          ? httpTextResponse(request, listed)
          : httpTextResponse(request, const {'id': 0}),
    );
  });

  Future<bool> withdraw(BotReviewVerdicts v) => v.withdrawStanding(
    workspaceId: 'ws1',
    client: _Forge(),
    prNumber: 7,
    actingUserId: 'alice',
  );

  test('dismisses the approval and the request for changes the bot still '
      'holds, and nobody else\'s review', () async {
    expect(await withdraw(verdicts()), isTrue);
    expect(dismissed(), [
      endsWith('/repos/acme/api/pulls/7/reviews/1/dismissals'),
      endsWith('/repos/acme/api/pulls/7/reviews/2/dismissals'),
    ]);
  });

  test('nothing standing: nothing is dismissed', () async {
    listed = [_reviews[2], _reviews[3], _reviews[4], _reviews[5]];
    expect(await withdraw(verdicts()), isTrue);
    expect(dismissed(), isEmpty);
  });

  test('on a lane that keeps the bot\'s token, a standing verdict is left '
      'for the lane and reported', () async {
    expect(await withdraw(verdicts(lane: true)), isFalse);
    expect(dismissed(), isEmpty);

    listed = const [];
    expect(await withdraw(verdicts(lane: true)), isTrue);
  });

  test('a workspace with no bot dismisses nothing and reads nothing', () async {
    expect(await withdraw(verdicts(botLogin: '')), isTrue);
    expect(http.requests, isEmpty);
  });

  test('a repository that is not linked is never approved', () async {
    expect(
      await verdicts().mayApprove(
        workspaceId: 'ws1',
        client: _Forge(),
        prNumber: 7,
      ),
      isFalse,
    );
  });
}

class _NoRecords implements AgentPullRequestRequesterRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Forge implements ForgePrClient {
  @override
  ForgeHost get forge => ForgeHost.github;

  @override
  String get owner => 'acme';

  @override
  String get repo => 'api';

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
