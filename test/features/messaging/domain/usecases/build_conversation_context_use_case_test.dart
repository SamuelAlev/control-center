import 'dart:typed_data';

import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/ports/embedding_port.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_conversation_context_use_case.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_turn_retry_policy.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_context_history.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_outline_entry.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/message_page.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_kind.dart';
import 'package:flutter_test/flutter_test.dart';

Message _msg({
  required String id,
  required String senderId,
  required String content,
  MessageType type = MessageType.text,
  SenderType senderType = SenderType.user,
  bool compacted = false,
  Map<String, dynamic>? metadata,
  DateTime? createdAt,
}) => Message(
  id: id,
  spaceId: 'ch1',
  conversationId: 'c-main',
  senderId: senderId,
  senderType: senderType,
  content: content,
  messageType: type,
  metadata: metadata,
  compacted: compacted,
  createdAt: createdAt ?? DateTime(2026, 5, 21, 14, 0),
);

typedef _Embedded = ({Message message, Uint8List embedding});

class _FakeMessagingRepository implements MessagingRepository {
  _FakeMessagingRepository(this._messages, [this._embedded = const []]);

  // The steering queue's row writes: unused by the context builder under
  // test; present to satisfy the interface.
  @override
  Future<String> insertSteeringMessage({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String content,
    required String senderId,
    required Map<String, dynamic> metadata,
    String? id,
  }) => throw UnimplementedError();

  @override
  Future<void> deleteSteeringMessage(String workspaceId, String messageId) =>
      throw UnimplementedError();

  @override
  Future<void> archiveSpace(String workspaceId, String spaceId) async {}

  @override
  Future<void> unarchiveSpace(String workspaceId, String spaceId) async {}
  @override
  Future<List<String>?> spaceRepoSelection(
    String workspaceId,
    String spaceId,
  ) async => null;

  @override
  Future<Map<String, String>> spaceRepoBranches(
    String workspaceId,
    String spaceId,
  ) async => const {};

  @override
  Future<void> setSpaceRepos(
    String workspaceId,
    String spaceId,
    List<String>? repoIds,
  ) async {}

  /// Reads scoped to any other workspace see nothing: the workspace selects the
  /// database file, so a space id alone never reaches this history.
  static const workspaceId = 'ws-1';

  @override
  Future<List<Message>> getSpaceMessages(String workspaceId, String spaceId) =>
      getMessages(workspaceId, spaceId);

  @override
  Stream<List<Message>> watchSpaceMessages(
    String workspaceId,
    String spaceId,
  ) => const Stream.empty();

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async => null;

  @override
  Stream<({List<Message> messages, bool hasMore})> watchMessagesWindow(
    String workspaceId,
    String spaceId,
    String conversationId, {
    required int limit,
  }) => Stream.value((messages: const <Message>[], hasMore: false));

  @override
  Stream<({List<Message> messages, bool hasOlder, bool hasNewer})>
  watchMessagesRange(
    String workspaceId,
    String spaceId,
    String conversationId, {
    required String anchorId,
    required int before,
    required int after,
  }) => Stream.value((
    messages: const <Message>[],
    hasOlder: false,
    hasNewer: false,
  ));

  @override
  Future<List<ConversationOutlineEntry>> getConversationOutline(
    String workspaceId,
    String spaceId,
    String conversationId,
  ) async => const [];

  @override
  Stream<List<Space>> watchSpacesByWorkspace(String workspaceId) =>
      const Stream.empty();

  @override
  Future<Message?> getMessageById(String workspaceId, String messageId) async =>
      null;

  @override
  Future<MessagePage> getMessagePage(
    String workspaceId,
    String spaceId,
    String conversationId, {
    int limit = defaultMessagePageSize,
    String? cursor,
  }) async => MessagePage.empty;

  @override
  Future<List<String>> revertConversationTo(
    String workspaceId,
    String spaceId,
    String messageId, {
    bool inclusive = false,
  }) async => const [];

  @override
  Future<List<String>> unrevertConversation(
    String workspaceId,
    String spaceId,
  ) async => const [];
  final List<Message> _messages;
  final List<_Embedded> _embedded;

  @override
  Future<List<Message>> searchInSpace(
    String workspaceId,
    String spaceId,
    String query, {
    int limit = 20,
  }) async => const [];

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
  }) async => workspaceId == _FakeMessagingRepository.workspaceId
      ? _messages
      : const [];

  @override
  Future<List<({String messageId, Uint8List embedding})>>
  getConversationEmbeddings(String workspaceId, String conversationId) async =>
      workspaceId == _FakeMessagingRepository.workspaceId
      ? [
          for (final e in _embedded)
            if (e.message.conversationId == conversationId &&
                !e.message.compacted)
              (messageId: e.message.id, embedding: e.embedding),
        ]
      : const [];

  @override
  Future<List<Message>> getMessagesByIds(
    String workspaceId,
    List<String> ids,
  ) async {
    if (workspaceId != _FakeMessagingRepository.workspaceId) {
      return const [];
    }
    final wanted = ids.toSet();
    final pool = <String, Message>{
      for (final m in _messages) m.id: m,
      for (final e in _embedded) e.message.id: e.message,
    };
    return [for (final id in wanted) ?pool[id]];
  }

  @override
  Future<void> updateMessageEmbedding(
    String workspaceId,
    String messageId,
    Uint8List embedding,
  ) async {}

  @override
  Stream<List<Space>> watchSpaces() => const Stream.empty();

  @override
  Stream<List<SpaceParticipant>> watchParticipants(
    String workspaceId,
    String spaceId,
  ) => const Stream.empty();

  @override
  Stream<List<Message>> watchMessages(
    String workspaceId,
    String spaceId,
    String conversationId,
  ) => const Stream.empty();

  @override
  Future<Space> createSpace(
    String workspaceId,
    String name, {
    Mode mode = Mode.chat,
    String? pipelineRunId,
    String? createdByUserId,
    SpaceKind kind = SpaceKind.topic,
    List<String>? repoIds,
    Map<String, String>? repoBranches,
    bool isHidden = false,
  }) => throw UnimplementedError();

  @override
  Future<void> addParticipant(
    String workspaceId,
    String spaceId,
    String userId,
  ) async {}

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) async => true;

  @override
  Future<List<SpaceParticipant>> getParticipants(
    String workspaceId,
    String spaceId,
  ) async => [];

  @override
  Future<String> sendMessage({
    required String workspaceId,
    required String spaceId,
    required String content,
    required String senderId,
    required String senderType,
    String messageType = 'text',
    Map<String, dynamic>? metadata,
    String? id,
    String? conversationId,
  }) async {
    return '';
  }

  @override
  Future<void> updateMessage(
    String workspaceId,
    String messageId, {
    String? messageType,
    String? content,
    Map<String, dynamic>? metadata,
    String? idempotencyKey,
  }) async {}

  @override
  Future<void> markCompacted(String workspaceId, List<String> ids) async {}

  @override
  Future<void> deleteSpace(String workspaceId, String spaceId) async {}

  @override
  Future<void> updateSpaceName(
    String workspaceId,
    String spaceId,
    String name,
  ) async {}

  @override
  Future<void> clearSpaceMessages(String workspaceId, String spaceId) async {}

  @override
  Future<void> removeParticipant(
    String workspaceId,
    String spaceId,
    String userId,
  ) async {}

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

class _FakeEmbeddingPort implements EmbeddingPort {
  _FakeEmbeddingPort(this._vec) : isReady = true;
  final Float32List _vec;
  @override
  bool isReady;

  @override
  int get dimension => 384;

  @override
  Future<Float32List> embed(String text) async => _vec;

  @override
  Future<List<Float32List>> embedAll(List<String> texts) async => [
    for (final text in texts) await embed(text),
  ];
}

class _NotReadyEmbeddingPort implements EmbeddingPort {
  @override
  bool get isReady => false;

  @override
  int get dimension => 384;

  @override
  Future<Float32List> embed(String text) async => Float32List(384);

  @override
  Future<List<Float32List>> embedAll(List<String> texts) async => [
    for (final text in texts) await embed(text),
  ];
}

class _FakeConversationRepository implements ConversationRepository {
  _FakeConversationRepository(this._byId);

  final Map<String, Conversation> _byId;

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async => _byId[conversationId];

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

/// A messaging fake that serves history per conversation id (the thread is
/// empty; the parent stream holds the anchor message).
class _ThreadAwareMessagingRepository extends _FakeMessagingRepository {
  _ThreadAwareMessagingRepository(
    this._byConversation,
    this._anchor, [
    List<_Embedded> embedded = const [],
  ]) : super(const [], embedded);

  final Map<String, List<Message>> _byConversation;
  final Message _anchor;

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
  }) async => _byConversation[conversationId] ?? const [];

  @override
  Future<Message?> getMessageById(String workspaceId, String messageId) async =>
      messageId == _anchor.id ? _anchor : null;
}

void main() {
  group('buildConversationContextPure', () {
    test('returns empty string when all lists are empty', () {
      final result = buildConversationContextPure(
        spaceId: 'ch1',
        readerConversationId: 'main',
        messages: [],
        verbatimWindow: [],
        summaries: [],
        semanticHits: [],
      );
      expect(result, isEmpty);
    });

    test('renders verbatim window in chronological order', () {
      final msgs = [
        _msg(id: '1', senderId: 'user', content: 'Hello'),
        _msg(
          id: '2',
          senderId: 'main',
          content: 'Hi there',
          senderType: SenderType.agent,
        ),
      ];

      final result = buildConversationContextPure(
        spaceId: 'ch1',
        readerConversationId: 'main',
        messages: msgs,
        verbatimWindow: msgs,
        summaries: [],
        semanticHits: [],
      );

      expect(result, contains('## Conversation History'));
      expect(result, contains('### Recent messages'));
      expect(result, contains('[user ·'));
      expect(result, contains('Hello'));
      expect(result, contains('Hi there'));
    });

    test('uses "you" for self agent messages', () {
      final msgs = [
        _msg(
          id: '1',
          senderId: 'main',
          content: 'My response',
          senderType: SenderType.agent,
        ),
      ];

      final result = buildConversationContextPure(
        spaceId: 'ch1',
        readerConversationId: 'main',
        messages: msgs,
        verbatimWindow: msgs,
        summaries: [],
        semanticHits: [],
      );

      expect(result, contains('[you ·'));
      expect(result, isNot(contains('[main ·')));
    });

    test("names a checker's turn the checker", () {
      final msgs = [
        _msg(
          id: '1',
          senderId: 'main',
          content: 'Looks right',
          senderType: SenderType.agent,
          metadata: {runRoleMetadataKey: RunRole.checker.wire},
        ),
      ];

      final result = buildConversationContextPure(
        spaceId: 'ch1',
        readerConversationId: 'main',
        messages: msgs,
        verbatimWindow: msgs,
        summaries: [],
        semanticHits: [],
      );

      expect(result, contains('[checker ·'));
    });

    test('includes summaries section', () {
      final summary = _msg(
        id: 's1',
        senderId: 'system',
        content: '## Summary of earlier chat',
        type: MessageType.system,
        senderType: SenderType.agent,
        metadata: {'compacted': true},
      );

      final result = buildConversationContextPure(
        spaceId: 'ch1',
        readerConversationId: 'main',
        messages: [summary],
        verbatimWindow: [],
        summaries: [summary],
        semanticHits: [],
      );

      expect(result, contains('### Earlier (summary)'));
      expect(result, contains('Summary of earlier chat'));
    });

    test('includes semantic hits section', () {
      final hit = _msg(
        id: 'h1',
        senderId: 'user',
        content: 'Old relevant message',
      );

      final result = buildConversationContextPure(
        spaceId: 'ch1',
        readerConversationId: 'main',
        messages: [hit],
        verbatimWindow: [],
        summaries: [],
        semanticHits: [hit],
      );

      expect(result, contains('### Possibly relevant earlier messages'));
      expect(result, contains('Old relevant message'));
    });

    test('renders all three sections together', () {
      final summary = _msg(
        id: 's1',
        senderId: 'system',
        content: 'Summary text',
        type: MessageType.system,
        senderType: SenderType.agent,
        metadata: {'compacted': true},
      );
      final hit = _msg(id: 'h1', senderId: 'user', content: 'Relevant old');
      final recent = _msg(id: 'r1', senderId: 'user', content: 'Recent msg');

      final result = buildConversationContextPure(
        spaceId: 'ch1',
        readerConversationId: 'main',
        messages: [summary, hit, recent],
        verbatimWindow: [recent],
        summaries: [summary],
        semanticHits: [hit],
      );

      expect(result, contains('### Earlier (summary)'));
      expect(result, contains('### Possibly relevant earlier messages'));
      expect(result, contains('### Recent messages'));
    });
  });

  group('BuildConversationContextUseCase', () {
    group('who reads what', () {
      final rows = [
        _msg(
          id: 's1',
          senderId: 'system',
          content: 'EARLIER SUMMARY',
          type: MessageType.compaction,
          senderType: SenderType.system,
        ),
        _msg(id: 'u1', senderId: 'user', content: 'PERSON ASKS'),
        _msg(
          id: 'm1',
          senderId: 'c-main',
          content: 'AGENT ANSWERS',
          type: MessageType.agentTurn,
          senderType: SenderType.agent,
        ),
        _msg(
          id: 'b1',
          senderId: 'c-main',
          content: 'BRIEF FOR A CHILD',
          type: MessageType.agentMessage,
          senderType: SenderType.agent,
        ),
        _msg(
          id: 'b2',
          senderId: 'c-child',
          content: 'CHILD REPORTS',
          type: MessageType.agentMessage,
          senderType: SenderType.agent,
        ),
        _msg(
          id: 'k1',
          senderId: 'c-main',
          content: 'CHECKER CHECKS',
          type: MessageType.agentTurn,
          senderType: SenderType.agent,
          metadata: {runRoleMetadataKey: RunRole.checker.wire},
        ),
      ];

      Future<String> historyOf(RunRole role) =>
          BuildConversationContextUseCase(
            messagingRepository: _FakeMessagingRepository(rows),
          ).execute(
            workspaceId: _FakeMessagingRepository.workspaceId,
            conversationId: 'c-main',
            spaceId: 'ch1',
            readerRole: role,
            taskDescription: 'go',
            characterBudget: 100000,
          );

      test('the agent reads its conversation without agent messages', () async {
        final agent = await historyOf(RunRole.agent);
        expect(agent, contains('EARLIER SUMMARY'));
        expect(agent, contains('PERSON ASKS'));
        expect(agent, contains('] AGENT ANSWERS'));
        expect(agent, contains('[you ·'));
        expect(agent, contains('[checker ·'));
        for (final bus in ['BRIEF FOR A CHILD', 'CHILD REPORTS']) {
          expect(agent, isNot(contains(bus)));
        }
      });

      test("the checker reads its own turns as its own and the agent's as "
          "the assistant's", () async {
        final checker = await historyOf(RunRole.checker);
        expect(checker, contains('CHECKER CHECKS'));
        expect(checker, contains('[assistant ·'));
        expect(checker, isNot(contains('[checker ·')));
        expect(checker, isNot(contains('CHILD REPORTS')));
      });
    });

    test('returns empty for empty space', () async {
      final repo = _FakeMessagingRepository([]);
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
      );
      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'hello',
        characterBudget: 100000,
      );
      expect(result, isEmpty);
    });

    test('returns all messages verbatim when under budget', () async {
      final msgs = [
        _msg(id: '1', senderId: 'user', content: 'Hello'),
        // The conversation's agent signs its rows with the conversation id.
        _msg(
          id: '2',
          senderId: 'c-main',
          content: 'Hi',
          senderType: SenderType.agent,
        ),
      ];
      final repo = _FakeMessagingRepository(msgs);
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
      );
      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'hello',
        characterBudget: 100000,
      );
      expect(result, contains('Hello'));
      expect(result, contains('Hi'));
      expect(result, contains('[you ·'));
    });

    test('respects character budget for verbatim window', () async {
      final msgs = [
        _msg(id: '1', senderId: 'user', content: 'A' * 50),
        _msg(id: '2', senderId: 'user', content: 'B' * 50),
        _msg(id: '3', senderId: 'user', content: 'C' * 50),
      ];
      final repo = _FakeMessagingRepository(msgs);
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
      );
      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'test',
        characterBudget: 100,
      );

      expect(result, isNot(contains('A' * 50)));
      expect(result, contains('B' * 50));
      expect(result, contains('C' * 50));
    });

    test('always includes summaries regardless of budget', () async {
      final summary = _msg(
        id: 's1',
        senderId: 'system',
        content: 'Summary here',
        type: MessageType.compaction,
        senderType: SenderType.system,
      );
      final bigMsg = _msg(id: '2', senderId: 'user', content: 'X' * 200);

      final repo = _FakeMessagingRepository([summary, bigMsg]);
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
      );
      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'test',
        characterBudget: 10,
      );

      expect(result, contains('### Earlier (summary)'));
      expect(result, contains('Summary here'));
    });

    test('includes agent turn content in the verbatim window', () async {
      final msgs = [
        _msg(
          id: '1',
          senderId: 'main',
          content: 'My final answer',
          type: MessageType.agentTurn,
          senderType: SenderType.agent,
        ),
        _msg(id: '2', senderId: 'user', content: 'Hello'),
      ];
      final repo = _FakeMessagingRepository(msgs);
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
      );
      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'test',
        characterBudget: 100000,
      );

      expect(result, contains('My final answer'));
      expect(result, contains('Hello'));
    });

    test('degrades gracefully when embedding port is not ready', () async {
      final msgs = [_msg(id: '1', senderId: 'user', content: 'Hello')];
      final repo = _FakeMessagingRepository(msgs);
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
        embeddingPort: _NotReadyEmbeddingPort(),
      );
      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'hello',
        characterBudget: 100000,
      );
      expect(result, contains('Hello'));
      expect(result, isNot(contains('Possibly relevant')));
    });

    test('pulls semantic hits from embedded archive', () async {
      final oldMsg = _msg(
        id: 'old1',
        senderId: 'user',
        content: 'My name is Sam',
        createdAt: DateTime(2026, 5, 1),
      );
      final recentMsg = _msg(
        id: 'new1',
        senderId: 'user',
        content: 'What is my name?',
        createdAt: DateTime(2026, 5, 21),
      );

      final queryVec = Float32List(384);
      queryVec[0] = 1.0;

      final oldVec = Float32List(384);
      oldVec[0] = 0.95;

      final embedded = [
        (message: oldMsg, embedding: Uint8List.view(oldVec.buffer)),
      ];

      final repo = _FakeMessagingRepository([oldMsg, recentMsg], embedded);
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
        embeddingPort: _FakeEmbeddingPort(queryVec),
      );

      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'What is my name?',
        characterBudget: 5,
      );

      expect(result, contains('Possibly relevant'));
      expect(result, contains('My name is Sam'));
    });

    test('skips compacted messages from verbatim window', () async {
      final msgs = [
        _msg(id: '1', senderId: 'user', content: 'Old', compacted: true),
        _msg(id: '2', senderId: 'user', content: 'New'),
      ];
      final repo = _FakeMessagingRepository(msgs);
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
      );
      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'test',
        characterBudget: 100000,
      );

      expect(result, isNot(contains('Old')));
      expect(result, contains('New'));
    });

    test('skips system messages that are not compaction summaries', () async {
      final msgs = [
        _msg(
          id: '1',
          senderId: 'system',
          content: 'Agent joined',
          type: MessageType.system,
          senderType: SenderType.agent,
        ),
        _msg(id: '2', senderId: 'user', content: 'Hello'),
      ];
      final repo = _FakeMessagingRepository(msgs);
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
      );
      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'test',
        characterBudget: 100000,
      );

      expect(result, isNot(contains('Agent joined')));
      expect(result, contains('Hello'));
    });
  });

  group('thread anchoring', () {
    test(
      'a fresh thread seeds with the anchor line first, parent history absent',
      () async {
        final anchor = _msg(
          id: 'p1',
          senderId: 'scout',
          content: 'do the thing',
          senderType: SenderType.agent,
        );
        final parentConv = Conversation(
          id: 'c-main',
          workspaceId: 'ws-1',
          spaceId: 'ch1',
          title: 'Main chat',
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        );
        final threadConv = Conversation(
          id: 't1',
          workspaceId: 'ws-1',
          spaceId: 'ch1',
          title: 'Fix it',
          anchorMessageId: 'p1',
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        );
        final repo = _ThreadAwareMessagingRepository({
          'c-main': [anchor],
          't1': const <Message>[],
        }, anchor);
        final useCase = BuildConversationContextUseCase(
          messagingRepository: repo,
          conversationRepository: _FakeConversationRepository({
            'c-main': parentConv,
            't1': threadConv,
          }),
        );

        final result = await useCase.execute(
          workspaceId: 'ws-1',
          spaceId: 'ch1',
          taskDescription: 'fix',
          characterBudget: 100000,
          conversationId: 't1',
        );

        // The anchor's author is another conversation's agent: the
        // assistant, never a name the model would not know.
        expect(result, 'Replying to assistant in "Main chat": do the thing');
      },
    );

    test('semantic retrieval never reaches into the parent stream', () async {
      final anchor = _msg(
        id: 'p1',
        senderId: 'scout',
        content: 'do the thing',
        senderType: SenderType.agent,
      );
      // A message in the PARENT conversation, embedded and a near-perfect
      // match for the task description. Embeddings are stored per space, so
      // an unscoped semantic read would surface it inside the thread — which
      // is exactly the parent history the anchor seed exists to replace.
      final parentArchive = Message(
        id: 'p0',
        spaceId: 'ch1',
        conversationId: 'c-main',
        senderId: 'user',
        senderType: SenderType.user,
        content: 'PARENT SECRET',
        messageType: MessageType.text,
        createdAt: DateTime(2026, 5, 21, 13),
      );
      final parentConv = Conversation(
        id: 'c-main',
        workspaceId: 'ws-1',
        spaceId: 'ch1',
        title: 'Main chat',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      );
      final threadConv = Conversation(
        id: 't1',
        workspaceId: 'ws-1',
        spaceId: 'ch1',
        title: 'Fix it',
        anchorMessageId: 'p1',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      );

      final queryVec = Float32List(384);
      queryVec[0] = 1.0;
      final archiveVec = Float32List(384);
      archiveVec[0] = 0.99;

      final repo = _ThreadAwareMessagingRepository(
        {
          'c-main': [anchor, parentArchive],
          't1': const <Message>[],
        },
        anchor,
        [
          (
            message: parentArchive,
            embedding: Uint8List.view(archiveVec.buffer),
          ),
        ],
      );
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
        conversationRepository: _FakeConversationRepository({
          'c-main': parentConv,
          't1': threadConv,
        }),
        embeddingPort: _FakeEmbeddingPort(queryVec),
      );

      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        spaceId: 'ch1',
        taskDescription: 'do the thing',
        characterBudget: 100000,
        conversationId: 't1',
      );

      expect(result, isNot(contains('PARENT SECRET')));
      expect(result, contains('Replying to assistant'));
    });

    test('semantic hits never come from a sibling conversation', () async {
      // Embeddings are stored per space. A run in one conversation recalled
      // messages of another: work it was never part of.
      final sibling = _msg(
        id: 'sib1',
        senderId: 'user',
        content: 'SIBLING WORK',
        createdAt: DateTime(2026, 5, 1),
      ).copyWith(conversationId: 'c-other');
      final own = _msg(
        id: 'own1',
        senderId: 'user',
        content: 'OWN OLD NOTE',
        createdAt: DateTime(2026, 5, 1),
      );
      final vec = Float32List(384)..[0] = 1.0;
      final repo = _FakeMessagingRepository(
        [_msg(id: 'new1', senderId: 'user', content: 'What now?')],
        [
          for (final m in [sibling, own])
            (message: m, embedding: Uint8List.view(vec.buffer)),
        ],
      );
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
        embeddingPort: _FakeEmbeddingPort(vec),
      );

      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        spaceId: 'ch1',
        conversationId: 'c-main',
        taskDescription: 'What now?',
        characterBudget: 100000,
      );

      expect(result, contains('OWN OLD NOTE'));
      expect(result, isNot(contains('SIBLING WORK')));
    });

    test(
      'the paged history is asked for the run\'s own conversation',
      () async {
        final asked = <String>[];
        final useCase = BuildConversationContextUseCase(
          messagingRepository: _FakeMessagingRepository(const []),
          contextHistory:
              ({
                required String workspaceId,
                required String spaceId,
                required String conversationId,
                required int characterBudget,
              }) async {
                asked.add(conversationId);
                return const ConversationContextHistory(
                  messages: [],
                  summaries: [],
                  lastAgentTurn: null,
                );
              },
        );

        await useCase.execute(
          workspaceId: _FakeMessagingRepository.workspaceId,
          spaceId: 'ch1',
          conversationId: 'c-side',
          taskDescription: 'go',
          characterBudget: 250,
        );

        expect(asked, ['c-side']);
      },
    );

    test('an entry keeps its key as its message ages, and loses it on an '
        'edit', () {
      // The rendered line carries a relative time ("5m ago", "2h ago"). A key
      // built from the line changed as the message aged, so every resumed
      // session was sent the whole window again.
      List<String> keysOf(Message m) => buildConversationContextParts(
        spaceId: 'ch1',
        readerConversationId: 'main',
        messages: [m],
        verbatimWindow: [m],
        summaries: const [],
        semanticHits: [m],
      ).entries.map((e) => e.key).toList();

      final now = DateTime.now();
      final fresh = _msg(
        id: 'm1',
        senderId: 'user',
        content: 'Hello',
        createdAt: now.subtract(const Duration(minutes: 5)),
      );
      final aged = fresh.copyWith(
        createdAt: now.subtract(const Duration(hours: 3)),
      );

      expect(keysOf(aged), keysOf(fresh));
      expect(keysOf(fresh), hasLength(2));
      expect(
        keysOf(fresh.copyWith(content: 'Hello, edited')),
        everyElement(isNot(isIn(keysOf(fresh)))),
      );
    });

    test('paged history keeps summaries and the last turn digest', () async {
      final repo = _FakeMessagingRepository(const []);
      var loadedBudget = -1;
      final useCase = BuildConversationContextUseCase(
        messagingRepository: repo,
        contextHistory:
            ({
              required String workspaceId,
              required String spaceId,
              String? conversationId,
              required int characterBudget,
            }) async {
              loadedBudget = characterBudget;
              return ConversationContextHistory(
                messages: [
                  _msg(id: 'u1', senderId: 'user', content: 'recent question'),
                ],
                summaries: [
                  _msg(
                    id: 'sum',
                    senderId: 'agent',
                    senderType: SenderType.agent,
                    content: 'EARLIER SUMMARY',
                    type: MessageType.compaction,
                  ),
                ],
                lastAgentTurn: _msg(
                  id: 'turn',
                  senderId: 'main',
                  senderType: SenderType.agent,
                  content: 'did it',
                  type: MessageType.agentTurn,
                  metadata: {
                    'segments': [
                      {
                        'type': 'tool',
                        'toolName': 'Read',
                        'toolCallId': '1',
                        'ts': 0,
                      },
                    ],
                  },
                ),
              );
            },
      );
      final result = await useCase.execute(
        workspaceId: _FakeMessagingRepository.workspaceId,
        conversationId: 'c-main',
        spaceId: 'ch1',
        taskDescription: 'go',
        characterBudget: 250,
      );
      expect(loadedBudget, 250);
      expect(result, contains('EARLIER SUMMARY'));
      expect(result, contains('recent question'));
      expect(result, contains('Tools used: Read'));
    });
  });
}
