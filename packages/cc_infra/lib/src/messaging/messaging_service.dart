import 'dart:async';
import 'dart:typed_data';
import 'package:cc_domain/cc_domain.dart'
    show
        AppException,
        ConversationArchivedException,
        SpaceArchivedException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/messaging_events.dart';
import 'package:cc_domain/core/domain/ports/embedding_port.dart';
import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/services/user_mention_parser.dart';
import 'package:cc_domain/core/domain/value_objects/agent_run_role.dart';
import 'package:cc_domain/core/domain/value_objects/document_reference.dart';
import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/core/domain/value_objects/file_reference.dart';
import 'package:cc_domain/core/domain/value_objects/message_attachment.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/documents/domain/value_objects/mentioned_document_context.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_message_label.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_turn_retry_policy.dart'
    show runRoleMetadataKey;
import 'package:cc_domain/features/messaging/domain/services/space_factory.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/dispatch_reply_hints.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_kind.dart';
import 'package:cc_infra/src/dispatch/agent_dispatch_service.dart';
import 'package:cc_infra/src/dispatch/guided_goal_service.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/messaging/agent_stream_processor.dart';
import 'package:cc_infra/src/messaging/agent_turn_retrier.dart';
import 'package:cc_infra/src/messaging/child_conversation_runs.dart';
import 'package:cc_infra/src/messaging/conversation_compaction_service.dart';
import 'package:cc_infra/src/messaging/conversation_side_channel_service.dart';
import 'package:cc_infra/src/messaging/conversation_title_service.dart';
import 'package:cc_infra/src/messaging/dispatch_or_say.dart';
import 'package:cc_infra/src/messaging/mention_principals.dart';
import 'package:cc_infra/src/messaging/person_goal_command.dart';
import 'package:cc_infra/src/messaging/prompt_attachments.dart';
import 'package:cc_infra/src/messaging/run_actor_resolver.dart';
import 'package:cc_infra/src/messaging/steering_queue_service.dart';

part 'messaging_archive_gate.dart';
part 'messaging_plan_refinement.dart';
part 'messaging_reply_hints.dart';
part 'messaging_retry.dart';
part 'messaging_stream_reuse.dart';

/// Resolves `@<document>` references for a message after verifying the
/// sender's ReBAC `view` permission.
typedef DocumentContextResolver =
    Future<List<MentionedDocumentContext>> Function({
      required String workspaceId,
      required String senderUserId,
      required List<EntityRef> entityRefs,
    });

/// The display name of [settings]' model in the workspace's catalog, or null
/// when the catalog has none (the model id is shown instead).
typedef ModelLabelOf =
    Future<String?> Function(String workspaceId, RunSettings settings);

/// Service implementing the [MessagingPort] contract.
///
/// A person's message always starts the agent of the conversation it is
/// written in, on the conversation's effective run settings
/// ([RunActorResolver.forMessage]); in a child conversation that is the
/// child's agent, and the run reports nothing to its parent.
class MessagingService implements MessagingPort {
  /// Creates a [MessagingService].
  MessagingService(
    this._repo, {
    this._conversationRepo,
    this._actors,
    this._childRuns,
    this._modelLabelOf,
    required this._agentDispatchService,
    required this.streamRegistry,
    required this._streamProcessor,
    this._embeddingPort,
    this._eventBus,
    this._resolveDefaultUserId,
    this._dispatchBlocked,
    this._listMembers,
    this._goalCommandHandler,
    this._compactionService,
    this._sideChannelService,
    this._guidedGoalService,
    this._titleService,
    this._promptAttachments,
    this._cancelProvisioning,
    this._dispatchReplyHints,
    this._latestPlanMessage,
    this._resolveDocumentContexts,
  });

  final MessagingRepository _repo;

  /// Send-path facts without loading every transcript. Null keeps the
  /// getMessages scan, which tests and hosts without the fast query use.
  final Future<DispatchReplyHints> Function({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
  })?
  _dispatchReplyHints;

  /// The one plan row a refinement updates, in `conversationId` (the space's
  /// standing conversation when null). Null keeps the full-history scan.
  final Future<Message?> Function({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
  })?
  _latestPlanMessage;

  /// Who a run is: the conversation's settings, the workspace default.
  /// Null (a test that never dispatches) dispatches nothing.
  final RunActorResolver? _actors;

  /// The child conversations: a person writing in a closed child reopens
  /// it, and a child's run marks it running. Null (a host without child
  /// conversations, a test) skips both.
  final ChildConversationRuns? _childRuns;

  /// The model display name written on each agent turn
  /// ([agentModelLabelKey]). Null writes the model id.
  final ModelLabelOf? _modelLabelOf;

  /// Gives the human's attachments a body an agent can open — see
  /// [PromptAttachmentResolver]. Null (a host with no blob store, a test)
  /// leaves every `@[file:…]` token as written, which is what happened
  /// everywhere before this existed.
  final PromptAttachmentResolver? _promptAttachments;

  /// Resolves `@<document>` references after verifying the sender's ReBAC
  /// `view` permission. Null omits document context resolution.
  final DocumentContextResolver? _resolveDocumentContexts;

  /// Resolves the space's standing conversation for a dispatch that names no
  /// conversation (a ticket, a pipeline step, the chat bridge, a review hub
  /// hand-off). Conversation ids are their own uuids — there is no
  /// space-id aliasing to fall back on, and `conversation_messages.conversation_id`
  /// is a NOT NULL foreign key, so guessing the space id would fail the insert
  /// outright.
  final ConversationRepository? _conversationRepo;

  /// When set, a true answer refuses a dispatch into the space — a human
  /// holds a take-over on its worktree (PRD 16 §8).
  final Future<bool> Function(String workspaceId, String spaceId)?
  _dispatchBlocked;
  final AgentDispatchService _agentDispatchService;

  /// Starts a goal from a signed-in person's `/goal …` message (only on
  /// [dispatchResponderForText]); null treats `/goal` as ordinary text.
  final PersonGoalCommand? _goalCommandHandler;

  /// Stops a space's in-flight workspace provisioning (the clone). Injected
  /// because the provisioning service lives above this layer; null on a host
  /// that provisions nothing, where cancelling is correctly a no-op.
  final Future<void> Function({
    required String workspaceId,
    required String spaceId,
  })?
  _cancelProvisioning;

  /// Registry for active agent output streams.
  final ActiveStreamRegistry streamRegistry;
  final EmbeddingPort? _embeddingPort;
  final DomainEventBus? _eventBus;
  final AgentStreamProcessor _streamProcessor;

  /// Anchored-compaction maintenance pass, injected so `/compact` can force it
  /// out-of-band (the automatic pass runs post-turn from the stream
  /// processor). Null in tests — `compactConversation` then reports
  /// [ConversationCompactionStatus.unavailable].
  final ConversationCompactionService? _compactionService;

  @override
  Future<GuidedGoalStepResult> guidedGoalStep({
    required String workspaceId,
    required String rough,
    List<String> transcript = const [],
    String? requestedByUserId,
  }) async {
    final service = _guidedGoalService;
    if (service == null) {
      return const GuidedGoalStepResult(unavailable: true);
    }
    final step = await service.step(
      workspaceId: workspaceId,
      requestedByUserId: requestedByUserId,
      roughObjective: rough,
      transcript: transcript,
    );
    return step.toResult();
  }

  /// Backs `/handoff` and `/btw`: one question about the conversation
  /// that never becomes part of it. Null in tests and on hosts with no
  /// one-shot runner — `askAside` then reports `unavailable`.
  final ConversationSideChannelService? _sideChannelService;

  /// Runs the `/goal` objective interview. Null leaves the feature off.
  final GuidedGoalService? _guidedGoalService;

  /// Automatic conversation titling, injected so the human send path can
  /// fire-and-forget a small-model title once the message persists. Null in
  /// tests. Only `sendAndDispatch` (the human chat path) hooks it —
  /// programmatic sends (pipeline steps, the chat bridge) carry configured
  /// conversation titles and never reach that method.
  final ConversationTitleService? _titleService;

  /// Resolves the fallback author for programmatic "user" messages (pipeline
  /// steps, wakes) that have no acting human in context: the server
  /// owner. Null in tests that never exercise those paths.
  final Future<String?> Function()? _resolveDefaultUserId;

  /// Lists a workspace's human members for `@person` mention resolution
  /// (PRD 16 §15). Null in tests/contexts with no identity layer wired — human
  /// mentions then simply never resolve.
  final Future<List<MentionableMember>> Function(String workspaceId)?
  _listMembers;
  final _userMentionParser = const UserMentionParser();

  /// The author id for a human message: the acting user when supplied, else
  /// the owner fallback. Loud when neither exists — messages are never
  /// attributed to a sentinel.
  Future<String> _authorUserId(String? senderUserId) async {
    if (senderUserId != null && senderUserId.isNotEmpty) {
      return senderUserId;
    }
    final fallback = await _resolveDefaultUserId?.call();
    if (fallback == null || fallback.isEmpty) {
      throw StateError(
        'No acting user for a human-authored message and no owner fallback '
        'is wired',
      );
    }
    return fallback;
  }

  /// The conversation a dispatch that named none belongs to: the space's
  /// standing conversation, minted if the space has none yet.
  ///
  /// Returns null only when no [ConversationRepository] is wired (tests) — the
  /// message repository then resolves it itself on write. It NEVER falls back
  /// to the space id: conversations own their uuid since the Space cutover, so
  /// that value names no row and `conversation_messages.conversation_id` is a
  /// NOT NULL foreign key.
  Future<String?> _standingConversationId(
    String workspaceId,
    String spaceId,
  ) async {
    final repo = _conversationRepo;
    if (repo == null) {
      return null;
    }
    final conversation = await repo.ensure(
      workspaceId: workspaceId,
      spaceId: spaceId,
    );
    return conversation.id;
  }

  @override
  Future<String?> createConversation({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    String? createdByPrincipalId,
    RunSettings? runSettings,
    String? instructions,
    List<String>? skills,
    bool reuseExisting = false,
  }) async {
    final repo = _conversationRepo;
    if (repo == null) {
      return null;
    }
    // The space must exist before a conversation row can reference it —
    // `conversations.space_id` is a foreign key, so a stale id would fail the
    // insert rather than return null.
    if (!await _repo.spaceExists(workspaceId, spaceId)) {
      return null;
    }
    await _refuseArchivedSpace(workspaceId, spaceId);
    if (reuseExisting) {
      final reused = await _reusedStream(
        repo,
        workspaceId: workspaceId,
        spaceId: spaceId,
        title: title,
        mode: mode,
        runSettings: runSettings,
        instructions: instructions,
        skills: skills,
      );
      if (reused != null) {
        return reused;
      }
    }
    final conversation = await repo.create(
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      mode: mode,
      runSettings: runSettings,
      instructions: instructions,
      skills: skills,
      createdByPrincipalId: createdByPrincipalId,
    );
    return conversation.id;
  }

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
  }) {
    // Through [SpaceFactory], not `_repo` directly: writing the row and
    // publishing `SpaceCreated` are one operation, and a space created without
    // the event never provisions its checkout.
    return SpaceFactory(repository: _repo, eventBus: _eventBus).create(
      workspaceId,
      name,
      mode: mode,
      pipelineRunId: pipelineRunId,
      createdByUserId: createdByUserId,
      kind: kind,
      repoIds: repoIds,
      repoBranches: repoBranches,
      isHidden: isHidden,
    );
  }

  @override
  Future<void> cancelSpaceProvisioning(
    String workspaceId,
    String spaceId,
  ) async {
    final cancel = _cancelProvisioning;
    if (cancel == null) {
      return;
    }
    await cancel(workspaceId: workspaceId, spaceId: spaceId);
  }

  @override
  Future<void> sendUserMessage(
    String workspaceId,
    String spaceId,
    String content, {
    String? senderUserId,
    String? conversationId,
    Map<String, dynamic>? metadata,
  }) async {
    await _refuseArchivedTarget(workspaceId, spaceId, conversationId);
    // Resolved once and reused: it is both the stored author and — on the
    // event below — what lets a client tell its own operator's message from
    // everyone else's.
    final authorUserId = await _authorUserId(senderUserId);
    final messageId = await _repo.sendMessage(
      workspaceId: workspaceId,
      spaceId: spaceId,
      content: content,
      senderId: authorUserId,
      senderType: 'user',
      metadata: metadata,
      conversationId: conversationId,
    );
    _embedLastMessage(workspaceId, messageId, content);
    _notifyMessageReceived(
      workspaceId: workspaceId,
      spaceId: spaceId,
      content: content,
      isAgentMessage: false,
      messageId: messageId,
      mentions: decodeMentionPrincipals(metadata),
      senderUserId: authorUserId,
      conversationId: conversationId,
    );
  }

  /// Fires the (optional) automatic titling pass for a just-persisted human
  /// message. Fire-and-forget by design — a slow or failing model must never
  /// sit on the send path. [senderUserId] wrote the message.
  void _maybeGenerateTitle({
    required String workspaceId,
    required String? senderUserId,
    required String spaceId,
    String? conversationId,
  }) {
    final titleService = _titleService;
    if (titleService == null) {
      return;
    }
    unawaited(
      titleService.maybeGenerate(
        workspaceId: workspaceId,
        requestedByUserId: senderUserId,
        spaceId: spaceId,
        conversationId: conversationId,
      ),
    );
  }

  void _embedLastMessage(String workspaceId, String messageId, String content) {
    final port = _embeddingPort;
    if (port == null || !port.isReady || content.isEmpty) {
      return;
    }
    // The id is already known. Looking the row up by scanning the
    // conversation read every transcript just to embed this one string.
    unawaited(() async {
      try {
        final vec = await port.embed(content);
        await _repo.updateMessageEmbedding(
          workspaceId,
          messageId,
          Uint8List.view(vec.buffer),
        );
      } on Object catch (e) {
        CcInfraLog.warning('messaging: embedding $messageId failed: $e');
      }
    }());
  }

  @override
  Future<void> sendAndDispatch(
    String workspaceId,
    String spaceId,
    String content, {
    String? senderUserId,
    String? conversationId,
    List<EntityRef>? entityRefs,
    Map<String, dynamic>? metadata,
  }) async {
    // `#`-tagged entities ride along on the user message's metadata so the
    // bubble can render live chips and the references are durable; a caller's
    // own provenance (e.g. the chat bridge's `chat` block) rides beside them.
    final baseMetadata = (entityRefs != null && entityRefs.isNotEmpty)
        ? <String, dynamic>{
            ...?metadata,
            'entityRefs': [for (final r in entityRefs) r.toJson()],
          }
        : metadata;
    // What the human attached. The composer uploaded the bytes and put
    // `blob:sha256:` references on the metadata; this is where they become
    // something a run can use.
    final attachments = MessageAttachment.attachmentsFromMetadata(metadata);
    // Pictures ride the user turn as images, so the model sees the screenshot
    // and the question together rather than a message that mentions one.
    final promptImageRefs = <String>[
      for (final a in attachments)
        if (a.isImage && a.isUploaded) a.path,
    ];

    // PRD 16 §15: an `@token` is tried against the workspace's human members,
    // by handle. A resolved human mention never dispatches anything — it
    // rides the message's metadata purely for notification routing (§7).
    final listMembers = _listMembers;
    final mentionedUsers = listMembers != null
        ? _userMentionParser.resolveMentions(
            content,
            await listMembers(workspaceId),
          )
        : const <MentionableMember>[];
    final mergedMetadata = mentionedUsers.isEmpty
        ? baseMetadata
        : <String, dynamic>{
            ...?baseMetadata,
            'mentions': [
              for (final u in mentionedUsers)
                MessageMention(
                  principalId: u.id,
                  raw: '@${u.handle}',
                  principalType: PrincipalType.user,
                ).toJson(),
            ],
          };

    final actors = _actors;
    final convId =
        conversationId ?? await _standingConversationId(workspaceId, spaceId);
    if (actors == null || convId == null) {
      await sendUserMessage(
        workspaceId,
        spaceId,
        content,
        senderUserId: senderUserId,
        conversationId: conversationId,
        metadata: mergedMetadata,
      );
      _maybeGenerateTitle(
        workspaceId: workspaceId,
        senderUserId: senderUserId,
        spaceId: spaceId,
        conversationId: conversationId,
      );
      return;
    }

    // The agent needs a model it can run before anything is stored: with
    // none, the send is refused (`run_settings_missing`) and the composer
    // keeps the text. A message from a chat bridge (`chat`) has no
    // composer: it is stored with a row saying why nothing runs, then
    // refused.
    // Nothing is stored in an archived conversation or space, whoever sends.
    await _refuseArchivedId(workspaceId, convId);
    AppException? refused;
    try {
      await actors.forMessage(workspaceId, convId);
    } on AppException catch (e) {
      if (!refusesRunSettings(e) || metadata?['chat'] == null) {
        rethrow;
      }
      refused = e;
    }
    // A stopped child reopens when its tree has room, before anything is
    // stored; otherwise the send is refused (`agent_roster_full`).
    if (refused == null) {
      await reopenForPerson(workspaceId, convId, text: content);
    }

    await sendUserMessage(
      workspaceId,
      spaceId,
      content,
      senderUserId: senderUserId,
      conversationId: convId,
      metadata: mergedMetadata,
    );
    if (refused != null) {
      await sayRunNotStarted(_repo, workspaceId, spaceId, convId, refused);
      throw refused;
    }

    // Automatic titling: one fire-and-forget pass, never on the send path.
    // The service itself is off unless the workspace has a short-task
    // model, and only ever renames conversations still carrying a default
    // title.
    _maybeGenerateTitle(
      workspaceId: workspaceId,
      senderUserId: senderUserId,
      spaceId: spaceId,
      conversationId: convId,
    );

    await dispatchResponderForText(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: convId,
      content: content,
      senderUserId: senderUserId,
      attachments: attachments,
      promptImageRefs: promptImageRefs,
      entityRefs: entityRefs ?? const [],
    );
  }

  /// The documents [text] points at — each `@[doc:…]` token in it, plus the
  /// document refs among [entityRefs] — resolved for [senderUserId].
  ///
  /// Every path that hands a person's words to an agent goes through here, so
  /// a document mentioned in a reply to a plan, a queued steering card or a
  /// refinement reaches the agent exactly as it does in a plain send. The
  /// resolver checks the sender's `view` on each document and drops the ones
  /// they cannot see: a token typed by hand opens nothing a pick would not.
  /// Empty without a sender, a resolver or a reference.
  Future<List<MentionedDocumentContext>> documentsMentionedIn({
    required String workspaceId,
    required String? senderUserId,
    required String text,
    List<EntityRef> entityRefs = const [],
  }) async {
    final resolve = _resolveDocumentContexts;
    if (resolve == null || senderUserId == null || senderUserId.isEmpty) {
      return const [];
    }
    final refs = <String, EntityRef>{
      for (final r in entityRefs)
        if (r.type == EntityRefType.document) r.id: r,
    };
    for (final m in findDocRefs(text)) {
      refs.putIfAbsent(
        m.id,
        () => EntityRef(type: EntityRefType.document, id: m.id, label: m.label),
      );
    }
    if (refs.isEmpty) {
      return const [];
    }
    return resolve(
      workspaceId: workspaceId,
      senderUserId: senderUserId,
      entityRefs: refs.values.toList(growable: false),
    );
  }

  /// The dispatch half of a person's message: starts the conversation's
  /// agent with [content] (or the command it is).
  ///
  /// Factored out of [sendAndDispatch] (which calls it after persisting the
  /// message) so the steering queue's run-end conversion can reuse it — its
  /// rows are already persisted by then, so only the dispatch half of a normal
  /// send remains. Behaviour is identical to typing [content] as a fresh
  /// message once the run that queued it has ended.
  ///
  /// The documents [content] mentions (its `@[doc:…]` tokens plus the
  /// document refs in [entityRefs]) are resolved here, for [senderUserId],
  /// so every way a person's text reaches an agent — a send, a reply to a
  /// pending plan, a converted steering card — hands it the same documents.
  Future<void> dispatchResponderForText({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    required String content,
    String? senderUserId,
    List<MessageAttachment> attachments = const [],
    List<String> promptImageRefs = const [],
    List<EntityRef> entityRefs = const [],
  }) async {
    if (_actors == null) {
      return;
    }

    final mentionedDocuments = await documentsMentionedIn(
      workspaceId: workspaceId,
      senderUserId: senderUserId,
      text: content,
      entityRefs: entityRefs,
    );

    final hints = await _replyHints(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
    );

    if (hints.previousIsPendingPlan) {
      // The reply to a pending plan IS the feedback, and it is already stored
      // (by [sendAndDispatch], or as the steering row the queue converted).
      // Going through the public [refinePlan] here stored it a second time —
      // a metadata-less copy chained under the original, which became the
      // conversation's leaf — and dispatched the refinement without the
      // message's attachments, so the agent saw a reply that named pictures
      // it could not open.
      await _refinePlanWithFeedback(
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        feedback: await withAttachmentPaths(
          workspaceId: workspaceId,
          spaceId: spaceId,
          text: content,
          attachments: attachments,
        ),
        requestedByUserId: senderUserId,
        promptImageRefs: promptImageRefs,
        mentionedDocuments: mentionedDocuments,
      );
      return;
    }

    if (content.trim().isEmpty && mentionedDocuments.isEmpty) {
      return;
    }

    // Give every `@[file:…]` token a real path before an agent reads it.
    //
    // The STORED message keeps the token — that is what the transcript renders
    // as a chip, and what a later reader matches back to the attachment strip.
    // The prompt cannot: no adapter has ever heard of a `blob:sha256:`
    // reference, and the sender's own path means nothing on a server that is
    // usually another machine. So the bytes are written into the space's
    // `attachments/` dir and the token is replaced IN PLACE by that file's
    // path, which is the only form every adapter — CLI or built-in harness —
    // can open. A name with nothing behind it is left exactly as typed.
    final promptText = await withAttachmentPaths(
      workspaceId: workspaceId,
      spaceId: spaceId,
      text: content,
      attachments: attachments,
    );

    final person = senderUserId; // A sender: a person typed it.
    final goalHandler = _goalCommandHandler;
    if (goalHandler != null &&
        person != null &&
        person.isNotEmpty &&
        isPersonCommand(promptText)) {
      unawaited(
        startGoalFromMessage(
          goalHandler,
          workspaceId: workspaceId,
          spaceId: spaceId,
          prompt: promptText,
          requestedByUserId: person,
          conversationId: conversationId,
          say: commandRefusalPoster(
            _repo,
            workspaceId: workspaceId,
            spaceId: spaceId,
            conversationId: conversationId,
          ),
        ),
      );
      return;
    }
    unawaited(
      dispatchOrSay(
        _repo,
        workspaceId,
        spaceId,
        conversationId,
        dispatchAgentRun(
          workspaceId: workspaceId,
          spaceId: spaceId,
          conversationId: conversationId,
          prompt: promptText,
          // The human whose message triggered this run: their git identity
          // co-authors the agent's commits and their own GitHub token (when
          // stored) backs the run.
          requestedByUserId: senderUserId,
          wakeContext: const WakeContext.userMessage(),
          promptImageRefs: promptImageRefs,
          mentionedDocuments: mentionedDocuments,
          freshHistory: false,
        ),
      ),
    );
  }

  /// [text] with every `@[file:<name>]` reference replaced by the path the
  /// named attachment was materialized to. Public for the steering queue,
  /// whose cards reach a live run as text.
  ///
  /// Returns [text] untouched when nothing is attached, when no resolver is
  /// wired, or when the resolver fails — a run that answers about a picture it
  /// cannot open is a worse outcome than one that never starts, but only
  /// slightly, and a thrown exception here would take the whole turn.
  Future<String> withAttachmentPaths({
    required String workspaceId,
    required String spaceId,
    required String text,
    required List<MessageAttachment> attachments,
  }) async {
    final resolver = _promptAttachments;
    if (resolver == null || attachments.isEmpty || !text.contains('@[file:')) {
      return text;
    }
    Map<String, String> paths;
    try {
      paths = await resolver(
        workspaceId: workspaceId,
        spaceId: spaceId,
        attachments: attachments,
      );
    } on Object catch (e) {
      CcInfraLog.warning('Attachment materialization failed for $spaceId: $e');
      return text;
    }
    return paths.isEmpty ? text : expandFileRefs(text, (name) => paths[name]);
  }

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) =>
      _repo.spaceExists(workspaceId, spaceId);

  /// Posts a system message into the space — senderId 'system', senderType
  /// 'system', messageType 'system', the same shape as the take-over refusal.
  /// Used by the goal supervisor to narrate goal lifecycle events.
  Future<void> postSystemMessage(
    String workspaceId,
    String spaceId,
    String content, {
    String? conversationId,
  }) => _repo.sendMessage(
    workspaceId: workspaceId,
    spaceId: spaceId,
    content: content,
    senderId: 'system',
    senderType: 'system',
    messageType: 'system',
    conversationId: conversationId,
  );

  @override
  Future<void> refinePlan({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String feedback,
    String? senderUserId,
  }) => _refinePlanFromAction(
    workspaceId: workspaceId,
    spaceId: spaceId,
    conversationId: conversationId,
    feedback: feedback,
    senderUserId: senderUserId,
  );

  @override
  Future<String?> dispatchAgent({
    required String workspaceId,
    required String spaceId,
    required String prompt,
    String? conversationId,
    String? ticketId,
    String? pipelineRunId,
    String? pipelineStepId,
    String? requestedByUserId,
    required WakeContext wakeContext,
    RunSettings? runSettings,
    String? instructions,
    List<String>? skills,
    Map<String, dynamic>? expectedOutputSchema,
    OutputContractMode outputContractMode = OutputContractMode.strict,
  }) async {
    final actors = _actors;
    final convId =
        conversationId ?? await _standingConversationId(workspaceId, spaceId);
    if (actors == null || convId == null) {
      return null;
    }
    final RunActor actor;
    if (runSettings != null) {
      final conversation = await actors.conversation(workspaceId, convId);
      if (conversation == null) {
        return null;
      }
      actor = RunActor(
        workspaceId: workspaceId,
        conversationId: convId,
        settings: runSettings,
        instructions: instructions ?? conversation.instructions,
        skills: skills ?? conversation.skills,
        task: conversation.task,
        readOnly: conversation.readOnly,
      );
    } else {
      final own = await actors.forConversation(workspaceId, convId);
      actor = instructions == null && skills == null
          ? own
          : RunActor(
              workspaceId: workspaceId,
              conversationId: convId,
              settings: own.settings,
              instructions: instructions ?? own.instructions,
              skills: skills ?? own.skills,
              task: own.task,
              readOnly: own.readOnly,
            );
    }
    return dispatchAgentRun(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: convId,
      actor: actor,
      prompt: prompt,
      ticketId: ticketId,
      pipelineRunId: pipelineRunId,
      pipelineStepId: pipelineStepId,
      requestedByUserId: requestedByUserId,
      wakeContext: wakeContext,
      expectedOutputSchema: expectedOutputSchema,
      outputContractMode: outputContractMode,
      freshHistory: false,
    );
  }

  /// Dispatches one run of [runRole] (or the given [actor]) in
  /// [conversationId] (null: the space's standing conversation) and streams
  /// its turn into the conversation. The wake queue, the bus between
  /// conversations and the person's message all start runs here.
  ///
  /// [actor], when given, is who runs (a run with overridden settings);
  /// otherwise [runRole] is resolved ([RunActorResolver.forRole]; [goalId]
  /// names the goal a checker run reviews). [readOnly] makes the run
  /// read-only whatever the actor says; [freshHistory]: see
  /// `AgentDispatchPort.start`. [parentRunId] places a run under the run
  /// that started it. A run in a child conversation is always a child run.
  ///
  /// Throws `RunSettingsMissingException` when the conversation or the
  /// checker has no model, and `ConversationArchivedException` (or its
  /// `SpaceArchivedException`) when the conversation or its space is
  /// archived, before the run or once it was prepared (it is stopped then).
  /// Returns the run id (== the agent turn's message id), or null when the
  /// conversation could not be resolved or a person holds the worktree.
  Future<String?> dispatchAgentRun({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    RunRole runRole = RunRole.agent,
    RunActor? actor,
    String? goalId,
    required String prompt,
    String? ticketId,
    String? pipelineRunId,
    String? pipelineStepId,
    String? requestedByUserId,
    required WakeContext wakeContext,
    Map<String, dynamic>? expectedOutputSchema,
    OutputContractMode outputContractMode = OutputContractMode.strict,
    int? costCapMicros,
    List<String> promptImageRefs = const [],
    List<MentionedDocumentContext> mentionedDocuments = const [],
    required bool freshHistory,
    bool readOnly = false,
    AgentRunRole role = AgentRunRole.main,
    String? parentRunId,
  }) async {
    if (prompt.isEmpty) {
      return null;
    }
    // The conversation (stream) this run belongs to. A caller that names none
    // (a ticket, a pipeline step, the chat bridge) lands in the space's
    // standing conversation — resolved, never guessed: conversation ids are
    // their own uuids, so a space id names no row. The run only ever sees
    // this conversation's history and its turn is posted back into it.
    final convId =
        actor?.conversationId ??
        conversationId ??
        await _standingConversationId(workspaceId, spaceId);
    final actors = _actors;
    if (convId == null || (actor == null && actors == null)) {
      return null;
    }

    // Take-over gate: while a human holds the conversation's worktree, no
    // agent may be dispatched into it — resuming into a half-finished human
    // edit silently corrupts the run (PRD 16 §8). Loud, never a silent no-op.
    final blocked = _dispatchBlocked;
    if (blocked != null && await blocked(workspaceId, spaceId)) {
      await _repo.sendMessage(
        workspaceId: workspaceId,
        spaceId: spaceId,
        content:
            'Dispatch refused: a human has taken over this conversation\'s '
            'worktree. Hand it back to resume agent work.',
        senderId: 'system',
        senderType: 'system',
        messageType: 'system',
        conversationId: convId,
      );
      return null;
    }

    var who =
        actor ??
        await actors!.forRole(workspaceId, convId, runRole, goalId: goalId);
    if (readOnly && !who.readOnly) {
      who = who.asReadOnly();
    }
    Future<Conversation?> read() => _storedConversation(workspaceId, convId);
    final before = await read();
    // An archived tree or space starts nothing, whoever asks.
    await _refuseArchived(workspaceId, before);
    final isChild = before?.isChild ?? false;
    final modelLabel =
        await _modelLabelOf?.call(workspaceId, who.settings) ??
        who.settings.modelId;

    final result = await _agentDispatchService.dispatch(
      actor: who,
      prompt: prompt,
      freshHistory: freshHistory,
      wakeContext: wakeContext,
      spaceId: spaceId,
      ticketId: ticketId,
      pipelineRunId: pipelineRunId,
      pipelineStepId: pipelineStepId,
      requestedByUserId: requestedByUserId,
      expectedOutputSchema: expectedOutputSchema,
      outputContractMode: outputContractMode,
      // The agent of a child conversation always runs as a child run.
      role: isChild && who.role == RunRole.agent ? AgentRunRole.sub : role,
      parentRunId: parentRunId ?? who.parentRunId,
      costCapMicros: costCapMicros,
      promptImageRefs: promptImageRefs,
      mentionedDocuments: mentionedDocuments,
    );
    // Running only from a live state: a close that landed while the run was
    // prepared stays, and stops the run once it exists (below).
    final stoppedMeanwhile =
        isChild &&
        who.role == RunRole.agent &&
        !(await _childRuns?.runStarting(workspaceId, convId) ?? true);

    final messageId = result.runLog.id;

    streamRegistry.register(messageId, spaceId: spaceId);

    await _repo.sendMessage(
      workspaceId: workspaceId,
      spaceId: spaceId,
      content: '',
      // The agent of the conversation writes the turn; a checker's turn is
      // marked so the conversation tells it apart.
      senderId: convId,
      senderType: 'agent',
      messageType: 'agent_turn',
      id: messageId,
      metadata: {
        agentModelLabelKey: modelLabel,
        'streamComplete': false,
        if (who.role != RunRole.agent) runRoleMetadataKey: who.role.wire,
      },
      conversationId: convId,
    );

    _streamProcessor.processStream(
      stream: result.stream,
      dispatchResult: result,
      workspaceId: workspaceId,
      spaceId: spaceId,
      runRole: who.role,
      modelLabel: modelLabel,
      messageId: messageId,
      conversationId: convId,
      workingDirectory: result.workingDirectory,
      // Threaded onto the completed turn's `MessageReceived` notification
      // (PRD 16 §7) so a notification receiver can tell "my run" from
      // "someone else's run" and suppress the latter.
      requestedByUserId: requestedByUserId,
    );
    if (stoppedMeanwhile) {
      await _agentDispatchService.stopRun(workspaceId, messageId);
    } else {
      await _stopIfArchived(
        workspaceId,
        await read(),
        messageId,
        refuse: pipelineStepId == null,
      );
    }

    return messageId;
  }

  /// The one place a failed turn is retried from; see [AgentTurnRetrier].
  late final _retrier = AgentTurnRetrier(_repo, _retryDispatch, _retryInput);

  @override
  Future<void> retryAgentTurn({
    required String workspaceId,
    required String spaceId,
    required String failedMessageId,
    String? modelOverride,
    String? effortOverride,
    String? requestedByUserId,
  }) async {
    if (requestedByUserId != null) {
      final failed = await _repo.getMessageById(workspaceId, failedMessageId);
      final conversationId = failed?.conversationId;
      if (conversationId != null) {
        await reopenForPerson(workspaceId, conversationId);
      }
    }
    await _retrier.retry(
      workspaceId: workspaceId,
      spaceId: spaceId,
      failedMessageId: failedMessageId,
      modelOverride: modelOverride,
      effortOverride: effortOverride,
      requestedByUserId: requestedByUserId,
    );
  }

  /// Before a person's own action starts a run of [conversationId] (a
  /// message, a retry, a plan's refinement): a stopped child conversation
  /// reopens when its tree has room, else the action is refused
  /// (`agent_roster_full`). Nothing for a root or an unknown conversation.
  /// A child's mode is fixed: a `/plan` message ([text]) is refused
  /// (`conversation_child_mode`) before anything is stored, and so is any
  /// action in an archived conversation (`conversation_archived`) or space
  /// (`space_archived`).
  Future<void> reopenForPerson(
    String workspaceId,
    String conversationId, {
    String? text,
  }) async {
    final actors = _actors;
    final conversation = actors == null
        ? null
        : await actors.conversation(workspaceId, conversationId);
    await _refuseArchived(workspaceId, conversation);
    final runs = _childRuns;
    if (runs != null && conversation != null) {
      refusePlanInChild(conversation, text);
      await runs.beforePersonMessage(conversation);
    }
  }

  /// Stops the in-flight agent run identified by [runLogId] (== the agent
  /// turn's message id) within [workspaceId]. Delegates to the dispatch service,
  /// which terminates only that dispatch and finalizes the run; the closed event
  /// stream drives the turn to its interrupted final state. No-op for a finished
  /// run.
  @override
  Future<void> stopRun(String workspaceId, String runLogId) =>
      _agentDispatchService.stopRun(workspaceId, runLogId);

  /// Pauses the in-flight run [runLogId] at its next clean turn boundary.
  /// Delegates to the dispatch service; returns false when the run isn't
  /// pausable (finished, or an external-CLI transport with no boundary).
  @override
  Future<bool> pauseRun(String runLogId) =>
      _agentDispatchService.pauseRun(runLogId);

  /// Releases a previously paused run [runLogId], continuing it.
  @override
  Future<bool> resumeRun(String runLogId) =>
      _agentDispatchService.resumeRun(runLogId);

  /// A person's mid-run steering for [runLogId], handed to the dispatch
  /// service with no source: these are the person's own words.
  @override
  Future<bool> steerRun(
    String runLogId,
    String message, {
    bool followUp = false,
  }) => _agentDispatchService.steerRun(
    runLogId,
    message,
    followUp: followUp,
    source: null,
  );

  /// The durable steering queue, wired by the runtime after construction
  /// (the queue service needs this service's dispatch tail, so the dependency
  /// cannot run the other way at build time). Null only in tests that never
  /// touch the queue surface — the methods below then answer "nothing
  /// queued / not deliverable".
  SteeringQueueService? steeringQueueService;

  /// In-process enqueue ([SteeringQueueService.enqueue]); no grant is known.
  @override
  Future<({String messageId, bool steerable})?> enqueueSteering({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String content,
    String? senderUserId,
    List<Map<String, dynamic>> attachments = const [],
  }) async {
    final result = await steeringQueueService?.enqueue(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      content: content,
      senderUserId: await _authorUserId(senderUserId),
      writerMayDirect: false,
      attachments: attachments,
    );
    return result == null
        ? null
        : (messageId: result.messageId, steerable: result.steerable);
  }

  @override
  Future<bool> editSteering({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String messageId,
    required String content,
  }) async =>
      await steeringQueueService?.edit(
        workspaceId: workspaceId,
        conversationId: conversationId,
        messageId: messageId,
        content: content,
        callerId: await _authorUserId(null),
      ) ??
      false;

  @override
  Future<bool> deleteSteering({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String messageId,
  }) async =>
      await steeringQueueService?.delete(
        workspaceId: workspaceId,
        conversationId: conversationId,
        messageId: messageId,
      ) ??
      false;

  @override
  Future<void> reorderSteering({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required List<String> orderedIds,
  }) async => await steeringQueueService?.reorder(
    workspaceId: workspaceId,
    conversationId: conversationId,
    orderedIds: orderedIds,
  );

  @override
  Future<bool> deliverSteering({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String messageId,
  }) async =>
      await steeringQueueService?.deliver(
        workspaceId: workspaceId,
        conversationId: conversationId,
        messageId: messageId,
      ) ??
      false;

  /// In-process stop-and-send (the `steering.forceSend` op calls the queue
  /// itself): trusted, so it may stop runs; it acts as the owner fallback.
  @override
  Future<String> forceSendSteering({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String messageId,
  }) async {
    final queue = steeringQueueService;
    if (queue == null) {
      return SteeringForceOutcome.notQueued.wire;
    }
    final outcome = await queue.forceSend(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      messageId: messageId,
      callerId: await _authorUserId(null),
      mayStop: true,
      stopRun: (runId) => stopRun(workspaceId, runId),
    );
    return outcome.wire;
  }

  /// The window, in tokens, a forced compaction is planned against (it only
  /// feeds the pressure gate, which a forced compaction skips anyway).
  static const int _defaultContextWindowTokens = 200000;

  @override
  Future<ConversationSideChannelResult> askAside({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    required String kind,
    String input = '',
    String? requestedByUserId,
  }) async {
    final service = _sideChannelService;
    if (service == null) {
      return const ConversationSideChannelResult(unavailable: true);
    }
    // Same isolation check as compaction: the op proves the SPACE is ours, not
    // that a client-supplied conversation id belongs to it.
    if (conversationId != null && conversationId != spaceId) {
      final scoped = await _repo.getMessages(
        workspaceId,
        spaceId,
        conversationId: conversationId,
      );
      if (scoped.any((m) => m.spaceId != spaceId)) {
        throw const WorkspaceMismatchException(
          'Conversation belongs to a different space.',
        );
      }
    }
    return kind == 'handoff'
        ? service.handoff(
            workspaceId: workspaceId,
            requestedByUserId: requestedByUserId,
            spaceId: spaceId,
            conversationId: conversationId,
            focus: input,
          )
        : service.aside(
            workspaceId: workspaceId,
            requestedByUserId: requestedByUserId,
            spaceId: spaceId,
            conversationId: conversationId,
            question: input,
          );
  }

  @override
  Future<ConversationShakeResult> shakeConversation({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    String target = 'tool_output',
  }) async {
    final service = _compactionService;
    if (service == null) {
      return const ConversationShakeResult(unavailable: true);
    }
    // Same race as compaction: rewriting transcript segments while a turn is
    // streaming would fight the live writes.
    if (streamRegistry.activeIn(spaceId).isNotEmpty) {
      return const ConversationShakeResult();
    }
    // Same isolation check as compaction: the op proves the SPACE is ours,
    // not that a client-supplied conversation id belongs to it.
    if (conversationId != null && conversationId != spaceId) {
      final scoped = await _repo.getMessages(
        workspaceId,
        spaceId,
        conversationId: conversationId,
      );
      if (scoped.any((m) => m.spaceId != spaceId)) {
        throw const WorkspaceMismatchException(
          'Conversation belongs to a different space.',
        );
      }
    }
    final outcome = await service.shake(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      target: switch (target) {
        'images' => ShakeTarget.images,
        'all' => ShakeTarget.all,
        _ => ShakeTarget.toolOutput,
      },
    );
    return ConversationShakeResult(
      tokensReclaimed: outcome.tokensReclaimed,
      messagesTouched: outcome.messagesTouched,
      imagesDropped: outcome.imagesDropped,
    );
  }

  /// Forces an anchored-compaction pass over the conversation (`/compact`).
  /// Refuses while a turn is streaming in the space — the prune pass
  /// read-modify-writes transcript metadata and would race the live turn's
  /// writes (a lost update on the in-flight message).
  @override
  Future<ConversationCompactionResult> compactConversation({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
  }) async {
    final service = _compactionService;
    if (service == null) {
      return const ConversationCompactionResult(
        status: ConversationCompactionStatus.unavailable,
      );
    }
    if (streamRegistry.activeIn(spaceId).isNotEmpty) {
      return const ConversationCompactionResult(
        status: ConversationCompactionStatus.agentBusy,
      );
    }
    // `conversation_id` arrives from the client and the DAO filters messages
    // by conversation alone — the op's space-ownership check proves nothing
    // about a foreign conversation id. Deny loudly unless the conversation
    // provably belongs to this space, BEFORE anything is mutated. (An empty
    // conversation can't prove ownership either way, but `maintain` no-ops on
    // empty history, so nothing can be mutated through that path.)
    if (conversationId != null && conversationId != spaceId) {
      final scoped = await _repo.getMessages(
        workspaceId,
        spaceId,
        conversationId: conversationId,
      );
      if (scoped.any((m) => m.spaceId != spaceId)) {
        throw const WorkspaceMismatchException(
          'Conversation belongs to a different space.',
        );
      }
    }
    final outcome = await service.maintain(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      contextWindowTokens: _defaultContextWindowTokens,
      agentName: 'assistant',
      force: true,
    );
    return ConversationCompactionResult(
      status: outcome.didSomething
          ? ConversationCompactionStatus.compacted
          : ConversationCompactionStatus.nothingToCompact,
      compactedMessageCount: outcome.compactedMessageCount,
    );
  }

  /// Deletes a space and publishes a deletion event.
  @override
  Future<void> deleteSpace(String workspaceId, String spaceId) async {
    await _repo.deleteSpace(workspaceId, spaceId);
    // Let listeners (e.g. the worktree GC) tear down per-conversation resources.
    _eventBus?.publish(
      SpaceDeleted(
        spaceId: spaceId,
        workspaceId: workspaceId,
        occurredAt: DateTime.now(),
      ),
    );
  }

  /// Archives a space. No [SpaceDeleted]: archiving is a reversible hide, so
  /// nothing (worktree GC, retention sweeps) may tear the space's resources
  /// down — restore expects them all intact.
  @override
  Future<void> archiveSpace(String workspaceId, String spaceId) =>
      _repo.archiveSpace(workspaceId, spaceId);

  /// Restores an archived space.
  @override
  Future<void> unarchiveSpace(String workspaceId, String spaceId) =>
      _repo.unarchiveSpace(workspaceId, spaceId);

  /// Updates the name of a space.
  @override
  Future<void> updateSpaceName(
    String workspaceId,
    String spaceId,
    String name,
  ) => _repo.updateSpaceName(workspaceId, spaceId, name);

  /// The space's effective repo selection (null → all repos, empty → none).
  @override
  Future<List<String>?> getSpaceRepos(String workspaceId, String spaceId) =>
      _repo.spaceRepoSelection(workspaceId, spaceId);

  /// Replaces the space's repo selection. Neither half of the worktree work is
  /// this service's job — the RPC op (`messaging.setSpaceRepos`) drives the
  /// provisioner's `releaseSpaceReposOutside` for deselected repos AND the
  /// re-provision that checks out newly selected ones, alongside this write.
  @override
  Future<void> setSpaceRepos(
    String workspaceId,
    String spaceId,
    List<String>? repoIds,
  ) => _repo.setSpaceRepos(workspaceId, spaceId, repoIds);

  /// Clears all messages in a space.
  @override
  Future<void> clearSpaceMessages(String workspaceId, String spaceId) =>
      _repo.clearSpaceMessages(workspaceId, spaceId);

  /// Removes the person [userId] from a space.
  @override
  Future<void> removeParticipant(
    String workspaceId,
    String spaceId,
    String userId,
  ) => _repo.removeParticipant(workspaceId, spaceId, userId);

  void _notifyMessageReceived({
    required String workspaceId,
    required String spaceId,
    required String content,
    required bool isAgentMessage,
    String messageId = '',
    String senderName = 'You',
    List<Principal> mentions = const [],
    String? senderUserId,
    String? conversationId,
  }) {
    final bus = _eventBus;
    if (bus == null) {
      return;
    }

    final preview = content.length > 120
        ? '${content.substring(0, 120)}…'
        : content;

    // A human mention (PRD 16 §15) DOES notify (PRD 16 §7) even though the
    // sender is human and the workspace scopes + deep-links that notification
    // exactly like an agent-message one. Un-mentioned human messages raise no
    // notification at all (the mapper drops them), so the workspace is simply
    // carried along for both.
    bus.publish(
      MessageReceived(
        spaceId: spaceId,
        messageId: messageId,
        senderName: senderName,
        contentPreview: preview,
        isAgentMessage: isAgentMessage,
        workspaceId: workspaceId,
        mentions: mentions,
        senderUserId: senderUserId,
        conversationId: conversationId,
        occurredAt: DateTime.now(),
      ),
    );
  }
}
