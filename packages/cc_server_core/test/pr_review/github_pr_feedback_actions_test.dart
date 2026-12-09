import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_fact_repository.dart';
import 'package:cc_domain/features/memory/domain/usecases/resolve_or_create_domain_use_case.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_finding_status_port.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/build_github_review_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_run_snapshot.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:cc_server_core/src/pr_review/github_pr_feedback_actions.dart';
import 'package:test/test.dart';

const _ws = 'ws-1';
const _space = 'space-1';
const _member = 7001;
const _stranger = 9009;

Message _finding(
  String id, {
  ReviewNodeStatus status = ReviewNodeStatus.open,
}) => Message(
  id: id,
  spaceId: _space,
  conversationId: _space,
  senderId: 'agent-a',
  senderType: SenderType.agent,
  content: '**Validate token expiry.**',
  messageType: MessageType.reviewNode,
  createdAt: DateTime.utc(2026, 12, 8),
  metadata: ReviewNodePayload(
    kind: ReviewNodeKind.bug,
    priority: ReviewNodePriority.p1,
    confidence: 0.8,
    anchor: const ReviewNodeAnchor(filePath: 'lib/auth.dart', lineNumber: 14),
    status: status,
  ).toMetadata(),
);

/// The comment the publisher posted for [finding], marker included.
String _publishedBody(Message finding) =>
    const BuildGitHubReviewUseCase().renderInlineComment(
      ReviewFindingDraft(
        payload: ReviewNodePayload.fromMetadata(finding.metadata)!,
        content: finding.content,
        messageId: finding.id,
      ),
    );

void main() {
  late _RecordingStatus status;
  late _Messaging messaging;

  GitHubPrFeedbackActions build() => GitHubPrFeedbackActions(
    reviewSpaces: _Spaces(),
    messaging: messaging,
    runSnapshots: _Snapshots(),
    findingStatus: status,
    memoryFacts: _Unused() as MemoryFactRepository,
    resolveDomain: _UnusedDomain(),
    publisher: _UnusedPublisher(),
    githubPrClientFor: (_, _, {actingUserId}) => throw UnimplementedError(),
    isWritingMember: (workspaceId, accountId) async =>
        workspaceId == _ws && accountId == _member,
  );

  Future<void> react(int reactorId, {required Message on}) =>
      build().handleThumbsDown(
        workspaceId: _ws,
        owner: 'acme',
        repo: 'widget',
        prNumber: 42,
        commentId: 555,
        commentBody: _publishedBody(on),
        reactorLogin: 'someone',
        reactorId: reactorId,
      );

  setUp(() {
    status = _RecordingStatus();
    messaging = _Messaging([_finding('f1')]);
  });

  group('a 👎 on a published finding', () {
    test('from a writing member dismisses it, as a person', () async {
      await react(_member, on: messaging.messages.single);
      expect(status.calls, hasLength(1));
      expect(status.calls.single.nodeMessageId, 'f1');
      expect(status.calls.single.status, ReviewNodeStatus.dismissed);
      expect(
        status.calls.single.automated,
        isFalse,
        reason: 'a person decided, so the workspace may learn from it',
      );
    });

    test('from anyone else changes nothing', () async {
      // Anyone who can see a public pull request can react to a comment on
      // it. A dismissal teaches every later review of the workspace, so a
      // stranger's reaction was a way to silence the reviewer.
      await react(_stranger, on: messaging.messages.single);
      expect(status.calls, isEmpty);
    });

    test('lands on the finding still standing, not a settled twin', () async {
      messaging = _Messaging([
        _finding('old', status: ReviewNodeStatus.resolved),
        _finding('current'),
      ]);
      await react(_member, on: messaging.messages.last);
      expect(status.calls.single.nodeMessageId, 'current');
    });

    test('on a finding already dismissed is not repeated', () async {
      messaging = _Messaging([
        _finding('f1', status: ReviewNodeStatus.dismissed),
      ]);
      await react(_member, on: messaging.messages.single);
      expect(status.calls, isEmpty);
    });
  });
}

typedef _StatusCall = ({
  String nodeMessageId,
  ReviewNodeStatus status,
  bool automated,
});

class _RecordingStatus implements ReviewFindingStatusPort {
  final calls = <_StatusCall>[];

  @override
  Future<ReviewFindingStatusChange> setStatus({
    required String workspaceId,
    required String spaceId,
    required String nodeMessageId,
    required ReviewNodeStatus status,
    required String actorLabel,
    required bool automated,
    String? reason,
  }) async {
    calls.add((
      nodeMessageId: nodeMessageId,
      status: status,
      automated: automated,
    ));
    return ReviewFindingStatusChange(
      nodeMessageId: nodeMessageId,
      status: status,
      previousStatus: ReviewNodeStatus.open,
      suppressionRecorded: false,
    );
  }
}

class _Messaging implements MessagingRepository {
  _Messaging(this.messages);

  final List<Message> messages;

  @override
  Future<List<Message>> getSpaceMessages(
    String workspaceId,
    String spaceId,
  ) async => messages;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Spaces implements ReviewSpaceRepository {
  @override
  Stream<List<ReviewSpaceAssociation>> watchByWorkspace(String workspaceId) =>
      Stream.value([
        ReviewSpaceAssociation(
          id: 'assoc-1',
          spaceId: _space,
          workspaceId: _ws,
          prExternalId: 'acme/widget#42',
          prNumber: 42,
          repoFullName: 'acme/widget',
          status: ReviewSpaceStatus.awaitingApproval,
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        ),
      ]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Snapshots implements ReviewRunSnapshotRepository {
  @override
  Future<ReviewRunSnapshot?> latestForPr(
    String workspaceId,
    String prExternalId,
  ) async => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Unused implements MemoryFactRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UnusedDomain implements ResolveOrCreateDomainUseCase {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UnusedPublisher implements ReviewPublisherService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
