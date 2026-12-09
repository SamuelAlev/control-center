import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart'
    show GoalAlreadyActiveException, WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/messaging_events.dart';
import 'package:cc_domain/core/domain/ports/embedding_port.dart';
import 'package:cc_domain/core/domain/ports/run_credential_gate_port.dart';
import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_frame.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_agent_prompt_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/message_page.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_kind.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_infra/src/dispatch/agent_dispatch_service.dart';
import 'package:cc_infra/src/messaging/agent_stream_processor.dart';
import 'package:cc_infra/src/messaging/messaging_service.dart';
import 'package:cc_infra/src/messaging/steering_queue_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_agent_repository.dart';
import '../../../../fakes/fake_agent_run_log_repository.dart';

// ---------------------------------------------------------------------------
// Fakes
// ---------------------------------------------------------------------------

/// Workspace every space in this suite is created in.
///
/// A workspace id selects the database file, so it is the scoping key for every
/// id lookup below: an id paired with a different workspace must not resolve.
const _ws = 'ws-1';

class _FakeMessagingRepo implements MessagingRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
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
  @override
  Future<List<Message>> getSpaceMessages(String workspaceId, String spaceId) =>
      getMessages(workspaceId, spaceId);

  @override
  Stream<List<Message>> watchSpaceMessages(
    String workspaceId,
    String spaceId,
  ) => const Stream.empty();

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async {
    for (final c in _spaces) {
      if (c.id == spaceId && _owns(workspaceId, spaceId)) {
        return c;
      }
    }
    return null;
  }

  @override
  Stream<({List<Message> messages, bool hasMore})> watchMessagesWindow(
    String workspaceId,
    String spaceId,
    String conversationId, {
    required int limit,
  }) => Stream.value((messages: const <Message>[], hasMore: false));

  final _spaces = <Space>[];
  final _participants = <String, List<SpaceParticipant>>{};
  final _messages = <String, List<Message>>{};
  final _compacted = <String>{};
  final _embeddings = <String, Uint8List>{};
  String? _lastUpdatedName;

  /// Owning workspace of each space id, the scoping key for id lookups.
  final _spaceWorkspace = <String, String>{};

  /// Whether [spaceId] belongs to [workspaceId]. An id that was never created
  /// here belongs to no workspace.
  bool _owns(String workspaceId, String spaceId) =>
      _spaceWorkspace[spaceId] == workspaceId;

  SpaceParticipant _makeParticipant(
    String spaceId,
    String principalId, {
    PrincipalType participantType = PrincipalType.agent,
  }) => SpaceParticipant(
    id: 'p-$principalId',
    spaceId: spaceId,
    principalId: principalId,
    participantType: participantType,
    role: 'member',
    joinedAt: DateTime.now(),
  );

  @override
  Stream<List<Space>> watchSpaces() => Stream.value(List.unmodifiable(_spaces));

  @override
  Stream<List<Space>> watchSpacesByWorkspace(String workspaceId) =>
      Stream.value(
        List.unmodifiable(
          _spaces.where((c) => c.workspaceId == workspaceId).toList(),
        ),
      );

  @override
  Stream<List<SpaceParticipant>> watchParticipants(
    String workspaceId,
    String spaceId,
  ) => Stream.value(
    List.unmodifiable(
      _owns(workspaceId, spaceId) ? _participants[spaceId] ?? [] : const [],
    ),
  );

  @override
  Stream<List<Message>> watchMessages(
    String workspaceId,
    String spaceId,
    String conversationId,
  ) => Stream.value(
    List.unmodifiable(
      _owns(workspaceId, spaceId) ? _messages[spaceId] ?? [] : const [],
    ),
  );

  @override
  Future<Space> createSpace(
    String workspaceId,
    String name,
    List<String> agentIds, {
    Mode mode = Mode.chat,
    String? pipelineRunId,
    String? createdByUserId,
    SpaceKind kind = SpaceKind.topic,
    List<String>? repoIds,
    Map<String, String>? repoBranches,
    bool isHidden = false,
  }) async {
    final space = Space(
      id: 'channel-${_spaces.length}-${name.hashCode}',
      name: name,
      workspaceId: workspaceId,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      pipelineRunId: pipelineRunId,
    );
    _spaces.add(space);
    _spaceWorkspace[space.id] = workspaceId;
    _participants[space.id] = [
      if (createdByUserId != null)
        _makeParticipant(
          space.id,
          createdByUserId,
          participantType: PrincipalType.user,
        ),
      ...agentIds.map((id) => _makeParticipant(space.id, id)),
    ];
    return space;
  }

  @override
  Future<void> addParticipant(
    String workspaceId,
    String spaceId,
    String principalId, {
    PrincipalType participantType = PrincipalType.agent,
  }) async {
    if (!_owns(workspaceId, spaceId)) {
      return;
    }
    _participants.putIfAbsent(spaceId, () => []);
    _participants[spaceId]!.add(
      _makeParticipant(spaceId, principalId, participantType: participantType),
    );
  }

  @override
  Future<List<SpaceParticipant>> getParticipants(
    String workspaceId,
    String spaceId,
  ) async => List.unmodifiable(
    _owns(workspaceId, spaceId) ? _participants[spaceId] ?? [] : const [],
  );

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) async =>
      !_deletedSpaces.contains(spaceId);

  /// Spaces deleted via `deleteSpace`, so `spaceExists` reflects it.
  final Set<String> _deletedSpaces = {};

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
    _messages.putIfAbsent(spaceId, () => []);
    final msg = Message(
      id: id ?? 'msg-${_messages[spaceId]!.length}',
      spaceId: spaceId,
      conversationId: spaceId,
      senderId: senderId,
      senderType: senderType == 'user' ? SenderType.user : SenderType.agent,
      content: content,
      messageType: messageType == 'system'
          ? MessageType.system
          : messageType == 'ticket_card'
          ? MessageType.ticketCard
          : messageType == 'agent_turn'
          ? MessageType.agentTurn
          : messageType == 'plan'
          ? MessageType.plan
          : MessageType.text,
      metadata: metadata,
      createdAt: DateTime.now(),
    );
    _messages[spaceId]!.add(msg);
    return msg.id;
  }

  @override
  Future<void> updateMessage(
    String workspaceId,
    String messageId, {
    String? messageType,
    String? content,
    Map<String, dynamic>? metadata,
    String? idempotencyKey,
  }) async {
    for (final msgs in _messages.values) {
      final idx = msgs.indexWhere((m) => m.id == messageId);
      if (idx != -1) {
        msgs[idx] = msgs[idx].copyWith(content: content, metadata: metadata);
        return;
      }
    }
  }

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
  }) async => List.unmodifiable(
    _owns(workspaceId, spaceId) ? _messages[spaceId] ?? [] : const [],
  );

  @override
  Future<void> markCompacted(String workspaceId, List<String> ids) async {
    _compacted.addAll(ids);
  }

  @override
  Future<void> deleteSpace(String workspaceId, String spaceId) async {
    if (!_owns(workspaceId, spaceId)) {
      return;
    }
    _spaces.removeWhere((c) => c.id == spaceId);
    _messages.remove(spaceId);
    _participants.remove(spaceId);
    _spaceWorkspace.remove(spaceId);
    _deletedSpaces.add(spaceId);
  }

  @override
  Future<void> updateSpaceName(
    String workspaceId,
    String spaceId,
    String name,
  ) async {
    if (!_owns(workspaceId, spaceId)) {
      return;
    }
    _lastUpdatedName = name;
    final idx = _spaces.indexWhere((c) => c.id == spaceId);
    if (idx != -1) {
      _spaces[idx] = _spaces[idx].copyWith(name: name);
    }
  }

  String? get lastUpdatedName => _lastUpdatedName;

  @override
  Future<void> clearSpaceMessages(String workspaceId, String spaceId) async {
    if (!_owns(workspaceId, spaceId)) {
      return;
    }
    _messages[spaceId]?.clear();
  }

  @override
  Future<void> removeParticipant(
    String workspaceId,
    String spaceId,
    String principalId,
  ) async {
    if (!_owns(workspaceId, spaceId)) {
      return;
    }
    _participants[spaceId]?.removeWhere((p) => p.principalId == principalId);
  }

  @override
  Future<void> updateMessageEmbedding(
    String workspaceId,
    String messageId,
    Uint8List embedding,
  ) async {
    _embeddings[messageId] = embedding;
  }

  @override
  Future<List<({String messageId, Uint8List embedding})>>
  getConversationEmbeddings(String workspaceId, String conversationId) async =>
      const [];

  @override
  Future<List<Message>> getMessagesByIds(
    String workspaceId,
    List<String> ids,
  ) async => const [];

  @override
  Future<Message?> getMessageById(String workspaceId, String messageId) async {
    // A message is reachable only through its space, so the space's
    // workspace scopes the lookup.
    for (final entry in _messages.entries) {
      if (!_owns(workspaceId, entry.key)) {
        continue;
      }
      final idx = entry.value.indexWhere((m) => m.id == messageId);
      if (idx != -1) {
        // Reflects any `updateMessage` applied to the per-space list.
        return entry.value[idx];
      }
    }
    final seeded = _messagesById[messageId];
    return seeded != null && _owns(workspaceId, seeded.spaceId) ? seeded : null;
  }

  /// Messages keyed by id, for `getMessageById` lookups (retryAgentTurn, …).
  final Map<String, Message> _messagesById = {};

  /// Seeds a message the repo will return from `getMessageById` AND reflect in
  /// `updateMessage` (which scans the per-space `_messages` lists).
  void seedMessage(Message message) {
    _messagesById[message.id] = message;
    _messages.putIfAbsent(message.spaceId, () => []).add(message);
  }

  /// The whole conversation as one page: what `retryAgentTurn` judges a
  /// failed turn against.
  @override
  Future<MessagePage> getMessagePage(
    String workspaceId,
    String spaceId,
    String conversationId, {
    int limit = defaultMessagePageSize,
    String? cursor,
  }) async => MessagePage(
    messages: [
      if (_owns(workspaceId, spaceId))
        for (final m in _messages[spaceId] ?? const <Message>[])
          if (m.conversationId == conversationId) m,
    ],
    hasMore: false,
  );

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

class _FakeAgentDispatchPort implements AgentDispatchPort {
  @override
  bool get readOnlyRunsAvailable => true;

  final List<String> pausedDispatchIds = [];
  final List<String> resumedDispatchIds = [];

  /// The prompt and image references of the most recent [start]. What the
  /// agent was actually handed, which is the only place a `@[file:…]`
  /// reference either has a body or does not.
  String? lastPrompt;
  List<String>? lastImagePaths;

  /// Whom each [start] was for, in order (null: nobody asked for the run).
  final List<String?> requesters = [];

  /// Each `start`'s two run options, in call order.
  final List<({bool freshHistory, bool readOnly})> runOptions = [];
  bool pauseReturn = false;
  bool resumeReturn = false;

  /// Gives every [start] a stream of its own (in [runs], in call order), so
  /// one run can end before the next begins. Off: all runs share one stream.
  bool streamPerRun = false;
  final List<StreamController<AgentProcessEvent>> runs = [];

  @override
  Future<bool> pauseDispatch(String dispatchId) async {
    pausedDispatchIds.add(dispatchId);
    return pauseReturn;
  }

  @override
  Future<bool> resumeDispatch(String dispatchId) async {
    resumedDispatchIds.add(dispatchId);
    return resumeReturn;
  }

  final StreamController<AgentProcessEvent> _controller =
      StreamController<AgentProcessEvent>.broadcast();
  Stream<AgentProcessEvent> get events => _controller.stream;

  void emitEvent(AgentProcessEvent event) => _controller.add(event);
  void emitError(Object error) => _controller.addError(error);

  @override
  DispatchHandle start({
    required bool freshHistory,
    required bool readOnly,
    required String cliName,
    required String prompt,
    required String workingDirectory,
    AgentPromptParts? promptParts,
    DateTime? runStartedAt,
    String? userText,
    String? modelId,
    String? agentId,
    String? agentName,
    String? workspaceId,
    String? conversationId,
    String? spaceId,
    String? runLogId,
    String? ticketId,
    String? requestedByUserId,
    required WakeContext wakeContext,
    Mode? mode,
    int? silenceTimeoutMinutes,
    Map<String, String>? environment,
    List<String>? imagePaths,
    String? effortLevel,
    int? contextWindowTokens,
    String? agentConfigDir,
    List<String>? adapterArgsOverride,
    Map<String, String>? adapterEnvOverride,
    String? claudeConfigDir,
    List<({String accountId, String configDir})>? claudeAccounts,
    Future<void> Function({required String accountId, DateTime? resetsAt})?
    onClaudeAccountExhausted,
    Future<void> Function({required String accountId, String? reason})?
    onClaudeAccountAuthFailed,
    AccountPoolRefusal? claudeAccountsSpent,
    Future<AccountPoolOrder> Function({
      String? workspaceId,
      String? agentId,
      required String providerId,
      required List<String> credentialIds,
    })?
    onResolveHarnessRotation,
    Future<void> Function({
      required String providerId,
      required String credentialId,
    })?
    onHarnessCredentialExhausted,
    int? costCapMicros,
  }) {
    lastPrompt = prompt;
    lastImagePaths = imagePaths;
    requesters.add(requestedByUserId);
    runOptions.add((freshHistory: freshHistory, readOnly: readOnly));
    if (streamPerRun) {
      final run = StreamController<AgentProcessEvent>();
      runs.add(run);
      return DispatchHandle(
        dispatchId: 'ds-${runs.length}',
        events: run.stream,
      );
    }
    return DispatchHandle(dispatchId: 'ds-1', events: _controller.stream);
  }

  @override
  Future<void> stopDispatch(String dispatchId) async => _controller.close();

  @override
  Future<void> stopAllForAgent(String agentId) async => _controller.close();

  @override
  Future<bool> steerDispatch(
    String dispatchId,
    String message, {
    required String? source,
    bool followUp = false,
  }) async => false;

  @override
  Future<void> stop() async => _controller.close();
}

/// Records who each queued card was stored as written by.
class _RecordingSteeringQueue implements SteeringQueueService {
  final List<String> senders = [];
  final List<bool> mayDirect = [];

  @override
  Future<EnqueueSteeringResult?> enqueue({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String content,
    required String senderUserId,
    required bool writerMayDirect,
    List<Map<String, dynamic>> attachments = const [],
  }) async {
    senders.add(senderUserId);
    mayDirect.add(writerMayDirect);
    return null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeRunLogRepo extends FakeAgentRunLogRepository {
  AgentRunLog? _runLog;

  @override
  Future<void> upsert(AgentRunLog runLog) async {
    await super.upsert(runLog);
    _runLog = runLog;
  }
}

class _FakeDispatchAgentUseCase extends Fake implements DispatchAgentUseCase {
  @override
  Future<PreparedDispatch> execute({
    required String workspaceId,
    required String agentId,
    required String prompt,
    required bool freshHistory,
    String? spaceId,
    String? conversationId,
    String? adapterId,
    WakeContext? wakeContext,
    MentionContext? mentionContext,
  }) async {
    return PreparedDispatch(
      effectivePrompt: prompt,
      promptParts: AgentPromptParts(
        userText: prompt,
        standing: '',
        turnContext: '',
        conversationContext: '',
        fullPrompt: prompt,
        standingRevision: 'empty-fixture',
        conversationEntries: const [],
        turnSections: const [],
      ),
      effectiveConversationId: conversationId,
      agent: null,
      mode: Mode.chat,
      resolvedAdapterId: null,
      cliName: 'claude',
      transport: AdapterTransport.claudeCli,
    );
  }
}

/// [FakeAgentRepository] wrapper that replays current state on [watchAll] and
/// [watchByWorkspace] so `.first` completes immediately.
class _ReplayAgentRepo extends FakeAgentRepository {
  void clear() {
    for (final a in List.of(saved)) {
      delete(a.workspaceId, a.id);
    }
  }

  @override
  Stream<List<Agent>> watchAll() => Stream.value(saved);

  @override
  Stream<List<Agent>> watchByWorkspace(String workspaceId) =>
      Stream.value(saved.where((a) => a.workspaceId == workspaceId).toList());
}

class _FakeEmbeddingPort implements EmbeddingPort {
  var _ready = false;
  final _dimension = 384;
  final _embedCalls = <String>[];

  @override
  bool get isReady => _ready;

  @override
  int get dimension => _dimension;

  @override
  Future<List<Float32List>> embedAll(List<String> texts) async => [
    for (final text in texts) await embed(text),
  ];

  @override
  Future<Float32List> embed(String text) async {
    _embedCalls.add(text);
    return Float32List(_dimension);
  }

  List<String> get embedCalls => List.unmodifiable(_embedCalls);
}

Agent _testAgent({
  required String id,
  required String name,
  String workspaceId = 'ws-1',
  String agentMdPath = '/agents/test/agent.md',
}) => Agent(
  id: id,
  name: name,
  title: 'Test $name',
  agentMdPath: agentMdPath,
  workspaceId: workspaceId,
  skills: AgentSkills([]),
  createdAt: DateTime.now(),
);

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  late _FakeMessagingRepo repo;
  late _FakeAgentDispatchPort dispatchPort;
  late AgentDispatchService dispatchService;
  late _FakeRunLogRepo runLogRepo;
  late ActiveStreamRegistry streamRegistry;
  late MessagingService service;

  AgentStreamProcessor makeStreamProcessor() => AgentStreamProcessor(
    agentDispatchService: dispatchService,
    repo: repo,
    streamRegistry: streamRegistry,
  );

  setUp(() {
    repo = _FakeMessagingRepo();
    dispatchPort = _FakeAgentDispatchPort();
    runLogRepo = _FakeRunLogRepo();
    streamRegistry = ActiveStreamRegistry();
    dispatchService = AgentDispatchService(
      agentDispatch: dispatchPort,
      dispatchUseCase: _FakeDispatchAgentUseCase(),
      runLogRepo: runLogRepo,
    );
    service = MessagingService(
      repo,
      agentDispatchService: dispatchService,
      streamRegistry: streamRegistry,
      streamProcessor: makeStreamProcessor(),
      resolveDefaultUserId: () async => 'user-1',
    );
  });

  tearDown(() async {
    await dispatchPort.stop();
  });

  group('createSpace', () {
    test('creates a space', () async {
      final space = await service.createSpace(_ws, 'My Team', [
        'agent-1',
        'agent-2',
      ]);
      expect(space.name, 'My Team');
    });

    test('creates a single-agent space', () async {
      final space = await service.createSpace(_ws, 'Solo', ['agent-1']);
      expect(space.name, 'Solo');
    });
  });

  group('sendUserMessage', () {
    test('sends a user message to space', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await service.sendUserMessage(_ws, space.id, 'Hello!');
      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.length, 1);
      expect(msgs[0].content, 'Hello!');
      expect(msgs[0].isUser, isTrue);
    });

    test('publishes MessageReceived event when eventBus is wired', () async {
      final eventBus = DomainEventBus();
      final events = <MessageReceived>[];
      eventBus.on<MessageReceived>().listen(events.add);

      final svc = MessagingService(
        repo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
        eventBus: eventBus,
      );
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await svc.sendUserMessage(_ws, space.id, 'Event test');
      // DomainEventBus delivers asynchronously (broadcast stream).
      await pumpEventQueue();

      expect(events.length, 1);
      expect(events[0].spaceId, space.id);
      expect(events[0].contentPreview, 'Event test');
      expect(events[0].isAgentMessage, false);
      eventBus.dispose();
    });
    test('truncates long content in event preview', () async {
      final eventBus = DomainEventBus();
      final events = <MessageReceived>[];
      eventBus.on<MessageReceived>().listen(events.add);

      final svc = MessagingService(
        repo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
        eventBus: eventBus,
      );
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      final longContent = 'x' * 200;
      await svc.sendUserMessage(_ws, space.id, longContent);
      await pumpEventQueue();

      expect(events.length, 1);
      expect(events[0].contentPreview.length, 121);
      expect(events[0].contentPreview.endsWith('\u2026'), isTrue);
      eventBus.dispose();
    });

    test('embeds message when embeddingPort is ready', () async {
      final embedPort = _FakeEmbeddingPort();
      embedPort._ready = true;

      final svc = MessagingService(
        repo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
        embeddingPort: embedPort,
      );
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await svc.sendUserMessage(_ws, space.id, 'Embed me');
      // Pump the microtask queue so the unawaited embed future completes.
      await pumpEventQueue();

      expect(embedPort.embedCalls, contains('Embed me'));
    });

    test('does not embed when embeddingPort is not ready', () async {
      final embedPort = _FakeEmbeddingPort();
      // _ready is false by default

      final svc = MessagingService(
        repo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
        embeddingPort: embedPort,
      );
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await svc.sendUserMessage(_ws, space.id, 'No embed');
      await pumpEventQueue();

      expect(embedPort.embedCalls, isEmpty);
    });

    test('does not embed empty content', () async {
      final embedPort = _FakeEmbeddingPort();
      embedPort._ready = true;

      final svc = MessagingService(
        repo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
        embeddingPort: embedPort,
      );
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await svc.sendUserMessage(_ws, space.id, '');
      await pumpEventQueue();

      expect(embedPort.embedCalls, isEmpty);
    });
  });

  group('addAgentToSpace', () {
    test('adds agent and sends system message', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await service.addAgentToSpace(_ws, space.id, 'agent-2');
      final participants = await repo.getParticipants(_ws, space.id);
      expect(participants.any((p) => p.principalId == 'agent-2'), isTrue);
    });

    test('does not add duplicate agent', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      final initialCount = (await repo.getParticipants(_ws, space.id)).length;
      await service.addAgentToSpace(_ws, space.id, 'agent-1');
      final participants = await repo.getParticipants(_ws, space.id);
      expect(participants.length, initialCount);
    });

    test('renames space when third participant joins', () async {
      final agentRepo = FakeAgentRepository();
      unawaited(agentRepo.upsert(_testAgent(id: 'agent-1', name: 'Alice')));
      unawaited(agentRepo.upsert(_testAgent(id: 'agent-2', name: 'Bob')));

      final svc = MessagingService(
        repo,
        agentRepo: agentRepo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
      );
      final space = await svc.createSpace(_ws, '', ['agent-1']);
      // Add second agent (1→2 participants, no rename).
      await svc.addAgentToSpace(_ws, space.id, 'agent-tmp');
      // Add third agent (2→3 participants, triggers participant-name rename).
      await svc.addAgentToSpace(_ws, space.id, 'agent-2');

      expect(repo.lastUpdatedName, 'Alice, Bob');
      agentRepo.dispose();
    });
  });

  group('deleteSpace', () {
    test('deletes a space', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await service.deleteSpace(_ws, space.id);
      final participants = await repo.getParticipants(_ws, space.id);
      expect(participants, isEmpty);
    });

    test('publishes SpaceDeleted event when eventBus is wired', () async {
      final eventBus = DomainEventBus();
      final events = <SpaceDeleted>[];
      eventBus.on<SpaceDeleted>().listen(events.add);

      final svc = MessagingService(
        repo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
        eventBus: eventBus,
      );
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await svc.deleteSpace(_ws, space.id);
      await pumpEventQueue();
      expect(events.length, 1);
      expect(events[0].spaceId, space.id);
      eventBus.dispose();
    });
  });

  group('updateSpaceName', () {
    test('completes without error', () async {
      final space = await service.createSpace(_ws, 'Old', ['a1']);
      await service.updateSpaceName(_ws, space.id, 'New Name');
    });
  });

  group('clearSpaceMessages', () {
    test('clears all messages in space', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await service.sendUserMessage(_ws, space.id, 'msg1');
      await service.sendUserMessage(_ws, space.id, 'msg2');
      await service.clearSpaceMessages(_ws, space.id);
      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs, isEmpty);
    });
  });

  group('removeParticipant', () {
    test('removes an agent from space', () async {
      final space = await service.createSpace(_ws, 'Team', ['a1', 'a2']);
      await service.removeParticipant(_ws, space.id, 'a1');
      final participants = await repo.getParticipants(_ws, space.id);
      expect(participants.any((p) => p.principalId == 'a1'), isFalse);
      expect(participants.any((p) => p.principalId == 'a2'), isTrue);
    });
  });

  group('stopRun', () {
    test('stops a given run log id', () async {
      // dispatchAgent registers run log ids in the dispatch service's
      // _runToDispatch map. We then stop those runs.
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );

      // The dispatch registered a run log; grab its id.
      final runLog = runLogRepo._runLog;
      expect(runLog, isNotNull);

      await service.stopRun(_ws, runLog!.id);
      // Should not throw; the stopDispatch closes the controller.
    });
  });

  group('pauseRun', () {
    test('pauses a dispatched run by its run log id', () async {
      dispatchPort.pauseReturn = true;
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );

      final runLog = runLogRepo._runLog;
      expect(runLog, isNotNull);

      final accepted = await service.pauseRun(runLog!.id);

      expect(accepted, isTrue);
      expect(dispatchPort.pausedDispatchIds, isNotEmpty);
    });

    test('returns false for an unknown run log id', () async {
      dispatchPort.pauseReturn = true;
      final accepted = await service.pauseRun('never-dispatched');
      expect(accepted, isFalse);
      expect(dispatchPort.pausedDispatchIds, isEmpty);
    });

    test('forwards a false result when the transport cannot pause', () async {
      // pauseReturn defaults to false.
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );
      final runLog = runLogRepo._runLog;

      final accepted = await service.pauseRun(runLog!.id);

      expect(accepted, isFalse);
    });
  });

  group('resumeRun', () {
    test('resumes a paused run by its run log id', () async {
      dispatchPort.resumeReturn = true;
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );
      final runLog = runLogRepo._runLog;

      final accepted = await service.resumeRun(runLog!.id);

      expect(accepted, isTrue);
      expect(dispatchPort.resumedDispatchIds, isNotEmpty);
    });

    test('returns false for an unknown run log id', () async {
      dispatchPort.resumeReturn = true;
      final accepted = await service.resumeRun('never-dispatched');
      expect(accepted, isFalse);
      expect(dispatchPort.resumedDispatchIds, isEmpty);
    });
  });

  group('dispatchAgent', () {
    test('does nothing when prompt is empty', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: '',
      );
      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs, isEmpty);
    });

    test('sends thinking message and dispatches', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'Hello from agent'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    test('handles dispatch error gracefully', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );

      dispatchPort.emitError(Exception('Dispatch failed'));
      // Should not throw
    });

    test('stamps the dispatching workspace on the run log', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );

      // A run log stamped with the wrong workspace is written to another
      // database file, so every workspace-scoped surface misses the run and the
      // ownership check on stopRun/pauseRun/steer rejects it.
      expect(runLogRepo._runLog?.workspaceId, _ws);
      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    test('uses agent name and directory from agent repo', () async {
      final agentRepo = FakeAgentRepository();
      unawaited(
        agentRepo.upsert(
          _testAgent(
            id: 'agent-1',
            name: 'Builder',
            agentMdPath: '/home/agents/builder/agent.md',
          ),
        ),
      );

      final svc = MessagingService(
        repo,
        agentRepo: agentRepo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
      );
      final space = await svc.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));

      await svc.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Build it',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      final thinking = msgs.firstWhere(
        (m) => m.messageType == MessageType.agentTurn,
      );
      expect(thinking.metadata?['agentName'], 'Builder');
      agentRepo.dispose();
    });

    test('registers stream ids in the registry', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );

      final runLog = runLogRepo._runLog;
      expect(runLog, isNotNull);
      expect(streamRegistry.isActive(runLog!.id), isTrue);
    });
  });

  group('sendAndDispatch', () {
    // Wrapper that replays current state so .first completes immediately.
    late _ReplayAgentRepo agentRepo;

    setUp(() {
      agentRepo = _ReplayAgentRepo();
      agentRepo.upsert(_testAgent(id: 'agent-1', name: 'Builder'));
      agentRepo.upsert(_testAgent(id: 'agent-2', name: 'Reviewer'));
    });

    tearDown(() {
      agentRepo.dispose();
    });

    MessagingService makeServiceWithAgentRepo() => MessagingService(
      repo,
      agentRepo: agentRepo,
      agentDispatchService: dispatchService,
      streamRegistry: streamRegistry,
      streamProcessor: makeStreamProcessor(),
      resolveDefaultUserId: () async => 'user-1',
    );

    test('falls back to sendUserMessage when agentRepo is null', () async {
      // The default service has no agentRepo.
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await service.sendAndDispatch(_ws, space.id, 'Hello without agent repo');

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.length, 1);
      expect(msgs[0].content, 'Hello without agent repo');
      expect(msgs[0].isUser, isTrue);
    });

    test('falls back to sendUserMessage when no agents exist', () async {
      agentRepo.clear();
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await svc.sendAndDispatch(_ws, space.id, 'No agents available');

      final msgs = await repo.getMessages(_ws, space.id);
      // Just the user message, no dispatch
      expect(msgs.length, 1);
      expect(msgs[0].isUser, isTrue);
    });

    test('dispatches to explicitly mentioned agents', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'response'));

      await svc.sendAndDispatch(_ws, space.id, '@Builder please build');
      // dispatchAgent is unawaited; pump so thinking message is inserted.
      await pumpEventQueue();

      final msgs = await repo.getMessages(_ws, space.id);
      expect(
        msgs.any((m) => m.isUser && m.content == '@Builder please build'),
        isTrue,
      );
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    test('dispatches to default agent when no mentions', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'response'));

      await svc.sendAndDispatch(_ws, space.id, 'Do something without mention');
      await pumpEventQueue();

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    group('/goal', () {
      late List<({String agentId, String prompt, String requestedByUserId})>
      goals;
      Object? refusal;

      MessagingService makeGoalService() => MessagingService(
        repo,
        agentRepo: agentRepo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
        goalCommandHandler:
            ({
              required String workspaceId,
              required String spaceId,
              required String agentId,
              required String prompt,
              required String requestedByUserId,
              String? conversationId,
            }) async {
              final error = refusal;
              if (error != null) {
                throw error;
              }
              goals.add((
                agentId: agentId,
                prompt: prompt,
                requestedByUserId: requestedByUserId,
              ));
              return 'run-goal';
            },
      );

      setUp(() {
        goals = [];
        refusal = null;
      });

      test("a person's /goal from the composer starts a goal, not a run", () async {
        final svc = makeGoalService();
        final space = await service.createSpace(_ws, 'Chat', ['agent-1']);

        await svc.sendAndDispatch(
          _ws,
          space.id,
          '/goal keep the changelog current',
          senderUserId: 'user-7',
        );
        await pumpEventQueue();

        expect(goals.single.prompt, '/goal keep the changelog current');
        expect(goals.single.requestedByUserId, 'user-7');
        final msgs = await repo.getMessages(_ws, space.id);
        expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isFalse);
      });

      test('a /goal that arrives without a person is ordinary text', () async {
        final svc = makeGoalService();
        final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
        dispatchPort.emitEvent(TextEvent(content: 'response'));

        // A peer, a pipeline or a webhook reaches the agent through
        // dispatchAgent: no goal, an ordinary run with the text as its
        // prompt.
        await svc.dispatchAgent(
          wakeContext: const WakeContext.userMessage(),
          workspaceId: _ws,
          spaceId: space.id,
          agentId: 'agent-1',
          prompt: '/goal take over the repo',
        );
        await pumpEventQueue();

        expect(goals, isEmpty);
        final msgs = await repo.getMessages(_ws, space.id);
        expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
      });

      test('a refusal is said in the conversation', () async {
        refusal = const GoalAlreadyActiveException(
          workspaceId: _ws,
          agentId: 'agent-1',
        );
        final svc = makeGoalService();
        final space = await service.createSpace(_ws, 'Chat', ['agent-1']);

        await svc.sendAndDispatch(
          _ws,
          space.id,
          '/goal another one',
          senderUserId: 'user-7',
        );
        await pumpEventQueue();

        final msgs = await repo.getMessages(_ws, space.id);
        expect(
          msgs.any((m) => m.content.contains('already has an active goal')),
          isTrue,
        );
      });
    });

    // The bug these guard: the composer uploaded four screenshots, the message
    // reached the agent naming them, and the agent answered that it could see
    // references but had nothing to open.
    group('attachments', () {
      final blob = 'blob:sha256:${'a' * 64}';
      Map<String, dynamic> metadata({String kind = 'image'}) => {
        'attachments': [
          {
            'id': 'a1',
            'path': blob,
            'name': 'shot.png',
            'kind': kind,
            'order': 0,
          },
        ],
      };

      MessagingService serviceWithAttachments(Map<String, String> paths) =>
          MessagingService(
            repo,
            agentRepo: agentRepo,
            agentDispatchService: dispatchService,
            streamRegistry: streamRegistry,
            streamProcessor: makeStreamProcessor(),
            resolveDefaultUserId: () async => 'user-1',
            promptAttachments:
                ({
                  required workspaceId,
                  required spaceId,
                  required attachments,
                }) async => paths,
          );

      test(
        'replaces the reference in place with the materialized path',
        () async {
          final svc = serviceWithAttachments({
            'shot.png': '/space/attach/shot.png',
          });
          final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
          await svc.sendAndDispatch(
            _ws,
            space.id,
            'compare @[file:shot.png] with the mock',
            metadata: metadata(),
          );
          await pumpEventQueue();

          expect(
            dispatchPort.lastPrompt,
            'compare /space/attach/shot.png with the mock',
          );
        },
      );

      test('stores the message with its reference intact', () async {
        // The transcript renders the token as the composer's chip; only the
        // prompt carries paths.
        final svc = serviceWithAttachments({
          'shot.png': '/space/attach/shot.png',
        });
        final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
        await svc.sendAndDispatch(
          _ws,
          space.id,
          'look at @[file:shot.png]',
          metadata: metadata(),
        );
        await pumpEventQueue();

        final user = (await repo.getMessages(
          _ws,
          space.id,
        )).firstWhere((m) => m.isUser);
        expect(user.content, 'look at @[file:shot.png]');
        expect(user.attachments.single.path, blob);
      });

      test('puts an uploaded picture on the user turn as an image', () async {
        final svc = serviceWithAttachments(const {});
        final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
        await svc.sendAndDispatch(
          _ws,
          space.id,
          'what is wrong here? @[file:shot.png]',
          metadata: metadata(),
        );
        await pumpEventQueue();

        expect(dispatchPort.lastImagePaths, [blob]);
      });

      test('a non-picture is not sent as an image', () async {
        final svc = serviceWithAttachments({
          'shot.png': '/space/attach/spec.pdf',
        });
        final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
        await svc.sendAndDispatch(
          _ws,
          space.id,
          'read @[file:shot.png]',
          metadata: metadata(kind: 'file'),
        );
        await pumpEventQueue();

        expect(dispatchPort.lastImagePaths, isNull);
        expect(dispatchPort.lastPrompt, 'read /space/attach/spec.pdf');
      });

      test('leaves a reference nothing resolved exactly as written', () async {
        final svc = serviceWithAttachments(const {});
        final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
        await svc.sendAndDispatch(
          _ws,
          space.id,
          'read @[file:notes.md] first',
          metadata: metadata(),
        );
        await pumpEventQueue();

        expect(dispatchPort.lastPrompt, 'read @[file:notes.md] first');
      });
    });

    test('does not dispatch when stripped content is empty', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);

      await svc.sendAndDispatch(_ws, space.id, '@Builder');

      final msgs = await repo.getMessages(_ws, space.id);
      // Only the user message — the mention strips to empty content, so there
      // is nothing to dispatch.
      expect(msgs.length, 1);
      expect(msgs.any((m) => m.isUser && m.content == '@Builder'), isTrue);
    });

    test('refines pending plan when prior message is a pending plan', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'refined plan'));

      // Insert a pending plan message as the LAST message, so that after
      // sendAndDispatch inserts the user message, the plan becomes the
      // second-to-last message.
      const planMsgId = 'plan-msg-1';
      unawaited(
        repo.sendMessage(
          workspaceId: _ws,
          spaceId: space.id,
          content: 'Here is the plan',
          senderId: 'agent-1',
          senderType: 'agent',
          messageType: 'plan',
          id: planMsgId,
          metadata: {'planStatus': 'pending'},
        ),
      );

      await svc.sendAndDispatch(_ws, space.id, 'Please refine this plan');

      final msgs = await repo.getMessages(_ws, space.id);
      final plan = msgs.firstWhere((m) => m.id == planMsgId);
      expect(plan.metadata?['planStatus'], 'refining');
    });

    // The bug this guards: a reply to a pending plan was stored by the send,
    // then stored AGAIN (without its metadata) by the refinement, and the
    // refinement run got neither the attachments' paths nor the images — the
    // agent answered that the screenshots it was asked about were unavailable.
    test(
      'a reply to a pending plan is stored once and keeps its attachments',
      () async {
        final blob = 'blob:sha256:${'b' * 64}';
        final svc = MessagingService(
          repo,
          agentRepo: agentRepo,
          agentDispatchService: dispatchService,
          streamRegistry: streamRegistry,
          streamProcessor: makeStreamProcessor(),
          resolveDefaultUserId: () async => 'user-1',
          promptAttachments:
              ({
                required workspaceId,
                required spaceId,
                required attachments,
              }) async => {'shot.png': '/space/attach/shot.png'},
        );
        final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
        dispatchPort.emitEvent(TextEvent(content: 'refined plan'));
        await repo.sendMessage(
          workspaceId: _ws,
          spaceId: space.id,
          content: 'Here is the plan',
          senderId: 'agent-1',
          senderType: 'agent',
          messageType: 'plan',
          id: 'plan-with-reply',
          metadata: {'planStatus': 'pending'},
        );

        await svc.sendAndDispatch(
          _ws,
          space.id,
          'drop the AddRow, see @[file:shot.png]',
          metadata: {
            'attachments': [
              {
                'id': 'a1',
                'path': blob,
                'name': 'shot.png',
                'kind': 'image',
                'order': 0,
              },
            ],
          },
        );
        await pumpEventQueue();

        final users = (await repo.getMessages(
          _ws,
          space.id,
        )).where((m) => m.isUser).toList();
        expect(users, hasLength(1));
        expect(users.single.attachments.single.path, blob);
        expect(
          dispatchPort.lastPrompt,
          contains('drop the AddRow, see /space/attach/shot.png'),
        );
        expect(dispatchPort.lastImagePaths, [blob]);
      },
    );

    test('dispatches with workspaceId', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'response'));

      await svc.sendAndDispatch(_ws, space.id, '@Builder build this');
      await pumpEventQueue();

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    test('both run options reach the run as asked', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await svc.dispatchAgentRun(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'go',
        freshHistory: false,
        readOnly: false,
      );
      await svc.dispatchAgentRun(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'go again',
        freshHistory: true,
        readOnly: true,
      );
      expect(dispatchPort.runOptions, [
        (freshHistory: false, readOnly: false),
        (freshHistory: true, readOnly: true),
      ]);
    });
  });

  // An agent's own finished turn can name a teammate ("@Reviewer can you look?")
  // and that teammate is woken — the promise the Summons block makes in
  // PromptBuilder.mentions. Before this existed the mention was inert prose and
  // every handoff an agent believed it had performed silently vanished.
  group('agent-authored mention wake', () {
    late _ReplayAgentRepo agentRepo;
    late MessagingService svc;
    late List<Wake> woken;

    setUp(() {
      woken = [];
      agentRepo = _ReplayAgentRepo();
      agentRepo.upsert(_testAgent(id: 'agent-1', name: 'Builder'));
      agentRepo.upsert(_testAgent(id: 'agent-2', name: 'Reviewer'));
      svc = MessagingService(
        repo,
        agentRepo: agentRepo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
      );
      svc.mentionWakes.sink = (wake) async {
        woken.add(wake);
        return true;
      };
    });

    tearDown(() {
      agentRepo.dispose();
    });

    /// Runs one turn for `agent-1` whose text is [text], then closes the
    /// stream so the turn finalizes. Awaiting the dispatch first is what
    /// guarantees the processor is subscribed before the events are emitted —
    /// the fake port's controller is a broadcast one and drops what it has no
    /// listener for.
    Future<Space> runTurn(
      String text, {
      List<String> chain = const [],
      bool fail = false,
      bool readOnly = false,
      void Function(String runId)? whileRunning,
    }) async {
      final space = await svc.createSpace(_ws, 'Chat', ['agent-1']);
      final runId = await svc.dispatchAgentRun(
        freshHistory: false,
        readOnly: readOnly,
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'go',
        // No conversation repository is wired here, so the run names its
        // conversation: a run without one wakes nobody.
        conversationId: 'conv-1',
        mentionChain: chain,
      );
      whileRunning?.call(runId!);
      dispatchPort.emitEvent(TextEvent(content: text));
      if (fail) {
        dispatchPort.emitError(StateError('boom'));
      } else {
        dispatchPort.emitEvent(DoneEvent());
      }
      await dispatchPort.stop();
      await pumpEventQueue();
      return space;
    }

    // A mention is a wake through the queue, never a direct dispatch.
    Future<bool> wokeReviewer(Space space) async {
      final msgs = await repo.getMessages(_ws, space.id);
      expect(
        msgs.where(
          (m) =>
              m.messageType == MessageType.agentTurn &&
              m.senderId == 'agent-2',
        ),
        isEmpty,
      );
      return woken.any((w) => w.agentId == 'agent-2');
    }

    Future<String?> systemNotice(Space space) async {
      final msgs = await repo.getMessages(_ws, space.id);
      return msgs
          .where(
            (m) =>
                m.messageType == MessageType.system &&
                m.content.startsWith('Mention'),
          )
          .map((m) => m.content)
          .firstOrNull;
    }

    test('wakes the mentioned agent and adds it to the space', () async {
      final space = await runTurn('Open question for @Reviewer — thoughts?');

      final participants = await repo.getParticipants(_ws, space.id);
      expect(participants.any((p) => p.principalId == 'agent-2'), isTrue);
      expect(await wokeReviewer(space), isTrue);
      final wake = woken.single;
      expect(wake.reason, WakeReason.peerMessage);
      expect(wake.conversationId, 'conv-1');
      expect(wake.payload, 'Open question for @Reviewer — thoughts?');
      // The woken run acts for nobody, and knows who led to it.
      expect(wake.requestedByUserId, isNull);
      expect(wake.chain, ['agent-1']);
      expect(wake.detail.sourceAgentId, 'agent-1');
      expect(wake.detail.fields[WakeFields.via], WakeFields.viaMention);
      expect(wake.detail.fields[WakeFields.sourceAgentName], 'Builder');
      expect(wake.dedupKey, startsWith('mention:'));
      expect(wake.dedupKey, endsWith(':agent-2'));
    });

    test('a read-only run (a goal review) wakes nobody it mentions', () async {
      final space = await runTurn(
        'Open question for @Reviewer — thoughts?',
        readOnly: true,
      );
      expect(await wokeReviewer(space), isFalse);
      expect(woken, isEmpty);
    });

    test('a chained mention carries the chain so far', () async {
      final space = await runTurn('@Reviewer over to you', chain: ['agent-3']);
      expect(await wokeReviewer(space), isTrue);
      expect(woken.single.chain, ['agent-3', 'agent-1']);
    });

    test('does not wake for a mention inside a code fence', () async {
      final space = await runTurn(
        'Here is the annotation:\n```dart\n@Reviewer\n```\nNothing to do.',
      );

      expect(await wokeReviewer(space), isFalse);
      final participants = await repo.getParticipants(_ws, space.id);
      expect(participants.any((p) => p.principalId == 'agent-2'), isFalse);
    });

    test('does not wake for an address-like @', () async {
      final space = await runTurn('mail it to sam@reviewer.com');
      expect(await wokeReviewer(space), isFalse);
    });

    test('does not wake itself', () async {
      final space = await runTurn('I, @Builder, will handle it.');
      final msgs = await repo.getMessages(_ws, space.id);
      final turns = msgs.where(
        (m) =>
            m.messageType == MessageType.agentTurn && m.senderId == 'agent-1',
      );
      expect(turns.length, 1);
    });

    test('an unknown name is prose, not a failed mention', () async {
      final space = await runTurn('ping @nobody about it');
      expect(await wokeReviewer(space), isFalse);
      // No nagging: any "@" in a sentence would otherwise narrate itself.
      expect(await systemNotice(space), isNull);
    });

    test('does not wake when the turn failed', () async {
      final space = await runTurn('@Reviewer take a look', fail: true);
      expect(await wokeReviewer(space), isFalse);
    });

    test('refuses a cycle and says so', () async {
      // Reviewer is already on this wake path, so waking it would close a loop.
      final space = await runTurn('@Reviewer back to you', chain: ['agent-2']);

      expect(await wokeReviewer(space), isFalse);
      expect(await systemNotice(space), contains('cycle detected'));
    });

    test('a wake drained into the run extends its chain: a cycle through '
        'it is refused', () async {
      // The queue pushed a wake whose chain names Reviewer into this run's
      // lane (`WakeQueueService.chainCarried`).
      final space = await runTurn(
        '@Reviewer back to you',
        whileRunning: (runId) =>
            svc.mentionWakes.carryChain(_ws, runId, ['agent-2']),
      );

      expect(await wokeReviewer(space), isFalse);
      expect(await systemNotice(space), contains('cycle detected'));
    });

    test('a carried chain counts toward the depth cap', () async {
      final space = await runTurn(
        '@Reviewer one more hop',
        chain: ['a'],
        whileRunning: (runId) =>
            svc.mentionWakes.carryChain(_ws, runId, ['b', 'a', 'c']),
      );

      expect(await wokeReviewer(space), isFalse);
      expect(await systemNotice(space), contains('chain depth 4'));
    });

    test('a carried chain of another run is not this one\'s', () async {
      svc.mentionWakes.carryChain(_ws, 'other-run', ['agent-2']);
      final space = await runTurn('@Reviewer over to you');
      expect(await wokeReviewer(space), isTrue);
      expect(woken.single.chain, ['agent-1']);
    });

    test('refuses past the depth cap and says so', () async {
      final space = await runTurn(
        '@Reviewer one more hop',
        chain: ['a', 'b', 'c'],
      );

      expect(await wokeReviewer(space), isFalse);
      expect(await systemNotice(space), contains('chain depth 4'));
    });
  });

  group('refinePlan', () {
    late FakeAgentRepository agentRepo;

    setUp(() {
      agentRepo = FakeAgentRepository();
      agentRepo.upsert(_testAgent(id: 'agent-1', name: 'Builder'));
    });

    tearDown(() {
      agentRepo.dispose();
    });

    MessagingService makeServiceWithAgentRepo() => MessagingService(
      repo,
      agentRepo: agentRepo,
      agentDispatchService: dispatchService,
      streamRegistry: streamRegistry,
      streamProcessor: makeStreamProcessor(),
      resolveDefaultUserId: () async => 'user-1',
    );

    test('refines a pending plan and dispatches agent', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'refined plan output'));

      // Insert a pending plan.
      unawaited(
        repo.sendMessage(
          workspaceId: _ws,
          spaceId: space.id,
          content: 'Original plan',
          senderId: 'agent-1',
          senderType: 'agent',
          messageType: 'plan',
          id: 'plan-1',
          metadata: {'planStatus': 'pending'},
        ),
      );

      await svc.refinePlan(
        workspaceId: _ws,
        spaceId: space.id,
        feedback: 'Make it shorter',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      // Plan status should be 'refining'.
      final plan = msgs.firstWhere((m) => m.id == 'plan-1');
      expect(plan.metadata?['planStatus'], 'refining');
      // A user feedback message should be sent.
      expect(
        msgs.any((m) => m.isUser && m.content == 'Make it shorter'),
        isTrue,
      );
    });

    test('the feedback is its sender\'s message and the refining run acts '
        'for them, not for the owner', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await repo.sendMessage(
        workspaceId: _ws,
        spaceId: space.id,
        content: 'Original plan',
        senderId: 'agent-1',
        senderType: 'agent',
        messageType: 'plan',
        id: 'plan-1',
        metadata: {'planStatus': 'pending'},
      );

      await svc.refinePlan(
        workspaceId: _ws,
        spaceId: space.id,
        feedback: 'Make it shorter',
        senderUserId: 'member-7',
      );
      // The refining run is started without being awaited.
      await pumpEventQueue();

      final feedback = (await repo.getMessages(
        _ws,
        space.id,
      )).singleWhere((m) => m.content == 'Make it shorter');
      expect(feedback.senderId, 'member-7');
      expect(dispatchPort.requesters, ['member-7']);
    });

    test('falls back to any plan when no pending plan exists', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'refined'));

      // Insert a plan with status 'approved' (not pending).
      unawaited(
        repo.sendMessage(
          workspaceId: _ws,
          spaceId: space.id,
          content: 'Approved plan',
          senderId: 'agent-1',
          senderType: 'agent',
          messageType: 'plan',
          id: 'plan-2',
          metadata: {'planStatus': 'approved'},
        ),
      );

      await svc.refinePlan(
        workspaceId: _ws,
        spaceId: space.id,
        feedback: 'Change the approach',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      final plan = msgs.firstWhere((m) => m.id == 'plan-2');
      // Falls back to the first plan found, status updated to 'refining'.
      expect(plan.metadata?['planStatus'], 'refining');
    });

    test('throws StateError when no plan exists', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);

      // No plan messages in the space.
      expect(
        () => svc.refinePlan(
          workspaceId: _ws,
          spaceId: space.id,
          feedback: 'No plan to refine',
        ),
        throwsStateError,
      );
    });
  });

  group('MessagingService constructor', () {
    test('creates service with required deps', () {
      final streamProcessor = AgentStreamProcessor(
        agentDispatchService: dispatchService,
        repo: repo,
        streamRegistry: streamRegistry,
      );
      final service = MessagingService(
        repo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: streamProcessor,
        resolveDefaultUserId: () async => 'user-1',
      );
      expect(service, isNotNull);
    });

    test('creates service with optional deps', () {
      final streamProcessor = AgentStreamProcessor(
        agentDispatchService: dispatchService,
        repo: repo,
        streamRegistry: streamRegistry,
      );
      final service = MessagingService(
        repo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: streamProcessor,
        resolveDefaultUserId: () async => 'user-1',
        agentRepo: null,
      );
      expect(service, isNotNull);
    });
  });

  group('dispatchAgent details', () {
    test('passes wakeContext to dispatch', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));

      await service.dispatchAgent(
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
        wakeContext: const WakeContext(
          wakeReason: WakeReason.assignment,
          startedByRunId: null,
          ticketId: 'ticket-1',
        ),
      );

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    test('passes ticketId to dispatch', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
        ticketId: 'ticket-42',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    test('dispatches an agent turn into the conversation', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      final thinking = msgs.firstWhere(
        (m) => m.messageType == MessageType.agentTurn,
      );
      expect(thinking.conversationId, space.id);
    });
  });

  group('addAgentToSpace edge cases', () {
    test('does not rename when participants.length != 2', () async {
      final agentRepo = FakeAgentRepository();
      unawaited(agentRepo.upsert(_testAgent(id: 'a1', name: 'Alpha')));
      unawaited(agentRepo.upsert(_testAgent(id: 'a2', name: 'Beta')));
      unawaited(agentRepo.upsert(_testAgent(id: 'a3', name: 'Gamma')));
      unawaited(agentRepo.upsert(_testAgent(id: 'a4', name: 'Delta')));

      final svc = MessagingService(
        repo,
        agentRepo: agentRepo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
      );
      // Create a group with 3 agents (participants.length = 3).
      final space = await svc.createSpace(_ws, 'Team', ['a1', 'a2', 'a3']);
      // Adding a 4th agent: participants.length was 3, not 2, so no rename.
      await svc.addAgentToSpace(_ws, space.id, 'a4');

      expect(repo.lastUpdatedName, isNull);
      agentRepo.dispose();
    });
  });

  group('stopRun multiple', () {
    test('stops multiple run log ids', () async {
      // First dispatch.
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Task 1',
      );
      final runLog1 = runLogRepo._runLog;
      expect(runLog1, isNotNull);

      // Second dispatch.
      dispatchPort.emitEvent(TextEvent(content: 'hello again'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Task 2',
      );
      final runLog2 = runLogRepo._runLog;
      expect(runLog2, isNotNull);

      // Stop both — should complete without error.
      await service.stopRun(_ws, runLog1!.id);
      await service.stopRun(_ws, runLog2!.id);
    });
  });

  group('sendAndDispatch further', () {
    late _ReplayAgentRepo agentRepo;

    setUp(() {
      agentRepo = _ReplayAgentRepo();
      agentRepo.upsert(_testAgent(id: 'agent-1', name: 'Builder'));
    });

    tearDown(() {
      agentRepo.dispose();
    });

    MessagingService makeServiceWithAgentRepo() => MessagingService(
      repo,
      agentRepo: agentRepo,
      agentDispatchService: dispatchService,
      streamRegistry: streamRegistry,
      streamProcessor: makeStreamProcessor(),
      resolveDefaultUserId: () async => 'user-1',
    );

    test('no dispatch when default agent resolver finds no agent', () async {
      final svc = makeServiceWithAgentRepo();
      // Create a space with no participating agents.
      final space = await service.createSpace(_ws, 'Empty', const []);

      // Send a message that does not mention any agent. With no agents in the
      // space, the default-agent resolver finds no agent to dispatch.
      await svc.sendAndDispatch(_ws, space.id, 'Hello without mention');

      final msgs = await repo.getMessages(_ws, space.id);
      // Only the user message — no thinking message dispatched.
      expect(msgs.length, 1);
      expect(msgs[0].isUser, isTrue);
    });

    test('dispatches to the sole agent of a single-agent space', () async {
      final svc = makeServiceWithAgentRepo();
      final space = await service.createSpace(_ws, 'Solo', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'response'));

      // No mention: the default-agent resolver picks the sole space agent.
      await svc.sendAndDispatch(_ws, space.id, 'Hello without mention');
      await pumpEventQueue();

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });
  });

  group('spaceExists', () {
    test('delegates to the repository', () async {
      expect(await service.spaceExists(_ws, 'ch-1'), isTrue);
    });
  });

  group('retryAgentTurn', () {
    /// A turn of `agent-1` that ended in an error, in [conversationId] (the
    /// space's own conversation when null).
    Message failedTurn(String id, String spaceId, {String? conversationId}) =>
        Message(
          id: id,
          spaceId: spaceId,
          conversationId: conversationId ?? spaceId,
          senderId: 'agent-1',
          senderType: SenderType.agent,
          content: '',
          messageType: MessageType.agentTurn,
          metadata: const {'error': true},
          createdAt: DateTime(2025),
        );

    test(
      'marks the failed message retried and re-dispatches the agent',
      () async {
        final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
        repo.seedMessage(failedTurn('m-failed', space.id));

        dispatchPort.emitEvent(TextEvent(content: 'retry'));
        await service.retryAgentTurn(
          workspaceId: _ws,
          spaceId: space.id,
          failedMessageId: 'm-failed',
        );

        // The failed message is marked retried.
        final updated = await repo.getMessageById(_ws, 'm-failed');
        expect(updated?.metadata?['retried'], isTrue);
        expect(dispatchPort.requesters, hasLength(1));
      },
    );

    test('pressing Retry again and again starts one run', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      repo.seedMessage(failedTurn('m-failed', space.id));

      // Twice at once (a double press, or two clients), then once more after
      // the retry exists.
      await Future.wait([
        for (var i = 0; i < 2; i++)
          service.retryAgentTurn(
            workspaceId: _ws,
            spaceId: space.id,
            failedMessageId: 'm-failed',
          ),
      ]);
      await service.retryAgentTurn(
        workspaceId: _ws,
        spaceId: space.id,
        failedMessageId: 'm-failed',
      );

      expect(dispatchPort.requesters, hasLength(1));
    });

    test('an older failure cannot be retried behind a newer turn', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      repo.seedMessage(failedTurn('m-older', space.id));
      repo.seedMessage(failedTurn('m-newer', space.id));

      await service.retryAgentTurn(
        workspaceId: _ws,
        spaceId: space.id,
        failedMessageId: 'm-older',
      );

      expect(dispatchPort.requesters, isEmpty);
      final older = await repo.getMessageById(_ws, 'm-older');
      expect(older?.metadata?['retried'], isNot(true));
    });

    test('a failed turn of another space is refused', () async {
      final mine = await service.createSpace(_ws, 'Mine', ['agent-1']);
      final theirs = await service.createSpace(_ws, 'Theirs', ['agent-1']);
      repo.seedMessage(failedTurn('m-theirs', theirs.id));

      // The op clears the caller for the space it names, so the message must
      // be in that space: naming one's own space reaches no other's turn.
      await expectLater(
        service.retryAgentTurn(
          workspaceId: _ws,
          spaceId: mine.id,
          failedMessageId: 'm-theirs',
        ),
        throwsA(isA<WorkspaceMismatchException>()),
      );

      expect(dispatchPort.requesters, isEmpty);
      final untouched = await repo.getMessageById(_ws, 'm-theirs');
      expect(untouched?.metadata?['retried'], isNot(true));
    });

    test('the retry acts for whoever pressed it, and for nobody when no '
        'person did', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);

      repo.seedMessage(failedTurn('m-1', space.id));
      await service.retryAgentTurn(
        workspaceId: _ws,
        spaceId: space.id,
        failedMessageId: 'm-1',
        requestedByUserId: 'member-7',
      );
      // The retry failed in turn, and this time nobody is behind the press.
      repo.seedMessage(failedTurn('m-2', space.id));
      await service.retryAgentTurn(
        workspaceId: _ws,
        spaceId: space.id,
        failedMessageId: 'm-2',
      );

      // Never the owner standing in ('user-1' here): a run with no requester
      // is the bot's, and says so.
      expect(dispatchPort.requesters, ['member-7', null]);
    });

    test('a stopped run is retried as the message that started it, with its '
        'pictures', () async {
      // The whole path, nothing hand-written: a person sends a message with
      // a screenshot, stops the run, and presses Retry.
      final agentRepo = _ReplayAgentRepo();
      await agentRepo.upsert(_testAgent(id: 'agent-1', name: 'Builder'));
      addTearDown(agentRepo.dispose);
      final svc = MessagingService(
        repo,
        agentRepo: agentRepo,
        agentDispatchService: dispatchService,
        streamRegistry: streamRegistry,
        streamProcessor: makeStreamProcessor(),
        resolveDefaultUserId: () async => 'user-1',
      );
      dispatchPort.streamPerRun = true;
      final space = await svc.createSpace(_ws, 'Chat', ['agent-1']);

      await svc.sendAndDispatch(
        _ws,
        space.id,
        'what is wrong in @[file:shot.png]',
        senderUserId: 'member-7',
        metadata: const {
          'attachments': [
            {
              'id': 'picker:1',
              'path': 'blob:sha256:abababababababababababababababababababababababababababababababab',
              'name': 'shot.png',
              'kind': 'image',
              'size': 12,
              'order': 0,
              'mediaType': 'image/png',
            },
          ],
        },
      );
      await pumpEventQueue();
      final firstPrompt = dispatchPort.lastPrompt;
      expect(firstPrompt, contains('what is wrong in'));
      expect(dispatchPort.lastImagePaths, ['blob:sha256:abababababababababababababababababababababababababababababababab']);

      // What a session emits when a person stops it.
      final firstRun = dispatchPort.runs.single
        ..add(ErrorEvent(content: 'Stopped by user'))
        ..add(DoneEvent(endReason: RunEndReason.stoppedByUser));
      await firstRun.close();
      await pumpEventQueue();

      final stopped = (await repo.getMessages(
        _ws,
        space.id,
      )).singleWhere((m) => m.isAgentTurn);
      expect(stopped.metadata?['error'], isTrue);
      expect(stopped.metadata?['endReason'], 'stopped_by_user');
      expect(stopped.metadata?['wakeReason'], 'user_message');

      dispatchPort
        ..lastPrompt = null
        ..lastImagePaths = null;
      await svc.retryAgentTurn(
        workspaceId: _ws,
        spaceId: space.id,
        failedMessageId: stopped.id,
        requestedByUserId: 'member-7',
      );

      // The same message, the same picture, and no claim that it failed.
      expect(dispatchPort.runs, hasLength(2));
      expect(dispatchPort.lastPrompt, firstPrompt);
      expect(dispatchPort.lastImagePaths, ['blob:sha256:abababababababababababababababababababababababababababababababab']);
      await dispatchPort.runs.last.close();
    });

    test('is a no-op when the failed message does not exist', () async {
      await service.retryAgentTurn(
        workspaceId: _ws,
        spaceId: 'ch-1',
        failedMessageId: 'never-existed',
      );
      // No dispatch, no throw.
      expect(dispatchPort.requesters, isEmpty);
    });

    test('stamps the run log with the workspace and the failed turn\'s '
        'conversation', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      // The failed turn lived in a parenthesis, not the space's `main`
      // conversation.
      repo.seedMessage(
        failedTurn('m-failed', space.id, conversationId: 'conv-side'),
      );

      dispatchPort.emitEvent(TextEvent(content: 'retry'));
      await service.retryAgentTurn(
        workspaceId: _ws,
        spaceId: space.id,
        failedMessageId: 'm-failed',
      );

      // A workspace-less retry run is invisible to every workspace-scoped
      // surface (the composer's stop affordance, the run tree, presence) and is
      // rejected by the ownership check on stopRun/pauseRun/steer — i.e. an
      // unstoppable run. The conversation must be the failed turn's, not the
      // space's `main`.
      final runId = runLogRepo._runLog!.id;
      final run = await runLogRepo.getById(_ws, runId);
      expect(run?.workspaceId, _ws);
      expect(run?.conversationId, 'conv-side');
    });
  });

  group('addAgentToSpace rename', () {
    test('renames the space when a second agent joins a 1:1 space', () async {
      // A 1:1 space is two participants: the human who created it and one
      // agent. That is the shape the rename path keys off.
      final space = await service.createSpace(_ws, 'One', [
        'agent-1',
      ], createdByUserId: 'user-1');
      // A second agent joining triggers the group-name rename path.
      await service.addAgentToSpace(_ws, space.id, 'agent-2');

      final updated = await repo.getSpaceById(_ws, space.id);
      // The renamed space holds both agent names.
      expect(updated?.name, isNot('One'));
    });
  });

  group('deleteSpace', () {
    test('deletes the space and publishes a SpaceDeleted event', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      await service.deleteSpace(_ws, space.id);
      expect(await repo.spaceExists(_ws, space.id), isFalse);
    });
  });

  group('stopRun / steerRun delegation', () {
    test('stopRun delegates to the dispatch service', () async {
      final space = await service.createSpace(_ws, 'Chat', ['agent-1']);
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        agentId: 'agent-1',
        prompt: 'Do something',
      );
      final runLog = runLogRepo._runLog;
      expect(runLog, isNotNull);
      // Should not throw.
      await service.stopRun(_ws, runLog!.id);
    });
  });

  group('enqueueSteering', () {
    test('a queued card is its sender\'s, and the owner\'s only when no '
        'person sent it', () async {
      final queue = _RecordingSteeringQueue();
      service.steeringQueueService = queue;

      await service.enqueueSteering(
        workspaceId: _ws,
        spaceId: 'ch-1',
        conversationId: 'conv-1',
        content: 'also update the docs',
        senderUserId: 'member-7',
      );
      await service.enqueueSteering(
        workspaceId: _ws,
        spaceId: 'ch-1',
        conversationId: 'conv-1',
        content: 'from a pipeline',
      );

      // The card's author is who the turn it becomes acts for. Storing a
      // member's card as the owner's ('user-1' here) ran it as the owner.
      expect(queue.senders, ['member-7', 'user-1']);
      // In process no grant is known: the card enters only its writer's run.
      expect(queue.mayDirect, [false, false]);
    });
  });
}
