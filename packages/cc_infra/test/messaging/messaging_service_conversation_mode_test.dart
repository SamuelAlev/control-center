import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_infra/src/dispatch/agent_dispatch_service.dart';
import 'package:cc_infra/src/messaging/agent_stream_processor.dart';
import 'package:cc_infra/src/messaging/messaging_service.dart';
import 'package:test/test.dart';

class _Spaces implements MessagingRepository {
  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) async =>
      spaceId == 'space-1';

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Conversations implements ConversationRepository {
  final List<Conversation> rows = [];

  @override
  Future<List<Conversation>> listForSpace({
    required String workspaceId,
    required String spaceId,
  }) async => rows.where((c) => c.spaceId == spaceId).toList();

  @override
  Future<Conversation> create({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    String? anchorMessageId,
    String? createdByPrincipalId,
  }) async {
    final now = DateTime.utc(2026);
    final row = Conversation(
      id: 'conv-${rows.length + 1}',
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      mode: mode,
      createdAt: now,
      updatedAt: now,
    );
    rows.add(row);
    return row;
  }

  @override
  Future<void> setMode({
    required String workspaceId,
    required String conversationId,
    required Mode mode,
  }) async {
    final i = rows.indexWhere((c) => c.id == conversationId);
    rows[i] = rows[i].copyWith(mode: mode);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeDispatch implements AgentDispatchService {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeStreamProcessor implements AgentStreamProcessor {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  late _Conversations conversations;
  late MessagingService service;

  setUp(() {
    conversations = _Conversations();
    service = MessagingService(
      _Spaces(),
      conversationRepo: conversations,
      agentDispatchService: _FakeDispatch(),
      streamRegistry: ActiveStreamRegistry(),
      streamProcessor: _FakeStreamProcessor(),
    );
  });

  Future<String?> open(String title, Mode mode, {bool reuse = false}) =>
      service.createConversation(
        workspaceId: 'ws-1',
        spaceId: 'space-1',
        title: title,
        mode: mode,
        reuseExisting: reuse,
      );

  test('a conversation is opened in the mode its caller names, beside one in '
      'another mode', () async {
    final review = await open('Engineer review', Mode.review);
    final fix = await open('Fix: api.ts', Mode.chat);

    expect(
      conversations.rows.firstWhere((c) => c.id == review).mode,
      Mode.review,
    );
    expect(conversations.rows.firstWhere((c) => c.id == fix).mode, Mode.chat);
  });

  test('a stream reused by title is set back to the caller\'s mode', () async {
    // A person switched the reviewer's stream to agent mode; the next review
    // run reuses the stream by title and must find it read-only again.
    final first = await open('Engineer review', Mode.review, reuse: true);
    await conversations.setMode(
      workspaceId: 'ws-1',
      conversationId: first!,
      mode: Mode.chat,
    );

    final again = await open('engineer review ', Mode.review, reuse: true);

    expect(again, first);
    expect(conversations.rows.single.mode, Mode.review);
  });

  test('a space that does not exist opens nothing', () async {
    expect(
      await service.createConversation(
        workspaceId: 'ws-1',
        spaceId: 'gone',
        title: 'Engineer review',
        mode: Mode.review,
      ),
      isNull,
    );
    expect(conversations.rows, isEmpty);
  });
}
