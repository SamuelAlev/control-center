import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        ChildConversationRefusedException,
        ConcurrencyConflictException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_admission.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/repositories/agent_message_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_harness/context.dart' show ToolCallForms, plainToolForm;
import 'package:cc_harness/loop.dart' show SteeringQueue;
import 'package:cc_infra/src/dispatch/steering_session_view.dart';
import 'package:cc_infra/src/dispatch/wake_queue_service.dart';

import 'fake_wake_repository.dart';

class _NoTimer implements Timer {
  bool cancelled = false;

  @override
  void cancel() => cancelled = true;

  @override
  bool get isActive => !cancelled;

  @override
  int get tick => 0;
}

/// A live run a test holds open in a conversation.
class KitSession implements SteeringSessionView {
  /// Creates a session.
  KitSession({
    required this.conversationId,
    required this.runLogId,
    this.runRole = RunRole.agent,
    this.workspaceId = WakeKit.ws,
    this.spaceId = 'sp-1',
    this.requestedByUserId,
    this.readOnly = false,
  });

  @override
  final String workspaceId;
  @override
  final RunRole runRole;
  @override
  final String conversationId;
  @override
  final String? spaceId;
  @override
  final String? runLogId;
  @override
  final String? requestedByUserId;
  @override
  final bool readOnly;
  @override
  bool get freshHistory => false;
  @override
  bool get acceptsSteering => true;
  @override
  final SteeringQueue steeringQueue = SteeringQueue();

  @override
  ToolCallForms toolForms = plainToolForm;
}

/// The run rows of a [WakeKit].
class KitRunLogs implements AgentRunLogRepository {
  /// Wraps [byId].
  KitRunLogs(this.byId);

  /// Rows by id.
  final Map<String, AgentRunLog> byId;

  @override
  Future<AgentRunLog?> getById(String workspaceId, String id) async {
    final run = byId[id];
    return run?.workspaceId == workspaceId ? run : null;
  }

  @override
  Future<AgentRunLog?> latestForTicket(
    String workspaceId,
    String ticketId,
  ) async {
    final runs = [
      for (final r in byId.values)
        if (r.workspaceId == workspaceId && r.ticketId == ticketId) r,
    ]..sort((a, b) => a.startedAt.compareTo(b.startedAt));
    return runs.lastOrNull;
  }

  @override
  Future<AgentRunLog?> activeRunFor({
    required String workspaceId,
    required String conversationId,
    RunRole role = RunRole.agent,
  }) async {
    conversationReads++;
    return _active(workspaceId, conversationId, role);
  }

  AgentRunLog? _active(
    String workspaceId,
    String conversationId,
    RunRole role,
  ) {
    final runs = [
      for (final r in byId.values)
        if (r.workspaceId == workspaceId &&
            r.conversationId == conversationId &&
            r.runRole == role &&
            r.status == RunStatus.running)
          r,
    ]..sort((a, b) => a.startedAt.compareTo(b.startedAt));
    return runs.lastOrNull;
  }

  /// How many times one conversation's runs were read
  /// ([watchByConversation], [activeRunFor]).
  int conversationReads = 0;

  @override
  Stream<List<AgentRunLog>> watchByConversation(
    String workspaceId,
    String conversationId,
  ) {
    conversationReads++;
    return Stream.value([
      for (final r in byId.values)
        if (r.workspaceId == workspaceId && r.conversationId == conversationId)
          r,
    ]);
  }

  /// How many times [runDigests] read.
  int digestReads = 0;

  /// What `DaoAgentRunLogRepository.runDigests` reads, over these rows: per
  /// conversation with any run, whether an agent run is open (as
  /// [activeRunFor] finds one) and its newest agent run.
  Future<Map<String, ({bool openAgentRun, AgentRunLog? newestAgentRun})>>
  runDigests(String workspaceId, List<String> conversationIds) async {
    digestReads++;
    return {
      for (final id in conversationIds)
        if (byId.values.any(
          (r) => r.workspaceId == workspaceId && r.conversationId == id,
        ))
          id: (
            openAgentRun: _active(workspaceId, id, RunRole.agent) != null,
            newestAgentRun: ([
              for (final r in byId.values)
                if (r.workspaceId == workspaceId &&
                    r.conversationId == id &&
                    r.runRole == RunRole.agent)
                  r,
            ]..sort((a, b) => a.startedAt.compareTo(b.startedAt))).lastOrNull,
          ),
    };
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The conversation rows of a [WakeKit]: messages by id, and every row a
/// service posts.
class KitMessages implements MessagingRepository {
  /// Wraps [byId].
  KitMessages(this.byId);

  /// Messages by id (a run's final message has the run's id).
  final Map<String, Message> byId;

  /// Rows posted through [sendMessage], in order.
  final List<
    ({
      String workspaceId,
      String spaceId,
      String? conversationId,
      String content,
      String senderId,
      String senderType,
      String messageType,
      Map<String, dynamic>? metadata,
    })
  >
  sent = [];

  /// Archived spaces with their archive time.
  final Map<String, DateTime> archivedSpaces = {};

  @override
  Future<Message?> getMessageById(String workspaceId, String messageId) async =>
      byId[messageId];

  @override
  Stream<List<Space>> watchSpacesByWorkspace(String workspaceId) =>
      Stream.value([
        for (final entry in archivedSpaces.entries)
          Space(
            id: entry.key,
            name: entry.key,
            workspaceId: workspaceId,
            archivedAt: entry.value,
            createdAt: DateTime.utc(2026),
            updatedAt: DateTime.utc(2026),
          ),
      ]);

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
    sent.add((
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      content: content,
      senderId: senderId,
      senderType: senderType,
      messageType: messageType,
      metadata: metadata,
    ));
    return id ?? 'row-${sent.length}';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The conversations of a [WakeKit], with the tree semantics of the
/// database: a child's insert counts the tree's children not stopped and
/// checks the title among its siblings with no await in between (one
/// transaction), and a state change is conditional on the current state.
class KitConversations implements ConversationRepository, SpaceTreeArchive {
  /// Wraps [byId].
  KitConversations(this.byId);

  /// Rows by id.
  final Map<String, Conversation> byId;

  /// Titles (lower case) another writer took between a spawn's read and
  /// its insert.
  final Set<String> takenElsewhere = {};

  /// How many times [settleRunningChildrenAtBoot] ran.
  int bootSettles = 0;

  Conversation? _in(String ws, String id) {
    final c = byId[id];
    return c?.workspaceId == ws ? c : null;
  }

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async => _in(workspaceId, conversationId);

  @override
  Future<Conversation> insertChildWithinCap({
    required Conversation child,
    required String rootConversationId,
    required int maxChildren,
  }) async {
    final ws = child.workspaceId ?? '';
    final parent = _in(ws, child.parentConversationId ?? '');
    final root = _in(ws, rootConversationId);
    if (parent == null || root == null || parent.spaceId != child.spaceId) {
      throw WorkspaceMismatchException(
        'parent ${child.parentConversationId} is not in $ws',
      );
    }
    final lower = child.title.trim().toLowerCase();
    if (takenElsewhere.contains(lower) ||
        byId.values.any(
          (c) =>
              c.workspaceId == ws &&
              c.parentConversationId == child.parentConversationId &&
              c.title.trim().toLowerCase() == lower,
        )) {
      throw ConcurrencyConflictException(
        'taken: ${child.title}',
        code: 'agent_title_taken',
      );
    }
    final active = _treeSync(ws, rootConversationId)
        .where((c) => c.isChild && (c.subAgentState?.countsTowardCap ?? false))
        .length;
    if (active >= maxChildren) {
      throw const ConcurrencyConflictException(
        'roster full',
        code: 'agent_roster_full',
      );
    }
    return byId[child.id] = child;
  }

  @override
  Future<List<Conversation>> childrenOf({
    required String workspaceId,
    required String parentConversationId,
  }) async => [
    for (final c in byId.values)
      if (c.workspaceId == workspaceId &&
          c.parentConversationId == parentConversationId)
        c,
  ]..sort((a, b) => a.createdAt.compareTo(b.createdAt));

  List<Conversation> _treeSync(String ws, String rootId) {
    final root = _in(ws, rootId);
    if (root == null || root.isChild) {
      return const [];
    }
    final out = <Conversation>[root];
    for (var i = 0; i < out.length; i++) {
      final parentId = out[i].id;
      out.addAll(
        [
          for (final c in byId.values)
            if (c.workspaceId == ws && c.parentConversationId == parentId) c,
        ]..sort((a, b) => a.createdAt.compareTo(b.createdAt)),
      );
    }
    return out;
  }

  /// Set, the next [treeOf] waits for it (once).
  Completer<void>? stallTreeOnce;

  @override
  Future<List<Conversation>> treeOf({
    required String workspaceId,
    required String rootConversationId,
  }) async {
    final stall = stallTreeOnce;
    stallTreeOnce = null;
    await stall?.future;
    return _treeSync(workspaceId, rootConversationId);
  }

  @override
  Future<Conversation?> rootOf({
    required String workspaceId,
    required String conversationId,
  }) async {
    var c = _in(workspaceId, conversationId);
    while (c != null && c.isChild) {
      c = _in(workspaceId, c.parentConversationId!);
    }
    return c;
  }

  @override
  Future<bool> setSubAgentState({
    required String workspaceId,
    required String conversationId,
    required Set<SubAgentState> from,
    required SubAgentState to,
  }) async {
    final c = _in(workspaceId, conversationId);
    final state = c?.subAgentState;
    if (c == null || state == null || !from.contains(state)) {
      return false;
    }
    byId[conversationId] = c.copyWith(subAgentState: to);
    return true;
  }

  @override
  Future<List<Conversation>> listChildrenForWorkspace({
    required String workspaceId,
  }) async => [
    for (final c in byId.values)
      if (c.workspaceId == workspaceId && c.isChild) c,
  ]..sort((a, b) => a.createdAt.compareTo(b.createdAt));

  @override
  Future<int> settleRunningChildrenAtBoot({required String workspaceId}) async {
    bootSettles++;
    var n = 0;
    for (final c in byId.values.toList()) {
      if (c.workspaceId == workspaceId &&
          c.subAgentState == SubAgentState.running) {
        byId[c.id] = c.copyWith(subAgentState: SubAgentState.idle);
        n++;
      }
    }
    return n;
  }

  @override
  Future<List<String>> archiveTree({
    required String workspaceId,
    required String rootConversationId,
  }) async {
    final root = _in(workspaceId, rootConversationId);
    if (root != null && root.isChild) {
      throw const ChildConversationRefusedException(
        'a child is archived with its root',
        kind: ChildConversationRefusedException.childArchiveKind,
      );
    }
    final tree = _treeSync(workspaceId, rootConversationId);
    for (final c in tree) {
      byId[c.id] = c.copyWith(status: ConversationStatus.archived);
    }
    return [for (final c in tree) c.id];
  }

  /// [archiveTree], marking the rows it archives (not those archived
  /// already) as the space's archive, as the database does.
  @override
  Future<List<String>> archiveTreeWithSpace({
    required String workspaceId,
    required String rootConversationId,
  }) async {
    final open = {
      for (final c in _treeSync(workspaceId, rootConversationId))
        if (!c.isArchived) c.id,
    };
    final ids = await archiveTree(
      workspaceId: workspaceId,
      rootConversationId: rootConversationId,
    );
    for (final id in open) {
      byId[id] = byId[id]!.copyWith(archivedWithSpace: true);
    }
    return ids;
  }

  @override
  Future<List<Conversation>> listForSpace({
    required String workspaceId,
    required String spaceId,
    bool rootsOnly = false,
  }) async => [
    for (final c in byId.values)
      if (c.workspaceId == workspaceId &&
          c.spaceId == spaceId &&
          (!rootsOnly || !c.isChild))
        c,
  ];

  @override
  Future<List<String>> reopenTree({
    required String workspaceId,
    required String rootConversationId,
  }) async {
    final root = _in(workspaceId, rootConversationId);
    if (root != null && root.isChild) {
      throw const ChildConversationRefusedException(
        'a child is reopened with its root',
        kind: ChildConversationRefusedException.childArchiveKind,
      );
    }
    final tree = _treeSync(workspaceId, rootConversationId);
    for (final c in tree) {
      final state = c.subAgentState;
      byId[c.id] = c.copyWith(
        status: ConversationStatus.active,
        archivedWithSpace: false,
        subAgentState:
            state == SubAgentState.running || state == SubAgentState.queued
            ? SubAgentState.idle
            : state,
      );
    }
    return [for (final c in tree) c.id];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// An in-memory record of the messages between conversations.
class KitAgentMessages implements AgentMessageRepository {
  /// Wraps [conversations] (for the tree a ceiling count reads).
  KitAgentMessages(this.conversations);

  /// The conversations the messages are between.
  final KitConversations conversations;

  /// Every message, in order.
  final List<AgentMessage> rows = [];

  /// While set, [listForConversations] waits for it (a database that
  /// stopped answering).
  Completer<void>? stall;

  static bool _touches(AgentMessage m, String ws, String conv) =>
      m.workspaceId == ws &&
      (m.fromConversationId == conv || m.toConversationId == conv);

  @override
  Future<void> insert(AgentMessage message) async {
    if (!rows.any((m) => m.id == message.id)) {
      rows.add(message);
    }
  }

  @override
  Future<AgentMessage?> getById({
    required String workspaceId,
    required String conversationId,
    required String id,
  }) async => rows
      .where((m) => m.id == id && _touches(m, workspaceId, conversationId))
      .firstOrNull;

  @override
  Future<List<AgentMessage>> listForConversations({
    required String workspaceId,
    required List<String> conversationIds,
    DateTime? since,
  }) async {
    await stall?.future;
    return [
      for (final m in rows)
        if (conversationIds.any((c) => _touches(m, workspaceId, c)) &&
            (since == null || m.createdAt.isAfter(since)))
          m,
    ];
  }

  @override
  Stream<List<AgentMessage>> watchForConversation({
    required String workspaceId,
    required String conversationId,
  }) => Stream.fromFuture(
    listForConversations(
      workspaceId: workspaceId,
      conversationIds: [conversationId],
    ),
  );

  @override
  Future<List<AgentMessage>> undeliveredFor({
    required String workspaceId,
    required String toConversationId,
    String? fromConversationId,
  }) async => [
    for (final m in rows)
      if (m.workspaceId == workspaceId &&
          m.toConversationId == toConversationId &&
          (fromConversationId == null ||
              m.fromConversationId == fromConversationId) &&
          !m.isDelivered)
        m,
  ];

  @override
  Future<int> unreadCount({
    required String workspaceId,
    required String toConversationId,
    String? fromConversationId,
  }) async => (await undeliveredFor(
    workspaceId: workspaceId,
    toConversationId: toConversationId,
    fromConversationId: fromConversationId,
  )).length;

  @override
  Future<void> markDelivered({
    required String workspaceId,
    required List<String> ids,
    required DateTime at,
  }) async {
    for (var i = 0; i < rows.length; i++) {
      final m = rows[i];
      if (ids.contains(m.id) &&
          m.workspaceId == workspaceId &&
          !m.isDelivered) {
        rows[i] = m.delivered(at);
      }
    }
  }

  @override
  Future<bool> insertAnswer(AgentMessage answer) async {
    final i = rows.indexWhere(
      (m) =>
          m.id == answer.replyTo &&
          m.workspaceId == answer.workspaceId &&
          m.kind == AgentMessageKind.question &&
          !m.isAnswered,
    );
    if (i < 0) {
      return false;
    }
    rows[i] = rows[i].answered(answer.id, answer.createdAt);
    rows.add(answer);
    return true;
  }

  @override
  Future<int> pairCountSince({
    required String workspaceId,
    required String fromConversationId,
    required String toConversationId,
    required DateTime since,
  }) async => rows
      .where(
        (m) =>
            m.workspaceId == workspaceId &&
            m.fromConversationId == fromConversationId &&
            m.toConversationId == toConversationId &&
            m.createdAt.isAfter(since),
      )
      .length;

  @override
  Future<int> countForRootSince({
    required String workspaceId,
    required String rootConversationId,
    DateTime? since,
  }) async {
    final tree = {
      for (final c in await conversations.treeOf(
        workspaceId: workspaceId,
        rootConversationId: rootConversationId,
      ))
        c.id,
    };
    return rows
        .where(
          (m) =>
              m.workspaceId == workspaceId &&
              tree.contains(m.fromConversationId) &&
              m.kind != AgentMessageKind.report &&
              m.kind != AgentMessageKind.answer &&
              (since == null || m.createdAt.isAfter(since)),
        )
        .length;
  }
}

/// A real [WakeQueueService] over in-memory rows: runs start when the queue
/// dispatches (`run-1`, `run-2`, …) and end when a test calls [finish].
class WakeKit {
  /// Builds the kit at [now].
  WakeKit({DateTime? now}) : now = now ?? DateTime.utc(2026, 11, 19, 14) {
    queue = WakeQueueService(
      wakes: wakes,
      runLedger: ledger,
      eventBus: bus,
      clock: () => this.now,
      timerFactory: (delay, fire) => _NoTimer(),
      nonce: () => 'nonce1',
      newId: () => 'gen-${_ids++}',
      ports: WakeQueuePorts(
        workspaceActive: (ws) async => ws == WakeKit.ws || ws == WakeKit.other,
        conversationSpace: (ws, conv) async {
          final c = conversations[conv];
          return c?.workspaceId == ws ? c?.spaceId : null;
        },
        isChild: (ws, conv) async {
          final c = conversations[conv];
          return c?.workspaceId == ws && (c?.isChild ?? false);
        },
        targetRefusal: (ws, conv, role) async {
          final c = conversations[conv];
          if (c == null || c.workspaceId != ws) {
            return WakeStateReasons.agentDeleted;
          }
          return role == RunRole.agent &&
                  c.subAgentState == SubAgentState.stopped
              ? WakeStateReasons.agentNotDispatchable
              : null;
        },
        isMember: (ws, user) async => !nonMembers.contains(user),
        takenOver: (ws, space) async => false,
        budgetBlocked: (ws) async => budgetBlocked,
        liveSessions: (conv) => [
          for (final s in sessions)
            if (s.conversationId == conv) s,
        ],
        hasLiveRun: (ws, conv, role) async => sessions.any(
          (s) =>
              s.workspaceId == ws &&
              s.conversationId == conv &&
              s.runRole == role,
        ),
        dispatch: (run) async {
          final fail = failNextDispatch;
          if (fail != null) {
            failNextDispatch = null;
            throw fail;
          }
          dispatched.add(run);
          onDispatch?.call(run);
          final id = 'run-${dispatched.length}';
          runs[id] = AgentRunLog(
            id: id,
            runRole: run.runRole,
            workspaceId: run.workspaceId,
            spaceId: run.spaceId,
            conversationId: run.conversationId,
            startedAt: this.now,
            status: RunStatus.running,
            requestedByUserId: run.requestedByUserId,
            wakeReason: run.wakeContext.wakeReason,
            parentRunId: run.parentRunId,
          );
          return id;
        },
        postSystemRow:
            ({
              required String workspaceId,
              required String spaceId,
              required String conversationId,
              required String content,
              required Map<String, Object?> metadata,
            }) async => systemRows.add(content),
      ),
    );
    queue.stoppedByPerson = (ws, conv, role) async {
      AgentRunLog? newest;
      for (final run in runs.values) {
        if (run.workspaceId == ws &&
            run.conversationId == conv &&
            run.runRole == role &&
            (newest == null || !run.startedAt.isBefore(newest.startedAt))) {
          newest = run;
        }
      }
      return newest?.endReason == RunEndReason.stoppedByUser;
    };
  }

  /// The main workspace.
  static const String ws = 'ws-1';

  /// A second workspace.
  static const String other = 'ws-2';

  /// The clock.
  DateTime now;
  int _ids = 0;

  /// The wakes.
  final wakes = FakeWakeRepository();

  /// The ledger.
  final ledger = FakeWakeRunLedger();

  /// The bus.
  final bus = DomainEventBus();

  /// Conversations by id.
  final Map<String, Conversation> conversations = {};

  /// Run rows by id.
  final Map<String, AgentRunLog> runs = {};

  /// Messages by id (a run's final message has the run's id).
  final Map<String, Message> messages = {};

  /// Live sessions.
  final List<KitSession> sessions = [];

  /// Runs the queue started.
  final List<WakeDispatchRequest> dispatched = [];

  /// System rows posted.
  final List<String> systemRows = [];

  /// The messages between conversations.
  late final KitAgentMessages agentMessages = KitAgentMessages(
    conversationRepository,
  );

  /// Whether the workspace's budget blocks every run.
  bool budgetBlocked = false;

  /// Set, the next dispatch throws it (once).
  Object? failNextDispatch;

  /// People who are no longer members: a wake acting for one is skipped.
  final Set<String> nonMembers = {};

  /// Called with every run the queue starts.
  void Function(WakeDispatchRequest run)? onDispatch;

  /// The queue.
  late final WakeQueueService queue;

  /// Run repository over [runs].
  late final KitRunLogs runLogRepository = KitRunLogs(runs);

  /// Message repository over [messages].
  late final KitMessages messageRepository = KitMessages(messages);

  /// Conversation repository over [conversations].
  late final KitConversations conversationRepository = KitConversations(
    conversations,
  );

  /// Adds conversation [id] in space [spaceId]; with [parent], a child of
  /// that conversation (one level below it) in [state].
  Conversation conversation(
    String id, {
    String spaceId = 'sp-1',
    String workspaceId = ws,
    String? parent,
    String? title,
    SubAgentState state = SubAgentState.idle,
    bool readOnly = false,
  }) {
    final parentRow = parent == null ? null : conversations[parent];
    return conversations[id] = Conversation(
      id: id,
      workspaceId: workspaceId,
      spaceId: parentRow?.spaceId ?? spaceId,
      title: title ?? id,
      parentConversationId: parent,
      spawnDepth: parentRow == null ? 0 : parentRow.spawnDepth + 1,
      subAgentState: parent == null ? null : state,
      task: parent == null ? null : 'task of $id',
      readOnly: readOnly,
      createdAt: DateTime.utc(
        2026,
      ).add(Duration(seconds: conversations.length)),
      updatedAt: DateTime.utc(2026),
    );
  }

  /// A run row of [role] in [conversationId], acting for [requester].
  AgentRunLog run(
    String id, {
    required String conversationId,
    RunRole role = RunRole.agent,
    String? requester,
    String workspaceId = ws,
    WakeReason? wakeReason,
  }) => runs[id] = AgentRunLog(
    id: id,
    runRole: role,
    workspaceId: workspaceId,
    spaceId: conversations[conversationId]?.spaceId ?? 'sp-1',
    conversationId: conversationId,
    startedAt: now,
    status: RunStatus.running,
    requestedByUserId: requester,
    wakeReason: wakeReason,
  );

  /// Starts the queue (nothing is delivered before).
  Future<void> start() => queue.start();

  /// Moves the clock past the queue's quiet window and runs a sweep, so a
  /// wake inserted with `enqueue` is delivered.
  Future<void> deliver() async {
    now = now.add(WakeQueueService.quietWindow + const Duration(seconds: 1));
    await queue.tick();
    await pump();
  }

  /// Lets every listener run.
  Future<void> pump() async {
    for (var i = 0; i < 10; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  /// Ends run [runId] with [answer] as its final message.
  Future<void> finish(
    String runId, {
    String answer = '',
    RunEndReason endReason = RunEndReason.completed,
    DateTime? limitResetsAt,
    String? summary,
    String? nativeSessionId,
  }) async {
    final run = runs[runId]!;
    final status = switch (endReason) {
      RunEndReason.completed ||
      RunEndReason.serverStopped => RunStatus.completed,
      _ => RunStatus.error,
    };
    final wakeIds = [
      for (final w in wakes.all(run.workspaceId!))
        if (w.deliveredRunId == runId && w.state == WakeState.delivered) w.id,
    ];
    runs[runId] = AgentRunLog(
      id: runId,
      runRole: run.runRole,
      workspaceId: run.workspaceId,
      spaceId: run.spaceId,
      conversationId: run.conversationId,
      startedAt: run.startedAt,
      completedAt: now,
      status: status,
      endReason: endReason,
      summary: summary,
      wakeIds: wakeIds,
      requestedByUserId: run.requestedByUserId,
      wakeReason: run.wakeReason,
      parentRunId: run.parentRunId,
      nativeSessionId: nativeSessionId,
    );
    messages[runId] = Message(
      id: runId,
      spaceId: run.spaceId ?? 'sp-1',
      conversationId: run.conversationId!,
      senderId: run.conversationId!,
      senderType: SenderType.agent,
      content: answer,
      messageType: MessageType.text,
      createdAt: now,
    );
    sessions.removeWhere((s) => s.runLogId == runId);
    bus.publish(
      AgentRunSettled(
        role: run.runRole,
        workspaceId: run.workspaceId!,
        spaceId: run.spaceId,
        conversationId: run.conversationId,
        runId: runId,
        status: status,
        endReason: endReason,
        costMicros: 0,
        limitResetsAt: limitResetsAt,
        wakeIds: wakeIds,
        requestedByUserId: run.requestedByUserId,
        wakeReason: run.wakeReason,
        occurredAt: now,
      ),
    );
    await pump();
  }
}
