import 'dart:async';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/entities/issue_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_commit.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_thread_state.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_publisher_port.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/build_github_review_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pending_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_run_snapshot.dart';
import 'package:cc_infra/src/git/review_publisher_service.dart';
import 'package:cc_infra/src/network/github/github_forge_pr_client.dart';
import 'package:cc_infra/src/network/github_api_client.dart';
import 'package:cc_infra/testing/http_client.dart';
import 'package:rhttp/rhttp.dart' show HttpMethod;
import 'package:test/test.dart';

/// Exercises [ReviewPublisherService] with faked repositories and a
/// [ForgePrClient] fake that captures `submitReview` calls. Covers: the
/// workspace-mismatch guard, the missing-association guard, the unlinked-repo
/// guard, routing by the association's repo, the consensus selection rule
/// (author self-confirm does not count, dismissed/resolved are skipped,
/// allOpen publishes unconfirmed), capability gating, the 422 inline-fallback
/// path and the status-set-to-completed side effect.
void main() {
  late _FakeForge github;
  late _FakeMessaging messaging;
  late _FakeReviewSpaces reviewSpaces;
  late ReviewPublisherService service;
  late List<({String? actingUserId, String workspaceId, String repo})> resolved;

  setUp(() {
    github = _FakeForge();
    messaging = _FakeMessaging();
    reviewSpaces = _FakeReviewSpaces();
    resolved = [];
    service = ReviewPublisherService(
      forgeClientFor:
          (actingUserId, {required workspaceId, required repoFullName}) async {
            resolved.add((
              actingUserId: actingUserId,
              workspaceId: workspaceId,
              repo: repoFullName,
            ));
            return repoFullName == 'owner/repo' ? github : null;
          },
      messaging: messaging,
      reviewSpaces: reviewSpaces,
    );
  });

  ReviewSpaceAssociation association({
    String workspaceId = 'ws1',
    String repoFullName = 'owner/repo',
    int prNumber = 42,
    ReviewSpaceStatus status = ReviewSpaceStatus.awaitingApproval,
  }) => ReviewSpaceAssociation(
    id: 'assoc1',
    spaceId: 'ch1',
    workspaceId: workspaceId,
    prExternalId: 'PR_node1',
    prNumber: prNumber,
    repoFullName: repoFullName,
    status: status,
    createdAt: DateTime.utc(2026, 1, 1),
    updatedAt: DateTime.utc(2026, 1, 1),
  );

  /// Builds a review-node space message from a payload.
  Message nodeMessage(
    String id, {
    required ReviewNodePayload payload,
    required String senderId,
    String content = 'finding text',
  }) => Message(
    id: id,
    spaceId: 'ch1',
    // Each reviewer files in its own conversation.
    conversationId: senderId,
    senderId: senderId,
    senderType: SenderType.agent,
    content: content,
    messageType: MessageType.reviewNode,
    metadata: payload.toMetadata(),
    createdAt: DateTime.utc(2026, 1, 1),
  );

  ReviewNodePayload payload({
    ReviewNodeStatus status = ReviewNodeStatus.consensusReady,
    List<String> confirmedBy = const ['peer'],
    ReviewNodePriority priority = ReviewNodePriority.p0,
    double confidence = 0.9,
    String? filePath = 'lib/a.dart',
    int line = 10,
    int? lineEnd,
  }) => ReviewNodePayload(
    kind: ReviewNodeKind.bug,
    priority: priority,
    confidence: confidence,
    anchor: ReviewNodeAnchor(
      filePath: filePath,
      lineNumber: line,
      lineEnd: lineEnd,
    ),
    status: status,
    confirmedBy: confirmedBy,
  );

  group('ReviewPublisherService.publish — guards', () {
    test('throws ArgumentError when the space has no association', () async {
      reviewSpaces.association = null;
      await expectLater(
        service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test(
      'throws WorkspaceMismatchException when workspace does not own it',
      () async {
        reviewSpaces.association = association(workspaceId: 'other');
        await expectLater(
          service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1'),
          throwsA(isA<WorkspaceMismatchException>()),
        );
      },
    );

    test('refuses a repo the workspace does not link', () async {
      reviewSpaces.association = association(repoFullName: 'other/repo');
      await expectLater(
        service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1'),
        throwsA(isA<StateError>()),
      );
      expect(github.submits, isEmpty);
    });
  });

  group('ReviewPublisherService.publish — duplicates', () {
    test('skips findings marked duplicateOf when publishing', () async {
      reviewSpaces.association = association();
      messaging.messages = [
        nodeMessage(
          'canonical',
          senderId: 'agent-a',
          payload: payload(status: ReviewNodeStatus.consensusReady),
          content: 'Canonical finding',
        ),
        nodeMessage(
          'dup',
          senderId: 'agent-b',
          payload: payload(
            status: ReviewNodeStatus.consensusReady,
          ).copyWith(duplicateOf: 'canonical'),
          content: 'Duplicate finding',
        ),
      ];

      final res = await service.publish(
        workspaceId: 'ws1',
        spaceId: 'ch1',
        selection: ReviewPublishSelection.allOpen,
      );

      expect(res.findingCount, 1);
      expect(github.submits.single.comments, hasLength(1));
      expect(
        github.submits.single.comments.single.body,
        contains('Canonical finding'),
      );
    });
  });

  group('ReviewPublisherService.publish — never an approval', () {
    late TestHttpClient http;
    late List<int> guarded;
    late ReviewPublisherService onGitHub;

    setUp(() {
      guarded = [];
      http = TestHttpClient(
        handler: (request) => request.method == HttpMethod.post
            ? httpTextResponse(request, const {'id': 7})
            // The PR's file list: empty, so every anchor is accepted.
            : httpTextResponse(request, const <Object>[]),
      );
      final client = GitHubForgePrClient(
        client: GitHubApiClient(http),
        owner: 'owner',
        repo: 'repo',
        approvalGuard: (_, prNumber) async {
          guarded.add(prNumber);
          throw const ValidationException(
            'You opened this pull request, so you cannot approve it.',
          );
        },
      );
      onGitHub = ReviewPublisherService(
        forgeClientFor:
            (
              actingUserId, {
              required workspaceId,
              required repoFullName,
            }) async => client,
        messaging: messaging,
        reviewSpaces: reviewSpaces,
      );
      reviewSpaces.association = association();
      messaging.messages = [];
    });

    // No findings is a ship verdict: the one that used to go out as an
    // APPROVE and be refused on the publisher's own pull request.
    test('a ship verdict a person publishes is a comment review, so the '
        'approval guard is never asked', () async {
      final result = await onGitHub.publish(
        workspaceId: 'ws1',
        spaceId: 'ch1',
        selection: ReviewPublishSelection.allOpen,
        actingUserId: 'alice',
      );
      expect(result.event, 'COMMENT');
      expect(guarded, isEmpty);
      final reviews = http.requests
          .where(
            (r) =>
                r.method == HttpMethod.post &&
                r.url.toString().endsWith('/reviews'),
          )
          .toList();
      expect(reviews, hasLength(1));
      expect(reviewSpaces.updatedStatus, ReviewSpaceStatus.completed);
    });
  });

  group('ReviewPublisherService.publish — selection', () {
    test('consensus publishes only peer-confirmed findings', () async {
      reviewSpaces.association = association();
      messaging.messages = [
        // Confirmed by a peer → published.
        nodeMessage(
          'm1',
          payload: payload(confirmedBy: ['peer']),
          senderId: 'a1',
        ),
        // Only confirmed by the author (its principal id) → dropped under
        // consensus.
        nodeMessage(
          'm2',
          payload: payload(confirmedBy: ['a2']),
          senderId: 'a2',
        ),
        // Dismissed → always dropped.
        nodeMessage(
          'm3',
          payload: payload(status: ReviewNodeStatus.dismissed),
          senderId: 'a3',
        ),
        // Resolved → always dropped.
        nodeMessage(
          'm4',
          payload: payload(status: ReviewNodeStatus.resolved),
          senderId: 'a4',
        ),
      ];
      final result = await service.publish(
        workspaceId: 'ws1',
        spaceId: 'ch1',
        selection: ReviewPublishSelection.consensus,
      );
      expect(result.findingCount, 1);
      expect(result.usedFallback, isFalse);
      expect(github.submits, hasLength(1));
      expect(github.submits.single.prNumber, 42);
      expect(resolved.single, (
        actingUserId: null,
        workspaceId: 'ws1',
        repo: 'owner/repo',
      ));
    });

    test(
      'allOpen publishes every open finding regardless of confirmation',
      () async {
        reviewSpaces.association = association();
        messaging.messages = [
          nodeMessage(
            'm1',
            payload: payload(confirmedBy: ['peer']),
            senderId: 'a1',
          ),
          nodeMessage(
            'm2',
            payload: payload(confirmedBy: const []),
            senderId: 'a2',
          ),
        ];
        final result = await service.publish(
          workspaceId: 'ws1',
          spaceId: 'ch1',
          selection: ReviewPublishSelection.allOpen,
        );
        expect(result.findingCount, 2);
      },
    );
  });

  group('ReviewPublisherService.publish — fallback + side effects', () {
    test('falls back to body-only on a 422 from inline submit', () async {
      reviewSpaces.association = association();
      messaging.messages = [
        nodeMessage(
          'm1',
          payload: payload(confirmedBy: ['peer'], filePath: 'lib/x.dart'),
          senderId: 'a1',
        ),
      ];
      github
        ..firstSubmitThrows422 = true
        ..reviewId = 999;
      final result = await service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
      expect(result.usedFallback, isTrue);
      expect(result.inlineCount, 0); // fallback → no inline comments
      expect(result.reviewId, 999);
      // Two submit attempts: the rejected inline one, then the body fallback.
      expect(github.submits, hasLength(2));
      // The first attempt carried comments; the second did not.
      expect(github.submits.first.comments, isNotEmpty);
      expect(github.submits.last.comments, isEmpty);
    });

    test(
      'a refused span is retried on one line before anything is folded',
      () async {
        reviewSpaces.association = association();
        messaging.messages = [
          nodeMessage(
            'm1',
            payload: payload(filePath: 'lib/x.dart', line: 10, lineEnd: 14),
            senderId: 'a1',
          ),
        ];
        github.firstSubmitThrows422 = true;
        final result = await service.publish(
          selection: ReviewPublishSelection.consensus,
          workspaceId: 'ws1',
          spaceId: 'ch1',
        );
        // The comment kept its place: one line instead of five, not a
        // paragraph in the body.
        expect(result.usedFallback, isFalse);
        expect(result.inlineCount, 1);
        expect(github.submits, hasLength(2));
        expect(github.submits.first.comments.single.startLine, 10);
        expect(github.submits.last.comments.single.startLine, isNull);
        expect(github.submits.last.comments.single.line, 14);
      },
    );

    test('folds the findings into the body when one line is refused too', () async {
      reviewSpaces.association = association();
      messaging.messages = [
        nodeMessage(
          'm1',
          payload: payload(filePath: 'lib/x.dart', line: 10, lineEnd: 14),
          senderId: 'a1',
          content: 'Close the client.',
        ),
      ];
      github.submitsThrowing422 = 2;
      final result = await service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
      expect(result.usedFallback, isTrue);
      expect(github.submits, hasLength(3));
      expect(github.submits.last.comments, isEmpty);
      expect(github.submits.last.body, contains('#### `lib/x.dart:10-14`'));
      expect(github.submits.last.body, contains('Close the client.'));
    });

    test(
      'a span that starts between two hunks does not cost the review its '
      'inline comments',
      () async {
        // The shape that used to fold a whole review into its body: GitHub
        // refuses every comment when one of them starts on a line the diff
        // does not carry.
        reviewSpaces.association = association();
        github.files = [
          _file(
            'lib/rows.dart',
            '@@ -101,2 +101,3 @@\n   a();\n+  b();\n   c();\n'
                '@@ -125,2 +126,3 @@\n   d();\n+  e();\n   f();\n',
          ),
          _file('lib/other.dart', '@@ -1,1 +1,2 @@\n   x();\n+  y();\n'),
        ];
        messaging.messages = [
          nodeMessage(
            'm1',
            payload: payload(filePath: 'lib/rows.dart', line: 104, lineEnd: 128),
            senderId: 'a1',
          ),
          nodeMessage(
            'm2',
            payload: payload(filePath: 'lib/other.dart', line: 2),
            senderId: 'a1',
            content: 'another finding',
          ),
        ];
        final result = await service.publish(
          selection: ReviewPublishSelection.consensus,
          workspaceId: 'ws1',
          spaceId: 'ch1',
        );
        expect(result.usedFallback, isFalse);
        expect(result.inlineCount, 2);
        final comments = github.submits.single.comments;
        expect(comments.first.path, 'lib/rows.dart');
        expect(comments.first.startLine, 126);
        expect(comments.first.line, 128);
        // The body counts the comments; it does not repeat them.
        expect(github.submits.single.body, isNot(contains('another finding')));
        expect(
          github.submits.single.body,
          contains('2 comments are posted inline on the diff.'),
        );
      },
    );

    test(
      'a demoted finding is inline unless it echoes an earlier dismissal',
      () async {
        reviewSpaces.association = association();
        ReviewNodePayload nit(String path) => payload(
          filePath: path,
          priority: ReviewNodePriority.p3,
        );
        messaging.messages = [
          nodeMessage('n1', payload: nit('lib/a.dart'), senderId: 'a1'),
          nodeMessage(
            'n2',
            payload: nit('lib/b.dart'),
            senderId: 'a1',
            content: 'Rename the local.',
          ),
          Message(
            id: 'summary',
            spaceId: 'ch1',
            conversationId: 'ch1',
            senderId: 'system',
            senderType: SenderType.agent,
            content: '# Review summary',
            messageType: MessageType.reviewSummary,
            metadata: const {
              'nitpickMessageIds': ['n1', 'n2'],
              'suppressedMessageIds': ['n2'],
            },
            createdAt: DateTime.utc(2026, 1, 2),
          ),
        ];
        await service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
        final review = github.submits.single;
        expect(review.comments.single.path, 'lib/a.dart');
        expect(review.body, contains('<summary>Nitpicks (1)</summary>'));
        expect(review.body, contains('Rename the local.'));
      },
    );

    test('rethrows non-422 NetworkException from inline submit', () async {
      reviewSpaces.association = association();
      messaging.messages = [
        nodeMessage(
          'm1',
          payload: payload(confirmedBy: ['peer'], filePath: 'lib/x.dart'),
          senderId: 'a1',
        ),
      ];
      github.firstSubmitThrows = const NetworkException(
        'forbidden',
        statusCode: 403,
      );
      await expectLater(
        service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1'),
        throwsA(isA<NetworkException>()),
      );
    });

    test('marks the association completed on success', () async {
      reviewSpaces.association = association(
        status: ReviewSpaceStatus.awaitingApproval,
      );
      messaging.messages = [
        nodeMessage(
          'm1',
          payload: payload(confirmedBy: ['peer']),
          senderId: 'a1',
        ),
      ];
      await service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
      expect(reviewSpaces.updatedStatus, ReviewSpaceStatus.completed);
      expect(reviewSpaces.watchedWorkspaceId, 'ws1');
      expect(reviewSpaces.updatedWorkspaceId, 'ws1');
      expect(messaging.readWorkspaceId, 'ws1');
    });

    test('skips the status update when already completed', () async {
      reviewSpaces.association = association(
        status: ReviewSpaceStatus.completed,
      );
      messaging.messages = [
        nodeMessage(
          'm1',
          payload: payload(confirmedBy: ['peer']),
          senderId: 'a1',
        ),
      ];
      await service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
      expect(reviewSpaces.updatedStatus, isNull);
    });
  });

  group('ReviewPublisherService.publish — the bot\'s words', () {
    ReviewPublisherService publisher() => ReviewPublisherService(
      forgeClientFor:
          (_, {required workspaceId, required repoFullName}) async => github,
      messaging: messaging,
      reviewSpaces: reviewSpaces,
    );

    setUp(() {
      reviewSpaces.association = association();
      messaging.messages = [
        nodeMessage(
          'm1',
          payload: payload(confirmedBy: ['peer']),
          senderId: 'a1',
          content: 'null check missing, cc @acme/security and @mallory',
        ),
      ];
    });

    test('a review carries no attribution prefix or signature, whoever '
        'pressed publish', () async {
      for (final actingUserId in ['alice', null]) {
        // A fresh pull request each time: on the same one the second publish
        // would have nothing new to post.
        github
          ..submits.clear()
          ..storedReviewComments.clear()
          ..storedThreads.clear()
          ..storedIssueComments.clear();
        await publisher().publish(
          selection: ReviewPublishSelection.consensus,
          workspaceId: 'ws1',
          spaceId: 'ch1',
          actingUserId: actingUserId,
        );
        final submit = github.submits.single;
        expect(submit.comments, isNotEmpty);
        for (final body in [submit.body, for (final c in submit.comments) c.body]) {
          expect(body, isNot(contains('**Control Center** (for @')));
          expect(body, isNot(contains('Control Center AI review')));
        }
      }
    });

    test('agent text pings no one, on GitHub or another forge, whoever '
        'pressed publish', () async {
      for (final forge in [ForgeHost.github, ForgeHost.gitlab]) {
        for (final actingUserId in ['alice', null]) {
          github
            ..forge = forge
            ..submits.clear()
            ..storedReviewComments.clear()
            ..storedThreads.clear()
            ..storedIssueComments.clear();
          await publisher().publish(
            selection: ReviewPublishSelection.consensus,
            workspaceId: 'ws1',
            spaceId: 'ch1',
            actingUserId: actingUserId,
          );
          final submit = github.submits.single;
          final bodies = [submit.body, for (final c in submit.comments) c.body];
          expect(bodies.join(), contains('null check missing'));
          for (final body in bodies) {
            expect(body, isNot(contains('@acme/security')));
            expect(body, isNot(contains('@mallory')));
          }
        }
      }
    });
  });

  group('ReviewPublisherService.publish — a lane that submits itself', () {
    late List<
      ({
        ForgeReviewVerdict verdict,
        String body,
        List<PendingReviewComment> comments,
        String? actingUserId,
        String repo,
        int prNumber,
      })
    >
    sent;
    late List<({int? reviewId, bool unprocessable})?> answers;

    ReviewPublisherService viaLane() => ReviewPublisherService(
      forgeClientFor:
          (_, {required workspaceId, required repoFullName}) async => github,
      messaging: messaging,
      reviewSpaces: reviewSpaces,
      laneSubmit:
          ({
            required workspaceId,
            required owner,
            required repo,
            required prNumber,
            required verdict,
            required body,
            required comments,
            actingUserId,
          }) async {
            sent.add((
              verdict: verdict,
              body: body,
              comments: comments,
              actingUserId: actingUserId,
              repo: '$owner/$repo',
              prNumber: prNumber,
            ));
            return answers.removeAt(0);
          },
    );

    setUp(() {
      sent = [];
      reviewSpaces.association = association();
      messaging.messages = [
        nodeMessage(
          'm1',
          payload: payload(confirmedBy: ['peer']),
          senderId: 'a1',
          content: 'null check missing, cc @mallory',
        ),
      ];
    });

    test('the lane posts the review as written (it makes '
        'mentions inert itself), and the forge client is never asked', () async {
      answers = [(reviewId: 55, unprocessable: false)];
      final result = await viaLane().publish(
        selection: ReviewPublishSelection.consensus,
        workspaceId: 'ws1',
        spaceId: 'ch1',
        actingUserId: 'alice',
      );
      expect(result.reviewId, 55);
      expect(result.usedFallback, isFalse);
      expect(github.submits, isEmpty);
      final call = sent.single;
      expect(call.repo, 'owner/repo');
      expect(call.prNumber, 42);
      expect(call.actingUserId, 'alice');
      // A critical finding, and still a comment: the app never blocks.
      expect(call.verdict, ForgeReviewVerdict.comment);
      expect(call.comments.single.path, 'lib/a.dart');
      expect(call.comments.single.body, contains('@mallory'));
      expect(reviewSpaces.updatedStatus, ReviewSpaceStatus.completed);
    });

    test('a review the lane says GitHub could not process is sent again with '
        'the findings folded into the body', () async {
      answers = [
        (reviewId: null, unprocessable: true),
        (reviewId: 56, unprocessable: false),
      ];
      final result = await viaLane().publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
      expect(result.usedFallback, isTrue);
      expect(result.reviewId, 56);
      expect(sent, hasLength(2));
      expect(sent.first.comments, isNotEmpty);
      expect(sent.last.comments, isEmpty);
      expect(sent.last.body, contains('null check missing'));
      expect(github.submits, isEmpty);
    });

    test('a lane that hands the server a bot token leaves the review to the '
        'forge client, its mentions made inert there', () async {
      answers = [null];
      await viaLane().publish(
        selection: ReviewPublishSelection.consensus,
        workspaceId: 'ws1',
        spaceId: 'ch1',
        actingUserId: 'alice',
      );
      expect(sent, hasLength(1));
      final submit = github.submits.single;
      expect(submit.comments.single.body, isNot(contains('@mallory')));
    });

    test('only GitHub has such a lane: another forge is never asked', () async {
      github.forge = ForgeHost.gitlab;
      answers = [];
      await viaLane().publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
      expect(sent, isEmpty);
      expect(github.submits, hasLength(1));
    });
  });

  group('ReviewPublisherService.publish — the verdict it sends', () {
    late _FakeVerdicts verdicts;

    ReviewPublisherService withVerdicts() => ReviewPublisherService(
      forgeClientFor:
          (_, {required workspaceId, required repoFullName}) async => github,
      messaging: messaging,
      reviewSpaces: reviewSpaces,
      verdicts: verdicts,
    );

    Message summaryAt(String sha) => Message(
      id: 'summary',
      spaceId: 'ch1',
      conversationId: 'ch1',
      senderId: 'system',
      senderType: SenderType.agent,
      content: '# Review summary',
      messageType: MessageType.reviewSummary,
      metadata: {'summaryHeadSha': sha},
      createdAt: DateTime.utc(2026, 1, 2),
    );

    Message finding(
      ReviewNodePriority priority, {
      List<String> confirmedBy = const ['peer'],
    }) => nodeMessage(
      'm1',
      payload: payload(priority: priority, confirmedBy: confirmedBy),
      senderId: 'a1',
    );

    Future<PublishReviewResult> publish(
      ReviewPublisherService service, {
      ReviewPublishSelection selection = ReviewPublishSelection.allOpen,
    }) => service.publish(
      selection: selection,
      workspaceId: 'ws1',
      spaceId: 'ch1',
      actingUserId: 'alice',
    );

    setUp(() {
      verdicts = _FakeVerdicts();
      reviewSpaces.association = association();
      github.prHeadSha = 'sha1';
      messaging.messages = [summaryAt('sha1')];
    });

    test('a ship approves', () async {
      final result = await publish(withVerdicts());
      expect(result.event, 'APPROVE');
      expect(github.submits.single.verdict, ForgeReviewVerdict.approve);
      expect(verdicts.withdrawals, 0);
    });

    test('a block on a critical finding requests changes', () async {
      messaging.messages = [summaryAt('sha1'), finding(ReviewNodePriority.p0)];
      final result = await publish(withVerdicts());
      expect(result.event, 'REQUEST_CHANGES');
      expect(github.submits.single.verdict, ForgeReviewVerdict.requestChanges);
    });

    test('a hold only comments, and withdraws the verdict the bot held',
        () async {
      messaging.messages = [summaryAt('sha1'), finding(ReviewNodePriority.p1)];
      final result = await publish(withVerdicts());
      expect(result.event, 'COMMENT');
      expect(github.submits.single.verdict, ForgeReviewVerdict.comment);
      expect(verdicts.withdrawals, 1);
    });

    test('without a policy every review is a comment', () async {
      final result = await publish(service);
      expect(result.event, 'COMMENT');
      expect(github.submits.single.verdict, ForgeReviewVerdict.comment);
    });

    test('a verdict is only for the commit the review read: a moved head, an '
        'unread pull request or an unrecorded commit all comment', () async {
      github.prHeadSha = 'sha2';
      expect((await publish(withVerdicts())).event, 'COMMENT');

      github
        ..submits.clear()
        ..prHeadSha = null;
      expect((await publish(withVerdicts())).event, 'COMMENT');

      github
        ..submits.clear()
        ..prHeadSha = 'sha1';
      messaging.messages = [];
      expect((await publish(withVerdicts())).event, 'COMMENT');
      expect(
        github.submits.map((s) => s.verdict),
        everyElement(ForgeReviewVerdict.comment),
      );
    });

    test('a pull request the bot may not approve gets a comment; a policy '
        'that cannot answer counts as no', () async {
      verdicts.approves = false;
      expect((await publish(withVerdicts())).event, 'COMMENT');

      github.submits.clear();
      verdicts
        ..approves = true
        ..approveThrows = true;
      expect((await publish(withVerdicts())).event, 'COMMENT');
      expect(github.submits.single.verdict, ForgeReviewVerdict.comment);
    });

    test('an approval the forge refuses is sent again as a comment', () async {
      github.approvalRefused = true;
      final result = await publish(withVerdicts());
      expect(result.event, 'COMMENT');
      expect(github.submits.map((s) => s.verdict), [
        ForgeReviewVerdict.approve,
        ForgeReviewVerdict.comment,
      ]);
    });

    test('a ship over a subset is not a ship: an open finding this publish '
        'leaves out keeps it a comment, and is not a request for changes '
        'either', () async {
      messaging.messages = [
        summaryAt('sha1'),
        finding(ReviewNodePriority.p0, confirmedBy: const []),
      ];
      final result = await publish(
        withVerdicts(),
        selection: ReviewPublishSelection.consensus,
      );
      expect(result.event, 'COMMENT');
      expect(github.submits.single.verdict, ForgeReviewVerdict.comment);
    });

    test('a comment with nothing new is still sent when only the lane can '
        'withdraw the standing verdict', () async {
      messaging.messages = [summaryAt('sha1'), finding(ReviewNodePriority.p1)];
      await publish(withVerdicts());
      expect(github.submits, hasLength(1));

      // Nothing new and nothing standing: no second review.
      await publish(withVerdicts());
      expect(github.submits, hasLength(1));

      verdicts.laneWithdraws = true;
      await publish(withVerdicts());
      expect(github.submits, hasLength(2));
      expect(github.submits.last.verdict, ForgeReviewVerdict.comment);
    });

    test('a ship approves again even with nothing new to say', () async {
      await publish(withVerdicts());
      await publish(withVerdicts());
      expect(github.submits.map((s) => s.verdict), [
        ForgeReviewVerdict.approve,
        ForgeReviewVerdict.approve,
      ]);
    });

    test('another forge always gets a comment', () async {
      github.forge = ForgeHost.gitlab;
      final result = await publish(withVerdicts());
      expect(result.event, 'COMMENT');
      expect(github.submits.single.verdict, ForgeReviewVerdict.comment);
      expect(verdicts.withdrawals, 0);
    });
  });

  group('ReviewPublisherService.publish — forge routing', () {
    setUp(() {
      messaging.messages = [
        nodeMessage(
          'm1',
          payload: payload(confirmedBy: ['peer']),
          senderId: 'a1',
        ),
      ];
    });

    test('publishes on the GitLab client the repo resolves to, bounded by the '
        'person who pressed publish', () async {
      github.forge = ForgeHost.gitlab;
      github.reviewId = null;
      reviewSpaces.association = association();
      final result = await service.publish(
        selection: ReviewPublishSelection.consensus,
        workspaceId: 'ws1',
        spaceId: 'ch1',
        actingUserId: 'alice',
      );
      expect(resolved.single.actingUserId, 'alice');
      expect(github.submits.single.verdict, ForgeReviewVerdict.comment);
      expect(result.reviewId, isNull);
      expect(github.filesRead, 1);
    });

    test('a critical finding is still posted as a comment review', () async {
      // Changes requested blocks the merge until someone with write access
      // dismisses it, and the app never holds write: a later clean review
      // could not take its own block back.
      reviewSpaces.association = association();
      final result = await service.publish(
        selection: ReviewPublishSelection.consensus,
        workspaceId: 'ws1',
        spaceId: 'ch1',
      );
      expect(github.submits.single.verdict, ForgeReviewVerdict.comment);
      expect(result.event, 'COMMENT');
    });

    test('a forge without "changes requested" gets a comment review', () async {
      github
        ..forge = ForgeHost.local
        ..caps = const ForgeCapabilities(forge: ForgeHost.local, supported: {});
      reviewSpaces.association = association();
      final result = await service.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
      expect(github.submits.single.verdict, ForgeReviewVerdict.comment);
      expect(result.event, 'COMMENT');
    });
  });

  group('ReviewPublisherService.publish — what is already on the PR', () {
    Message summaryAt(String sha) => Message(
      id: 'summary',
      spaceId: 'ch1',
      conversationId: 'ch1',
      senderId: 'system',
      senderType: SenderType.agent,
      content: '# Review summary',
      messageType: MessageType.reviewSummary,
      metadata: {'summaryHeadSha': sha, 'verdict': 'hold'},
      createdAt: DateTime.utc(2026, 1, 2),
    );

    setUp(() {
      reviewSpaces.association = association();
      github.files = [
        _file('lib/a.dart', '@@ -9,1 +9,2 @@\n keep();\n+added();\n'),
        _file('lib/b.dart', '@@ -9,1 +9,2 @@\n keep();\n+added();\n'),
      ];
      messaging.messages = [
        nodeMessage(
          'm1',
          payload: payload(filePath: 'lib/a.dart'),
          senderId: 'a1',
          content: 'Finding in the file that moved',
        ),
        nodeMessage(
          'm2',
          payload: payload(filePath: 'lib/b.dart'),
          senderId: 'a1',
          content: 'Finding in the file that stayed',
        ),
        summaryAt('sha-reviewed'),
      ];
    });

    test('a finding in a file changed since the reviewed commit is listed '
        'without a line', () async {
      github
        ..commits = ['sha-reviewed', 'sha-later']
        ..commitFiles = {
          'sha-later': [_file('lib/a.dart', '@@ -1 +1 @@\n+x\n')],
        };
      await service.publish(
        selection: ReviewPublishSelection.allOpen,
        workspaceId: 'ws1',
        spaceId: 'ch1',
      );
      final review = github.submits.single;
      expect(review.comments.single.path, 'lib/b.dart');
      expect(review.body, contains('Finding in the file that moved'));
      expect(review.body, contains('changed since this review read'));
    });

    test('everything is pinned when the head is the reviewed commit', () async {
      github.commits = ['sha-older', 'sha-reviewed'];
      await service.publish(
        selection: ReviewPublishSelection.allOpen,
        workspaceId: 'ws1',
        spaceId: 'ch1',
      );
      expect(github.submits.single.comments, hasLength(2));
    });

    test('a reviewed commit that is gone (force-push) pins nothing', () async {
      github.commits = ['sha-rewritten'];
      await service.publish(
        selection: ReviewPublishSelection.allOpen,
        workspaceId: 'ws1',
        spaceId: 'ch1',
      );
      expect(github.submits.single.comments, isEmpty);
      expect(
        github.submits.single.body,
        contains('Finding in the file that stayed'),
      );
    });

    test('a finding whose thread a person resolved is not posted again', () async {
      github.commits = ['sha-reviewed'];
      await service.publish(
        selection: ReviewPublishSelection.allOpen,
        workspaceId: 'ws1',
        spaceId: 'ch1',
      );
      expect(github.submits.single.comments, hasLength(2));

      // Someone resolves both threads on GitHub; the findings stay open here.
      for (var i = 0; i < github.storedThreads.length; i++) {
        final t = github.storedThreads[i];
        github.storedThreads[i] = PrReviewThreadState(
          id: t.id,
          commentIds: t.commentIds,
          isResolved: true,
        );
      }
      await service.publish(
        selection: ReviewPublishSelection.allOpen,
        workspaceId: 'ws1',
        spaceId: 'ch1',
      );
      expect(
        github.submits,
        hasLength(1),
        reason: 'nothing new to say, so no second review',
      );
    });

    test('the summary comment is written only once the review is on the PR', () async {
      github
        ..commits = ['sha-reviewed']
        ..firstSubmitThrows = const NetworkException('boom', statusCode: 500);
      await expectLater(
        service.publish(
          selection: ReviewPublishSelection.allOpen,
          workspaceId: 'ws1',
          spaceId: 'ch1',
        ),
        throwsA(anything),
      );
      expect(github.postedIssueComments, isEmpty);
      expect(github.resolvedThreads, isEmpty);
    });

    test('refreshing the summary posts no review', () async {
      github.commits = ['sha-reviewed'];
      await service.refreshSummary(workspaceId: 'ws1', spaceId: 'ch1');
      expect(github.submits, isEmpty);
      expect(github.postedIssueComments, hasLength(1));
      expect(github.postedIssueComments.single, contains('cc-review-summary'));
    });
  });

  group('ReviewPublisherService.publish — living summary, dedup & auto-resolve', () {
    test('creates living summary once, updates on second pass, skips duplicate inline comments, and resolves fixed threads', () async {
      final runSnapshots = _FakeRunSnapshots();
      final localService = ReviewPublisherService(
        forgeClientFor: (_, {required workspaceId, required repoFullName}) async =>
            github,
        messaging: messaging,
        reviewSpaces: reviewSpaces,
        runSnapshots: runSnapshots,
      );
      reviewSpaces.association = association();
      final findingA = nodeMessage(
        'm1',
        payload: payload(
          confirmedBy: ['peer'],
          filePath: 'lib/a.dart',
          priority: ReviewNodePriority.p1,
        ),
        senderId: 'a1',
        content: '**Validate input length.**\n\nAdd bounds check.',
      );
      final findingB = nodeMessage(
        'm2',
        payload: payload(
          confirmedBy: ['peer'],
          filePath: 'lib/b.dart',
          priority: ReviewNodePriority.p1,
        ),
        senderId: 'a1',
        content: '**Close DB cursor.**\n\nEnsure stream closes.',
      );
      messaging.messages = [findingA, findingB];
      runSnapshots.latest = ReviewRunSnapshot(
        id: 'snap-1',
        workspaceId: 'ws1',
        prExternalId: 'PR_node1',
        spaceId: 'ch1',
        finalizedAt: DateTime.utc(2026),
        headSha: 'sha1',
      );

      // Pass 1: posts living summary + 2 inline comments + stores comment IDs.
      await localService.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
      expect(github.postedIssueComments, hasLength(1));
      expect(github.postedIssueComments.single, contains(kReviewSummaryCommentMarker));
      expect(reviewSpaces.updatedSummaryCommentId, 501);
      expect(github.submits.single.comments, hasLength(2));
      expect(runSnapshots.savedPublished, hasLength(2));

      // Simulate GitHub returning findingA's thread open, findingB now fixed in DB.
      reviewSpaces.association = association().copyWith(summaryCommentId: 501);
      messaging.messages = [findingA];
      runSnapshots.latest = ReviewRunSnapshot(
        id: 'snap-2',
        workspaceId: 'ws1',
        prExternalId: 'PR_node1',
        spaceId: 'ch1',
        finalizedAt: DateTime.utc(2026, 1, 2),
        headSha: 'sha2',
        publishedComments: runSnapshots.savedPublished,
      );

      // Pass 2: edits summary #501 (never posts a second), auto-resolves B's thread,
      // and skips re-submitting A inline because A is still open on GitHub.
      await localService.publish(selection: ReviewPublishSelection.consensus, workspaceId: 'ws1', spaceId: 'ch1');
      expect(github.postedIssueComments, hasLength(1));
      expect(github.updatedIssueComments.keys, contains('501'));
      expect(github.updatedIssueComments['501'], contains('1 finding(s)** resolved'));
      expect(github.resolvedThreads, contains('thread-2'));
      expect(github.submits, hasLength(1));
    });
  });
}

PrFile _file(String filename, String patch) => PrFile(
  filename: filename,
  status: PrFileStatus.modified,
  additions: 1,
  deletions: 0,
  patch: patch,
);

class _FakeVerdicts implements ReviewVerdictPolicy {
  bool approves = true;
  bool approveThrows = false;

  /// A verdict stands that only the lane can withdraw.
  bool laneWithdraws = false;
  int withdrawals = 0;

  @override
  Future<bool> mayApprove({
    required String workspaceId,
    required ForgePrClient client,
    required int prNumber,
  }) async {
    if (approveThrows) {
      throw const ValidationException('could not check');
    }
    return approves;
  }

  @override
  Future<bool> withdrawStanding({
    required String workspaceId,
    required ForgePrClient client,
    required int prNumber,
    String? actingUserId,
  }) async {
    withdrawals++;
    return !laneWithdraws;
  }
}

class _SubmitCall {
  _SubmitCall(this.prNumber, this.verdict, this.comments, this.body);
  final int prNumber;
  final ForgeReviewVerdict verdict;
  final List<PendingReviewComment> comments;
  final String? body;
}

/// A [ForgePrClient] that captures `submitReview` calls and answers the diff
/// read empty (so the anchor index is permissive).
class _FakeForge implements ForgePrClient {
  @override
  ForgeHost forge = ForgeHost.github;

  ForgeCapabilities? caps;

  @override
  ForgeCapabilities get capabilities => caps ?? capabilitiesOf(forge);

  @override
  String get owner => 'owner';

  @override
  String get repo => 'repo';

  final submits = <_SubmitCall>[];

  /// The pull request's head commit; null answers no pull request.
  String? prHeadSha;

  /// The forge refuses an approval (the bot's own pull request, a guard).
  bool approvalRefused = false;

  @override
  Future<PullRequest?> getPullRequest(
    int prNumber, {
    ForgeCancelToken? cancelToken,
  }) async {
    final sha = prHeadSha;
    return sha == null
        ? null
        : PullRequest(
            id: prNumber,
            number: prNumber,
            title: 't',
            body: '',
            state: PrState.open,
            isDraft: false,
            author: null,
            createdAt: DateTime(2026),
            updatedAt: DateTime(2026),
            repoFullName: '$owner/$repo',
            htmlUrl: 'https://github.com/$owner/$repo/pull/$prNumber',
            headRef: 'feature',
            headSha: sha,
          );
  }

  final postedIssueComments = <String>[];
  final updatedIssueComments = <String, String>{};
  final storedIssueComments = <IssueComment>[];
  final storedReviewComments = <PrCodeReviewComment>[];
  final storedThreads = <PrReviewThreadState>[];
  final resolvedThreads = <String>[];
  int? reviewId = 1;
  int filesRead = 0;
  bool firstSubmitThrows422 = false;

  /// How many submits, from the first, the forge refuses as unprocessable.
  int submitsThrowing422 = 0;

  /// The PR's changed files. Empty answers the diff read empty.
  List<PrFile> files = const [];
  NetworkException? firstSubmitThrows;

  /// The PR's commits, oldest first.
  List<String> commits = const [];

  /// The files each commit changed.
  Map<String, List<PrFile>> commitFiles = const {};

  @override
  Future<List<PrCommit>> listCommits(
    int prNumber, {
    ForgeCancelToken? cancelToken,
  }) async => [
    for (final sha in commits)
      PrCommit(sha: sha, message: '', author: null, date: null),
  ];

  @override
  Future<List<PrFile>> listCommitFiles(
    String sha, {
    ForgeCancelToken? cancelToken,
  }) async => commitFiles[sha] ?? const [];

  @override
  Future<List<IssueComment>> listIssueComments(
    int prNumber, {
    ForgeCancelToken? cancelToken,
  }) async => List.of(storedIssueComments);

  @override
  Future<void> postIssueComment({
    required int prNumber,
    required String body,
    ForgeCancelToken? cancelToken,
  }) async {
    postedIssueComments.add(body);
    storedIssueComments.add(
      IssueComment(
        id: 500 + postedIssueComments.length,
        body: body,
        user: null,
        createdAt: DateTime.utc(2026),
      ),
    );
  }

  @override
  Future<void> updateIssueComment({
    required int prNumber,
    required String commentId,
    required String body,
    ForgeCancelToken? cancelToken,
  }) async {
    updatedIssueComments[commentId] = body;
  }

  @override
  Future<List<PrCodeReviewComment>> listReviewComments(
    int prNumber, {
    ForgeCancelToken? cancelToken,
  }) async => List.of(storedReviewComments);

  @override
  Future<List<PrReviewThreadState>> listReviewThreadStates(
    int prNumber, {
    ForgeCancelToken? cancelToken,
  }) async => List.of(storedThreads);

  @override
  Future<void> setReviewThreadResolved({
    required int prNumber,
    required String threadId,
    required bool resolved,
    ForgeCancelToken? cancelToken,
  }) async {
    if (resolved) {
      resolvedThreads.add(threadId);
    }
  }

  @override
  Future<PrFileListing> listFiles(
    int prNumber, {
    int? limit,
    ForgeCancelToken? cancelToken,
  }) async {
    filesRead++;
    return PrFileListing(files);
  }

  @override
  Future<int?> submitReview({
    required int prNumber,
    required ForgeReviewVerdict verdict,
    String? body,
    List<PendingReviewComment> comments = const [],
    ForgeCancelToken? cancelToken,
  }) async {
    if (verdict == ForgeReviewVerdict.requestChanges &&
        !capabilities.requestChanges) {
      throw ForgeUnsupportedError(forge, 'requestChanges');
    }
    submits.add(_SubmitCall(prNumber, verdict, comments, body));
    if (approvalRefused && verdict == ForgeReviewVerdict.approve) {
      throw const ValidationException('the review bot does not approve it');
    }
    if (submits.length <= submitsThrowing422) {
      throw const NetworkException('unprocessable', statusCode: 422);
    }
    if (submits.length == 1) {
      if (firstSubmitThrows != null) {
        throw firstSubmitThrows!;
      }
      if (firstSubmitThrows422) {
        throw const NetworkException('unprocessable', statusCode: 422);
      }
    }
    for (var i = 0; i < comments.length; i++) {
      final cid = 1000 + storedReviewComments.length + 1;
      final tid = 'thread-${storedReviewComments.length + 1}';
      storedReviewComments.add(
        PrCodeReviewComment(
          id: cid,
          body: comments[i].body,
          user: null,
          path: comments[i].path,
          position: comments[i].line,
          line: comments[i].line,
          createdAt: DateTime.utc(2026),
          threadId: tid,
        ),
      );
      storedThreads.add(
        PrReviewThreadState(id: tid, commentIds: [cid]),
      );
    }
    return reviewId;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeMessaging implements MessagingRepository {
  List<Message> messages = const [];

  /// Workspace the transcript read was scoped to.
  String? readWorkspaceId;

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
  }) async {
    readWorkspaceId = workspaceId;
    return messages;
  }

  // The publisher reads space-wide (findings live in each reviewer's own
  // stream), so this is the one the service actually calls.
  @override
  Future<List<Message>> getSpaceMessages(
    String workspaceId,
    String spaceId,
  ) async {
    readWorkspaceId = workspaceId;
    return messages;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {}

  /// The tree is not exercised by this fake — a branch it silently accepted
  /// would be a pointer move nothing could observe, so it refuses instead.
  @override
  Future<ConversationTree> conversationTree({
    required String workspaceId,
    required String conversationId,
  }) async => throw UnimplementedError();

  @override
  Future<void> branchConversationAt({
    required String workspaceId,
    required String conversationId,
    required String messageId,
  }) async => throw UnimplementedError();

  @override
  Future<String> forkConversation({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    String? messageId,
    String? title,
  }) async => throw UnimplementedError();
}

class _FakeReviewSpaces implements ReviewSpaceRepository {
  ReviewSpaceAssociation? association;
  ReviewSpaceStatus? updatedStatus;
  int? updatedSummaryCommentId;

  /// Workspace the association lookup was scoped to.
  String? watchedWorkspaceId;

  /// Workspace the status write was scoped to.
  String? updatedWorkspaceId;

  @override
  Stream<ReviewSpaceAssociation?> watchBySpace(
    String workspaceId,
    String spaceId,
  ) {
    watchedWorkspaceId = workspaceId;
    return Stream.value(association);
  }

  @override
  Future<void> updateStatus(
    String workspaceId,
    String id,
    ReviewSpaceStatus status,
  ) async {
    updatedWorkspaceId = workspaceId;
    updatedStatus = status;
  }

  @override
  Future<void> updateSummaryCommentId(
    String workspaceId,
    String id,
    int? summaryCommentId,
  ) async {
    updatedWorkspaceId = workspaceId;
    updatedSummaryCommentId = summaryCommentId;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {}
}

class _FakeRunSnapshots implements ReviewRunSnapshotRepository {
  ReviewRunSnapshot? latest;
  List<PublishedReviewComment> savedPublished = const [];

  @override
  Future<ReviewRunSnapshot?> latestForPr(
    String workspaceId,
    String prExternalId,
  ) async => latest;

  @override
  Future<void> updatePublishedComments(
    String workspaceId,
    String snapshotId,
    List<PublishedReviewComment> publishedComments,
  ) async {
    savedPublished = publishedComments;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}
