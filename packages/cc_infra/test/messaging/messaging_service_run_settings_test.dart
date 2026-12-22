import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        ChildConversationRefusedException,
        ConversationArchivedException,
        RunSettingsMissingException,
        RunSettingsSource,
        RunSettingsUnavailableException,
        SpaceArchivedException;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/isolation/path_lock_manager.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/message_page.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_infra/cc_infra.dart'
    show
        AgentDispatchService,
        AgentStreamProcessor,
        MessagingService,
        RunActorResolver;
import 'package:cc_infra/src/messaging/child_conversation_runs.dart';
import 'package:cc_infra/src/messaging/dispatch_or_say.dart'
    show runNotStartedText;
import 'package:test/test.dart';

import '../helpers/no_space_memory.dart';

final _sonnet = RunSettings(adapterId: 'cc-harness', modelId: 'sonnet');
final _opus = RunSettings(adapterId: 'cc-harness', modelId: 'opus');
final _haiku = RunSettings(
  adapterId: 'cc-harness',
  modelId: 'haiku',
  effort: 'low',
);

class _Prepare implements DispatchAgentUseCase {
  /// Held open, a run's preparation waits until it completes.
  Future<void>? gate;

  /// Set, preparation fails.
  bool fails = false;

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
    await gate;
    if (fails) {
      throw StateError('the sandbox is gone');
    }
    return _prepared(actor, prompt);
  }

  PreparedDispatch _prepared(RunActor actor, String prompt) => PreparedDispatch(
    effectivePrompt: prompt,
    promptParts: AgentPromptParts(
      userText: prompt,
      standing: '',
      turnContext: '',
      conversationContext: '',
      fullPrompt: prompt,
      standingRevision: 'rev-1',
      conversationEntries: const [],
      turnSections: const [],
    ),
    actor: actor,
    adapter: builtInAdapter,
    mode: Mode.chat,
    rawUserText: prompt,
  );
}

/// Records who each run starts as.
class _Port implements AgentDispatchPort {
  final started = <RunActor>[];
  final stopped = <String>[];

  @override
  bool get readOnlyRunsAvailable => true;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #start) {
      started.add(invocation.namedArguments[#actor] as RunActor);
      return DispatchHandle(
        dispatchId: 'disp-${started.length}',
        events: const Stream<AgentProcessEvent>.empty(),
      );
    }
    if (invocation.memberName == #stopDispatch) {
      stopped.add(invocation.positionalArguments.first as String);
      return Future<void>.value();
    }
    return super.noSuchMethod(invocation);
  }
}

class _Repo implements MessagingRepository {
  final sent = <({String senderId, String content, String messageType})>[];

  /// The stored conversation a retry reads, oldest first.
  final stored = <Message>[];

  /// Every metadata write, by message id.
  final metadataWrites = <String, Map<String, dynamic>?>{};

  @override
  Future<Message?> getMessageById(String workspaceId, String messageId) async =>
      stored.where((m) => m.id == messageId).firstOrNull;

  @override
  Future<MessagePage> getMessagePage(
    String workspaceId,
    String spaceId,
    String conversationId, {
    int limit = defaultMessagePageSize,
    String? cursor,
  }) async => MessagePage(
    messages: [
      for (final m in stored)
        if (m.conversationId == conversationId) m,
    ],
    hasMore: false,
  );

  @override
  Future<String> sendMessage({
    required String workspaceId,
    required String spaceId,
    required String content,
    required String senderId,
    required String senderType,
    String? conversationId,
    String messageType = 'text',
    Map<String, dynamic>? metadata,
    String? id,
  }) async {
    sent.add((senderId: senderId, content: content, messageType: messageType));
    return id ?? 'msg-${sent.length}';
  }

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) async => true;

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
    int? limit,
    int? offset,
  }) async => const [];

  /// Set, the space is archived.
  DateTime? spaceArchivedAt;

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async =>
      Space(
        id: spaceId,
        workspaceId: workspaceId,
        name: 'general',
        archivedAt: spaceArchivedAt,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      );

  @override
  Future<void> updateMessage(
    String workspaceId,
    String messageId, {
    String? content,
    Map<String, dynamic>? metadata,
    String? messageType,
    String? idempotencyKey,
  }) async => metadataWrites[messageId] = metadata;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Child conversation runs as the sub-agent service keeps them: a closed
/// child refuses a person when [refuse] is set, and a run of a child in
/// [closed] was stopped meanwhile.
class _ChildRuns implements ChildConversationRuns {
  final personMessages = <String>[];
  final starting = <String>[];
  final closed = <String>{};
  bool refuse = false;

  @override
  Future<void> beforePersonMessage(Conversation conversation) async {
    if (!conversation.isChild) {
      return;
    }
    if (refuse) {
      throw StateError('agent_roster_full');
    }
    personMessages.add(conversation.id);
  }

  @override
  Future<bool> runStarting(String workspaceId, String conversationId) async {
    starting.add(conversationId);
    return !closed.contains(conversationId);
  }
}

class _Conversations implements ConversationRepository {
  RunSettings? settings;

  /// Set, every root is archived.
  bool archived = false;

  /// Child conversations by id; any other id is a root.
  final children = <String, Conversation>{};

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async =>
      children[conversationId] ??
      Conversation(
        id: conversationId,
        workspaceId: workspaceId,
        spaceId: 'space-1',
        title: 'c',
        status: archived
            ? ConversationStatus.archived
            : ConversationStatus.active,
        runSettings: settings,
        skills: const ['review'],
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _Port port;
  late _Prepare prepare;
  late _Repo repo;
  late _Conversations conversations;
  late _ChildRuns childRuns;
  late RunSettings? workspaceDefault;
  late MessagingService messaging;
  // Models the workspace can no longer run.
  late Set<String> withdrawn;

  setUp(() {
    port = _Port();
    repo = _Repo();
    conversations = _Conversations();
    childRuns = _ChildRuns();
    workspaceDefault = null;
    withdrawn = {};
    final bus = DomainEventBus();
    final registry = ActiveStreamRegistry();
    final dispatch = AgentDispatchService(
      spaceMemory: const NoSpaceMemory(),
      agentDispatch: port,
      dispatchUseCase: prepare = _Prepare(),
      pathLock: PathLockManager(),
      eventBus: bus,
    );
    messaging = MessagingService(
      repo,
      actors: RunActorResolver(
        conversations: conversations,
        workspaceDefault: (ws) async => workspaceDefault,
        spaceCheckers: null,
        goals: null,
        mayRun: (ws, s) async => !withdrawn.contains(s.modelId),
      ),
      childRuns: childRuns,
      agentDispatchService: dispatch,
      streamRegistry: registry,
      streamProcessor: AgentStreamProcessor(
        agentDispatchService: dispatch,
        repo: repo,
        streamRegistry: registry,
      ),
      eventBus: bus,
    );
  });

  /// Sends [text] as the person. The orchestrator's run starts in the
  /// background: with [starts], returns once it has.
  Future<void> send(String text, {bool starts = true}) async {
    final before = port.started.length;
    await messaging.sendAndDispatch(
      'ws-1',
      'space-1',
      text,
      senderUserId: 'user-1',
      conversationId: 'conv-1',
    );
    if (!starts) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      return;
    }
    final deadline = DateTime.now().add(const Duration(seconds: 10));
    while (port.started.length == before) {
      if (DateTime.now().isAfter(deadline)) {
        fail('the orchestrator never started');
      }
      await Future<void>.delayed(const Duration(milliseconds: 2));
    }
  }

  /// Adds the child conversation `child-1` of `conv-1`.
  void child() => conversations.children['child-1'] = Conversation(
    id: 'child-1',
    workspaceId: 'ws-1',
    spaceId: 'space-1',
    title: 'scout',
    parentConversationId: 'conv-1',
    spawnDepth: 1,
    subAgentState: SubAgentState.idle,
    task: 'look around',
    runSettings: _haiku,
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );

  test('a message with no model anywhere is refused before anything is '
      'stored or started', () async {
    await expectLater(
      send('hello', starts: false),
      throwsA(isA<RunSettingsMissingException>()),
    );
    expect(repo.sent, isEmpty);
    expect(port.started, isEmpty);
  });

  test('a chat bridge message nothing can run on is stored with a row that '
      'says why, then refused', () async {
    await expectLater(
      messaging.sendAndDispatch(
        'ws-1',
        'space-1',
        'from slack',
        senderUserId: 'user-1',
        conversationId: 'conv-1',
        metadata: const {
          'chat': {'provider': 'slack'},
        },
      ),
      throwsA(isA<RunSettingsMissingException>()),
    );
    expect(repo.sent.first.content, 'from slack');
    expect(
      repo.sent.where((m) => m.messageType == 'system').single.content,
      runNotStartedText(const RunSettingsMissingException()),
    );
    expect(port.started, isEmpty);
  });

  test('a chat bridge message whose model cannot run here is stored with a '
      'row that says so, then refused as unavailable', () async {
    conversations.settings = _sonnet;
    withdrawn.add(_sonnet.modelId);
    await expectLater(
      messaging.sendAndDispatch(
        'ws-1',
        'space-1',
        'from slack',
        senderUserId: 'user-1',
        conversationId: 'conv-1',
        metadata: const {
          'chat': {'provider': 'slack'},
        },
      ),
      throwsA(isA<RunSettingsUnavailableException>()),
    );
    expect(repo.sent.first.content, 'from slack');
    expect(
      repo.sent.where((m) => m.messageType == 'system').single.content,
      contains('cannot run on this server'),
    );
    expect(port.started, isEmpty);
  });

  test('a message whose stored model can no longer run is refused as '
      'unavailable, before anything is stored or started', () async {
    conversations.settings = _sonnet;
    withdrawn.add(_sonnet.modelId);
    await expectLater(
      send('hello', starts: false),
      throwsA(
        isA<RunSettingsUnavailableException>().having(
          (e) => e.source,
          'source',
          RunSettingsSource.conversation,
        ),
      ),
    );
    expect(repo.sent, isEmpty);
    expect(port.started, isEmpty);
  });

  test('a stored message whose run fails to start gets a row that says '
      'so', () async {
    conversations.settings = _sonnet;
    prepare.fails = true;
    await send('hello', starts: false);
    expect(repo.sent.first.content, 'hello');
    final said = repo.sent.where((m) => m.messageType == 'system').single;
    expect(said.content, contains('The run could not start'));
    expect(said.content, contains('the sandbox is gone'));
  });

  test("the orchestrator runs on the conversation's model, else the "
      'workspace default', () async {
    workspaceDefault = _opus;
    await send('hello');
    expect(port.started.single.settings, _opus);
    conversations.settings = _sonnet;
    await send('again');
    final actor = port.started.last;
    expect(actor.role, RunRole.agent);
    expect(actor.settings, _sonnet);
    expect(actor.skills, ['review']);
  });

  test("a run's own settings win over the conversation's", () async {
    conversations.settings = _sonnet;
    await messaging.dispatchAgent(
      workspaceId: 'ws-1',
      spaceId: 'space-1',
      conversationId: 'conv-1',
      prompt: 'run the step',
      wakeContext: const WakeContext.userMessage(),
      runSettings: _opus,
      skills: const ['lint'],
    );
    final actor = port.started.single;
    expect(actor.settings, _opus);
    expect(actor.skills, ['lint']);
  });

  test("a person's message in a child conversation runs that child, after "
      'its root had room to reopen it', () async {
    conversations.settings = _sonnet;
    child();
    await messaging.sendAndDispatch(
      'ws-1',
      'space-1',
      'check the logs too',
      senderUserId: 'user-1',
      conversationId: 'child-1',
    );
    final deadline = DateTime.now().add(const Duration(seconds: 10));
    while (port.started.isEmpty) {
      if (DateTime.now().isAfter(deadline)) {
        fail('the child never started');
      }
      await Future<void>.delayed(const Duration(milliseconds: 2));
    }
    expect(childRuns.personMessages, ['child-1']);
    final actor = port.started.single;
    expect(actor.conversationId, 'child-1');
    expect(actor.role, RunRole.agent);
    expect(actor.settings, _haiku);
  });

  test('a person writing in a closed child whose root is full is refused '
      'before anything is stored or started', () async {
    conversations.settings = _sonnet;
    child();
    childRuns.refuse = true;
    await expectLater(
      messaging.sendAndDispatch(
        'ws-1',
        'space-1',
        'wake up',
        senderUserId: 'user-1',
        conversationId: 'child-1',
      ),
      throwsA(isA<StateError>()),
    );
    expect(repo.sent, isEmpty);
    expect(port.started, isEmpty);
  });

  test('a /plan message in a child is refused (its mode is fixed) before '
      'anything is stored or started', () async {
    conversations.settings = _sonnet;
    child();
    await expectLater(
      messaging.sendAndDispatch(
        'ws-1',
        'space-1',
        '/plan check the callers first',
        senderUserId: 'user-1',
        conversationId: 'child-1',
      ),
      throwsA(
        isA<ChildConversationRefusedException>().having(
          (e) => e.code,
          'kind',
          ChildConversationRefusedException.childModeKind,
        ),
      ),
    );
    expect(repo.sent, isEmpty);
    expect(port.started, isEmpty);
    expect(childRuns.personMessages, isEmpty);
  });

  test("a child conversation's run is a child run on its own settings, and "
      'marks it running', () async {
    conversations.settings = _sonnet;
    child();
    await messaging.dispatchAgentRun(
      workspaceId: 'ws-1',
      spaceId: 'space-1',
      conversationId: 'child-1',
      prompt: 'go',
      wakeContext: const WakeContext.userMessage(),
      freshHistory: false,
    );
    final actor = port.started.single;
    expect(actor.conversationId, 'child-1');
    expect(actor.settings, _haiku);
    expect(childRuns.starting, ['child-1']);
    expect(port.stopped, isEmpty);
  });

  test("a close that lands while a child's run is being prepared stays, and "
      'the run is stopped as soon as it exists', () async {
    conversations.settings = _sonnet;
    child();
    final gate = Completer<void>();
    prepare.gate = gate.future;
    final dispatching = messaging.dispatchAgentRun(
      workspaceId: 'ws-1',
      spaceId: 'space-1',
      conversationId: 'child-1',
      prompt: 'go',
      wakeContext: const WakeContext.userMessage(),
      freshHistory: false,
    );
    await Future<void>.delayed(Duration.zero);
    // A person closes it: there is no run row yet to stop.
    childRuns.closed.add('child-1');
    gate.complete();
    final runId = await dispatching;
    expect(runId, isNotNull);
    expect(port.stopped, ['disp-1']);
  });

  test("the checker's run is read-only on the conversation's model", () async {
    conversations.settings = _sonnet;
    await messaging.dispatchAgentRun(
      workspaceId: 'ws-1',
      spaceId: 'space-1',
      conversationId: 'conv-1',
      runRole: RunRole.checker,
      prompt: 'review the claim',
      wakeContext: const WakeContext.userMessage(),
      freshHistory: true,
    );
    final actor = port.started.single;
    expect(actor.role, RunRole.checker);
    expect(actor.readOnly, isTrue);
    expect(actor.settings, _sonnet);
  });

  test('a retry without an override on settings that cannot run here is '
      'refused with where they came from: nothing starts, and the turn stays '
      'retryable', () async {
    conversations.settings = _sonnet;
    withdrawn.add(_sonnet.modelId);
    repo.stored.addAll([
      Message(
        id: 'asked',
        spaceId: 'space-1',
        conversationId: 'conv-1',
        senderId: 'user-1',
        senderType: SenderType.user,
        content: 'fix the build',
        messageType: MessageType.text,
        createdAt: DateTime.utc(2026),
      ),
      Message(
        id: 'turn-1',
        spaceId: 'space-1',
        conversationId: 'conv-1',
        senderId: 'conv-1',
        senderType: SenderType.agent,
        content: '',
        messageType: MessageType.agentTurn,
        metadata: const {
          'error': true,
          'endReason': 'error',
          'wakeReason': 'user_message',
        },
        createdAt: DateTime.utc(2026),
      ),
    ]);
    Future<void> retry() => messaging.retryAgentTurn(
      workspaceId: 'ws-1',
      spaceId: 'space-1',
      failedMessageId: 'turn-1',
    );
    await expectLater(
      retry(),
      throwsA(
        isA<RunSettingsUnavailableException>().having(
          (e) => e.source,
          'source',
          RunSettingsSource.conversation,
        ),
      ),
    );
    expect(port.started, isEmpty);
    expect(repo.metadataWrites, isEmpty);
    // Runnable again: the same turn retries.
    withdrawn.clear();
    await retry();
    final deadline = DateTime.now().add(const Duration(seconds: 10));
    while (port.started.isEmpty) {
      if (DateTime.now().isAfter(deadline)) {
        fail('the retry never started');
      }
      await Future<void>.delayed(const Duration(milliseconds: 2));
    }
    expect(port.started.single.settings, _sonnet);
    expect(repo.metadataWrites['turn-1']?['retried'], isTrue);
  });

  group('archived', () {
    Future<String?> wake() => messaging.dispatchAgentRun(
      workspaceId: 'ws-1',
      spaceId: 'space-1',
      conversationId: 'conv-1',
      prompt: 'go',
      wakeContext: const WakeContext.userMessage(),
      freshHistory: false,
    );

    test('a message in an archived space is refused (space_archived) before '
        'anything is stored or started, from a chat bridge too', () async {
      conversations.settings = _sonnet;
      repo.spaceArchivedAt = DateTime.utc(2026);
      await expectLater(
        send('hello', starts: false),
        throwsA(
          isA<SpaceArchivedException>().having(
            (e) => e.code,
            'kind',
            'space_archived',
          ),
        ),
      );
      await expectLater(
        messaging.sendAndDispatch(
          'ws-1',
          'space-1',
          'from slack',
          senderUserId: 'user-1',
          conversationId: 'conv-1',
          metadata: const {
            'chat': {'provider': 'slack'},
          },
        ),
        throwsA(isA<SpaceArchivedException>()),
      );
      expect(repo.sent, isEmpty);
      expect(port.started, isEmpty);
    });

    test('a run of an archived conversation or space is refused before it is '
        'prepared', () async {
      conversations.settings = _sonnet;
      conversations.archived = true;
      await expectLater(
        wake(),
        throwsA(
          isA<ConversationArchivedException>().having(
            (e) => e.code,
            'kind',
            'conversation_archived',
          ),
        ),
      );
      conversations.archived = false;
      repo.spaceArchivedAt = DateTime.utc(2026);
      await expectLater(wake(), throwsA(isA<SpaceArchivedException>()));
      expect(port.started, isEmpty);
    });

    test('a conversation archived while its run is prepared stops the run as '
        'archived and refuses the caller: no run id, so no wake counts as '
        'delivered', () async {
      conversations.settings = _sonnet;
      final gate = Completer<void>();
      prepare.gate = gate.future;
      final dispatching = wake();
      await Future<void>.delayed(Duration.zero);
      conversations.archived = true;
      gate.complete();
      await expectLater(
        dispatching,
        throwsA(isA<ConversationArchivedException>()),
      );
      expect(port.started, hasLength(1));
      expect(port.stopped, hasLength(1));
    });

    test("a pipeline step's run archived while it is prepared is stopped as "
        'archived and its id returned: the step ends through its settling, '
        'not a refusal too', () async {
      conversations.settings = _sonnet;
      final gate = Completer<void>();
      prepare.gate = gate.future;
      final dispatching = messaging.dispatchAgentRun(
        workspaceId: 'ws-1',
        spaceId: 'space-1',
        conversationId: 'conv-1',
        prompt: 'go',
        pipelineRunId: 'prun-1',
        pipelineStepId: 'step-1',
        wakeContext: const WakeContext(
          wakeReason: WakeReason.pipelineStep,
          startedByRunId: null,
          pipelineRunId: 'prun-1',
        ),
        freshHistory: false,
      );
      await Future<void>.delayed(Duration.zero);
      repo.spaceArchivedAt = DateTime.utc(2026);
      gate.complete();
      expect(await dispatching, isNotNull);
      expect(port.stopped, hasLength(1));
    });

    test('no stream is opened in an archived space, and a message naming no '
        'conversation is not stored in its newest archived one', () async {
      repo.spaceArchivedAt = DateTime.utc(2026);
      final registry = ActiveStreamRegistry();
      final dispatch = AgentDispatchService(
        spaceMemory: const NoSpaceMemory(),
        agentDispatch: port,
        dispatchUseCase: _Prepare(),
        pathLock: PathLockManager(),
        eventBus: DomainEventBus(),
      );
      final withConversations = MessagingService(
        repo,
        conversationRepo: conversations,
        agentDispatchService: dispatch,
        streamRegistry: registry,
        streamProcessor: AgentStreamProcessor(
          agentDispatchService: dispatch,
          repo: repo,
          streamRegistry: registry,
        ),
      );
      await expectLater(
        withConversations.createConversation(
          workspaceId: 'ws-1',
          spaceId: 'space-1',
          title: 'QA review',
          mode: Mode.chat,
          reuseExisting: true,
        ),
        throwsA(isA<SpaceArchivedException>()),
      );
      await expectLater(
        messaging.sendUserMessage('ws-1', 'space-1', 'seed'),
        throwsA(isA<SpaceArchivedException>()),
      );
      expect(repo.sent, isEmpty);
    });

    test('a stored message naming an archived conversation, or one in an '
        'archived space, is refused before it is stored', () async {
      conversations.settings = _sonnet;
      conversations.archived = true;
      Future<void> store(MessagingService service) => service.sendUserMessage(
        'ws-1',
        'space-1',
        'from a PR comment',
        senderUserId: 'user-1',
        conversationId: 'conv-1',
      );
      await expectLater(
        store(messaging),
        throwsA(
          isA<ConversationArchivedException>()
              .having((e) => e.code, 'kind', 'conversation_archived')
              .having((e) => e is SpaceArchivedException, 'space', isFalse),
        ),
      );
      // Read from the conversation store when there is no actor resolver.
      final registry = ActiveStreamRegistry();
      final dispatch = AgentDispatchService(
        spaceMemory: const NoSpaceMemory(),
        agentDispatch: port,
        dispatchUseCase: _Prepare(),
        pathLock: PathLockManager(),
        eventBus: DomainEventBus(),
      );
      final storeOnly = MessagingService(
        repo,
        conversationRepo: conversations,
        agentDispatchService: dispatch,
        streamRegistry: registry,
        streamProcessor: AgentStreamProcessor(
          agentDispatchService: dispatch,
          repo: repo,
          streamRegistry: registry,
        ),
      );
      await expectLater(
        store(storeOnly),
        throwsA(isA<ConversationArchivedException>()),
      );
      conversations.archived = false;
      repo.spaceArchivedAt = DateTime.utc(2026);
      await expectLater(
        store(messaging),
        throwsA(isA<SpaceArchivedException>()),
      );
      expect(repo.sent, isEmpty);
      expect(port.started, isEmpty);
    });
  });
}
