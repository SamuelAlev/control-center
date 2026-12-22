import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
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

  /// An open space.
  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async =>
      Space(
        id: spaceId,
        workspaceId: workspaceId,
        name: spaceId,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Conversations implements ConversationRepository {
  final List<Conversation> rows = [];

  @override
  Future<List<Conversation>> listForSpace({
    required String workspaceId,
    required String spaceId,
    bool rootsOnly = false,
  }) async => rows.where((c) => c.spaceId == spaceId).toList();

  @override
  Future<Conversation> create({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    required RunSettings? runSettings,
    required String? instructions,
    required List<String>? skills,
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
      runSettings: runSettings,
      instructions: instructions,
      skills: skills,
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
  Future<void> setRunSettings({
    required String workspaceId,
    required String conversationId,
    required RunSettings? runSettings,
  }) async {
    final i = rows.indexWhere((c) => c.id == conversationId);
    rows[i] = rows[i].copyWith(
      runSettings: runSettings,
      removeRunSettings: runSettings == null,
    );
  }

  @override
  Future<void> setAgentDefinition({
    required String workspaceId,
    required String conversationId,
    required String? instructions,
    required List<String>? skills,
  }) async {
    final i = rows.indexWhere((c) => c.id == conversationId);
    rows[i] = rows[i].copyWith(
      instructions: instructions,
      removeInstructions: instructions == null,
      skills: skills,
      removeSkills: skills == null,
    );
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

  Future<String?> open(
    String title,
    Mode mode, {
    bool reuse = false,
    RunSettings? settings,
    String? instructions,
    List<String>? skills,
  }) => service.createConversation(
    workspaceId: 'ws-1',
    spaceId: 'space-1',
    title: title,
    mode: mode,
    runSettings: settings,
    instructions: instructions,
    skills: skills,
    reuseExisting: reuse,
  );

  Conversation row(String? id) =>
      conversations.rows.firstWhere((c) => c.id == id);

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

  group("a conversation's agent", () {
    final sonnet = RunSettings(
      adapterId: 'claude-code',
      modelId: 'sonnet',
      effort: 'high',
    );
    final gpt = RunSettings(adapterId: 'codex', modelId: 'gpt-5');

    test('is written when the conversation is opened', () async {
      final id = await open(
        'Review',
        Mode.review,
        settings: sonnet,
        instructions: 'Check the tests.',
        skills: const ['testing', 'repo:r1:deploy'],
      );

      expect(row(id).runSettings, sonnet);
      expect(row(id).instructions, 'Check the tests.');
      expect(row(id).skills, ['testing', 'repo:r1:deploy']);
    });

    test('is rewritten when a stream is reused by title', () async {
      final first = await open(
        'Review',
        Mode.review,
        reuse: true,
        settings: sonnet,
        instructions: 'Old brief.',
        skills: const ['testing'],
      );

      final again = await open(
        'review',
        Mode.review,
        reuse: true,
        settings: gpt,
        instructions: 'New brief.',
        skills: const ['deploy'],
      );

      expect(again, first);
      expect(row(first).runSettings, gpt);
      expect(row(first).instructions, 'New brief.');
      expect(row(first).skills, ['deploy']);
    });

    test('a reuse naming nothing clears what the stream had', () async {
      final first = await open(
        'Review',
        Mode.review,
        reuse: true,
        settings: sonnet,
        instructions: 'Old brief.',
        skills: const ['testing'],
      );

      await open('Review', Mode.review, reuse: true);

      expect(row(first).runSettings, isNull);
      expect(row(first).instructions, isNull);
      expect(row(first).skills, isNull);
    });
  });
}
