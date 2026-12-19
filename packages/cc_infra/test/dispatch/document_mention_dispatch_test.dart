import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/isolation/path_lock_manager.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/documents/domain/value_objects/mentioned_document_context.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_infra/cc_infra.dart'
    show AgentDispatchService, AgentStreamProcessor, MessagingService;
import 'package:test/test.dart';

class _EchoUseCase implements DispatchAgentUseCase {
  @override
  Future<PreparedDispatch> execute({
    required String workspaceId,
    required String agentId,
    required String prompt,
    required bool freshHistory,
    String? spaceId,
    String? conversationId,
    String? adapterId,
    required WakeContext wakeContext,
    Object? mentionContext,
  }) async => PreparedDispatch(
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
    effectiveConversationId: conversationId ?? 'conv-1',
    agent: null,
    mode: Mode.chat,
    resolvedAdapterId: null,
    cliName: 'harness',
    transport: AdapterTransport.harness,
    rawUserText: prompt,
  );
}

class _CapturingPort implements AgentDispatchPort {
  AgentPromptParts? capturedPromptParts;
  String? capturedPrompt;

  @override
  bool get readOnlyRunsAvailable => true;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #start) {
      capturedPromptParts =
          invocation.namedArguments[#promptParts] as AgentPromptParts?;
      capturedPrompt = invocation.namedArguments[#prompt] as String?;
      return DispatchHandle(
        dispatchId: 'disp-1',
        events: const Stream<AgentProcessEvent>.empty(),
      );
    }
    return super.noSuchMethod(invocation);
  }
}

class _FakeMessagingRepo implements MessagingRepository {
  final List<Message> sent = [];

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
    final msgId = id ?? 'msg-${sent.length + 1}';
    sent.add(
      Message(
        id: msgId,
        spaceId: spaceId,
        conversationId: conversationId ?? 'conv-1',
        content: content,
        senderId: senderId,
        senderType: SenderType.user,
        messageType: MessageType.text,
        metadata: metadata,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return msgId;
  }

  @override
  Future<List<SpaceParticipant>> getParticipants(
    String workspaceId,
    String spaceId,
  ) async => [
    SpaceParticipant(
      id: 'p-1',
      spaceId: spaceId,
      principalId: 'agent-1',
      participantType: PrincipalType.agent,
      role: 'member',
      joinedAt: DateTime.now().toUtc(),
    ),
  ];

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
    int? limit,
    int? offset,
  }) async => sent;

  @override
  Future<void> addParticipant(
    String workspaceId,
    String spaceId,
    String principalId, {
    PrincipalType participantType = PrincipalType.agent,
  }) async {}

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async {
    final now = DateTime.now().toUtc();
    return Space(
      id: spaceId,
      workspaceId: workspaceId,
      name: 'general',
      createdAt: now,
      updatedAt: now,
    );
  }

  @override
  Future<void> updateMessage(
    String workspaceId,
    String messageId, {
    String? content,
    Map<String, dynamic>? metadata,
    String? messageType,
    String? idempotencyKey,
  }) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeAgentRepo implements AgentRepository {
  _FakeAgentRepo(this._agents);
  final List<Agent> _agents;

  @override
  Future<Agent?> getById(String workspaceId, String agentId) async =>
      _agents.where((a) => a.id == agentId).firstOrNull;

  @override
  Stream<List<Agent>> watchByWorkspace(String workspaceId) =>
      Stream.value(_agents);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('formatMentionedDocumentsForPrompt', () {
    test(
      'text doc emits markdown XML block; canvas emits image ref on vision model with fresh preview',
      () {
        const textDoc = MentionedDocumentContext(
          id: 'd-text',
          title: 'API Notes',
          kind: DocumentKind.text,
          content: '# Endpoint\nGET /health',
          revisionId: 'rev-1',
        );
        const canvasFresh = MentionedDocumentContext(
          id: 'd-canvas',
          title: 'Flow Chart',
          kind: DocumentKind.canvas,
          content: 'box A -> box B',
          revisionId: 'rev-c1',
          previewBlobRef: 'blob:sha256:abc123',
          hasFreshPreview: true,
        );
        const canvasStale = MentionedDocumentContext(
          id: 'd-stale',
          title: 'Stale Board',
          kind: DocumentKind.canvas,
          content: 'old -> new',
          revisionId: 'rev-s2',
          previewBlobRef: 'blob:sha256:old',
          hasFreshPreview: false,
        );

        final vision = formatMentionedDocumentsForPrompt(const [
          textDoc,
          canvasFresh,
          canvasStale,
        ], supportsImageInput: true);
        expect(vision.imageRefs, ['blob:sha256:abc123']);
        expect(vision.textBlock, contains('format="markdown"'));
        expect(vision.textBlock, contains('# Endpoint'));
        expect(vision.textBlock, contains('format="image"'));
        expect(vision.textBlock, contains('old -> new'));

        final nonVision = formatMentionedDocumentsForPrompt(const [
          textDoc,
          canvasFresh,
        ], supportsImageInput: false);
        expect(nonVision.imageRefs, isEmpty);
        expect(nonVision.textBlock, contains('format="jsoncanvas"'));
        expect(nonVision.textBlock, contains('box A -> box B'));
      },
    );
  });

  group('MessagingService @<document> resolution & dispatch', () {
    test(
      'resolves authorized docs into AgentPromptParts and filters unauthorized docs',
      () async {
        final bus = DomainEventBus();
        final msgRepo = _FakeMessagingRepo();
        final port = _CapturingPort();
        final registry = ActiveStreamRegistry();
        final agent = Agent(
          id: 'agent-1',
          workspaceId: 'ws1',
          name: 'Builder',
          title: 'Builder',
          skills: AgentSkills(const []),
          agentMdPath: '/tmp/AGENTS.md',
          createdAt: DateTime.now().toUtc(),
        );
        final dispatchSvc = AgentDispatchService(
          agentDispatch: port,
          dispatchUseCase: _EchoUseCase(),
          pathLock: PathLockManager(),
          eventBus: bus,
        );

        final resolvedLog = <String>[];
        final messaging = MessagingService(
          msgRepo,
          agentRepo: _FakeAgentRepo([agent]),
          agentDispatchService: dispatchSvc,
          streamRegistry: registry,
          streamProcessor: AgentStreamProcessor(
            agentDispatchService: dispatchSvc,
            repo: msgRepo,
            streamRegistry: registry,
          ),
          eventBus: bus,
          resolveDocumentContexts:
              ({
                required workspaceId,
                required senderUserId,
                required entityRefs,
              }) async {
                resolvedLog.add(
                  '$workspaceId:$senderUserId:${entityRefs.map((e) => e.id).join(',')}',
                );
                return [
                  for (final ref in entityRefs)
                    if (ref.id == 'doc-ok')
                      const MentionedDocumentContext(
                        id: 'doc-ok',
                        title: 'Design Canvas',
                        kind: DocumentKind.canvas,
                        content: 'node1 -> node2',
                        revisionId: 'r1',
                        previewBlobRef: 'blob:sha256:deadbeef',
                        hasFreshPreview: true,
                      ),
                ];
              },
        );

        await messaging.sendAndDispatch(
          'ws1',
          'space-1',
          'Please review @[doc:doc-ok:Design Canvas] and @[doc:doc-secret:Secret]',
          senderUserId: 'alice',
          conversationId: 'conv-1',
          entityRefs: const [
            EntityRef(
              type: EntityRefType.document,
              id: 'doc-ok',
              label: 'Design Canvas',
            ),
            EntityRef(
              type: EntityRefType.document,
              id: 'doc-secret',
              label: 'Secret',
            ),
          ],
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));

        expect(resolvedLog, ['ws1:alice:doc-ok,doc-secret']);
        expect(port.capturedPromptParts, isNotNull);
        expect(port.capturedPromptParts!.mentionedDocuments.length, 1);
        expect(
          port.capturedPromptParts!.mentionedDocuments.single.id,
          'doc-ok',
        );
      },
    );
  });

  group('every path that carries the person\'s text carries its documents', () {
    test('a reply to a pending plan refines it with the documents the reply '
        'mentions', () async {
      final h = _Harness();
      h.repo.sent.add(_pendingPlan());

      await h.messaging.sendAndDispatch(
        'ws1',
        'space-1',
        'Follow @[doc:doc-ok:Design Canvas] instead',
        senderUserId: 'alice',
        conversationId: 'conv-1',
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(h.port.capturedPrompt, contains('feedback on your plan'));
      expect(h.resolvedLog, ['ws1:alice:doc-ok']);
      expect(h.port.capturedPromptParts!.mentionedDocuments.map((d) => d.id), [
        'doc-ok',
      ]);
    });

    test('the explicit refine action hands the agent the documents its '
        'feedback mentions', () async {
      final h = _Harness();
      h.repo.sent.add(_pendingPlan());

      await h.messaging.refinePlan(
        workspaceId: 'ws1',
        spaceId: 'space-1',
        feedback: 'Base it on @[doc:doc-ok:Design Canvas]',
        senderUserId: 'alice',
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(h.port.capturedPrompt, contains('feedback on your plan'));
      expect(h.port.capturedPromptParts!.mentionedDocuments.map((d) => d.id), [
        'doc-ok',
      ]);
    });

    test(
      'text dispatched without entity refs (a converted steering card) '
      'still resolves the documents its tokens name, for its writer',
      () async {
        final h = _Harness();

        await h.messaging.dispatchResponderForText(
          workspaceId: 'ws1',
          spaceId: 'space-1',
          conversationId: 'conv-1',
          content:
              'Also read @[doc:doc-ok:Design Canvas] and '
              '@[doc:doc-secret:Secret]',
          senderUserId: 'bob',
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));

        expect(h.resolvedLog, ['ws1:bob:doc-ok,doc-secret']);
        expect(
          h.port.capturedPromptParts!.mentionedDocuments.map((d) => d.id),
          ['doc-ok'],
        );
      },
    );

    test(
      'nothing is resolved without a sender: no person, no documents',
      () async {
        final h = _Harness();
        final docs = await h.messaging.documentsMentionedIn(
          workspaceId: 'ws1',
          senderUserId: null,
          text: 'see @[doc:doc-ok:Design Canvas]',
        );
        expect(docs, isEmpty);
        expect(h.resolvedLog, isEmpty);
      },
    );
  });
}

Message _pendingPlan() => Message(
  id: 'plan-1',
  spaceId: 'space-1',
  conversationId: 'conv-1',
  content: '1. Do the thing',
  senderId: 'agent-1',
  senderType: SenderType.agent,
  messageType: MessageType.plan,
  metadata: const {'planStatus': 'pending'},
  createdAt: DateTime.now().toUtc(),
);

/// A [MessagingService] over the fakes above whose resolver lets `doc-ok`
/// through and drops every other document, logging each call.
class _Harness {
  _Harness() {
    final bus = DomainEventBus();
    final registry = ActiveStreamRegistry();
    final agent = Agent(
      id: 'agent-1',
      workspaceId: 'ws1',
      name: 'Builder',
      title: 'Builder',
      skills: AgentSkills(const []),
      agentMdPath: '/tmp/AGENTS.md',
      createdAt: DateTime.now().toUtc(),
    );
    final dispatchSvc = AgentDispatchService(
      agentDispatch: port,
      dispatchUseCase: _EchoUseCase(),
      pathLock: PathLockManager(),
      eventBus: bus,
    );
    messaging = MessagingService(
      repo,
      agentRepo: _FakeAgentRepo([agent]),
      agentDispatchService: dispatchSvc,
      streamRegistry: registry,
      streamProcessor: AgentStreamProcessor(
        agentDispatchService: dispatchSvc,
        repo: repo,
        streamRegistry: registry,
      ),
      eventBus: bus,
      resolveDocumentContexts:
          ({
            required workspaceId,
            required senderUserId,
            required entityRefs,
          }) async {
            resolvedLog.add(
              '$workspaceId:$senderUserId:${entityRefs.map((e) => e.id).join(',')}',
            );
            return [
              for (final ref in entityRefs)
                if (ref.id == 'doc-ok')
                  const MentionedDocumentContext(
                    id: 'doc-ok',
                    title: 'Design Canvas',
                    kind: DocumentKind.canvas,
                    content: 'node1 -> node2',
                  ),
            ];
          },
    );
  }

  final repo = _FakeMessagingRepo();
  final port = _CapturingPort();
  final resolvedLog = <String>[];
  late final MessagingService messaging;
}
