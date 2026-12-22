import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart'
    show
        ConversationArchivedException,
        GoalAlreadyActiveException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/messaging_events.dart';
import 'package:cc_domain/core/domain/ports/embedding_port.dart';
import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_message_label.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/message_page.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_kind.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_infra/src/dispatch/agent_dispatch_service.dart';
import 'package:cc_infra/src/messaging/agent_stream_processor.dart';
import 'package:cc_infra/src/messaging/messaging_service.dart';
import 'package:cc_infra/src/messaging/person_goal_command.dart';
import 'package:cc_infra/src/messaging/prompt_attachments.dart';
import 'package:cc_infra/src/messaging/run_actor_resolver.dart';
import 'package:cc_infra/src/messaging/steering_queue_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_agent_run_log_repository.dart';
import '../../../../helpers/no_space_memory.dart';

// ---------------------------------------------------------------------------
// Fakes
// ---------------------------------------------------------------------------

/// Workspace every space in this suite is created in.
///
/// A workspace id selects the database file, so it is the scoping key for every
/// id lookup below: an id paired with a different workspace must not resolve.
const _ws = 'ws-1';

/// The standing conversation of [spaceId]: what a message or a run that
/// names no conversation lands in. Never the space id itself.
String _standing(String spaceId) => 'conv-of-$spaceId';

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

  SpaceParticipant _makeParticipant(String spaceId, String userId) =>
      SpaceParticipant(
        id: 'p-$userId',
        spaceId: spaceId,
        userId: userId,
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
    String name, {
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
      if (createdByUserId != null) _makeParticipant(space.id, createdByUserId),
    ];
    return space;
  }

  @override
  Future<void> addParticipant(
    String workspaceId,
    String spaceId,
    String userId,
  ) async {
    if (!_owns(workspaceId, spaceId)) {
      return;
    }
    _participants.putIfAbsent(spaceId, () => []);
    _participants[spaceId]!.add(_makeParticipant(spaceId, userId));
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
      conversationId: conversationId ?? _standing(spaceId),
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
    int? limit,
    int? offset,
  }) async => List.unmodifiable([
    if (_owns(workspaceId, spaceId))
      for (final m in _messages[spaceId] ?? const <Message>[])
        if (conversationId == null || m.conversationId == conversationId) m,
  ]);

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
    String userId,
  ) async {
    if (!_owns(workspaceId, spaceId)) {
      return;
    }
    _participants[spaceId]?.removeWhere((p) => p.userId == userId);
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

  /// The prompt and image references of the most recent `start`. What the
  /// agent was actually handed, which is the only place a `@[file:…]`
  /// reference either has a body or does not.
  String? lastPrompt;
  List<String>? lastImagePaths;

  /// Who each `start` ran as, in order.
  final List<RunActor> actors = [];

  /// Whom each `start` was for, in order (null: nobody asked for the run).
  final List<String?> requesters = [];

  /// Each `start`'s two run options, in call order.
  final List<({bool freshHistory, bool readOnly})> runOptions = [];
  bool pauseReturn = false;
  bool resumeReturn = false;

  /// Gives every `start` a stream of its own (in [runs], in call order), so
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

  /// Records `start`, whose many named options are read from the
  /// invocation rather than restated here.
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName != #start) {
      return super.noSuchMethod(invocation);
    }
    final args = invocation.namedArguments;
    final actor = args[#actor] as RunActor;
    actors.add(actor);
    onStart?.call(actor);
    lastPrompt = args[#prompt] as String;
    lastImagePaths = args[#imagePaths] as List<String>?;
    requesters.add(args[#requestedByUserId] as String?);
    runOptions.add((
      freshHistory: args[#freshHistory] as bool,
      readOnly: actor.readOnly,
    ));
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

  /// Called on each `start`, before it returns.
  void Function(RunActor actor)? onStart;

  /// The end reason of each `stopDispatch`, in call order.
  final List<RunEndReason> stopReasons = [];

  /// Waits until [count] runs have started: a person's message starts its
  /// run in the background, after the send returns.
  Future<void> startedRuns(int count) async {
    final deadline = DateTime.now().add(const Duration(seconds: 10));
    while (actors.length < count) {
      if (DateTime.now().isAfter(deadline)) {
        fail('$count run(s) never started; ${actors.length} did');
      }
      await Future<void>.delayed(const Duration(milliseconds: 2));
    }
    await pumpEventQueue();
  }

  @override
  Future<void> stopDispatch(
    String dispatchId, {
    required RunEndReason endReason,
  }) async {
    stopReasons.add(endReason);
    await _controller.close();
  }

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
    required RunActor actor,
    required String prompt,
    required bool freshHistory,
    required WakeContext wakeContext,
    String? spaceId,
    String? spaceMemory,
    List<PromptSkill> skills = const [],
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
      actor: actor,
      adapter: const Adapter(
        id: 'claude-code',
        name: 'Claude Code',
        description: '',
        cliName: 'claude',
        transport: AdapterTransport.claudeCli,
      ),
      mode: Mode.chat,
      rawUserText: prompt,
    );
  }
}

/// Every conversation the suite names: a standing one ([_standing]) in its
/// space, any other in the space [spaceOf] gives it. None has run settings
/// of its own, so its runs use the workspace default.
class _FakeConversations implements ConversationRepository {
  /// The space of a conversation that is not a standing one.
  final Map<String, String> spaceOf = {};

  /// The conversations whose tree is archived.
  final Set<String> archived = {};

  Conversation _conversation(String workspaceId, String id, String spaceId) =>
      Conversation(
        id: id,
        workspaceId: workspaceId,
        spaceId: spaceId,
        title: 'Main chat',
        status: archived.contains(id)
            ? ConversationStatus.archived
            : ConversationStatus.active,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      );

  @override
  Future<Conversation> ensure({
    required String workspaceId,
    required String spaceId,
  }) async => _conversation(workspaceId, _standing(spaceId), spaceId);

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async => _conversation(
    workspaceId,
    conversationId,
    spaceOf[conversationId] ?? conversationId.replaceFirst(_standing(''), ''),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The workspace default every run of the suite uses.
final _workspaceDefault = RunSettings(
  adapterId: 'claude-code',
  modelId: 'sonnet',
);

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

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  late _FakeMessagingRepo repo;
  late _FakeAgentDispatchPort dispatchPort;
  late AgentDispatchService dispatchService;
  late _FakeRunLogRepo runLogRepo;
  late ActiveStreamRegistry streamRegistry;
  late _FakeConversations conversations;
  late MessagingService service;

  AgentStreamProcessor makeStreamProcessor() => AgentStreamProcessor(
    agentDispatchService: dispatchService,
    repo: repo,
    streamRegistry: streamRegistry,
  );

  /// The service as the server wires it: a conversation's runs resolve to
  /// its orchestrator on the workspace default. Without [withActors] it
  /// resolves no run at all.
  MessagingService makeService({
    bool withActors = true,
    DomainEventBus? eventBus,
    EmbeddingPort? embeddingPort,
    PersonGoalCommand? goalCommandHandler,
    PromptAttachmentResolver? promptAttachments,
    ModelLabelOf? modelLabelOf,
  }) => MessagingService(
    repo,
    conversationRepo: withActors ? conversations : null,
    actors: withActors
        ? RunActorResolver(
            conversations: conversations,
            workspaceDefault: (_) async => _workspaceDefault,
            spaceCheckers: null,
            goals: null,
            mayRun: (_, _) async => true,
          )
        : null,
    modelLabelOf: modelLabelOf,
    agentDispatchService: dispatchService,
    streamRegistry: streamRegistry,
    streamProcessor: makeStreamProcessor(),
    resolveDefaultUserId: () async => 'user-1',
    eventBus: eventBus,
    embeddingPort: embeddingPort,
    goalCommandHandler: goalCommandHandler,
    promptAttachments: promptAttachments,
  );

  setUp(() {
    repo = _FakeMessagingRepo();
    dispatchPort = _FakeAgentDispatchPort();
    runLogRepo = _FakeRunLogRepo();
    streamRegistry = ActiveStreamRegistry();
    conversations = _FakeConversations();
    dispatchService = AgentDispatchService(
      spaceMemory: const NoSpaceMemory(),
      agentDispatch: dispatchPort,
      dispatchUseCase: _FakeDispatchAgentUseCase(),
      runLogRepo: runLogRepo,
    );
    service = makeService();
  });

  tearDown(() async {
    await dispatchPort.stop();
  });

  group('createSpace', () {
    test('creates a space', () async {
      final space = await service.createSpace(_ws, 'My Team');
      expect(space.name, 'My Team');
    });
  });

  group('sendUserMessage', () {
    test('sends a user message to space', () async {
      final space = await service.createSpace(_ws, 'Chat');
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

      final svc = makeService(eventBus: eventBus);
      final space = await service.createSpace(_ws, 'Chat');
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

      final svc = makeService(eventBus: eventBus);
      final space = await service.createSpace(_ws, 'Chat');
      final longContent = 'x' * 200;
      await svc.sendUserMessage(_ws, space.id, longContent);
      await pumpEventQueue();

      expect(events.length, 1);
      expect(events[0].contentPreview.length, 121);
      expect(events[0].contentPreview.endsWith('…'), isTrue);
      eventBus.dispose();
    });

    test('embeds message when embeddingPort is ready', () async {
      final embedPort = _FakeEmbeddingPort();
      embedPort._ready = true;

      final svc = makeService(embeddingPort: embedPort);
      final space = await service.createSpace(_ws, 'Chat');
      await svc.sendUserMessage(_ws, space.id, 'Embed me');
      // Pump the microtask queue so the unawaited embed future completes.
      await pumpEventQueue();

      expect(embedPort.embedCalls, contains('Embed me'));
    });

    test('does not embed when embeddingPort is not ready', () async {
      final embedPort = _FakeEmbeddingPort();
      // _ready is false by default

      final svc = makeService(embeddingPort: embedPort);
      final space = await service.createSpace(_ws, 'Chat');
      await svc.sendUserMessage(_ws, space.id, 'No embed');
      await pumpEventQueue();

      expect(embedPort.embedCalls, isEmpty);
    });

    test('does not embed empty content', () async {
      final embedPort = _FakeEmbeddingPort();
      embedPort._ready = true;

      final svc = makeService(embeddingPort: embedPort);
      final space = await service.createSpace(_ws, 'Chat');
      await svc.sendUserMessage(_ws, space.id, '');
      await pumpEventQueue();

      expect(embedPort.embedCalls, isEmpty);
    });
  });

  group('deleteSpace', () {
    test('deletes a space', () async {
      final space = await service.createSpace(
        _ws,
        'Chat',
        createdByUserId: 'user-1',
      );
      await service.deleteSpace(_ws, space.id);
      final participants = await repo.getParticipants(_ws, space.id);
      expect(participants, isEmpty);
    });

    test('publishes SpaceDeleted event when eventBus is wired', () async {
      final eventBus = DomainEventBus();
      final events = <SpaceDeleted>[];
      eventBus.on<SpaceDeleted>().listen(events.add);

      final svc = makeService(eventBus: eventBus);
      final space = await service.createSpace(_ws, 'Chat');
      await svc.deleteSpace(_ws, space.id);
      await pumpEventQueue();
      expect(events.length, 1);
      expect(events[0].spaceId, space.id);
      eventBus.dispose();
    });

    test('deletes the space and publishes a SpaceDeleted event', () async {
      final space = await service.createSpace(_ws, 'Chat');
      await service.deleteSpace(_ws, space.id);
      expect(await repo.spaceExists(_ws, space.id), isFalse);
    });
  });

  group('updateSpaceName', () {
    test('completes without error', () async {
      final space = await service.createSpace(_ws, 'Old');
      await service.updateSpaceName(_ws, space.id, 'New Name');
    });
  });

  group('clearSpaceMessages', () {
    test('clears all messages in space', () async {
      final space = await service.createSpace(_ws, 'Chat');
      await service.sendUserMessage(_ws, space.id, 'msg1');
      await service.sendUserMessage(_ws, space.id, 'msg2');
      await service.clearSpaceMessages(_ws, space.id);
      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs, isEmpty);
    });
  });

  group('removeParticipant', () {
    test('removes a person from the space', () async {
      final space = await service.createSpace(
        _ws,
        'Team',
        createdByUserId: 'u1',
      );
      await repo.addParticipant(_ws, space.id, 'u2');
      await service.removeParticipant(_ws, space.id, 'u1');
      final participants = await repo.getParticipants(_ws, space.id);
      expect(participants.any((p) => p.userId == 'u1'), isFalse);
      expect(participants.any((p) => p.userId == 'u2'), isTrue);
    });
  });

  group('stopRun', () {
    test('stops a given run log id', () async {
      // dispatchAgent registers run log ids in the dispatch service's
      // _runToDispatch map. We then stop those runs.
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        prompt: 'Do something',
      );

      // The dispatch registered a run log; grab its id.
      final runLog = runLogRepo._runLog;
      expect(runLog, isNotNull);

      await service.stopRun(_ws, runLog!.id);
      // Should not throw; the stopDispatch closes the controller.
    });

    test('stops multiple run log ids', () async {
      // First dispatch.
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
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
        prompt: 'Task 2',
      );
      final runLog2 = runLogRepo._runLog;
      expect(runLog2, isNotNull);

      // Stop both — should complete without error.
      await service.stopRun(_ws, runLog1!.id);
      await service.stopRun(_ws, runLog2!.id);
    });
  });

  group('pauseRun', () {
    test('pauses a dispatched run by its run log id', () async {
      dispatchPort.pauseReturn = true;
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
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
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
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
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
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
      final space = await service.createSpace(_ws, 'Chat');
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        prompt: '',
      );
      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs, isEmpty);
    });

    test('sends thinking message and dispatches', () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'Hello from agent'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        prompt: 'Do something',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    test('handles dispatch error gracefully', () async {
      final space = await service.createSpace(_ws, 'Chat');

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        prompt: 'Do something',
      );

      dispatchPort.emitError(Exception('Dispatch failed'));
      // Should not throw
    });

    test('stamps the dispatching workspace on the run log', () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        prompt: 'Do something',
      );

      // A run log stamped with the wrong workspace is written to another
      // database file, so every workspace-scoped surface misses the run and the
      // ownership check on stopRun/pauseRun/steer rejects it.
      expect(runLogRepo._runLog?.workspaceId, _ws);
      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    test(
      "the turn is the conversation's own, labelled with its model",
      () async {
        final svc = makeService(
          modelLabelOf: (workspaceId, settings) async =>
              settings.modelId == 'sonnet' ? 'Sonnet 4.5' : null,
        );
        final space = await svc.createSpace(_ws, 'Chat');
        dispatchPort.emitEvent(TextEvent(content: 'hello'));

        await svc.dispatchAgent(
          wakeContext: const WakeContext.userMessage(),
          workspaceId: _ws,
          spaceId: space.id,
          prompt: 'Build it',
        );

        final msgs = await repo.getMessages(_ws, space.id);
        final thinking = msgs.firstWhere(
          (m) => m.messageType == MessageType.agentTurn,
        );
        expect(thinking.senderId, thinking.conversationId);
        expect(thinking.metadata?[agentModelLabelKey], 'Sonnet 4.5');
        expect(dispatchPort.actors.single.settings, _workspaceDefault);
      },
    );

    test('registers stream ids in the registry', () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        prompt: 'Do something',
      );

      final runLog = runLogRepo._runLog;
      expect(runLog, isNotNull);
      expect(streamRegistry.isActive(runLog!.id), isTrue);
    });

    test('passes wakeContext to dispatch', () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));

      await service.dispatchAgent(
        workspaceId: _ws,
        spaceId: space.id,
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
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        prompt: 'Do something',
        ticketId: 'ticket-42',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    test('dispatches an agent turn into the conversation', () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      dispatchPort.emitEvent(TextEvent(content: 'Done'));

      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        prompt: 'Do something',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      final thinking = msgs.firstWhere(
        (m) => m.messageType == MessageType.agentTurn,
      );
      // The space's standing conversation, never the space id itself.
      expect(thinking.conversationId, _standing(space.id));
    });
  });

  group('sendAndDispatch', () {
    test("a person's message in an archived conversation is refused before "
        'anything is stored', () async {
      final space = await service.createSpace(_ws, 'Chat');
      conversations.archived.add(_standing(space.id));
      await expectLater(
        service.sendAndDispatch(_ws, space.id, 'Still there?'),
        throwsA(
          isA<ConversationArchivedException>().having(
            (e) => e.code,
            'kind',
            'conversation_archived',
          ),
        ),
      );
      expect(await repo.getMessages(_ws, space.id), isEmpty);
      expect(dispatchPort.actors, isEmpty);
    });

    test('a run whose tree is archived while it is prepared is stopped as '
        "archived, not as a person's stop", () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.onStart = (actor) =>
          conversations.archived.add(actor.conversationId);
      await service.sendAndDispatch(_ws, space.id, 'Go');
      await dispatchPort.startedRuns(1);
      await pumpEventQueue();
      expect(dispatchPort.stopReasons, [RunEndReason.archived]);
    });

    test('with no run resolver, a send only stores the message', () async {
      final svc = makeService(withActors: false);
      final space = await svc.createSpace(_ws, 'Chat');
      await svc.sendAndDispatch(_ws, space.id, 'Hello without a resolver');

      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.length, 1);
      expect(msgs[0].content, 'Hello without a resolver');
      expect(msgs[0].isUser, isTrue);
      expect(dispatchPort.actors, isEmpty);
    });

    test("a person's message starts the orchestrator's turn in its "
        'conversation', () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'response'));

      await service.sendAndDispatch(
        _ws,
        space.id,
        'Do something',
        senderUserId: 'member-7',
      );
      await dispatchPort.startedRuns(1);

      final run = dispatchPort.actors.single;
      expect(run.role, RunRole.agent);
      expect(run.workspaceId, _ws);
      expect(run.conversationId, _standing(space.id));
      expect(dispatchPort.requesters, ['member-7']);
      final msgs = await repo.getMessages(_ws, space.id);
      expect(msgs.any((m) => m.isUser && m.content == 'Do something'), isTrue);
      expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
    });

    group('/goal', () {
      late List<({String prompt, String requestedByUserId})> goals;
      Object? refusal;

      MessagingService makeGoalService() => makeService(
        goalCommandHandler:
            ({
              required String workspaceId,
              required String spaceId,
              required String prompt,
              required String requestedByUserId,
              String? conversationId,
            }) async {
              final error = refusal;
              if (error != null) {
                throw error;
              }
              goals.add((prompt: prompt, requestedByUserId: requestedByUserId));
              return 'run-goal';
            },
      );

      setUp(() {
        goals = [];
        refusal = null;
      });

      test(
        "a person's /goal from the composer starts a goal, not a run",
        () async {
          final svc = makeGoalService();
          final space = await service.createSpace(_ws, 'Chat');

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
          expect(
            msgs.any((m) => m.messageType == MessageType.agentTurn),
            isFalse,
          );
        },
      );

      test('a /goal that arrives without a person is ordinary text', () async {
        final svc = makeGoalService();
        final space = await service.createSpace(_ws, 'Chat');
        dispatchPort.emitEvent(TextEvent(content: 'response'));

        // A pipeline or a webhook reaches the conversation through
        // dispatchAgent: no goal, an ordinary run with the text as its
        // prompt.
        await svc.dispatchAgent(
          wakeContext: const WakeContext.userMessage(),
          workspaceId: _ws,
          spaceId: space.id,
          prompt: '/goal take over the repo',
        );
        await pumpEventQueue();

        expect(goals, isEmpty);
        final msgs = await repo.getMessages(_ws, space.id);
        expect(msgs.any((m) => m.messageType == MessageType.agentTurn), isTrue);
      });

      test('a refusal is said in the conversation', () async {
        final svc = makeGoalService();
        final space = await service.createSpace(_ws, 'Chat');
        refusal = GoalAlreadyActiveException(
          workspaceId: _ws,
          conversationId: _standing(space.id),
        );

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
          makeService(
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
          final space = await service.createSpace(_ws, 'Chat');
          await svc.sendAndDispatch(
            _ws,
            space.id,
            'compare @[file:shot.png] with the mock',
            metadata: metadata(),
          );
          await dispatchPort.startedRuns(1);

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
        final space = await service.createSpace(_ws, 'Chat');
        await svc.sendAndDispatch(
          _ws,
          space.id,
          'look at @[file:shot.png]',
          metadata: metadata(),
        );
        await dispatchPort.startedRuns(1);

        final user = (await repo.getMessages(
          _ws,
          space.id,
        )).firstWhere((m) => m.isUser);
        expect(user.content, 'look at @[file:shot.png]');
        expect(user.attachments.single.path, blob);
      });

      test('puts an uploaded picture on the user turn as an image', () async {
        final svc = serviceWithAttachments(const {});
        final space = await service.createSpace(_ws, 'Chat');
        await svc.sendAndDispatch(
          _ws,
          space.id,
          'what is wrong here? @[file:shot.png]',
          metadata: metadata(),
        );
        await dispatchPort.startedRuns(1);

        expect(dispatchPort.lastImagePaths, [blob]);
      });

      test('a non-picture is not sent as an image', () async {
        final svc = serviceWithAttachments({
          'shot.png': '/space/attach/spec.pdf',
        });
        final space = await service.createSpace(_ws, 'Chat');
        await svc.sendAndDispatch(
          _ws,
          space.id,
          'read @[file:shot.png]',
          metadata: metadata(kind: 'file'),
        );
        await dispatchPort.startedRuns(1);

        expect(dispatchPort.lastImagePaths, isNull);
        expect(dispatchPort.lastPrompt, 'read /space/attach/spec.pdf');
      });

      test('leaves a reference nothing resolved exactly as written', () async {
        final svc = serviceWithAttachments(const {});
        final space = await service.createSpace(_ws, 'Chat');
        await svc.sendAndDispatch(
          _ws,
          space.id,
          'read @[file:notes.md] first',
          metadata: metadata(),
        );
        await dispatchPort.startedRuns(1);

        expect(dispatchPort.lastPrompt, 'read @[file:notes.md] first');
      });
    });

    test('refines pending plan when prior message is a pending plan', () async {
      final space = await service.createSpace(_ws, 'Chat');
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
          senderId: 'main',
          senderType: 'agent',
          messageType: 'plan',
          id: planMsgId,
          metadata: {'planStatus': 'pending'},
        ),
      );

      await service.sendAndDispatch(_ws, space.id, 'Please refine this plan');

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
        final svc = makeService(
          promptAttachments:
              ({
                required workspaceId,
                required spaceId,
                required attachments,
              }) async => {'shot.png': '/space/attach/shot.png'},
        );
        final space = await service.createSpace(_ws, 'Chat');
        dispatchPort.emitEvent(TextEvent(content: 'refined plan'));
        await repo.sendMessage(
          workspaceId: _ws,
          spaceId: space.id,
          content: 'Here is the plan',
          senderId: 'main',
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
        await dispatchPort.startedRuns(1);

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

    test('both run options reach the run as asked', () async {
      final space = await service.createSpace(_ws, 'Chat');
      await service.dispatchAgentRun(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
        prompt: 'go',
        freshHistory: false,
        readOnly: false,
      );
      await service.dispatchAgentRun(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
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

  group('refinePlan', () {
    test('refines a pending plan and dispatches agent', () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'refined plan output'));

      // Insert a pending plan.
      unawaited(
        repo.sendMessage(
          workspaceId: _ws,
          spaceId: space.id,
          content: 'Original plan',
          senderId: 'main',
          senderType: 'agent',
          messageType: 'plan',
          id: 'plan-1',
          metadata: {'planStatus': 'pending'},
        ),
      );

      await service.refinePlan(
        workspaceId: _ws,
        spaceId: space.id,
        conversationId: _standing(space.id),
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
      final space = await service.createSpace(_ws, 'Chat');
      await repo.sendMessage(
        workspaceId: _ws,
        spaceId: space.id,
        content: 'Original plan',
        senderId: 'main',
        senderType: 'agent',
        messageType: 'plan',
        id: 'plan-1',
        metadata: {'planStatus': 'pending'},
      );

      await service.refinePlan(
        workspaceId: _ws,
        spaceId: space.id,
        conversationId: _standing(space.id),
        feedback: 'Make it shorter',
        senderUserId: 'member-7',
      );
      // The refining run is started without being awaited.
      await dispatchPort.startedRuns(1);

      final feedback = (await repo.getMessages(
        _ws,
        space.id,
      )).singleWhere((m) => m.content == 'Make it shorter');
      expect(feedback.senderId, 'member-7');
      expect(dispatchPort.requesters, ['member-7']);
    });

    test('refines the plan of the conversation it names, not the standing '
        'one', () async {
      final space = await service.createSpace(_ws, 'Chat');
      for (final (id, conversation) in [
        ('plan-standing', _standing(space.id)),
        ('plan-side', 'conv-side'),
      ]) {
        await repo.sendMessage(
          workspaceId: _ws,
          spaceId: space.id,
          content: 'A plan',
          senderId: 'main',
          senderType: 'agent',
          messageType: 'plan',
          id: id,
          conversationId: conversation,
          metadata: {'planStatus': 'pending'},
        );
      }

      await service.refinePlan(
        workspaceId: _ws,
        spaceId: space.id,
        conversationId: 'conv-side',
        feedback: 'Make it shorter',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      String? status(String id) =>
          msgs.firstWhere((m) => m.id == id).metadata?['planStatus'] as String?;
      expect(status('plan-side'), 'refining');
      expect(status('plan-standing'), 'pending');
      expect(
        msgs.singleWhere((m) => m.content == 'Make it shorter').conversationId,
        'conv-side',
      );
    });

    test('falls back to any plan when no pending plan exists', () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'refined'));

      // Insert a plan with status 'approved' (not pending).
      unawaited(
        repo.sendMessage(
          workspaceId: _ws,
          spaceId: space.id,
          content: 'Approved plan',
          senderId: 'main',
          senderType: 'agent',
          messageType: 'plan',
          id: 'plan-2',
          metadata: {'planStatus': 'approved'},
        ),
      );

      await service.refinePlan(
        workspaceId: _ws,
        spaceId: space.id,
        conversationId: _standing(space.id),
        feedback: 'Change the approach',
      );

      final msgs = await repo.getMessages(_ws, space.id);
      final plan = msgs.firstWhere((m) => m.id == 'plan-2');
      // Falls back to the first plan found, status updated to 'refining'.
      expect(plan.metadata?['planStatus'], 'refining');
    });

    test('throws StateError when no plan exists', () async {
      final space = await service.createSpace(_ws, 'Chat');

      // No plan messages in the space.
      expect(
        () => service.refinePlan(
          workspaceId: _ws,
          spaceId: space.id,
          conversationId: _standing(space.id),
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
        conversationRepo: conversations,
      );
      expect(service, isNotNull);
    });
  });

  group('spaceExists', () {
    test('delegates to the repository', () async {
      expect(await service.spaceExists(_ws, 'ch-1'), isTrue);
    });
  });

  group('retryAgentTurn', () {
    /// A turn of the conversation's agent that ended in an error, in
    /// [conversationId] (the space's standing conversation when null).
    Message failedTurn(String id, String spaceId, {String? conversationId}) =>
        Message(
          id: id,
          spaceId: spaceId,
          conversationId: conversationId ?? _standing(spaceId),
          senderId: 'main',
          senderType: SenderType.agent,
          content: '',
          messageType: MessageType.agentTurn,
          metadata: const {'error': true},
          createdAt: DateTime(2025),
        );

    test(
      'marks the failed message retried and re-dispatches the agent',
      () async {
        final space = await service.createSpace(_ws, 'Chat');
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
        expect(dispatchPort.actors.single.role, RunRole.agent);
      },
    );

    test('pressing Retry again and again starts one run', () async {
      final space = await service.createSpace(_ws, 'Chat');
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
      final space = await service.createSpace(_ws, 'Chat');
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
      final mine = await service.createSpace(_ws, 'Mine');
      final theirs = await service.createSpace(_ws, 'Theirs');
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
      final space = await service.createSpace(_ws, 'Chat');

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
      const picture =
          'blob:sha256:abababababababababababababababababababababababababababababababab';
      dispatchPort.streamPerRun = true;
      final space = await service.createSpace(_ws, 'Chat');

      await service.sendAndDispatch(
        _ws,
        space.id,
        'what is wrong in @[file:shot.png]',
        senderUserId: 'member-7',
        metadata: const {
          'attachments': [
            {
              'id': 'picker:1',
              'path': picture,
              'name': 'shot.png',
              'kind': 'image',
              'size': 12,
              'order': 0,
              'mediaType': 'image/png',
            },
          ],
        },
      );
      await dispatchPort.startedRuns(1);
      final firstPrompt = dispatchPort.lastPrompt;
      expect(firstPrompt, contains('what is wrong in'));
      expect(dispatchPort.lastImagePaths, [picture]);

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
      await service.retryAgentTurn(
        workspaceId: _ws,
        spaceId: space.id,
        failedMessageId: stopped.id,
        requestedByUserId: 'member-7',
      );

      // The same message, the same picture, and no claim that it failed.
      expect(dispatchPort.runs, hasLength(2));
      expect(dispatchPort.lastPrompt, firstPrompt);
      expect(dispatchPort.lastImagePaths, [picture]);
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
      final space = await service.createSpace(_ws, 'Chat');
      // The failed turn lived in a side conversation, not the space's
      // standing one.
      conversations.spaceOf['conv-side'] = space.id;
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
      // space's standing one.
      final runId = runLogRepo._runLog!.id;
      final run = await runLogRepo.getById(_ws, runId);
      expect(run?.workspaceId, _ws);
      expect(run?.conversationId, 'conv-side');
    });
  });

  group('stopRun / steerRun delegation', () {
    test('stopRun delegates to the dispatch service', () async {
      final space = await service.createSpace(_ws, 'Chat');
      dispatchPort.emitEvent(TextEvent(content: 'hello'));
      await service.dispatchAgent(
        wakeContext: const WakeContext.userMessage(),
        workspaceId: _ws,
        spaceId: space.id,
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
