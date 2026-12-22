import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/ports/run_credential_gate_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/agent_run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/agent_goal_run_repository.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/wake_repository.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_admission.dart'
    show WakeStateReasons;
import 'package:cc_domain/features/dispatch/domain/services/wake_frame.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/agent_goal_status.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_detail.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_host/cc_host.dart'
    show PendingCredentialBlockRegistry, RemoteRunCredentialGate;
import 'package:cc_infra/cc_infra.dart'
    show
        GoalStore,
        LimitParkCredentialGate,
        LimitParkRowStamp,
        LimitParkService,
        MessagingService,
        PersonRemovalService,
        SandboxedAgentDispatchAdapter,
        SteeringQueueService,
        SteeringSessionView,
        SteeringWriterName,
        WakeDispatchRequest,
        WakeQueuePorts,
        WakeQueueService,
        WakeRunDispatcher,
        kRunStoppedPersonRemovedSummary;
import 'package:cc_persistence/cc_persistence.dart'
    show DaoAgentRunLogRepository, DaoMessagingRepository, WorkspaceRegistryDao;
import 'package:uuid/uuid.dart';

/// The run queues of the server: the durable steering queue (a person's
/// messages to a live run) and the wake queue (every run the server starts
/// without a person typing), wired to the messaging and dispatch layers.
///
/// Built in two steps because the wake queue's admission needs services the
/// runtime constructs late (the budget enforcement), while the steering
/// queue and the late-bound hooks it shares with the wake queue must exist
/// as soon as the messaging service does: [wireSteering] first,
/// [buildWakeQueue] just before boot recovery (its settlement subscription
/// must hear the reaper).
class ServerRunQueues {
  WakeQueueService? _wakes;
  LimitParkService? _limitParks;
  SteeringQueueService? _steering;
  WorkspaceRegistryDao? _workspaces;

  /// The park at a provider's usage limit (a person's run, the credential
  /// park's durable record), or null before [buildWakeQueue] ran.
  LimitParkService? get limitParksOrNull => _limitParks;

  /// The credential gate over [registry] (runs parked on a credential that
  /// cannot serve them), with the durable record of a park at a provider's
  /// usage limit ([LimitParkCredentialGate]); the record is written once
  /// the wake queue is built.
  RunCredentialGatePort limitParkGate(
    PendingCredentialBlockRegistry registry,
    AgentRunLogRepository runLogs,
  ) => LimitParkCredentialGate(
    RemoteRunCredentialGate(registry),
    parks: () => _limitParks,
    runLogs: runLogs,
  );

  /// Wraps every wake-started run's dispatch when set (the goal supervisor:
  /// it caps a goal's segment and attaches it to the goal); it calls the
  /// plain dispatch it is handed.
  Future<String?> Function(WakeDispatchRequest run, WakeRunDispatcher plain)?
  dispatchThrough;

  /// The wake queue, once [buildWakeQueue] ran.
  WakeQueueService get wakeQueue =>
      _wakes ?? (throw StateError('The wake queue is not built yet'));

  /// The wake queue, or null before [buildWakeQueue] ran.
  WakeQueueService? get wakeQueueOrNull => _wakes;

  static const _uuid = Uuid();

  /// Builds the steering queue (constructed AFTER the messaging and dispatch
  /// services: its lifecycle hooks are late-bound fields on them), and binds
  /// the hooks both queues share: harness starts reach the steering queue
  /// first (it owns the drain callback the wake queue chains), then the wake
  /// queue.
  SteeringQueueService wireSteering({
    required DaoMessagingRepository messagingRepository,
    required AgentRunLogRepository runLogRepository,
    required MessagingService messagingService,
    required SandboxedAgentDispatchAdapter agentDispatch,
    required DomainEventBus eventBus,
    required SteeringWriterName writerName,
  }) {
    final steering = SteeringQueueService(
      messagingRepository: messagingRepository,
      runLogRepository: runLogRepository,
      dispatchResponder: messagingService.dispatchResponderForText,
      sessionsForConversation: agentDispatch.sessionsForConversation,
      // Run endings arrive as `AgentRunSettled`: a person's stop holds the
      // queue, every other end converts it.
      eventBus: eventBus,
      // Names another person's card to the run it steers.
      writerName: writerName,
      // Queue edits and run-start replay only need the queued cards.
      queuedSteering: messagingRepository.queuedSteeringMessages,
      resolveAttachmentPaths: messagingService.withAttachmentPaths,
      // A card injected mid-run carries the documents it mentions, resolved
      // for its writer, as a sent message's turn does.
      resolveCardDocuments: messagingService.documentsMentionedIn,
      // Every queue write is a state-conditional merge onto the current row.
      patchSteering: messagingRepository.patchSteering,
      // A run-end send that failed is said in the conversation, not just
      // logged.
      postNotice:
          ({
            required String workspaceId,
            required String spaceId,
            required String conversationId,
            required String text,
          }) => messagingRepository
              .sendMessage(
                workspaceId: workspaceId,
                spaceId: spaceId,
                conversationId: conversationId,
                content: text,
                senderId: 'system',
                senderType: 'system',
                messageType: 'system',
              )
              .then((_) {}),
    );
    messagingService.steeringQueueService = steering;
    _steering = steering;
    agentDispatch.onSessionHarnessStarted = (SteeringSessionView session) {
      steering.handleHarnessStarted(session);
      _wakes?.handleHarnessStarted(session);
    };
    return steering;
  }

  /// Builds the wake queue. Subscribes to `AgentRunSettled` at once; call
  /// [WakeQueueService.start] after the boot reaper. [runLogs] is also its
  /// run ledger (`agent_run_logs.wake_ids`). [targetRefusal] says why an
  /// agent of a conversation cannot run now (`RunActorResolver.refusalFor`).
  WakeQueueService buildWakeQueue({
    required WakeRepository wakes,
    required ConversationRepository conversations,
    required DomainEventBus eventBus,
    required Future<String?> Function(
      String workspaceId,
      String conversationId,
      RunRole role,
    )
    targetRefusal,
    required DaoAgentRunLogRepository runLogs,
    required DaoMessagingRepository messagingRepository,
    required MessagingService messagingService,
    required SandboxedAgentDispatchAdapter agentDispatch,
    required WorkspaceRegistryDao workspaces,
    required Future<bool> Function(String workspaceId, String userId) isMember,
    required Future<bool> Function(String workspaceId, String spaceId)
    takenOver,
    required Future<bool> Function(String workspaceId) budgetBlocked,
  }) {
    // The plain agent dispatch with the wakes' context: the run's turn
    // input is the server's sentence, never stored as a message.
    Future<String?> plain(WakeDispatchRequest run) =>
        messagingService.dispatchAgentRun(
          workspaceId: run.workspaceId,
          spaceId: run.spaceId,
          conversationId: run.conversationId,
          runRole: run.runRole,
          goalId: run.goalId,
          prompt: run.prompt,
          wakeContext: run.wakeContext,
          requestedByUserId: run.requestedByUserId,
          costCapMicros: run.costCapMicros,
          expectedOutputSchema: run.expectedOutputSchema,
          freshHistory: run.freshHistory,
          readOnly: run.readOnly,
          parentRunId: run.parentRunId,
        );
    final queue = WakeQueueService(
      wakes: wakes,
      runLedger: runLogs,
      eventBus: eventBus,
      newId: _uuid.v4,
      ports: WakeQueuePorts(
        workspaceActive: (id) async => await workspaces.getById(id) != null,
        conversationSpace: (workspaceId, conversationId) async {
          final conversation = await conversations.getById(
            workspaceId: workspaceId,
            conversationId: conversationId,
          );
          return conversation?.workspaceId == workspaceId
              ? conversation!.spaceId
              : null;
        },
        isChild: (workspaceId, conversationId) async =>
            (await conversations.getById(
              workspaceId: workspaceId,
              conversationId: conversationId,
            ))?.isChild ??
            false,
        targetRefusal: (workspaceId, conversationId, role) async =>
            spaceArchivedFirst(
              await targetRefusal(workspaceId, conversationId, role),
              conversations,
              messagingRepository,
              workspaceId,
              conversationId,
            ),
        isMember: isMember,
        takenOver: takenOver,
        budgetBlocked: budgetBlocked,
        liveSessions: agentDispatch.sessionsForConversation,
        hasLiveRun: (workspaceId, conversationId, role) => agentHasLiveRun(
          runLogs,
          conversations,
          workspaceId,
          conversationId,
          role,
        ),
        dispatch: (run) {
          final through = dispatchThrough;
          return through == null ? plain(run) : through(run, plain);
        },
        postSystemRow:
            ({
              required String workspaceId,
              required String spaceId,
              required String conversationId,
              required String content,
              required Map<String, Object?> metadata,
            }) => messagingRepository
                .sendMessage(
                  workspaceId: workspaceId,
                  spaceId: spaceId,
                  conversationId: conversationId,
                  content: content,
                  senderId: 'system',
                  senderType: 'system',
                  messageType: 'system',
                  metadata: metadata,
                )
                .then((_) {}),
      ),
    );
    _wakes = queue;
    queue.stoppedByPerson = (workspaceId, conversationId, role) =>
        newestRunStoppedByPerson(
          runLogs,
          conversations,
          workspaceId,
          conversationId,
          role,
        );
    // A person's run parked at its provider's usage limit: a held wake and
    // a "Resumes at …" row; the guard of the credential park's wake.
    _limitParks = LimitParkService(
      wakes: wakes,
      queue: queue,
      runLogs: runLogs,
      eventBus: eventBus,
      postRow:
          ({
            required String workspaceId,
            required String spaceId,
            required String conversationId,
            required String content,
            required Map<String, Object?> metadata,
          }) => messagingRepository.sendMessage(
            workspaceId: workspaceId,
            spaceId: spaceId,
            conversationId: conversationId,
            content: content,
            senderId: 'system',
            senderType: 'system',
            messageType: 'system',
            metadata: metadata,
          ),
      // A park's resume releases its person's cards into the resumed run.
      releaseCards:
          ({
            required String workspaceId,
            required String spaceId,
            required String conversationId,
            required String heldBy,
            required String senderId,
          }) async =>
              await _steering?.releaseHeldBy(
                workspaceId: workspaceId,
                spaceId: spaceId,
                conversationId: conversationId,
                heldBy: heldBy,
                senderId: senderId,
              ) ??
              0,
      // The cards held at a run's limit: the pause's while one waits, else
      // a Stop's, unsent ([LimitParkService.reconcileCards]).
      holdCards:
          ({
            required String workspaceId,
            required String spaceId,
            required String conversationId,
            required String runId,
            required String heldBy,
            required DateTime? resetsAt,
            required String? pausePerson,
          }) async =>
              await _steering?.holdRunCards(
                workspaceId: workspaceId,
                spaceId: spaceId,
                conversationId: conversationId,
                runId: runId,
                heldBy: heldBy,
                resetsAt: resetsAt,
                pausePerson: pausePerson,
              ) ??
              0,
      heldCards: messagingRepository.heldSteeringMessages,
      openParkRows: messagingRepository.openLimitParkRows,
      stampRow: LimitParkRowStamp(messagingRepository).call,
    )..start();
    _steering?.limitHoldReconciler = _limitParks!.reconcileCards;
    _workspaces = workspaces;
    _personRemoval = PersonRemovalService(
      eventBus: eventBus,
      isMember: isMember,
      cancelWakes: (workspaceId, userId) => queue.cancelWhere(
        workspaceId,
        requestedByUserId: userId,
        reason: WakeStateReasons.personRemoved,
      ),
      liveRuns: (workspaceId) =>
          runLogs.watchNonTerminalForWorkspace(workspaceId).first,
      stopRun: (workspaceId, runId) => agentDispatch.stopRunAsServer(
        workspaceId,
        runId,
        summary: kRunStoppedPersonRemovedSummary,
      ),
      cardsOf: messagingRepository.openSteeringMessagesOf,
      deleteCard: (workspaceId, card) async =>
          await _steering?.delete(
            workspaceId: workspaceId,
            conversationId: card.conversationId,
            messageId: card.id,
          ) ??
          false,
    );
    return queue;
  }

  /// What a person's removal from a workspace does to their waiting work
  /// (their goals are bound by the goal side), or null before
  /// [buildWakeQueue] ran.
  PersonRemovalService? get personRemovalOrNull => _personRemoval;
  PersonRemovalService? _personRemoval;

  /// Whether the [role] run of [conversationId] has a live run of its own
  /// (not a subagent of a run's own lane).
  static Future<bool> agentHasLiveRun(
    AgentRunLogRepository runLogs,
    ConversationRepository conversations,
    String workspaceId,
    String conversationId,
    RunRole role,
  ) async {
    final active = await runLogs.activeByConversation(
      workspaceId,
      conversationId,
    );
    if (active.isEmpty) {
      return false;
    }
    final child = await _isChild(conversations, workspaceId, conversationId);
    return active.any((run) => _ownRun(run, role, child: child));
  }

  /// The wake target's refusal ([refusal], `RunActorResolver.refusalFor`'s)
  /// with an archived space first: a conversation that is there and open but
  /// whose space is archived waits for the restore before its wake is
  /// claimed (`space_archived`, whatever else would refuse it now; the
  /// restore may change that too).
  static Future<String?> spaceArchivedFirst(
    String? refusal,
    ConversationRepository conversations,
    MessagingRepository spaces,
    String workspaceId,
    String conversationId,
  ) async {
    if (refusal == WakeStateReasons.agentDeleted ||
        refusal == WakeStateReasons.conversationArchived) {
      return refusal;
    }
    final conversation = await conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    final space = conversation == null
        ? null
        : await spaces.getSpaceById(workspaceId, conversation.spaceId);
    return space?.archivedAt != null ? WakeStateReasons.spaceArchived : refusal;
  }

  /// Whether a person stopped the newest [role] run of the conversation
  /// ([WakeQueueService.stoppedByPerson]).
  static Future<bool> newestRunStoppedByPerson(
    AgentRunLogRepository runLogs,
    ConversationRepository conversations,
    String workspaceId,
    String conversationId,
    RunRole role,
  ) async {
    final child = await _isChild(conversations, workspaceId, conversationId);
    AgentRunLog? newest;
    for (final run
        in await runLogs
            .watchByConversation(workspaceId, conversationId)
            .first) {
      if (_ownRun(run, role, child: child) &&
          (newest == null || run.startedAt.isAfter(newest.startedAt))) {
        newest = run;
      }
    }
    return newest?.endReason == RunEndReason.stoppedByUser;
  }

  /// Whether [run] is a [role] run of its conversation itself. Every run of
  /// a child conversation's agent is `sub` (its own, and its lane's
  /// subagents, which live only while it does); in a root conversation a
  /// `sub` run is a subagent of a run's own lane, not the agent's run.
  static bool _ownRun(AgentRunLog run, RunRole role, {required bool child}) =>
      run.runRole == role && (child || run.role != AgentRunRole.sub);

  static Future<bool> _isChild(
    ConversationRepository conversations,
    String workspaceId,
    String conversationId,
  ) async =>
      (await conversations.getById(
        workspaceId: workspaceId,
        conversationId: conversationId,
      ))?.isChild ??
      false;

  /// Asks the conversation's checker to review a settled run of its agent:
  /// a `peerMessage` wake for the checker ([RunRole.checker]) whose source
  /// is that run. The run is the checker's subject, so the dedup key
  /// is the run: one review per run.
  Future<void> wakeChecker({
    required String spaceId,
    required String conversationId,
    required String prompt,
    required String workspaceId,
    required String sourceRunId,
  }) async {
    final now = DateTime.now();
    await wakeQueue.enqueue(
      Wake(
        id: _uuid.v4(),
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        runRole: RunRole.checker,
        reason: WakeReason.peerMessage,
        payload: prompt,
        detail: WakeDetail(
          sourceRunId: sourceRunId,
          sourceConversationId: conversationId,
          fields: const {WakeFields.via: WakeFields.viaChecker},
        ),
        dedupKey: 'checker:$sourceRunId',
        notBefore: now,
        chain: [conversationId],
        createdAt: now,
      ),
    );
  }

  /// Shutdown, before agent runs are stopped: the wake queue delivers
  /// nothing from now on ([WakeQueueService.beginStopping]).
  void beginStopping() => _wakes?.beginStopping();

  /// Whether shutdown began ([beginStopping]).
  bool get stopping => _wakes?.stopping ?? false;

  /// Binds the steering queue to the goals [store] writes: a goal leaving
  /// `active` holds the cards its review kept queued, as a Stop's; a
  /// goal review's end asks [goals] whether the conversation's goal goes on
  /// (else the same hold). Both act after their own write, so the order of
  /// the review's end and the goal's move does not matter.
  void bindGoalSteering(GoalStore store, AgentGoalRunRepository goals) {
    final steering = _steering;
    if (steering == null) {
      return;
    }
    store.onLeftActive = (g) async {
      await steering.holdKeptCards(g.workspaceId, g.spaceId, g.conversationId);
    };
    steering.goalContinues = (ws, conversationId) async =>
        (await goals.listByWorkspace(ws)).any(
          (g) =>
              g.conversationId == conversationId &&
              g.status == AgentGoalStatus.active,
        );
  }

  /// Boot, after the reaper: repairs what a lost settlement left (cards
  /// held at a run's limit, park rows with no outcome;
  /// [LimitParkService.sweepAtBoot]), then starts the wake queue, so no
  /// delivery is in flight while the sweep decides.
  Future<void> startWakeQueue() async {
    final parks = _limitParks;
    final workspaces = _workspaces;
    if (parks == null || workspaces == null) {
      return wakeQueue.start();
    }
    // CROSS-WORKSPACE BY DESIGN: a boot repair, once, before the wake queue
    // starts; each workspace is read and written in its own database.
    await parks.startQueueAfterSweep(workspaces.liveIds);
  }

  /// Stops the wake queue (shutdown).
  Future<void> stop() async {
    await _personRemoval?.dispose();
    await _wakes?.stop();
  }
}
