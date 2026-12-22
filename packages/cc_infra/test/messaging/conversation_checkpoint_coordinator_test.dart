import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/ports/git_snapshot_port.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_infra/src/messaging/conversation_checkpoint_coordinator.dart';
import 'package:test/test.dart';

Message _msg(
  String id, {
  SenderType who = SenderType.user,
  Map<String, dynamic>? metadata,
}) => Message(
  id: id,
  spaceId: 'c1',
  conversationId: 'c1',
  senderId: who == SenderType.user ? 'user' : 'a1',
  senderType: who,
  content: id,
  messageType: who == SenderType.user
      ? MessageType.text
      : MessageType.agentTurn,
  metadata: metadata,
  createdAt: DateTime.utc(2026),
);

class _FakeMessaging implements MessagingRepository {
  _FakeMessaging(this.messages);

  final List<Message> messages;
  final List<
    ({String workspaceId, String spaceId, String messageId, bool inclusive})
  >
  reverts = [];
  int unreverts = 0;

  /// Workspace the unrevert was scoped to.
  String? unrevertWorkspaceId;

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
  }) async => List.of(messages);

  @override
  Future<List<String>> revertConversationTo(
    String workspaceId,
    String spaceId,
    String messageId, {
    bool inclusive = false,
  }) async {
    reverts.add((
      workspaceId: workspaceId,
      spaceId: spaceId,
      messageId: messageId,
      inclusive: inclusive,
    ));
    return ['b', 'c'];
  }

  @override
  Future<List<String>> unrevertConversation(
    String workspaceId,
    String spaceId,
  ) async {
    unrevertWorkspaceId = workspaceId;
    unreverts++;
    return ['b', 'c'];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');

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

class _FakeGit implements GitSnapshotPort {
  final List<({String path, String ref})> restored = [];

  @override
  Future<String?> capture(String worktreePath) async => 'cap';

  @override
  Future<void> restore(String worktreePath, String ref) async =>
      restored.add((path: worktreePath, ref: ref));
}

void main() {
  const ws = 'ws1';

  group('ConversationCheckpointCoordinator', () {
    test(
      'resolves the worktree from the space agent and restores it',
      () async {
        final messaging = _FakeMessaging(
          [
            _msg('a'),
            _msg(
              'b',
              who: SenderType.agent,
              metadata: {
                'snapshot': {'start': 'before-b', 'end': 'after-b'},
              },
            ),
            _msg('c'),
          ],
        );
        final git = _FakeGit();
        final coordinator = ConversationCheckpointCoordinator(
          messaging: messaging,
          worktreeOf: (_, _, _) async => '/repos/conv-1',
          git: git,
        );

        final outcome = await coordinator.revertTo(
          workspaceId: ws,
          spaceId: 'c1',
          messageId: 'b',
        );

        expect(outcome.affectedMessageIds, ['b', 'c']);
        expect(outcome.filesystemRestored, isTrue);
        expect(messaging.reverts.single.workspaceId, ws);
        expect(messaging.reverts.single.messageId, 'b');
        // The space's worktree; a kept turn restores to "end".
        expect(git.restored.single.path, '/repos/conv-1');
        expect(git.restored.single.ref, 'after-b');
      },
    );

    test("restores the space's own worktree", () async {
      final messaging = _FakeMessaging(
        [
          _msg(
            'b',
            who: SenderType.agent,
            metadata: {
              'snapshot': {'start': 'before-b', 'end': 'after-b'},
            },
          ),
        ],
      );
      final git = _FakeGit();
      final asked = <(String, String, String)>[];
      final coordinator = ConversationCheckpointCoordinator(
        messaging: messaging,
        worktreeOf: (ws, space, message) async {
          asked.add((ws, space, message));
          return '/repos/conv-2';
        },
        git: git,
      );

      await coordinator.revertTo(
        workspaceId: ws,
        spaceId: 'c1',
        messageId: 'b',
        inclusive: true,
      );
      // inclusive → restore to the pre-state ("start") in the reverted
      // turn's worktree.
      expect(asked, [(ws, 'c1', 'b')]);
      expect(git.restored.single.path, '/repos/conv-2');
      expect(git.restored.single.ref, 'before-b');
    });

    test(
      'falls back to transcript-only revert when no worktree resolves',
      () async {
        final messaging = _FakeMessaging(
          [_msg('a'), _msg('b', who: SenderType.agent)],
        );
        final git = _FakeGit();
        final coordinator = ConversationCheckpointCoordinator(
          messaging: messaging,
          worktreeOf: (_, _, _) async => null,
          git: git,
        );

        final outcome = await coordinator.revertTo(
          workspaceId: ws,
          spaceId: 'c1',
          messageId: 'a',
        );

        expect(outcome.affectedMessageIds, ['b', 'c']);
        expect(outcome.filesystemRestored, isFalse);
        expect(messaging.reverts.single.messageId, 'a');
        expect(git.restored, isEmpty);
      },
    );

    test(
      'unrevert restores the transcript only (no filesystem re-apply)',
      () async {
        final messaging = _FakeMessaging(const []);
        final git = _FakeGit();
        final coordinator = ConversationCheckpointCoordinator(
          messaging: messaging,
          worktreeOf: (_, _, _) async => null,
          git: git,
        );

        final outcome = await coordinator.unrevert(
          workspaceId: ws,
          spaceId: 'c1',
        );

        expect(outcome.affectedMessageIds, ['b', 'c']);
        expect(outcome.filesystemRestored, isFalse);
        expect(messaging.unreverts, 1);
        expect(messaging.unrevertWorkspaceId, ws);
        expect(git.restored, isEmpty);
      },
    );
  });
}
