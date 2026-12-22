import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart'
    show PromptConversationProvenance;
import 'package:cc_domain/features/dispatch/domain/usecases/build_conversation_context_use_case.dart';
import 'package:flutter_test/flutter_test.dart';

/// Helper to create a [Message] with minimal fields.
Message _msg({
  required String id,
  required String senderId,
  required String content,
  SenderType senderType = SenderType.user,
  DateTime? createdAt,
}) => Message(
  id: id,
  spaceId: 'ch1',
  conversationId: 'ch1',
  senderId: senderId,
  senderType: senderType,
  messageType: MessageType.text,
  content: content,
  createdAt: createdAt ?? DateTime(2025, 6, 1, 12, 0),
);

void main() {
  group('buildConversationContextPure', () {
    const spaceId = 'ch1';
    const selfHandle = 'main';

    test('returns empty string when all lists empty', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [],
        summaries: [],
        semanticHits: [],
      );
      expect(result, '');
    });

    test('includes summaries section', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [],
        summaries: [
          _msg(id: 's1', senderId: 'user', content: 'Summary of earlier work'),
        ],
        semanticHits: [],
      );
      expect(result, contains('### Earlier (summary)'));
      expect(result, contains('Summary of earlier work'));
      expect(result, startsWith('## Conversation History'));
    });

    test('multiple summaries', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [],
        summaries: [
          _msg(id: 's1', senderId: 'user', content: 'First summary'),
          _msg(id: 's2', senderId: 'user', content: 'Second summary'),
        ],
        semanticHits: [],
      );
      expect(result, contains('First summary'));
      expect(result, contains('Second summary'));
    });

    test('includes semantic hits section', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [],
        summaries: [],
        semanticHits: [
          _msg(id: 'h1', senderId: 'user', content: 'Relevant old message'),
        ],
      );
      expect(result, contains('### Possibly relevant earlier messages'));
      expect(result, contains('Relevant old message'));
    });

    test('includes verbatim window section', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [
          _msg(id: 'v1', senderId: 'user', content: 'Latest message'),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect(result, contains('### Recent messages'));
      expect(result, contains('Latest message'));
    });

    test('labels self as "you"', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [
          _msg(
            id: 'v1',
            senderId: selfHandle,
            senderType: SenderType.agent,
            content: 'I will help',
          ),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect(result, contains('[you ·'));
    });

    test('labels user messages as "user"', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [
          _msg(
            id: 'v1',
            senderId: 'someone',
            senderType: SenderType.user,
            content: 'Hello',
          ),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect(result, contains('[user ·'));
    });

    test('reads as its own only the agent rows its conversation wrote; an '
        "agent row another conversation's id signs is someone else's", () {
      final parts = buildConversationContextParts(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [
          for (final (i, sender) in [
            selfHandle,
            'conv-sibling',
            'run-0b9e3c5e',
          ].indexed)
            _msg(
              id: 'v$i',
              senderId: sender,
              senderType: SenderType.agent,
              content: 'Hi',
            ),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect('[you ·'.allMatches(parts.text), hasLength(1));
      expect('[assistant ·'.allMatches(parts.text), hasLength(2));
      expect(
        [for (final e in parts.entries) e.provenance],
        [
          PromptConversationProvenance.self,
          PromptConversationProvenance.other,
          PromptConversationProvenance.other,
        ],
      );
    });

    test('includes just now for very recent messages', () {
      final now = DateTime.now();
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [
          _msg(id: 'v1', senderId: 'user', content: 'x', createdAt: now),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect(result, contains('just now'));
    });

    test('includes minutes-ago format', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [
          _msg(
            id: 'v1',
            senderId: 'user',
            content: 'x',
            createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
          ),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect(result, contains('30m ago'));
    });

    test('includes hours-ago format', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [
          _msg(
            id: 'v1',
            senderId: 'user',
            content: 'x',
            createdAt: DateTime.now().subtract(const Duration(hours: 3)),
          ),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect(result, contains('3h ago'));
    });

    test('includes date-time format for old messages', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [
          _msg(
            id: 'v1',
            senderId: 'user',
            content: 'x',
            createdAt: DateTime(2024, 1, 15, 9, 30),
          ),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect(result, contains('2024-01-15 09:30'));
    });

    test('all three sections appear together', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [_msg(id: 'v1', senderId: 'user', content: 'Recent')],
        summaries: [_msg(id: 's1', senderId: 'user', content: 'Summary')],
        semanticHits: [
          _msg(id: 'h1', senderId: 'user', content: 'Old relevant'),
        ],
      );
      expect(result, contains('### Earlier (summary)'));
      expect(result, contains('### Possibly relevant earlier messages'));
      expect(result, contains('### Recent messages'));
      expect(result, contains('Recent'));
      expect(result, contains('Summary'));
      expect(result, contains('Old relevant'));
    });

    test('trims trailing whitespace from content', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [],
        verbatimWindow: [
          _msg(id: 'v1', senderId: 'user', content: 'Hello   \n  '),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect(result, contains('Hello'));
    });

    test('messages list is unused but accepted', () {
      final result = buildConversationContextPure(
        spaceId: spaceId,
        readerConversationId: selfHandle,
        messages: [_msg(id: 'm1', senderId: 'user', content: 'raw message')],
        verbatimWindow: [
          _msg(id: 'v1', senderId: 'user', content: 'in window'),
        ],
        summaries: [],
        semanticHits: [],
      );
      expect(result, contains('in window'));
    });
  });
}
