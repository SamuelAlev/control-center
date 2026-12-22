import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        AgentBusRefusedException,
        ChildConversationRefusedException,
        ConcurrencyConflictException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_admission.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_frame.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_detail.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/agent_message_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_infra/src/dispatch/agent_bus_wakes.dart';
import 'package:cc_infra/src/dispatch/model_availability.dart';
import 'package:cc_infra/src/dispatch/sub_agent_waits.dart';
import 'package:cc_infra/src/dispatch/wake_queue_service.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/messaging/child_conversation_runs.dart';
import 'package:uuid/uuid.dart';

part 'sub_agent_ends.dart';
part 'sub_agent_sends.dart';

/// The settings the agent of a conversation runs on now (its own, else the
/// workspace default), or null when it has none.
typedef ConversationSettingsOf =
    Future<RunSettings?> Function(String workspaceId, String conversationId);

/// What boot recovery reads of the runs of each child conversation of a
/// workspace, in one read for all of them (`DaoAgentRunLogRepository
/// .runDigests`): per child with any run, whether an agent run of it is
/// still open and its newest agent run. A child with no run is absent.
typedef ChildRunDigests =
    Future<Map<String, ({bool openAgentRun, AgentRunLog? newestAgentRun})>>
    Function(String workspaceId, List<String> conversationIds);

/// The child conversations of a tree and the messages between their agents:
/// the server side of `spawn_agent`, `agent_send`, `agent_wait`, `agent_list`
/// and `agent_stop`, and of a person's stop and close of a child.
///
/// - A child is a conversation in its parent's space with
///   `parent_conversation_id` set, a purpose title unique among its
///   siblings, a brief (`task`) and a `sub_agent_state`. A tool addresses a
///   child by its title and the parent as `parent`; no call takes a
///   conversation id from a model.
/// - Every message is recorded ([AgentMessageRepository]) before it is
///   delivered, and posts one `agent_message` row in the recipient's feed. A
///   message to `all` is one row per recipient.
/// - Delivery: a pending `agent_wait` of the recipient takes it
///   ([AgentDelivery.consumed]); otherwise a `peerMessage`/`peerReply` wake
///   (dedup key: the message id) is delivered at once: into a live run of
///   the recipient acting for the same person ([AgentDelivery.injected]), or
///   as a run that starts or resumes it ([AgentDelivery.woken]). A progress
///   note never starts a run: it waits for a wait to read it. Model text
///   reaches a run only inside the wake-data envelope.
/// - A spawn is an `assignment` wake for the new child (dedup key
///   `spawn:<child>`), which starts its first run through the normal
///   dispatch path as the spawning run's child. A parent already running
///   [AgentBusLimits.maxRunningPerParent] children gets the new one queued:
///   [admit] defers its wake until a slot frees.
/// - When a run the bus started settles in a child ([AgentRunSettled]; a
///   server stop is not an end), its final answer becomes a `report` to its
///   parent and a `childCompleted` wake (dedup key: the run id). A run a
///   person started by writing in the child reports nothing.
/// - Every decision that counts the tree and then writes to it (spawn,
///   send, admission, reopen) runs under the tree's lock (its root).
class SubAgentService
    implements
        SubAgentPort,
        WakeAdmissionGuard,
        WakeAdmissionRelease,
        ChildConversationRuns {
  /// Creates the service and listens for [AgentRunSettled] on [eventBus].
  SubAgentService({
    required this._conversations,
    required this._spaceTrees,
    required this._messages,
    required this._feed,
    required this._runLogs,
    required this._runDigests,
    required this._wakeQueue,
    required this._settingsOf,
    required this._modelAvailable,
    required this._budgetBlocked,
    required this._stopRun,
    required this._stopRunArchived,
    required DomainEventBus? eventBus,
    this._limits = const AgentBusLimits(),
    DateTime Function()? clock,
    String Function()? newId,
    this.maxWait = const Duration(minutes: 30),
    this.lockWait = const Duration(seconds: 30),
    this._runLive,
    this._treeReopened,
  }) : _clock = clock ?? DateTime.now,
       _newId = newId ?? const Uuid().v4,
       _eventBus = eventBus {
    final bus = eventBus;
    if (bus != null) {
      _subscription = bus.on<AgentRunSettled>().listen(
        (event) => unawaited(_safely(onRunSettled(event))),
      );
    }
  }

  /// The refusal kind of a spawn whose model is not `adapter/model` or not
  /// one the workspace can run.
  static const String unknownModelKind = 'agent_unknown_model';

  /// The refusal kind of `agent_stop` on a title that is not a direct
  /// child of the caller.
  static const String notParentKind = 'agent_not_parent';

  /// The refusal kind of a spawn while the workspace is over its budget.
  static const String budgetBlockedKind = WakeStateReasons.budgetBlocked;

  /// The deferral reason of a queued spawn's wake.
  static const String spawnQueuedReason = 'agent_spawn_queued';

  /// The receipt kind of a wake a person's stop holds.
  static const String heldKind = 'held';

  /// The receipt kinds of a wake on its way to a run without anybody
  /// releasing it: due, being delivered, gathering siblings, or waiting for
  /// the live run of its conversation to end. Any other waiting kind
  /// (budget, take-over, a rate cap, a guard's reason) may last and expire.
  static const Set<String> startingKinds = {
    'due',
    'not_due',
    'claimed',
    'delivered',
    WakeStateReasons.liveRunNoInput,
    WakeStateReasons.liveRunOtherOptions,
    WakeStateReasons.liveRunOtherPerson,
  };

  /// The cancel reason of a held wake whose agent message an `agent_wait`
  /// read first.
  static const String readByWaitReason = 'agent_read_by_wait';

  /// The cancel reason of the pending wakes of a child that was closed.
  static const String closedReason = 'agent_child_closed';

  /// The refusal kind of a spawn whose child was written but whose first
  /// run could not be started: the child is closed and frees its slot.
  static const String spawnFailedKind = 'agent_spawn_failed';

  /// The refusal kind of a spawn that asks for skills its parent does not
  /// have.
  static const String skillsOutsideParentKind = 'agent_skills_outside_parent';

  /// The line in a child's brief between the task and the instructions the
  /// spawning agent gave with it.
  static const String instructionsHeading = 'Instructions from your parent:';

  /// How a child addresses its parent.
  static const String parentAddress = 'parent';

  /// How a parent addresses every open child at once.
  static const String allAddress = 'all';

  /// The wake reasons that are the bus's: a child's run one of them started
  /// reports to its parent when it settles.
  static const Set<WakeReason> busStartReasons = {
    WakeReason.assignment,
    WakeReason.peerMessage,
    WakeReason.peerReply,
    WakeReason.childCompleted,
    WakeReason.recovery,
  };

  /// The id of the report a child's run [runId] ends with: one per run, so
  /// the run's end and the boot sweep ([recoverAtBoot]) cannot both write
  /// one.
  static String reportIdFor(String runId) => 'report:$runId';

  /// The dedup key of the first wake of child [childId], which carries its
  /// brief.
  static String spawnKeyFor(String childId) => 'spawn:$childId';

  /// The id of the report that the first wake [wakeId] of a child ended
  /// without a run.
  static String unstartedReportIdFor(String wakeId) => 'unstarted:$wakeId';

  /// The longest an `agent_wait` waits.
  final Duration maxWait;

  final ConversationRepository _conversations;

  /// Archives a tree as its space's archive takes it (marked).
  final SpaceTreeArchive _spaceTrees;
  final AgentMessageRepository _messages;
  final MessagingRepository _feed;
  final AgentRunLogRepository _runLogs;
  final ChildRunDigests _runDigests;
  final WakeQueueService Function() _wakeQueue;
  final ConversationSettingsOf _settingsOf;
  final ModelAvailability _modelAvailable;
  final Future<bool> Function(String workspaceId) _budgetBlocked;
  final Future<void> Function(String workspaceId, String runId) _stopRun;

  /// Stops a run because its tree was archived: it ends
  /// [RunEndReason.archived], which holds nothing for a person.
  final Future<void> Function(String workspaceId, String runId)
  _stopRunArchived;

  /// Told the ids of a reopened tree: the wake rules its archive left
  /// waiting arm again (`WakeRuleService.rearmReopened`).
  final Future<void> Function(String workspaceId, List<String> ids)?
  _treeReopened;
  final DomainEventBus? _eventBus;

  /// Whether run `runId` of a conversation still runs in this process:
  /// false from the moment its stop began, before its settlement (the
  /// dispatch drops the run's session first). Null trusts the settlement.
  final bool Function(String conversationId, String runId)? _runLive;
  final AgentBusLimits _limits;
  final DateTime Function() _clock;
  final String Function() _newId;
  StreamSubscription<AgentRunSettled>? _subscription;

  /// The pending `agent_wait` of each conversation, and the runs that ended.
  final SubAgentWaits _waits = SubAgentWaits();

  /// Queued children whose first run [admit] let through, by
  /// `ws\0childId`, with when and the wake that took the slot: each holds a
  /// slot of its parent until its run starts ([runStarting]) or settles. The
  /// queue admits different children at once, so without these two queued
  /// spawns could both take one freed slot.
  final Map<String, ({DateTime at, String wakeId})> _slotsTaken = {};

  /// The children whose spawn is delivering their first wake: a first wake
  /// that ends there is the spawn's to report (it fails), not
  /// [_firstWakeEnded]'s.
  final Set<String> _spawning = {};

  /// How long a slot [admit] took stays held without the run starting.
  static const Duration _slotHold = Duration(minutes: 5);

  /// The tail of each tree's lock (`ws\0rootId`): what decides from the
  /// tree or the bus and then writes to it runs under it, so two spawns (or
  /// a spawn and an admission) never both count the same tree.
  final Map<String, Completer<void>> _locks = {};

  /// How long locked work waits for the work before it.
  final Duration lockWait;

  /// Runs [body] alone among the locked work of the tree rooted at
  /// [rootId]. [body] must not wait for a delivery (a delivery admits
  /// through [admit], which takes the same lock) or for a stream. Past
  /// [lockWait] behind earlier work it is refused
  /// ([AgentBusRefusal.busyKind]), and the work after it waits for that
  /// earlier work instead. A [body] still running after [lockWait] is
  /// refused the same way and loses the lock: the work after it goes on,
  /// and it writes nothing more ([_stillLocked] before each write).
  Future<T> _inTree<T>(
    String workspaceId,
    String rootId,
    Future<T> Function() body,
  ) async {
    final key = '$workspaceId\u0000$rootId';
    final previous = _locks[key];
    final release = Completer<void>();
    _locks[key] = release;
    if (previous != null) {
      try {
        await previous.future.timeout(lockWait);
      } on TimeoutException {
        unawaited(previous.future.then((_) => release.complete()));
        throw _busy;
      }
    }
    final lease = _LockLease();
    try {
      return await runZoned(
        body,
        zoneValues: {_LockLease: lease},
      ).timeout(lockWait, onTimeout: () => throw (lease..revoked = true).busy);
    } finally {
      release.complete();
      if (identical(_locks[key], release)) {
        _locks.remove(key);
      }
    }
  }

  static const AgentBusRefusedException _busy = AgentBusRefusedException(
    'The conversations of this tree are busy; try again.',
    kind: AgentBusRefusal.busyKind,
  );

  /// Throws [AgentBusRefusal.busyKind] when the locked work running here
  /// lost its lock past [lockWait]: it writes nothing more.
  static void _stillLocked() {
    final lease = Zone.current[_LockLease];
    if (lease is _LockLease && lease.revoked) {
      throw lease.busy;
    }
  }

  /// [tree] with every child that holds a slot [admit] gave it counted as
  /// running, as its run is about to be.
  List<Conversation> _withSlots(
    String workspaceId,
    List<Conversation> tree,
    DateTime now,
  ) {
    _slotsTaken.removeWhere((_, slot) => now.difference(slot.at) > _slotHold);
    return [
      for (final c in tree)
        c.isChild &&
                c.subAgentState != SubAgentState.running &&
                _slotsTaken.containsKey(_key(workspaceId, c.id))
            ? c.copyWith(subAgentState: SubAgentState.running)
            : c,
    ];
  }

  /// Stops listening and ends every pending wait at its timeout.
  Future<void> dispose() async {
    await _subscription?.cancel();
    _subscription = null;
    _waits.endAll();
  }

  /// Marks the children of [workspaceId] that were running when the server
  /// stopped as idle: at boot no run is live.
  Future<int> settleAtBoot(String workspaceId) =>
      _conversations.settleRunningChildrenAtBoot(workspaceId: workspaceId);

  // ------------------------------------------------------------- spawn

  @override
  Future<SpawnedAgent> spawn(
    AgentCaller caller,
    SpawnAgentRequest request,
  ) async {
    final ws = caller.workspaceId;
    if (await _budgetBlocked(ws)) {
      throw const AgentBusRefusedException(
        'Spawn refused: the workspace is over its budget.',
        kind: budgetBlockedKind,
      );
    }
    final title = AgentBusLimits.normaliseTitle(request.title);
    final brief = request.task.trim();
    final instructions = request.instructions?.trim() ?? '';
    if (brief.isEmpty) {
      throw const AgentBusRefusedException(
        'A child conversation needs a task.',
        kind: AgentBusRefusal.badReplyKind,
      );
    }
    // The spawning agent's instructions are its text as the task is: they
    // are part of the child's brief (enveloped in every run of the child),
    // never the operator instructions a pipeline's Agent node sets.
    final task = instructions.isEmpty
        ? brief
        : '$brief\n\n$instructionsHeading\n$instructions';
    final tooLong = _limits.checkSize(
      task,
      label: instructions.isEmpty ? 'task' : 'task with its instructions',
    );
    if (tooLong != null) {
      throw AgentBusRefusedException(tooLong.message, kind: tooLong.kind);
    }
    final parent = await _callerConversation(caller);
    final root = await _rootOf(parent);
    // A first look refuses early, before the model is checked; the decision
    // that counts is taken again under the lock below.
    _refuseSpawn(
      parent,
      title,
      await _conversations.treeOf(workspaceId: ws, rootConversationId: root),
    );
    final skills = _skillsWithin(request.skills, parent.skills);
    final settings = await _settingsFor(ws, request, parent.id);
    final since = await _turnStart(ws, root);
    final (:child, :queued) = await _inTree(ws, root, () async {
      final now = _clock();
      final tree = _withSlots(
        ws,
        await _conversations.treeOf(workspaceId: ws, rootConversationId: root),
        now,
      );
      final verdict = _refuseSpawn(parent, title, tree);
      await _refuseOverCeiling(ws, root, since: since, adding: 1);
      final queued = verdict is SpawnQueued;
      final child = Conversation(
        id: _newId(),
        workspaceId: ws,
        spaceId: parent.spaceId,
        title: title,
        runSettings: settings,
        skills: skills,
        parentConversationId: parent.id,
        spawnDepth: parent.spawnDepth + 1,
        subAgentState: queued ? SubAgentState.queued : SubAgentState.running,
        task: task,
        // Never more than the parent may do: a read-only parent's child is
        // read-only too, and so is one a plan or review spawned.
        readOnly:
            request.readOnly ||
            parent.readOnly ||
            parent.mode == Mode.plan ||
            parent.mode == Mode.review,
        requestedByUserId: caller.requestedByUserId,
        createdByRunId: caller.runId,
        createdByPrincipalId: AgentPrincipal(conversationId: parent.id).wire,
        createdAt: now,
        updatedAt: now,
      );
      _stillLocked();
      try {
        // The database counts the tree's open children in the insert's own
        // transaction as well; the title index is the backstop for a clash.
        await _conversations.insertChildWithinCap(
          child: child,
          rootConversationId: root,
          maxChildren: _limits.maxChildrenPerRoot,
        );
      } on ConcurrencyConflictException catch (e) {
        throw e.code == AgentBusRefusal.titleTakenKind
            ? AgentBusRefusedException(
                'Another child conversation is already titled "$title". Pick '
                'a different title.',
                kind: AgentBusRefusal.titleTakenKind,
              )
            : e.code == AgentBusRefusal.childClosedKind
            ? const AgentBusRefusedException(
                'Spawn refused: this conversation was closed or archived.',
                kind: AgentBusRefusal.childClosedKind,
              )
            : AgentBusRefusedException(
                'Spawn refused: this conversation tree already has '
                '${_limits.maxChildrenPerRoot} child conversations that are '
                'not closed. Close one with `agent_stop` or reuse one with '
                '`agent_send`.',
                kind: AgentBusRefusal.rosterFullKind,
              );
      }
      return (child: child, queued: queued);
    });
    _published(child);
    final String? waitingFor;
    try {
      waitingFor = await _startSpawned(caller, parent, child, queued: queued);
    } on Object catch (e) {
      // The child holds a slot: it is closed, so it counts no more and a
      // wait on it ends, and the spawning agent hears that it failed.
      await _safely(_close(child, reason: closedReason));
      _slotsTaken.remove(_key(ws, child.id));
      CcInfraLog.warning('child conversation ${child.id}: start failed: $e');
      throw AgentBusRefusedException(
        'Spawn failed: "$title" could not be started '
        '(${e is AgentBusRefusedException ? e.message : e}). It was closed '
        'and keeps its title; spawn again with another title or do the work '
        'yourself.',
        kind: spawnFailedKind,
      );
    }
    return SpawnedAgent(child: child, queued: queued, waitingFor: waitingFor);
  }

  /// Records [child]'s brief and starts its first run (or queues it). Throws
  /// when the run was not started or queued. The brief posts no feed row:
  /// the child shows its task as its first row. Returns the waiting kind
  /// when the first run waits for something other than a slot: the child is
  /// idle meanwhile, not running without a run. The brief is delivered when
  /// a run takes its wake ([onWakeSettled]).
  Future<String?> _startSpawned(
    AgentCaller caller,
    Conversation parent,
    Conversation child, {
    required bool queued,
  }) async {
    final now = _clock();
    final message = AgentMessage(
      id: _newId(),
      workspaceId: caller.workspaceId,
      fromConversationId: parent.id,
      toConversationId: child.id,
      kind: AgentMessageKind.message,
      body: child.task!,
      requestedByUserId: caller.requestedByUserId,
      createdAt: now,
    );
    await _messages.insert(message);
    final wake = Wake(
      id: _newId(),
      workspaceId: caller.workspaceId,
      spaceId: child.spaceId,
      conversationId: child.id,
      reason: WakeReason.assignment,
      payload: cutWithNote(
        child.task!,
        Wake.maxPayloadLength,
        where: 'this conversation\'s task',
      ),
      detail: WakeDetail(
        agentMessageId: message.id,
        sourceAddress: parentAddress,
        sourceConversationId: parent.id,
        sourceRunId: caller.runId,
        fields: {WakeFields.messageKind: message.kind.wire},
      ),
      dedupKey: spawnKeyFor(child.id),
      notBefore: now,
      requestedByUserId: caller.requestedByUserId,
      createdAt: now,
    );
    if (queued) {
      await _wakeQueue().enqueue(wake);
      return null;
    }
    final key = _key(child.workspaceId!, child.id);
    _spawning.add(key);
    final WakeReceipt receipt;
    try {
      receipt = await _wakeQueue().enqueueAndDeliver(wake);
    } finally {
      _spawning.remove(key);
    }
    switch (receipt) {
      case WakeSkipped(:final kind):
        throw StateError('its first run was skipped ($kind)');
      case WakeWaiting(:final kind) when !startingKinds.contains(kind):
        final ws = child.workspaceId!;
        if (await _conversations.setSubAgentState(
          workspaceId: ws,
          conversationId: child.id,
          from: const {SubAgentState.running},
          to: SubAgentState.idle,
        )) {
          _slotsTaken.remove(_key(ws, child.id));
          // A run that started meanwhile keeps it running.
          if (await _runLogs.activeRunFor(
                    workspaceId: ws,
                    conversationId: child.id,
                  ) !=
                  null &&
              await _conversations.setSubAgentState(
                workspaceId: ws,
                conversationId: child.id,
                from: const {SubAgentState.idle},
                to: SubAgentState.running,
              )) {
            return null;
          }
          _publishState(child, SubAgentState.idle);
        }
        return kind;
      case _:
        return null;
    }
  }

  /// The spawn verdict for [parent] in [tree] with [title], thrown when it
  /// is a refusal (a closed or archived parent, the title, the depth, the
  /// cap).
  SpawnVerdict _refuseSpawn(
    Conversation parent,
    String title,
    List<Conversation> tree,
  ) {
    final current = tree.where((c) => c.id == parent.id).firstOrNull ?? parent;
    if (current.subAgentState == SubAgentState.stopped ||
        tree.any((c) => c.status == ConversationStatus.archived)) {
      throw const AgentBusRefusedException(
        'Spawn refused: this conversation was closed or archived.',
        kind: AgentBusRefusal.childClosedKind,
      );
    }
    final titled = _limits.checkTitle(
      title,
      siblings: tree.where((c) => c.parentConversationId == parent.id),
    );
    if (titled != null) {
      throw AgentBusRefusedException(titled.message, kind: titled.kind);
    }
    final verdict = _limits.checkSpawn(parent: parent, tree: tree);
    if (verdict case SpawnRefused(:final refusal)) {
      throw AgentBusRefusedException(refusal.message, kind: refusal.kind);
    }
    return verdict;
  }

  /// The skills a child asked for, within its parent's: a parent limited to
  /// some skills cannot hand its child others. Null asks for the parent's
  /// own selection.
  static List<String>? _skillsWithin(
    List<String>? asked,
    List<String>? parent,
  ) {
    if (asked == null) {
      return parent;
    }
    if (parent == null) {
      return asked;
    }
    final outside = [
      for (final ref in asked)
        if (!parent.contains(ref)) ref,
    ];
    if (outside.isNotEmpty) {
      throw AgentBusRefusedException(
        'Spawn refused: ${outside.join(', ')} '
        '${outside.length == 1 ? 'is' : 'are'} not among your own skills '
        '(${parent.isEmpty ? 'none' : parent.join(', ')}); a child '
        'conversation has at most the skills of the conversation that starts '
        'it.',
        kind: skillsOutsideParentKind,
      );
    }
    return asked;
  }

  /// When the tree's current turn began ([AgentBusLimits.turnStartOf]): a
  /// person's run in the root or in any child begins one. Read before the
  /// lock is taken.
  Future<DateTime?> _turnStart(String workspaceId, String rootId) async =>
      AgentBusLimits.turnStartOf([
        for (final c in await _conversations.treeOf(
          workspaceId: workspaceId,
          rootConversationId: rootId,
        ))
          ...await _runLogs.watchByConversation(workspaceId, c.id).first,
      ]);

  /// Refuses traffic past the tree's ceiling for the turn that began
  /// [since] ([AgentBusLimits.checkTurnCeiling]): [adding] more messages on
  /// top of what its conversations sent since then.
  Future<void> _refuseOverCeiling(
    String workspaceId,
    String rootId, {
    required DateTime? since,
    required int adding,
  }) async {
    final sent = await _messages.countForRootSince(
      workspaceId: workspaceId,
      rootConversationId: rootId,
      // `since` keeps what came after; a message in the turn's first
      // millisecond counts too.
      since: since?.subtract(const Duration(milliseconds: 1)),
    );
    final refusal = _limits.checkTurnCeiling(
      sentThisTurn: sent,
      adding: adding,
    );
    if (refusal != null) {
      throw AgentBusRefusedException(refusal.message, kind: refusal.kind);
    }
  }

  /// The settings a spawn runs on: the parent's when it names no model (its
  /// effort too unless it names one), else the model it names, checked with
  /// the workspace. An unknown model is refused, never replaced.
  Future<RunSettings> _settingsFor(
    String workspaceId,
    SpawnAgentRequest request,
    String parentId,
  ) async {
    final parent = await _settingsOf(workspaceId, parentId);
    final ref = request.model?.trim();
    final effort = request.effort?.trim();
    if (ref == null || ref.isEmpty) {
      if (parent == null) {
        throw const AgentBusRefusedException(
          'Spawn refused: this conversation has no model to start from; name '
          'one as adapter/model.',
          kind: unknownModelKind,
        );
      }
      return RunSettings(
        adapterId: parent.adapterId,
        modelId: parent.modelId,
        effort: effort == null || effort.isEmpty ? parent.effort : effort,
      );
    }
    final parts = splitModelRef(ref);
    final settings = parts == null
        ? null
        : RunSettings(
            adapterId: parts.adapterId,
            modelId: parts.modelId,
            effort: effort == null || effort.isEmpty
                ? (parts.adapterId == parent?.adapterId &&
                          parts.modelId == parent?.modelId
                      ? parent?.effort
                      : null)
                : effort,
          );
    if (settings == null || !await _modelAvailable(workspaceId, settings)) {
      throw AgentBusRefusedException(
        'Spawn refused: "$ref" is not a model this workspace can run. Name '
        'one from the model list as adapter/model, or leave the model out to '
        'use your own.',
        kind: unknownModelKind,
      );
    }
    return settings;
  }

  /// Defers a wake that would start a child's run (its first, or one a
  /// message starts) while its parent already runs its maximum of children;
  /// a run it lets through holds its slot until the run starts. A wake for a
  /// child that runs already joins that run.
  @override
  Future<WakeAdmission> admit(Wake wake, {required DateTime now}) async {
    if (wake.runRole != RunRole.agent) {
      return const WakeAdmission.admit();
    }
    final ws = wake.workspaceId;
    final self = await _conversations.getById(
      workspaceId: ws,
      conversationId: wake.conversationId,
    );
    if (self == null || !self.isChild) {
      return const WakeAdmission.admit();
    }
    final root = await _rootOf(self);
    // Under the tree's lock: two queued spawns admitted at once, or an
    // admission beside a spawn, never both count one free slot. A lock that
    // stays taken defers the wake rather than the sweep.
    return _inTree(ws, root, () async {
      final tree = _withSlots(
        ws,
        await _conversations.treeOf(workspaceId: ws, rootConversationId: root),
        now,
      );
      final current = tree.where((c) => c.id == self.id).firstOrNull;
      if (current == null ||
          current.subAgentState == SubAgentState.running ||
          current.subAgentState == SubAgentState.stopped) {
        return const WakeAdmission.admit();
      }
      final running = tree
          .where(
            (c) =>
                c.parentConversationId == current.parentConversationId &&
                c.id != current.id &&
                c.subAgentState == SubAgentState.running,
          )
          .length;
      if (running >= _limits.maxRunningPerParent) {
        return WakeAdmission.defer(
          reason: spawnQueuedReason,
          until: now.add(const Duration(minutes: 1)),
        );
      }
      _stillLocked();
      _slotsTaken[_key(ws, current.id)] = (at: now, wakeId: wake.id);
      return const WakeAdmission.admit();
    }).catchError(
      (Object _) => const WakeAdmission.defer(reason: spawnQueuedReason),
      test: (e) =>
          e is AgentBusRefusedException && e.code == AgentBusRefusal.busyKind,
    );
  }

  /// A wake [admit] let through is delivered: the slot it took goes. A run
  /// that started counts as running by its own state ([runStarting]); a
  /// wake that was deferred, skipped or refused takes a slot again when it
  /// is admitted again, so it holds none meanwhile. Only the wake that took
  /// the slot gives it back: another wake of the same child admitted beside
  /// it (which took none, the child already counting as running) and then
  /// refused by a later guard leaves it held.
  @override
  void admittedNotStarted(Wake wake) {
    if (wake.runRole != RunRole.agent) {
      return;
    }
    final key = _key(wake.workspaceId, wake.conversationId);
    if (_slotsTaken[key]?.wakeId == wake.id) {
      _slotsTaken.remove(key);
    }
  }

  // -------------------------------------------------- person and runs

  @override
  Future<void> beforePersonMessage(Conversation conversation) async {
    if (!conversation.isChild ||
        conversation.subAgentState != SubAgentState.stopped) {
      return;
    }
    final ws = conversation.workspaceId!;
    final root = await _rootOf(conversation);
    final reopened = await _inTree(ws, root, () async {
      final tree = _withSlots(
        ws,
        await _conversations.treeOf(workspaceId: ws, rootConversationId: root),
        _clock(),
      );
      final open = AgentBusLimits.activeChildren(tree);
      if (open >= _limits.maxChildrenPerRoot) {
        throw AgentBusRefusedException(
          'This child conversation was closed and its tree already has $open '
          'open child conversations (at most ${_limits.maxChildrenPerRoot}). '
          'Close another one first.',
          kind: AgentBusRefusal.rosterFullKind,
        );
      }
      _stillLocked();
      return _conversations.setSubAgentState(
        workspaceId: ws,
        conversationId: conversation.id,
        from: const {SubAgentState.stopped},
        to: SubAgentState.idle,
      );
    });
    if (reopened) {
      _publishState(conversation, SubAgentState.idle);
    }
  }

  @override
  Future<bool> runStarting(String workspaceId, String conversationId) async {
    final child = await _conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    if (child == null || !child.isChild) {
      return true;
    }
    _slotsTaken.remove(_key(workspaceId, conversationId));
    // Running only from a state a run may start in: a close that landed
    // while the run was prepared stays, and the run is stopped.
    final moved = await _conversations.setSubAgentState(
      workspaceId: workspaceId,
      conversationId: conversationId,
      from: const {
        SubAgentState.idle,
        SubAgentState.queued,
        SubAgentState.running,
      },
      to: SubAgentState.running,
    );
    if (moved && child.subAgentState != SubAgentState.running) {
      _publishState(child, SubAgentState.running);
    }
    return moved;
  }

  // ------------------------------------------------------- send, wait

  @override
  Future<AgentSendReceipt> send(
    AgentCaller caller, {
    required String to,
    required String text,
    bool expectsReply = false,
    bool progress = false,
    String? replyTo,
  }) => _send(
    caller,
    to: to,
    body: text,
    kind: replyTo != null
        ? AgentMessageKind.answer
        : expectsReply
        ? AgentMessageKind.question
        : progress
        ? AgentMessageKind.progress
        : AgentMessageKind.message,
    replyTo: replyTo,
  );

  @override
  Future<AgentWaitResult> wait(
    AgentCaller caller, {
    List<String>? titles,
    required Duration timeout,
  }) => _wait(caller, titles: titles, timeout: timeout);

  /// The wake queue's settled handler. A wake that carried an agent message
  /// and that a run took delivers it: a message is delivered then, never
  /// before. A child's first wake that ended without a run (expired,
  /// cancelled, skipped) leaves the child idle, frees its slot and reports
  /// that to its parent ([_firstWakeEnded]).
  ///
  /// Called inside the queue's settlement chain, and by an archive or close
  /// that holds the tree's lock: it takes no lock.
  Future<void> onWakeSettled(WakeSettlement settlement) async {
    final wake = settlement.wake;
    final id = wake.detail.agentMessageId;
    if (settlement.state == WakeState.delivered) {
      if (id != null) {
        await _messages.markDelivered(
          workspaceId: wake.workspaceId,
          ids: [id],
          at: _clock(),
        );
      }
      return;
    }
    if (wake.dedupKey == spawnKeyFor(wake.conversationId)) {
      await _firstWakeEnded(settlement);
    } else if (id != null) {
      await _sendEnded(settlement, id);
    }
  }

  @override
  Future<List<AgentRosterEntry>> list(AgentCaller caller) => _list(
    workspaceId: caller.workspaceId,
    conversationId: caller.conversationId,
  );

  /// The children of [conversationId] as a person sees them: each with its
  /// cost (its own children's included), its last run and, as `unread`, its
  /// messages [conversationId] has not received yet.
  Future<List<AgentRosterEntry>> childrenFor({
    required String workspaceId,
    required String conversationId,
  }) => _list(workspaceId: workspaceId, conversationId: conversationId);

  // --------------------------------------------------------------- ends

  @override
  Future<Conversation> stop(AgentCaller caller, {required String title}) async {
    final self = await _callerConversation(caller);
    final child = await _childTitled(self, title);
    if (child == null) {
      throw AgentBusRefusedException(
        'No child conversation of yours is titled "$title": only the '
        'conversation that started a child closes it. `agent_list` shows '
        'your children.',
        kind: notParentKind,
      );
    }
    return _closeTree(child);
  }

  @override
  Future<List<String>> setTreeArchived({
    required String workspaceId,
    required String conversationId,
    required bool archived,
    required bool withSpace,
  }) => _setTreeArchived(
    workspaceId,
    conversationId,
    archived: archived,
    withSpace: withSpace,
  );

  @override
  Future<Conversation> closeChild({
    required String workspaceId,
    required String conversationId,
    required String userId,
  }) async {
    final child = await _conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    if (child == null) {
      throw StateError(
        'Conversation $conversationId is not in workspace $workspaceId',
      );
    }
    if (!child.isChild) {
      throw const ChildConversationRefusedException(
        'Only a child conversation is closed; stop or archive a root '
        'conversation instead.',
        kind: ChildConversationRefusedException.notChildKind,
      );
    }
    return _closeTree(child);
  }

  @override
  Future<void> stopRunForPerson({
    required String workspaceId,
    required String conversationId,
    required String userId,
  }) async {
    final conversation = await _conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    if (conversation == null) {
      throw StateError(
        'Conversation $conversationId is not in workspace $workspaceId',
      );
    }
    // Its own later wakes are held by its run's stop; its descendants' are
    // held here, before their runs are stopped.
    await _stopDescendantRuns(workspaceId, conversationId);
    final live = await _runLogs.activeRunFor(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    if (live != null) {
      await _stopRun(workspaceId, live.id);
    }
  }

  /// A run settled. For a run of a child's agent: the child's state, its
  /// report to its parent (only when the bus started the run) and the
  /// parent's notice (see the class doc). A person's stop of any run stops
  /// the runs below it. Returns the report, or null when the event is not
  /// a reporting child run's end (or its report was already written).
  Future<AgentMessage?> onRunSettled(AgentRunSettled event) =>
      _onRunSettled(event);

  /// Finishes, after a restart, what the end of a child's run did not: for
  /// the newest ended run of every child of [workspaceId] that the bus
  /// started (a server stop is not an end), the report to its parent when
  /// there is none, and the parent's notice when the report is still
  /// unread and the parent still receives anything. Safe to run again: the
  /// report's id and the notice's dedup key are the run's. Returns how many
  /// runs it finished.
  Future<int> recoverAtBoot(String workspaceId) => _recoverAtBoot(workspaceId);

  /// Archives every open conversation tree of an archived space of
  /// [workspaceId], marked as the space's archive (so its restore reopens
  /// them): a space archived before its trees were carried, or one whose
  /// carry failed part-way, converges at boot. Returns the trees archived;
  /// one that fails is logged and the rest go on.
  Future<int> archiveTreesOfArchivedSpaces(String workspaceId) async {
    var archived = 0;
    for (final space in await _feed.watchSpacesByWorkspace(workspaceId).first) {
      if (space.archivedAt == null) {
        continue;
      }
      for (final root in await _conversations.listForSpace(
        workspaceId: workspaceId,
        spaceId: space.id,
        rootsOnly: true,
      )) {
        if (root.isArchived) {
          continue;
        }
        try {
          await _setTreeArchived(
            workspaceId,
            root.id,
            archived: true,
            withSpace: true,
          );
          archived++;
        } on Object catch (e) {
          CcInfraLog.warning(
            'child conversations: archiving ${root.id} of archived space '
            '${space.id} at boot failed: $e',
          );
        }
      }
    }
    return archived;
  }

  // ------------------------------------------------------------ helpers

  /// The conversation of [caller], in its workspace.
  Future<Conversation> _callerConversation(AgentCaller caller) async {
    final conversation = await _conversations.getById(
      workspaceId: caller.workspaceId,
      conversationId: caller.conversationId,
    );
    if (conversation == null ||
        conversation.workspaceId != caller.workspaceId) {
      throw StateError(
        'Conversation ${caller.conversationId} is not in workspace '
        '${caller.workspaceId}',
      );
    }
    return conversation;
  }

  /// The id of [conversation]'s root (itself for a root).
  Future<String> _rootOf(Conversation conversation) async {
    if (!conversation.isChild) {
      return conversation.id;
    }
    final root = await _conversations.rootOf(
      workspaceId: conversation.workspaceId!,
      conversationId: conversation.id,
    );
    return root?.id ?? conversation.id;
  }

  /// The child of [parent] titled [title] ([AgentBusLimits.titleKey]), or
  /// null.
  Future<Conversation?> _childTitled(Conversation parent, String title) async {
    if (AgentBusLimits.titleKey(title).isEmpty) {
      return null;
    }
    for (final child in await _conversations.childrenOf(
      workspaceId: parent.workspaceId!,
      parentConversationId: parent.id,
    )) {
      if (AgentBusLimits.titled(child, title)) {
        return child;
      }
    }
    return null;
  }

  AgentBusRefusedException _unknownTitle(String title) =>
      AgentBusRefusedException(
        'No child conversation of yours is titled "$title". `agent_list` '
        'shows your children; your parent is `parent`.',
        kind: AgentBusRefusal.unknownTitleKind,
      );

  /// The conversation's one `agent_message` row for [message], in the
  /// recipient's feed.
  Future<void> _postFeedRow(String spaceId, AgentMessage message) =>
      _feed.sendMessage(
        workspaceId: message.workspaceId,
        spaceId: spaceId,
        conversationId: message.toConversationId,
        content: message.body,
        senderId: message.fromConversationId,
        senderType: 'agent',
        messageType: 'agent_message',
        metadata: {
          'agentMessageId': message.id,
          'from': message.fromConversationId,
          'to': message.toConversationId,
          'kind': message.kind.wire,
          'replyTo': ?message.replyTo,
        },
      );

  Future<void> _markDelivered(AgentMessage message) => _messages.markDelivered(
    workspaceId: message.workspaceId,
    ids: [message.id],
    at: _clock(),
  );

  /// Announces [child]'s state as written.
  void _published(Conversation child) {
    final state = child.subAgentState;
    if (state != null) {
      _publishState(child, state);
    }
  }

  void _publishState(Conversation child, SubAgentState state) {
    final parent = child.parentConversationId;
    if (parent == null) {
      return;
    }
    _eventBus?.publish(
      ChildConversationStateChanged(
        workspaceId: child.workspaceId!,
        conversationId: child.id,
        parentConversationId: parent,
        state: state,
        occurredAt: _clock(),
      ),
    );
  }

  static String _key(String ws, String conversationId) =>
      '$ws\u0000$conversationId';

  Future<void> _safely(Future<void> work) async {
    try {
      await work;
    } on Object catch (e, st) {
      CcInfraLog.warning('child conversations: $e\n$st');
    }
  }
}

/// The hold of one locked work on its tree's lock: [revoked] once it ran
/// past the lock's wait.
final class _LockLease {
  bool revoked = false;

  AgentBusRefusedException get busy => SubAgentService._busy;
}
