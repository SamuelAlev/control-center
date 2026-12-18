import 'package:cc_connect_core/cc_connect_core.dart' show GitHubTokenScope;
import 'package:cc_server_core/src/forge/github_clients.dart';
import 'package:cc_server_core/src/pr_review/github_pr_conversation_gateway.dart';
import 'package:test/test.dart';

/// Whether the bridge may claim and reply is asked at the scope that claim
/// and reply need: `comment` on the timeline (an issue-comment or pull
/// request reaction, a timeline comment), `bot` inside a review thread (the
/// review-comment reaction and the thread reply).
void main() {
  late List<GitHubTokenScope> asked;
  late GitHubTokenScope granted;

  WorkspaceGitHubPrConversationGateway gateway({
    GitHubReviewThreadReplyViaConnect? replyViaConnect,
    GitHubReviewCommentClaimViaConnect? claimViaConnect,
  }) => WorkspaceGitHubPrConversationGateway(
    claimViaConnect:
        claimViaConnect ??
        (owner, repo, {required commentId, required actingUserId}) =>
            throw StateError('nothing is claimed by a probe'),
    presence: () async => null,
    lane: () async => GitHubLane.connect,
    replyViaConnect:
        replyViaConnect ??
        (
          owner,
          repo, {
          required prNumber,
          required parentCommentId,
          required body,
          required actingUserId,
        }) => throw StateError('nothing is posted by a probe'),
    clientForOwner: (owner, {actingUserId}) =>
        throw StateError('nothing is posted by a probe'),
    clientForRepo: (owner, repo) =>
        throw StateError('nothing is read by a probe'),
    linkedRepos: () async => const [],
    mint: (owner, repo, {required scope, required actingUserId}) async {
      asked.add(scope);
      return GitHubScopedGrant(
        token: 'ghs_probe',
        scope: granted,
        expiresAt: DateTime.now().add(const Duration(hours: 1)),
        lane: GitHubLane.connect,
        workspaceId: 'ws',
        owner: owner,
        repo: repo,
      );
    },
  );

  setUp(() => asked = []);

  test('a timeline claim and reply are asked at comment, never bot', () async {
    granted = GitHubTokenScope.comment;
    expect(
      await gateway().canPostAs(
        'acme',
        'api',
        actingUserId: 'u1',
        inReviewThread: false,
      ),
      isTrue,
    );
    expect(asked, [GitHubTokenScope.comment]);
  });

  test('a review-thread claim and reply are asked at bot', () async {
    granted = GitHubTokenScope.bot;
    expect(
      await gateway().canPostAs(
        'acme',
        'api',
        actingUserId: 'u1',
        inReviewThread: true,
      ),
      isTrue,
    );
    expect(asked, [GitHubTokenScope.bot]);
  });

  group('a review-comment claim', () {
    Future<GitHubReactionClaim> claim(bool? viaConnect) => gateway(
      claimViaConnect:
          (owner, repo, {required commentId, required actingUserId}) async {
            expect(
              (owner, repo, commentId, actingUserId),
              ('acme', 'api', 7, 'u1'),
            );
            return viaConnect;
          },
    ).claimReviewComment('acme', 'api', 7, asUserId: 'u1');

    test('on Connect is the bot\'s, through its proxy: a new reaction '
        'claims, an existing one is another server\'s', () async {
      expect(await claim(true), GitHubReactionClaim.claimed);
      expect(await claim(false), GitHubReactionClaim.alreadyClaimed);
    });

    test('Connect refused is a failure, not a reaction on the asker\'s own '
        'token', () async {
      await expectLater(
        gateway(
          claimViaConnect:
              (owner, repo, {required commentId, required actingUserId}) =>
                  throw const GitHubScopeRefused(
                    GitHubRefusal.invalidRequest,
                    'refused',
                  ),
        ).claimReviewComment('acme', 'api', 7, asUserId: 'u1'),
        throwsA(isA<GitHubScopeRefused>()),
      );
    });

    test('on an own App goes out on the server\'s bot client', () async {
      await expectLater(
        claim(null),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            'nothing is posted by a probe',
          ),
        ),
      );
    });
  });

  group('a review-thread reply', () {
    test('on Connect goes out through its bot proxy, bounded by the asker, '
        'and never touches an automation client', () async {
      final sent = <String>[];
      await gateway(
        replyViaConnect:
            (
              owner,
              repo, {
              required prNumber,
              required parentCommentId,
              required body,
              required actingUserId,
            }) async {
              sent.add(
                '$owner/$repo#$prNumber/$parentCommentId/$actingUserId:$body',
              );
              return true;
            },
      ).replyInReviewThread(
        'acme',
        'api',
        prNumber: 42,
        parentCommentId: 7,
        body: 'answer',
        actingUserId: 'u1',
      );
      expect(sent, ['acme/api#42/7/u1:answer']);
    });

    test('Connect refused is a failure, not a reply on the asker\'s own '
        'token', () async {
      await expectLater(
        gateway(
          replyViaConnect:
              (
                owner,
                repo, {
                required prNumber,
                required parentCommentId,
                required body,
                required actingUserId,
              }) => throw const GitHubScopeRefused(
                GitHubRefusal.invalidRequest,
                'refused',
              ),
        ).replyInReviewThread(
          'acme',
          'api',
          prNumber: 42,
          parentCommentId: 7,
          body: 'answer',
          actingUserId: 'u1',
        ),
        throwsA(isA<GitHubScopeRefused>()),
      );
    });

    test('on an own App goes out on the server\'s bot client', () async {
      await expectLater(
        gateway(
          replyViaConnect:
              (
                owner,
                repo, {
                required prNumber,
                required parentCommentId,
                required body,
                required actingUserId,
              }) async => false,
        ).replyInReviewThread(
          'acme',
          'api',
          prNumber: 42,
          parentCommentId: 7,
          body: 'answer',
          actingUserId: 'u1',
        ),
        // The stand-in automation client: reaching it is the point.
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            'nothing is posted by a probe',
          ),
        ),
      );
    });
  });

  test('a token clamped below the scope asked is a refusal', () async {
    granted = GitHubTokenScope.read;
    expect(
      await gateway().canPostAs(
        'acme',
        'api',
        actingUserId: 'u1',
        inReviewThread: false,
      ),
      isFalse,
    );
  });
}
