import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show AgentBusRefusedException, ChildConversationRefusedException;
import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_admission.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_detail.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_infra/src/dispatch/agent_bus_wakes.dart';
import 'package:cc_infra/src/dispatch/sub_agent_service.dart';
import 'package:test/test.dart';

import 'wake_test_kit.dart';

final _sonnet = RunSettings(
  adapterId: 'cc-harness',
  modelId: 'sonnet',
  effort: 'high',
);

Matcher _refused(String kind) => throwsA(
  isA<AgentBusRefusedException>().having((e) => e.code, 'kind', kind),
);

/// The kit's message record, with an insert that can fail (a failure after
/// a child's row is written).
class _Messages extends KitAgentMessages {
  _Messages(super.conversations);

  bool failInserts = false;

  @override
  Future<void> insert(AgentMessage message) {
    if (failInserts) {
      throw StateError('the disk is full');
    }
    return super.insert(message);
  }
}

void main() {
  late WakeKit kit;
  late _Messages messages;
  late SubAgentService service;
  late List<String> stoppedRuns;
  late List<String> archivedRuns;
  late Set<String> unavailable;
  late List<ChildConversationStateChanged> states;
  // Held open, every spawn waits for its parent's settings until it
  // completes: spawns overlap.
  Future<void>? settingsGate;
  var ids = 0;

  SubAgentService build({
    AgentBusLimits limits = const AgentBusLimits(
      maxChildrenPerRoot: 4,
      maxRunningPerParent: 2,
    ),
    Duration lockWait = const Duration(seconds: 30),
    bool Function(String conversationId, String runId)? runLive,
  }) => SubAgentService(
    conversations: kit.conversationRepository,
    spaceTrees: kit.conversationRepository,
    messages: messages,
    feed: kit.messageRepository,
    runLogs: kit.runLogRepository,
    runDigests: kit.runLogRepository.runDigests,
    wakeQueue: () => kit.queue,
    // The conversation's own settings, else the workspace default.
    settingsOf: (ws, conv) async {
      await settingsGate;
      return ws == WakeKit.ws
          ? kit.conversations[conv]?.runSettings ?? _sonnet
          : null;
    },
    modelAvailable: (ws, settings) async =>
        !unavailable.contains(settings.modelId),
    budgetBlocked: (ws) async => kit.budgetBlocked,
    stopRun: (ws, runId) async => stoppedRuns.add(runId),
    stopRunArchived: (ws, runId) async => archivedRuns.add(runId),
    eventBus: kit.bus,
    limits: limits,
    lockWait: lockWait,
    runLive: runLive,
    clock: () => kit.now,
    newId: () => 'id-${ids++}',
  );

  void attach() => kit.queue
    ..registerGuard(service)
    ..registerSettledHandler(service.onWakeSettled);

  /// The child of the tree titled [title] (case-insensitive).
  Conversation child(String title) => kit.conversations.values.singleWhere(
    (c) => c.isChild && c.title.toLowerCase() == title.toLowerCase(),
  );

  /// The agent of the root conversation `conv-1` in run [runId].
  AgentCaller caller({String runId = 'run-main', String? user = 'user-1'}) =>
      AgentCaller(
        workspaceId: WakeKit.ws,
        conversationId: 'conv-1',
        runId: runId,
        requestedByUserId: user,
      );

  /// The agent of the child titled [title] in run [runId].
  AgentCaller as(String title, String runId) => AgentCaller(
    workspaceId: WakeKit.ws,
    conversationId: child(title).id,
    runId: runId,
    requestedByUserId: 'user-1',
  );

  List<AgentMessage> bus({String? from, String? to}) => [
    for (final m in messages.rows)
      if ((from == null || m.fromConversationId == from) &&
          (to == null || m.toConversationId == to))
        m,
  ];

  List<Map<String, dynamic>> feed() => [
    for (final row in kit.messageRepository.sent)
      if (row.messageType == 'agent_message') row.metadata!,
  ];

  List<Wake> wakesFor(String conversationId) => [
    for (final w in kit.wakes.all(WakeKit.ws))
      if (w.conversationId == conversationId && w.runRole == RunRole.agent) w,
  ];

  List<Wake> noticesFor(String conversationId) => [
    for (final w in wakesFor(conversationId))
      if (w.reason == WakeReason.childCompleted) w,
  ];

  Future<SpawnedAgent> spawn(
    String title, {
    AgentCaller? by,
    String? model,
    String? effort,
    List<String>? skills,
    bool readOnly = false,
  }) => service.spawn(
    by ?? caller(),
    SpawnAgentRequest(
      title: title,
      task: 'Look into $title',
      model: model,
      effort: effort,
      skills: skills,
      readOnly: readOnly,
    ),
  );

  /// Puts the root `conv-1` in place with [skills].
  void root({List<String>? skills = const ['review']}) {
    final row = kit.conversation('conv-1');
    if (skills != null) {
      kit.conversations['conv-1'] = row.copyWith(skills: skills);
    }
  }

  setUp(() async {
    kit = WakeKit();
    root();
    kit.run('run-main', conversationId: 'conv-1', requester: 'user-1');
    messages = _Messages(kit.conversationRepository);
    stoppedRuns = [];
    archivedRuns = [];
    unavailable = {};
    settingsGate = null;
    ids = 0;
    states = [];
    kit.bus.on<ChildConversationStateChanged>().listen(states.add);
    // As the server does: a child's run marks it running as it starts.
    kit.onDispatch = (run) {
      unawaited(service.runStarting(run.workspaceId, run.conversationId));
    };
    service = build();
    attach();
    await kit.start();
  });

  tearDown(() => service.dispose());

  group('spawn', () {
    test("a child takes its parent's model, effort and skills, records its "
        'brief and starts its first run as a child run', () async {
      final spawned = await spawn('Scout');
      expect(spawned.queued, isFalse);
      final scout = spawned.child;
      expect(scout.title, 'Scout');
      expect(scout.parentConversationId, 'conv-1');
      expect(scout.spaceId, 'sp-1');
      expect(scout.spawnDepth, 1);
      expect(scout.runSettings, _sonnet);
      expect(scout.skills, ['review']);
      expect(scout.readOnly, isFalse);
      expect(scout.task, 'Look into Scout');
      expect(scout.createdByRunId, 'run-main');
      expect(scout.requestedByUserId, 'user-1');
      expect(child('scout').subAgentState, SubAgentState.running);
      final brief = bus(to: scout.id).single;
      expect(brief.fromConversationId, 'conv-1');
      expect(brief.body, 'Look into Scout');
      expect(brief.isDelivered, isTrue);
      // The child shows its task as its first row: the brief posts none.
      expect(feed(), isEmpty);
      final run = kit.dispatched.single;
      expect(run.conversationId, scout.id);
      expect(run.runRole, RunRole.agent);
      expect(run.parentRunId, 'run-main');
      expect(run.requestedByUserId, 'user-1');
      expect(run.wakeContext.wakeReason, WakeReason.assignment);
      final wake = wakesFor(scout.id).single;
      expect(wake.dedupKey, 'spawn:${scout.id}');
      expect(wake.detail.sourceAddress, SubAgentService.parentAddress);
      expect(wake.detail.sourceConversationId, 'conv-1');
      expect(
        states.map((e) => (e.conversationId, e.state)),
        contains((scout.id, SubAgentState.running)),
      );
    });

    test('a title is a purpose, unique among siblings ignoring case and '
        'blanks; a cousin may share it', () async {
      await spawn('Scout');
      await expectLater(
        spawn(' scout '),
        _refused(AgentBusRefusal.titleTakenKind),
      );
      await expectLater(
        spawn('  '),
        _refused(AgentBusRefusal.titleInvalidKind),
      );
      await spawn('Lead');
      final cousin = await spawn('Scout', by: as('Lead', 'run-2'));
      expect(cousin.child.parentConversationId, child('Lead').id);
    });

    test('takes a named model, effort, skills and read-only; effort carries '
        'over only for the same model', () async {
      root(skills: null);
      final opus = (await spawn(
        'Opus',
        model: 'cc-harness/opus',
        effort: 'low',
        skills: ['repo:r-1:lint'],
        readOnly: true,
      )).child;
      expect(
        opus.runSettings,
        RunSettings(adapterId: 'cc-harness', modelId: 'opus', effort: 'low'),
      );
      expect(opus.skills, ['repo:r-1:lint']);
      expect(opus.readOnly, isTrue);
      final same = (await spawn('Same', model: 'cc-harness/sonnet')).child;
      expect(same.runSettings, _sonnet);
      final other = (await spawn('Other', model: 'claude-code/haiku')).child;
      expect(
        other.runSettings,
        RunSettings(adapterId: 'claude-code', modelId: 'haiku'),
      );
    });

    test(
      'refuses an unknown or malformed model and leaves nothing behind',
      () async {
        unavailable.add('ghost');
        await expectLater(
          spawn('A', model: 'cc-harness/ghost'),
          _refused(SubAgentService.unknownModelKind),
        );
        await expectLater(
          spawn('B', model: 'no-slash'),
          _refused(SubAgentService.unknownModelKind),
        );
        expect(kit.conversations.values.where((c) => c.isChild), isEmpty);
        expect(messages.rows, isEmpty);
        expect(kit.dispatched, isEmpty);
      },
    );

    test('refuses while the workspace is over its budget', () async {
      kit.budgetBlocked = true;
      await expectLater(
        spawn('Scout'),
        _refused(SubAgentService.budgetBlockedKind),
      );
      expect(kit.conversations.values.where((c) => c.isChild), isEmpty);
    });

    test("a child's own child inherits its model and read-only, and nests "
        'no deeper', () async {
      await spawn(
        'Scout',
        model: 'cc-harness/opus',
        effort: 'low',
        readOnly: true,
      );
      final helper = (await spawn('Helper', by: as('Scout', 'run-1'))).child;
      expect(helper.parentConversationId, child('Scout').id);
      expect(helper.spawnDepth, 2);
      expect(
        helper.runSettings,
        RunSettings(adapterId: 'cc-harness', modelId: 'opus', effort: 'low'),
      );
      expect(helper.readOnly, isTrue);
      expect(helper.skills, ['review']);
      expect(kit.dispatched.last.parentRunId, 'run-1');
      await expectLater(
        spawn('Deeper', by: as('Helper', 'run-2')),
        _refused(AgentBusRefusal.depthExceededKind),
      );
    });

    test('a parent at its running limit queues the next spawn until a slot '
        'frees; the cap of the tree refuses', () async {
      await spawn('A');
      await spawn('B');
      final c = await spawn('C');
      expect(c.queued, isTrue);
      expect(child('C').subAgentState, SubAgentState.queued);
      expect(kit.dispatched, hasLength(2));
      // A queued child has not settled: a wait for it waits.
      final waited = await service.wait(
        caller(),
        titles: const ['C'],
        timeout: const Duration(milliseconds: 20),
      );
      expect(waited.end, AgentWaitEnd.timeout);
      await spawn('D');
      await expectLater(spawn('E'), _refused(AgentBusRefusal.rosterFullKind));
      await kit.deliver();
      expect(kit.dispatched, hasLength(2));
      final queued = wakesFor(child('C').id).single;
      expect(queued.state, WakeState.pending);
      expect(queued.stateReason, SubAgentService.spawnQueuedReason);
      // As the server does, a run is marked running only once its dispatch
      // returned.
      kit.onDispatch = (run) => unawaited(
        Future<void>.delayed(
          const Duration(milliseconds: 5),
          () => service.runStarting(run.workspaceId, run.conversationId),
        ),
      );
      // A's run ends: one queued spawn takes the freed slot once its
      // deferral is due, never both.
      await kit.finish('run-1', answer: 'done');
      kit.now = kit.now.add(const Duration(minutes: 2));
      await kit.queue.tick();
      await kit.pump();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final started = [
        for (final r in kit.dispatched.skip(2))
          if (r.conversationId != 'conv-1') r.conversationId,
      ];
      expect(started, hasLength(1));
      expect([child('C').id, child('D').id], contains(started.single));
      expect(
        kit.conversations[started.single]!.subAgentState,
        SubAgentState.running,
      );
      // The root was told of A.
      expect(
        kit.dispatched.skip(2).where((r) => r.conversationId == 'conv-1'),
        hasLength(1),
      );
    });
  });

  group('send', () {
    test('wakes an idle recipient with a run that resumes it', () async {
      final scout = (await spawn('Scout')).child;
      await kit.finish('run-1', answer: 'first pass');
      final receipt = await service.send(
        caller(),
        to: 'scout',
        text: 'Now check the tests',
      );
      final message = receipt.messages.single;
      expect(receipt.deliveries, {'Scout': AgentDelivery.woken});
      expect(
        messages.rows.singleWhere((m) => m.id == message.id).isDelivered,
        isTrue,
      );
      final run = kit.dispatched.last;
      expect(run.conversationId, scout.id);
      expect(run.wakeContext.wakeReason, WakeReason.peerMessage);
      final wake = wakesFor(
        scout.id,
      ).singleWhere((w) => w.detail.agentMessageId == message.id);
      expect(wake.dedupKey, message.id);
      expect(wake.detail.sourceAddress, SubAgentService.parentAddress);
      expect(wake.detail.sourceConversationId, 'conv-1');
      expect(wake.detail.sourceRunId, 'run-main');
      expect(feed().last, {
        'agentMessageId': message.id,
        'from': 'conv-1',
        'to': scout.id,
        'kind': AgentMessageKind.message.wire,
      });
    });

    test("a child's message names it to its parent by its title", () async {
      await spawn('Scout');
      await kit.finish('run-1', answer: 'first pass');
      await service.send(
        as('Scout', 'run-1'),
        to: 'parent',
        text: 'One more thing',
      );
      final wake = wakesFor(
        'conv-1',
      ).singleWhere((w) => w.reason == WakeReason.peerMessage);
      expect(wake.detail.sourceAddress, 'Scout');
      expect(wake.detail.sourceConversationId, child('Scout').id);
    });

    test("injects into the recipient's live run acting for the same "
        'person', () async {
      final scout = (await spawn('Scout')).child;
      kit.sessions.add(
        KitSession(
          conversationId: scout.id,
          runLogId: 'run-1',
          requestedByUserId: 'user-1',
        ),
      );
      final receipt = await service.send(
        caller(),
        to: 'Scout',
        text: 'Also look at auth',
        expectsReply: true,
      );
      expect(receipt.deliveries, {'Scout': AgentDelivery.injected});
      expect(receipt.messages.single.kind, AgentMessageKind.question);
      expect(kit.dispatched, hasLength(1));
    });

    test('a pending wait takes it; a progress note no wait takes starts '
        'nothing and stays unread', () async {
      final scout = (await spawn('Scout')).child;
      final waiting = service.wait(
        as('Scout', 'run-1'),
        titles: const ['parent'],
        timeout: const Duration(minutes: 1),
      );
      await kit.pump();
      final consumed = await service.send(caller(), to: 'Scout', text: 'hi');
      expect(consumed.deliveries, {'Scout': AgentDelivery.consumed});
      final result = await waiting;
      expect(result.end, AgentWaitEnd.message);
      expect(result.messages.single.body, 'hi');

      final progress = await service.send(
        as('Scout', 'run-1'),
        to: 'parent',
        text: 'half done',
        progress: true,
      );
      expect(progress.deliveries, isEmpty);
      expect(progress.messages.single.kind, AgentMessageKind.progress);
      expect(kit.dispatched, hasLength(1));
      expect(wakesFor('conv-1'), isEmpty);
      // The root's next wait reads it at once.
      final read = await service.wait(
        caller(),
        timeout: const Duration(minutes: 1),
      );
      expect(read.end, AgentWaitEnd.message);
      expect(read.messages.single.body, 'half done');
      expect(bus(from: scout.id).single.isDelivered, isTrue);
    });

    test('an answer must reply to a question its recipient asked', () async {
      await spawn('Scout');
      final question = await service.send(
        as('Scout', 'run-1'),
        to: 'parent',
        text: 'Which branch?',
        expectsReply: true,
      );
      await expectLater(
        service.send(caller(), to: 'Scout', text: 'main', replyTo: 'nope'),
        _refused(AgentBusRefusal.badReplyKind),
      );
      final answer = await service.send(
        caller(),
        to: 'Scout',
        text: 'main',
        replyTo: question.messages.single.id,
      );
      expect(answer.messages.single.kind, AgentMessageKind.answer);
      expect(kit.dispatched.last.wakeContext.wakeReason, WakeReason.peerReply);
      expect(feed().last['replyTo'], question.messages.single.id);
    });

    test('a question takes one answer: the first closes it on its row, a '
        'second is refused; another conversation cannot spend it', () async {
      final scout = (await spawn('Scout')).child;
      final asked = await service.send(
        as('Scout', 'run-1'),
        to: 'parent',
        text: 'Which branch?',
        expectsReply: true,
      );
      final id = asked.messages.single.id;
      final first = await service.send(
        caller(),
        to: 'Scout',
        text: 'main',
        replyTo: id,
      );
      final question = bus(from: scout.id).single;
      expect(question.answeredBy, first.messages.single.id);
      await expectLater(
        service.send(caller(), to: 'Scout', text: 'again', replyTo: id),
        _refused(AgentBusRefusal.answeredKind),
      );
      await spawn('Other');
      final mine = await service.send(
        as('Scout', 'run-1'),
        to: 'parent',
        text: 'And the base?',
        expectsReply: true,
      );
      await expectLater(
        service.send(
          as('Other', 'run-2'),
          to: 'parent',
          text: 'develop',
          replyTo: mine.messages.single.id,
        ),
        _refused(AgentBusRefusal.badReplyKind),
      );
      expect(bus(from: child('Other').id), isEmpty);
    });

    test('a conversation reaches its parent and its own children only, by '
        'title or `parent`', () async {
      await spawn('A');
      await spawn('B');
      await spawn('Helper', by: as('A', 'run-1'));
      // An unknown title, and `parent` from a root.
      await expectLater(
        service.send(caller(), to: 'ghost', text: 'hi'),
        _refused(AgentBusRefusal.unknownTitleKind),
      );
      await expectLater(
        service.send(caller(), to: 'parent', text: 'hi'),
        _refused(AgentBusRefusal.unknownTitleKind),
      );
      // A sibling and a grandchild are out of reach.
      await expectLater(
        service.send(as('A', 'run-1'), to: 'B', text: 'hi'),
        _refused(AgentBusRefusal.unknownTitleKind),
      );
      await expectLater(
        service.send(caller(), to: 'Helper', text: 'hi'),
        _refused(AgentBusRefusal.unknownTitleKind),
      );
      // A grandchild reaches its own parent, not the root.
      await service.send(as('Helper', 'run-3'), to: 'parent', text: 'up');
      expect(
        bus(from: child('Helper').id).last.toConversationId,
        child('A').id,
      );
    });

    test('a message to `all` is one row and one feed row per open child; a '
        'closed child receives nothing', () async {
      await spawn('A');
      await spawn('B');
      await service.stop(caller(), title: 'B');
      await spawn('C');
      final before = feed().length;
      final receipt = await service.send(caller(), to: 'all', text: 'Wrap up');
      final rows = [
        for (final m in bus(from: 'conv-1'))
          if (m.body == 'Wrap up') m,
      ];
      expect(
        [for (final m in rows) m.toConversationId],
        [child('A').id, child('C').id],
      );
      expect(receipt.messages.map((m) => m.id), rows.map((m) => m.id));
      expect(receipt.deliveries.keys, unorderedEquals(['A', 'C']));
      final posted = feed().sublist(before);
      expect(posted.map((r) => r['to']), [child('A').id, child('C').id]);
      for (final row in rows) {
        expect(
          wakesFor(
            row.toConversationId,
          ).singleWhere((w) => w.detail.agentMessageId == row.id).dedupKey,
          row.id,
        );
      }
      await expectLater(
        service.send(caller(), to: 'B', text: 'hello'),
        _refused(AgentBusRefusal.childClosedKind),
      );
      // A child with no children of its own has nobody to tell.
      await expectLater(
        service.send(as('A', 'run-1'), to: 'all', text: 'hello all'),
        _refused(AgentBusRefusal.unknownTitleKind),
      );
    });
  });

  group('settled', () {
    test("a child's answer becomes a report and a childCompleted wake for "
        'its parent; a server stop is not an end', () async {
      final scout = (await spawn('Scout')).child;
      await kit.finish('run-1', endReason: RunEndReason.serverStopped);
      expect(bus(from: scout.id), isEmpty);
      expect(child('Scout').subAgentState, SubAgentState.running);

      kit.run(
        'run-1',
        conversationId: scout.id,
        requester: 'user-1',
        wakeReason: WakeReason.assignment,
      );
      await kit.finish('run-1', answer: 'Found 3 bugs');
      final report = bus(from: scout.id).single;
      expect(report.kind, AgentMessageKind.report);
      expect(report.id, SubAgentService.reportIdFor('run-1'));
      expect(report.toConversationId, 'conv-1');
      expect(report.body, 'Found 3 bugs');
      expect(report.isDelivered, isTrue);
      expect(feed().last['kind'], AgentMessageKind.report.wire);
      expect(child('Scout').subAgentState, SubAgentState.idle);
      final notice = noticesFor('conv-1').single;
      expect(notice.dedupKey, 'run-1');
      expect(notice.detail.sourceConversationId, scout.id);
      expect(notice.detail.agentMessageId, report.id);
    });

    test('a run a person started by writing in the child reports nothing, '
        'and a wait on the child still ends', () async {
      final scout = (await spawn('Scout')).child;
      await kit.finish('run-1', answer: 'first pass');
      expect(bus(from: scout.id), hasLength(1));
      await kit.conversationRepository.setSubAgentState(
        workspaceId: WakeKit.ws,
        conversationId: scout.id,
        from: const {SubAgentState.idle},
        to: SubAgentState.running,
      );
      kit.run(
        'run-person',
        conversationId: scout.id,
        requester: 'user-1',
        wakeReason: WakeReason.userMessage,
      );
      final waiting = service.wait(
        caller(),
        titles: const ['Scout'],
        timeout: const Duration(minutes: 1),
      );
      await kit.pump();
      await kit.finish('run-person', answer: 'for the person');
      final waited = await waiting;
      expect(waited.end, AgentWaitEnd.settled);
      expect(waited.messages, isEmpty);
      expect(waited.settledTitles, ['Scout']);
      expect(bus(from: scout.id), hasLength(1));
      expect(noticesFor('conv-1'), hasLength(1));
      expect(child('Scout').subAgentState, SubAgentState.idle);
    });

    test("siblings' notices fold into one run of the parent, and a failure "
        'names its error', () async {
      await spawn('A');
      final b = (await spawn('B')).child;
      await kit.finish('run-1', answer: 'a done');
      await kit.finish('run-2', endReason: RunEndReason.error);
      expect(
        bus(from: b.id).single.body,
        '"B" ended without an answer (${SubAgentRunErrors.runFailed}).',
      );
      expect(noticesFor('conv-1'), hasLength(2));
      await kit.deliver();
      expect(kit.dispatched.last.conversationId, 'conv-1');
      final taken = {for (final w in noticesFor('conv-1')) w.deliveredRunId};
      expect(taken, hasLength(1));
      expect(taken.single, isNotNull);
    });

    test("an answerless run's report says so; a closed parent gets no "
        'notice', () async {
      final scout = (await spawn('Scout')).child;
      final helper = (await spawn('Helper', by: as('Scout', 'run-1'))).child;
      await kit.finish('run-2');
      expect(
        bus(from: helper.id).single.body,
        '"Helper" ended without an answer (${SubAgentRunErrors.noOutput}).',
      );
      expect(noticesFor(scout.id), hasLength(1));
      await service.stop(caller(), title: 'Scout');
      kit.run(
        'run-9',
        conversationId: helper.id,
        wakeReason: WakeReason.assignment,
      );
      await kit.finish('run-9', answer: 'late');
      expect(noticesFor(scout.id), hasLength(1));
    });
  });

  group('wait', () {
    test('ends when an awaited child settles, with its report', () async {
      await spawn('Scout');
      final waiting = service.wait(
        caller(),
        timeout: const Duration(minutes: 1),
      );
      await kit.pump();
      await kit.finish('run-1', answer: 'all green');
      final result = await waiting;
      expect(result.end, AgentWaitEnd.settled);
      expect(result.messages.single.body, 'all green');
      expect(result.settledTitles, ['Scout']);
      expect(result.settled.single.subAgentState, SubAgentState.idle);
      // The wait took the report: no notice wakes the root.
      expect(wakesFor('conv-1'), isEmpty);
    });

    test('ends at once when every child it waits for has settled, at its '
        'timeout otherwise; with none, only a message ends it', () async {
      final alone = await service.wait(
        caller(),
        timeout: const Duration(milliseconds: 20),
      );
      expect(alone.end, AgentWaitEnd.timeout);
      await spawn('Scout');
      final timedOut = await service.wait(
        caller(),
        timeout: const Duration(milliseconds: 20),
      );
      expect(timedOut.end, AgentWaitEnd.timeout);
      await kit.finish('run-1', answer: 'done');
      final idle = await service.wait(
        caller(),
        timeout: const Duration(minutes: 1),
      );
      expect(idle.end, AgentWaitEnd.settled);
      expect(idle.settledTitles, ['Scout']);
      await expectLater(
        service.wait(
          caller(),
          titles: const ['ghost'],
          timeout: const Duration(seconds: 1),
        ),
        _refused(AgentBusRefusal.unknownTitleKind),
      );
    });
  });

  group('close', () {
    test("only the parent closes a child; a close takes the child's own "
        'children and their runs with it', () async {
      final scout = (await spawn('Scout')).child;
      final other = (await spawn('Other')).child;
      final helper = (await spawn('Helper', by: as('Scout', 'run-1'))).child;
      await expectLater(
        service.stop(as('Other', 'run-2'), title: 'Helper'),
        _refused(SubAgentService.notParentKind),
      );
      await expectLater(
        service.stop(caller(), title: 'Helper'),
        _refused(SubAgentService.notParentKind),
      );
      final closed = await service.stop(caller(), title: 'scout');
      expect(closed.subAgentState, SubAgentState.stopped);
      expect(kit.conversations[scout.id]!.subAgentState, SubAgentState.stopped);
      expect(
        kit.conversations[helper.id]!.subAgentState,
        SubAgentState.stopped,
      );
      expect(kit.conversations[other.id]!.subAgentState, SubAgentState.running);
      expect(stoppedRuns, unorderedEquals(['run-1', 'run-3']));
      expect(
        states
            .where((e) => e.state == SubAgentState.stopped)
            .map((e) => e.conversationId),
        unorderedEquals([scout.id, helper.id]),
      );
      await expectLater(
        service.send(caller(), to: 'Scout', text: 'hi'),
        _refused(AgentBusRefusal.childClosedKind),
      );
      await expectLater(
        service.stop(caller(), title: 'ghost'),
        _refused(SubAgentService.notParentKind),
      );
    });

    test('a person closes any child with its own children; a root is not '
        'closed', () async {
      final scout = (await spawn('Scout')).child;
      final helper = (await spawn('Helper', by: as('Scout', 'run-1'))).child;
      final closed = await service.closeChild(
        workspaceId: WakeKit.ws,
        conversationId: helper.id,
        userId: 'user-1',
      );
      expect(closed.subAgentState, SubAgentState.stopped);
      expect(
        kit.conversations[helper.id]!.subAgentState,
        SubAgentState.stopped,
      );
      expect(kit.conversations[scout.id]!.subAgentState, SubAgentState.running);
      await expectLater(
        service.closeChild(
          workspaceId: WakeKit.ws,
          conversationId: 'conv-1',
          userId: 'user-1',
        ),
        throwsA(
          isA<ChildConversationRefusedException>().having(
            (e) => e.code,
            'code',
            ChildConversationRefusedException.notChildKind,
          ),
        ),
      );
    });

    test('a person writing in a closed child reopens it while its tree has '
        'room, and is refused when it has none', () async {
      final a = (await spawn('A')).child;
      await spawn('B');
      await spawn('C');
      await service.stop(caller(), title: 'A');
      await spawn('D');
      await spawn('E');
      // Four open children: the cap.
      await expectLater(
        service.beforePersonMessage(kit.conversations[a.id]!),
        _refused(AgentBusRefusal.rosterFullKind),
      );
      expect(kit.conversations[a.id]!.subAgentState, SubAgentState.stopped);
      await service.stop(caller(), title: 'E');
      states.clear();
      await service.beforePersonMessage(kit.conversations[a.id]!);
      await kit.pump();
      expect(kit.conversations[a.id]!.subAgentState, SubAgentState.idle);
      expect(states.single.state, SubAgentState.idle);
      // An open child and a root have nothing to reopen.
      await service.beforePersonMessage(kit.conversations[a.id]!);
      await service.beforePersonMessage(kit.conversations['conv-1']!);
      await kit.pump();
      expect(states, hasLength(1));
    });

    test("a child's run starts only from a live state: one closed while its "
        'run was prepared stays closed', () async {
      final a = (await spawn('A')).child;
      await kit.finish('run-1', answer: 'done');
      expect(await service.runStarting(WakeKit.ws, a.id), isTrue);
      expect(kit.conversations[a.id]!.subAgentState, SubAgentState.running);
      await service.stop(caller(), title: 'A');
      expect(await service.runStarting(WakeKit.ws, a.id), isFalse);
      expect(kit.conversations[a.id]!.subAgentState, SubAgentState.stopped);
      expect(await service.runStarting(WakeKit.ws, 'conv-1'), isTrue);
    });
  });

  test("a parent's list shows each child's unread notes and last run, and a "
      "person's view of it is the same", () async {
    final scout = (await spawn('Scout')).child;
    await service.send(
      as('Scout', 'run-1'),
      to: 'parent',
      text: 'note',
      progress: true,
    );
    for (final entry in [
      (await service.list(caller())).single,
      (await service.childrenFor(
        workspaceId: WakeKit.ws,
        conversationId: 'conv-1',
      )).single,
    ]) {
      expect(entry.child.id, scout.id);
      expect(entry.unread, 1);
      expect(entry.lastRunId, 'run-1');
    }
  });

  group('limits under overlapping calls', () {
    test('overlapping spawns never pass the running limit or the cap of the '
        'tree', () async {
      final gate = Completer<void>();
      settingsGate = gate.future;
      final spawns = [
        for (final title in ['A', 'B', 'C', 'D', 'E'])
          spawn(title).then<Object>((s) => s, onError: (Object e) => e),
      ];
      await kit.pump();
      gate.complete();
      final outcomes = await Future.wait(spawns);
      final spawned = outcomes.whereType<SpawnedAgent>().toList();
      expect(spawned, hasLength(4));
      expect(spawned.where((s) => !s.queued), hasLength(2));
      expect(
        outcomes.whereType<AgentBusRefusedException>().single.code,
        AgentBusRefusal.rosterFullKind,
      );
      await kit.pump();
      expect(
        kit.dispatched.where((r) => r.conversationId != 'conv-1'),
        hasLength(2),
      );
      expect(
        kit.conversations.values.where(
          (c) => c.subAgentState == SubAgentState.running,
        ),
        hasLength(2),
      );
    });

    test('a wake admitted to a slot whose run does not start gives the slot '
        "back: a sibling's message runs at once", () async {
      await service.dispose();
      service = build(
        limits: const AgentBusLimits(
          maxChildrenPerRoot: 4,
          maxRunningPerParent: 1,
        ),
      );
      attach();
      await spawn('A');
      await kit.finish('run-1', answer: 'done');
      await spawn('B');
      await kit.finish('run-2', answer: 'done');
      await kit.pump();
      expect(child('A').subAgentState, SubAgentState.idle);
      expect(child('B').subAgentState, SubAgentState.idle);
      final before = kit.dispatched.length;

      // A's message is admitted to the one slot; its run does not start.
      kit.failNextDispatch = StateError('dispatch refused');
      await service.send(caller(), to: 'A', text: 'again');
      await kit.pump();
      expect(kit.dispatched, hasLength(before));
      expect(child('A').subAgentState, isNot(SubAgentState.running));

      await service.send(caller(), to: 'B', text: 'again');
      await kit.pump();
      expect(
        kit.dispatched.skip(before).map((r) => r.conversationId),
        contains(child('B').id),
      );
    });

    test('a wake a later guard refuses gives back the slot this one took for '
        'it', () async {
      await service.dispose();
      service = build(
        limits: const AgentBusLimits(
          maxChildrenPerRoot: 4,
          maxRunningPerParent: 1,
        ),
      );
      attach();
      final later = _Defer(null);
      kit.queue.registerGuard(later);
      await spawn('A');
      await kit.finish('run-1', answer: 'done');
      await spawn('B');
      await kit.finish('run-2', answer: 'done');
      await kit.pump();
      final before = kit.dispatched.length;

      later.reason = 'later_guard';
      await service.send(caller(), to: 'A', text: 'again');
      await kit.pump();
      expect(kit.dispatched, hasLength(before));

      later.reason = null;
      await service.send(caller(), to: 'B', text: 'again');
      await kit.pump();
      expect(
        kit.dispatched.skip(before).map((r) => r.conversationId),
        contains(child('B').id),
      );
    });

    test('two queued spawns admitted at once take one free slot, never '
        'both', () async {
      final a = (await spawn('A')).child;
      await spawn('B');
      final c = (await spawn('C')).child;
      final d = (await spawn('D')).child;
      await kit.conversationRepository.setSubAgentState(
        workspaceId: WakeKit.ws,
        conversationId: a.id,
        from: const {SubAgentState.running},
        to: SubAgentState.idle,
      );
      final verdicts = await Future.wait([
        service.admit(wakesFor(c.id).single, now: kit.now),
        service.admit(wakesFor(d.id).single, now: kit.now),
      ]);
      expect(verdicts.whereType<WakeAdmit>(), hasLength(1));
    });

    test('a second wake of the same child, refused after it was admitted, '
        'does not give back the slot the first one took', () async {
      final a = (await spawn('A')).child;
      await spawn('B');
      final c = (await spawn('C')).child;
      final d = (await spawn('D')).child;
      await kit.conversationRepository.setSubAgentState(
        workspaceId: WakeKit.ws,
        conversationId: a.id,
        from: const {SubAgentState.running},
        to: SubAgentState.idle,
      );
      final first = wakesFor(c.id).single;
      final second = first.copyWith(id: '${first.id}-again');
      expect(await service.admit(first, now: kit.now), isA<WakeAdmit>());
      expect(await service.admit(second, now: kit.now), isA<WakeAdmit>());
      // A guard registered after this one refuses the second wake.
      service.admittedNotStarted(second);
      expect(
        await service.admit(wakesFor(d.id).single, now: kit.now),
        isNot(isA<WakeAdmit>()),
      );
      // The first wake's own release frees it.
      service.admittedNotStarted(first);
      expect(
        await service.admit(wakesFor(d.id).single, now: kit.now),
        isA<WakeAdmit>(),
      );
    });
  });

  group('delivery', () {
    test("two reports landing on one wait: one is the wait's, the other "
        'wakes the parent; none is marked delivered and lost', () async {
      await spawn('A');
      await spawn('B');
      final waiting = service.wait(
        caller(),
        timeout: const Duration(minutes: 1),
      );
      await kit.pump();
      await Future.wait([
        kit.finish('run-1', answer: 'a done'),
        kit.finish('run-2', answer: 'b done'),
      ]);
      final result = await waiting;
      expect(result.end, AgentWaitEnd.settled);
      final taken = result.messages.single;
      final reports = bus(to: 'conv-1');
      expect(reports, hasLength(2));
      final other = reports.singleWhere((m) => m.id != taken.id);
      expect(
        [for (final w in noticesFor('conv-1')) w.detail.agentMessageId],
        [other.id],
      );
    });

    for (final end in [
      RunEndReason.stoppedByUser,
      RunEndReason.serverStopped,
    ]) {
      test('a wait ends with its run (${end.name}): a report that lands '
          'after it wakes the parent instead of a wait nobody reads', () async {
        await spawn('A');
        final waiting = service.wait(
          caller(),
          timeout: const Duration(minutes: 10),
        );
        await kit.pump();
        await kit.finish('run-main', endReason: end);
        expect((await waiting).end, AgentWaitEnd.timeout);
        await kit.finish('run-1', answer: 'a done');
        final report = bus(to: 'conv-1').single;
        expect(
          [for (final w in noticesFor('conv-1')) w.detail.agentMessageId],
          [report.id],
        );
      });
    }

    test('a report a wait takes while its run is being stopped (before the '
        "settlement) is not the wait's: a wake carries it", () async {
      await service.dispose();
      final stopping = <String>{};
      service = build(runLive: (conv, runId) => !stopping.contains(runId));
      attach();
      await spawn('A');
      final waiting = service.wait(
        caller(),
        timeout: const Duration(minutes: 10),
      );
      await kit.pump();
      stopping.add('run-main');
      await kit.finish('run-1', answer: 'a done');
      final result = await waiting;
      expect(result.messages.single.body, 'a done');
      final report = bus(to: 'conv-1').single;
      expect(
        [for (final w in noticesFor('conv-1')) w.detail.agentMessageId],
        [report.id],
      );
    });

    test('a wait opened by a run that already ended takes nothing', () async {
      await spawn('A');
      await kit.finish('run-main', endReason: RunEndReason.usageLimit);
      final waiting = service.wait(
        caller(),
        timeout: const Duration(minutes: 10),
      );
      await kit.pump();
      await kit.finish('run-1', answer: 'a done');
      expect((await waiting).end, AgentWaitEnd.timeout);
      expect(noticesFor('conv-1'), hasLength(1));
    });

    test("a closed child's own wait ends with the close", () async {
      await spawn('A');
      final waiting = service.wait(
        as('A', 'run-1'),
        titles: const [],
        timeout: const Duration(minutes: 10),
      );
      await kit.pump();
      await service.stop(caller(), title: 'A');
      expect(
        (await waiting.timeout(const Duration(seconds: 2))).end,
        AgentWaitEnd.timeout,
      );
    });

    test('a child that settles while the wait opens still ends it', () async {
      final a = (await spawn('A')).child;
      final waiting = service.wait(
        caller(),
        titles: const ['A'],
        timeout: const Duration(minutes: 10),
      );
      // The child's row changes after the wait read the children, and its
      // end finds no wait yet.
      kit.conversations[a.id] = kit.conversations[a.id]!.copyWith(
        subAgentState: SubAgentState.idle,
      );
      final result = await waiting.timeout(const Duration(seconds: 2));
      expect(result.end, AgentWaitEnd.settled);
      expect(result.settledTitles, ['A']);
    });

    test('a message whose wake is skipped stays unread', () async {
      await spawn('Scout');
      await kit.finish('run-1', answer: 'first pass');
      kit.nonMembers.add('gone');
      final receipt = await service.send(
        caller(user: 'gone'),
        to: 'Scout',
        text: 'more',
      );
      expect(receipt.deliveries, isEmpty);
      expect(
        messages.rows
            .singleWhere((m) => m.id == receipt.messages.single.id)
            .isDelivered,
        isFalse,
      );
    });
  });

  group("a person's stop of the root's run", () {
    test('stops the runs of its children, running and queued, and leaves '
        'each open and idle; a report that arrives afterwards waits held '
        'and unread', () async {
      await spawn('A');
      await spawn('B');
      expect((await spawn('C')).queued, isTrue);
      await kit.finish('run-main', endReason: RunEndReason.stoppedByUser);
      expect(stoppedRuns, unorderedEquals(['run-1', 'run-2']));
      for (final title in ['A', 'B', 'C']) {
        expect(child(title).subAgentState, isNot(SubAgentState.stopped));
      }
      expect(child('C').subAgentState, SubAgentState.idle);
      // The queued one does not start: its first run waits with the rest.
      final queued = wakesFor(child('C').id).single;
      expect(queued.state, WakeState.held);
      expect(queued.stateReason, WakeStateReasons.stopped);
      await kit.finish('run-1', endReason: RunEndReason.stoppedByUser);
      expect(child('A').subAgentState, SubAgentState.idle);
      final report = bus(to: 'conv-1').single;
      expect(report.body, contains('stopped'));
      expect(report.isDelivered, isFalse);
      final held = noticesFor('conv-1').single;
      expect(held.state, WakeState.held);
      expect(held.stateReason, WakeStateReasons.stopped);
      expect(
        kit.dispatched.where((r) => r.conversationId == 'conv-1'),
        isEmpty,
      );
    });

    test("the person's next message takes what the stop held: the root's "
        "into its run, oldest first; a child's stay held", () async {
      await spawn('A');
      await spawn('B');
      await spawn('C');
      await kit.finish('run-main', endReason: RunEndReason.stoppedByUser);
      await kit.finish('run-1', endReason: RunEndReason.stoppedByUser);
      await kit.finish('run-2', endReason: RunEndReason.stoppedByUser);
      // Another person takes nothing of user-1's.
      expect(
        await kit.queue.takeForPersonRun(
          WakeKit.ws,
          'conv-1',
          userId: 'user-2',
        ),
        isNull,
      );
      final taken = await kit.queue.takeForPersonRun(
        WakeKit.ws,
        'conv-1',
        userId: 'user-1',
      );
      expect(taken!.takesHeld, isTrue);
      expect(taken.wakeReason, WakeReason.userMessage);
      expect(taken.wakes.map((w) => w.detail.agentMessageId), [
        SubAgentService.reportIdFor('run-1'),
        SubAgentService.reportIdFor('run-2'),
      ]);
      expect(bus(to: 'conv-1').where((m) => m.isDelivered), isEmpty);
      expect(wakesFor(child('C').id).single.state, WakeState.held);
      kit.run('run-next', conversationId: 'conv-1', requester: 'user-1');
      await kit.queue.takenBy(WakeKit.ws, taken, runId: 'run-next');
      for (final wake in noticesFor('conv-1')) {
        expect(wake.state, WakeState.delivered);
        expect(wake.deliveredRunId, 'run-next');
      }
      expect(bus(to: 'conv-1').every((m) => m.isDelivered), isTrue);
      expect(
        kit.dispatched.where((r) => r.conversationId == 'conv-1'),
        isEmpty,
      );
    });

    test("the person's next message starts no child's run: a queued one "
        'stays held, and a wait on it does not wait for it', () async {
      await spawn('A');
      await spawn('B');
      expect((await spawn('C')).queued, isTrue);
      await kit.finish('run-main', endReason: RunEndReason.stoppedByUser);
      await kit.finish('run-1', endReason: RunEndReason.stoppedByUser);
      await kit.finish('run-2', endReason: RunEndReason.stoppedByUser);
      final before = kit.dispatched.length;
      final taken = await kit.queue.takeForPersonRun(
        WakeKit.ws,
        'conv-1',
        userId: 'user-1',
      );
      kit.run('run-next', conversationId: 'conv-1', requester: 'user-1');
      await kit.queue.takenBy(WakeKit.ws, taken!, runId: 'run-next');
      await kit.deliver();
      expect(kit.dispatched.length, before);
      expect(wakesFor(child('C').id).single.state, WakeState.held);
      final waited = await service.wait(
        caller(runId: 'run-next'),
        titles: const ['C'],
        timeout: const Duration(minutes: 5),
      );
      // It did not run: the result says it is held, never settled.
      expect(waited.end, AgentWaitEnd.held);
      expect(waited.held.map((c) => c.title), ['C']);
      expect(waited.settled, isEmpty);
    });

    test(
      'a run that does not start leaves them held as the stop did',
      () async {
        await spawn('A');
        await kit.finish('run-main', endReason: RunEndReason.stoppedByUser);
        await kit.finish('run-1', endReason: RunEndReason.stoppedByUser);
        final taken = await kit.queue.takeForPersonRun(
          WakeKit.ws,
          'conv-1',
          userId: 'user-1',
        );
        await kit.queue.notTaken(WakeKit.ws, taken!);
        final held = noticesFor('conv-1').single;
        expect(held.state, WakeState.held);
        expect(held.stateReason, WakeStateReasons.stopped);
        expect(bus(to: 'conv-1').single.isDelivered, isFalse);
      },
    );

    test('a wait that reads a held report cancels its wake', () async {
      await spawn('A');
      await kit.finish('run-main', endReason: RunEndReason.stoppedByUser);
      await kit.finish('run-1', endReason: RunEndReason.stoppedByUser);
      final read = await service.wait(
        caller(runId: 'run-other'),
        timeout: const Duration(seconds: 1),
      );
      expect(read.messages.single.kind, AgentMessageKind.report);
      expect(noticesFor('conv-1').single.state, WakeState.cancelled);
    });

    test("the person's next message lets later wakes through", () async {
      await spawn('A');
      await spawn('B');
      await kit.finish('run-main', endReason: RunEndReason.stoppedByUser);
      kit.run('run-next', conversationId: 'conv-1', requester: 'user-1');
      await kit.finish('run-2', endReason: RunEndReason.stoppedByUser);
      expect(noticesFor('conv-1').single.state, isNot(WakeState.held));
    });

    test("stopping one child's run stays its own: the child stays open and "
        'its sibling and parent are not held', () async {
      final a = (await spawn('A')).child;
      await spawn('B');
      await spawn('Helper', by: as('A', 'run-1'));
      await service.stopRunForPerson(
        workspaceId: WakeKit.ws,
        conversationId: a.id,
        userId: 'user-1',
      );
      // Its own run and its child's.
      expect(stoppedRuns, unorderedEquals(['run-1', 'run-3']));
      await kit.finish('run-1', endReason: RunEndReason.stoppedByUser);
      expect(child('A').subAgentState, SubAgentState.idle);
      expect(child('B').subAgentState, SubAgentState.running);
      expect(noticesFor('conv-1').single.state, isNot(WakeState.held));
    });
  });

  group('a spawn that cannot start', () {
    test('a failure after the child is written closes it, frees its slot and '
        'refuses the spawn; the closed child keeps its title', () async {
      messages.failInserts = true;
      await expectLater(
        spawn('Scout'),
        _refused(SubAgentService.spawnFailedKind),
      );
      expect(child('Scout').subAgentState, SubAgentState.stopped);
      messages.failInserts = false;
      for (final title in ['A', 'B', 'C', 'D']) {
        await spawn(title);
      }
      expect(
        kit.conversations.values.where(
          (c) => c.subAgentState?.countsTowardCap ?? false,
        ),
        hasLength(4),
      );
      await service.stop(caller(), title: 'D');
      await expectLater(
        spawn('Scout'),
        _refused(AgentBusRefusal.titleTakenKind),
      );
    });

    test('a first run that is skipped closes the child and a wait on it '
        'does not hang', () async {
      kit.nonMembers.add('gone');
      await expectLater(
        spawn('Scout', by: caller(user: 'gone')),
        _refused(SubAgentService.spawnFailedKind),
      );
      expect(child('Scout').subAgentState, SubAgentState.stopped);
      final waited = await service.wait(
        caller(),
        titles: const ['Scout'],
        timeout: const Duration(minutes: 1),
      );
      expect(waited.end, AgentWaitEnd.settled);
    });

    test('locked work that hangs past the wait loses the lock: it is '
        'refused, the work after it runs, and it writes nothing when it '
        'wakes', () async {
      await spawn('A');
      await service.dispose();
      service = build(lockWait: const Duration(milliseconds: 50));
      final stall = messages.stall = Completer<void>();
      await expectLater(
        service.send(caller(), to: 'A', text: 'stalled'),
        _refused(AgentBusRefusal.busyKind),
      );
      messages.stall = null;
      await service.send(caller(), to: 'A', text: 'after');
      stall.complete();
      await kit.pump();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bus(to: child('A').id).map((m) => m.body), [
        'Look into A',
        'after',
      ]);
    });

    test('a title taken at the same moment is refused as taken, not as a '
        'full tree', () async {
      kit.conversationRepository.takenElsewhere.add('scout');
      await expectLater(
        spawn('Scout'),
        _refused(AgentBusRefusal.titleTakenKind),
      );
    });

    test("a child's skills stay within its parent's", () async {
      await expectLater(
        spawn('Scout', skills: ['deploy']),
        _refused(SubAgentService.skillsOutsideParentKind),
      );
      expect(kit.conversations.values.where((c) => c.isChild), isEmpty);
      expect((await spawn('Scout', skills: ['review'])).child.skills, [
        'review',
      ]);
    });
  });

  group('traffic ceiling', () {
    setUp(() async {
      await service.dispose();
      service = build(
        limits: const AgentBusLimits(
          maxChildrenPerRoot: 4,
          maxRunningPerParent: 4,
          maxPerPairWindow: 3,
          maxMessagesPerTurn: 6,
        ),
      );
    });

    test('a tree talking to itself stops at the ceiling of the turn; a '
        "person's next turn resets it, its own traffic does not", () async {
      await spawn('A');
      await spawn('B');
      final a = as('A', 'run-1');
      // Two briefs, then four messages: the ceiling.
      await service.send(a, to: 'parent', text: '1');
      await service.send(caller(), to: 'A', text: '2');
      await service.send(a, to: 'parent', text: '3');
      await service.send(caller(), to: 'B', text: '4');
      await expectLater(
        service.send(a, to: 'parent', text: '5'),
        _refused(AgentBusRefusal.turnCeilingKind),
      );
      // The root woken by its children continues the same turn.
      kit.now = kit.now.add(const Duration(minutes: 2));
      kit.run(
        'run-bus',
        conversationId: 'conv-1',
        wakeReason: WakeReason.childCompleted,
      );
      await expectLater(
        service.send(a, to: 'parent', text: '5'),
        _refused(AgentBusRefusal.turnCeilingKind),
      );
      kit.now = kit.now.add(const Duration(minutes: 1));
      kit.run(
        'run-person',
        conversationId: 'conv-1',
        wakeReason: WakeReason.userMessage,
      );
      await service.send(a, to: 'parent', text: '5');
    });

    test('an answer to a question is never refused by the ceiling', () async {
      await spawn('A');
      await spawn('B');
      final a = as('A', 'run-1');
      final question = await service.send(
        a,
        to: 'parent',
        text: 'which file?',
        expectsReply: true,
      );
      await service.send(caller(), to: 'A', text: '1');
      await service.send(caller(), to: 'B', text: '2');
      await service.send(a, to: 'parent', text: '3');
      await expectLater(
        service.send(caller(), to: 'B', text: '4'),
        _refused(AgentBusRefusal.turnCeilingKind),
      );
      await service.send(
        caller(),
        to: 'A',
        text: 'main.dart',
        replyTo: question.messages.single.id,
      );
    });

    test('a message to `all` counts once per recipient, against the ceiling '
        'and the pair rate', () async {
      await spawn('A');
      await spawn('B');
      await spawn('C');
      // 3 briefs + 3 recipients = 6: at the ceiling.
      await service.send(caller(), to: 'all', text: 'go');
      await expectLater(
        service.send(caller(), to: 'A', text: 'more'),
        _refused(AgentBusRefusal.turnCeilingKind),
      );
    });

    test('the pair rate applies to each recipient of `all`', () async {
      await spawn('A');
      kit.now = kit.now.add(const Duration(minutes: 5));
      kit.run(
        'run-person',
        conversationId: 'conv-1',
        wakeReason: WakeReason.userMessage,
      );
      kit.now = kit.now.add(const Duration(seconds: 1));
      for (var i = 0; i < 3; i++) {
        await service.send(caller(), to: 'A', text: 'n$i');
      }
      await expectLater(
        service.send(caller(), to: 'all', text: 'all'),
        _refused(AgentBusRefusal.rateLimitedKind),
      );
    });
  });

  group('review round 2026-12-21', () {
    test('a title is one key for every spelling: case folded the Unicode '
        'way, blanks collapsed; parent, all and you are reserved', () async {
      final first = (await spawn('  Straße   Team ')).child;
      expect(first.title, 'Straße Team');
      await expectLater(
        spawn('STRASSE team'),
        _refused(AgentBusRefusal.titleTakenKind),
      );
      for (final reserved in ['parent', 'All', ' you ']) {
        await expectLater(
          spawn(reserved),
          _refused(AgentBusRefusal.titleInvalidKind),
        );
      }
      // Addressed by any spelling of the key.
      final receipt = await service.send(
        caller(),
        to: 'strasse TEAM',
        text: 'hi',
      );
      expect(receipt.deliveries.keys, ['Straße Team']);
    });

    test('a message to a queued child counts against the running cap: it '
        'stays queued and the sender is told so', () async {
      await spawn('A');
      await spawn('B');
      expect((await spawn('C')).queued, isTrue);
      final before = kit.dispatched.length;
      final receipt = await service.send(caller(), to: 'C', text: 'Hurry');
      expect(receipt.deliveries, {'C': AgentDelivery.queued});
      await kit.deliver();
      expect(kit.dispatched.length, before);
      expect(child('C').subAgentState, SubAgentState.queued);
    });

    test('a message to a child held by a person\'s stop says held, never '
        'woken', () async {
      await spawn('A');
      await kit.finish('run-main', endReason: RunEndReason.stoppedByUser);
      await kit.finish('run-1', endReason: RunEndReason.stoppedByUser);
      kit.run(
        'run-next',
        conversationId: 'conv-1',
        requester: 'user-1',
        wakeReason: WakeReason.userMessage,
      );
      final before = kit.dispatched.length;
      final receipt = await service.send(
        caller(runId: 'run-next'),
        to: 'A',
        text: 'Carry on',
      );
      expect(receipt.deliveries, {'A': AgentDelivery.held});
      await kit.deliver();
      expect(kit.dispatched.length, before);
    });

    test(
      "a person's message in a child starts a new turn of the tree",
      () async {
        await service.dispose();
        service = build(
          limits: const AgentBusLimits(
            maxChildrenPerRoot: 4,
            maxRunningPerParent: 4,
            maxPerPairWindow: 10,
            maxMessagesPerTurn: 3,
          ),
        );
        attach();
        await spawn('A');
        final a = as('A', 'run-1');
        await service.send(a, to: 'parent', text: '1');
        await service.send(caller(), to: 'A', text: '2');
        await expectLater(
          service.send(a, to: 'parent', text: '3'),
          _refused(AgentBusRefusal.turnCeilingKind),
        );
        kit.now = kit.now.add(const Duration(minutes: 1));
        kit.run(
          'run-person-in-a',
          conversationId: child('A').id,
          requester: 'user-1',
          wakeReason: WakeReason.userMessage,
        );
        await service.send(a, to: 'parent', text: '3');
      },
    );

    test('a spawn by a child its parent closed is refused, and so is one in '
        'an archived tree', () async {
      await spawn('Scout');
      final scoutRun = as('Scout', 'run-1');
      await service.stop(caller(), title: 'Scout');
      await expectLater(
        service.spawn(
          scoutRun,
          const SpawnAgentRequest(title: 'Helper', task: 'Help'),
        ),
        _refused(AgentBusRefusal.childClosedKind),
      );
      await service.setTreeArchived(
        workspaceId: WakeKit.ws,
        conversationId: 'conv-1',
        archived: true,
        withSpace: false,
      );
      await expectLater(
        spawn('Late'),
        _refused(AgentBusRefusal.childClosedKind),
      );
    });

    test("a closed child's report wakes nobody", () async {
      await spawn('Scout');
      await service.stop(caller(), title: 'Scout');
      await kit.finish(
        'run-1',
        answer: 'partial',
        endReason: RunEndReason.stoppedByUser,
      );
      await kit.deliver();
      expect(
        noticesFor('conv-1').where((w) => w.state == WakeState.pending),
        isEmpty,
      );
    });

    test(
      'archiving a root stops its runs, archives its children and ends '
      'their wakes; a child alone is refused; reopening restores the tree',
      () async {
        await spawn('A');
        await spawn('B');
        expect((await spawn('C')).queued, isTrue);
        await expectLater(
          service.setTreeArchived(
            workspaceId: WakeKit.ws,
            conversationId: child('A').id,
            archived: true,
            withSpace: false,
          ),
          throwsA(
            isA<ChildConversationRefusedException>().having(
              (e) => e.code,
              'kind',
              ChildConversationRefusedException.childArchiveKind,
            ),
          ),
        );

        await service.setTreeArchived(
          workspaceId: WakeKit.ws,
          conversationId: 'conv-1',
          archived: true,
          withSpace: false,
        );

        // Stopped as archived, never as a person's stop.
        expect(archivedRuns, containsAll(['run-main', 'run-1', 'run-2']));
        expect(stoppedRuns, isEmpty);
        // C never ran: its brief stays unread, and its parent is told.
        expect(bus(to: child('C').id).single.isDelivered, isFalse);
        expect(bus(from: child('C').id).single.body, contains('did not start'));
        for (final title in ['A', 'B', 'C']) {
          expect(child(title).isArchived, isTrue, reason: title);
          expect(child(title).subAgentState, SubAgentState.idle, reason: title);
        }
        expect(kit.conversations['conv-1']!.isArchived, isTrue);
        expect(
          wakesFor(child('C').id).where(
            (w) => w.state == WakeState.pending || w.state == WakeState.held,
          ),
          isEmpty,
        );
        final before = kit.dispatched.length;
        await kit.deliver();
        expect(kit.dispatched.length, before);

        await service.setTreeArchived(
          workspaceId: WakeKit.ws,
          conversationId: 'conv-1',
          archived: false,
          withSpace: false,
        );
        expect(kit.conversations['conv-1']!.isArchived, isFalse);
        expect(child('C').isArchived, isFalse);
      },
    );

    test('an archive that loses its lock after the tree is archived still '
        'stops its runs, and is refused as busy', () async {
      await spawn('A');
      await service.dispose();
      service = build(lockWait: const Duration(milliseconds: 50));
      final stall = kit.conversationRepository.stallTreeOnce =
          Completer<void>();
      await expectLater(
        service.setTreeArchived(
          workspaceId: WakeKit.ws,
          conversationId: 'conv-1',
          archived: true,
          withSpace: false,
        ),
        _refused(AgentBusRefusal.busyKind),
      );
      expect(kit.conversations['conv-1']!.isArchived, isTrue);
      expect(archivedRuns, containsAll(['run-main', 'run-1']));
      stall.complete();
      await kit.pump();
    });

    test('an archive repeated on an archived tree keeps it archived and '
        'stops a run the first one left', () async {
      await service.setTreeArchived(
        workspaceId: WakeKit.ws,
        conversationId: 'conv-1',
        archived: true,
        withSpace: false,
      );
      expect(archivedRuns, ['run-main']);
      // A run the first archive did not see (it raced it).
      kit.run('run-late', conversationId: 'conv-1', requester: 'user-1');
      await service.setTreeArchived(
        workspaceId: WakeKit.ws,
        conversationId: 'conv-1',
        archived: true,
        withSpace: false,
      );
      expect(archivedRuns, contains('run-late'));
      expect(kit.conversations['conv-1']!.isArchived, isTrue);
    });

    test("an archive's stop is not a person's: after a reopen a wake goes in "
        'pending, where a stopped run would hold it', () async {
      Wake wakeFor(String id) => Wake(
        id: id,
        workspaceId: WakeKit.ws,
        spaceId: 'sp-1',
        conversationId: 'conv-1',
        reason: WakeReason.schedule,
        payload: 'check the build',
        detail: WakeDetail(),
        dedupKey: id,
        notBefore: kit.now,
        createdAt: kit.now,
      );
      await service.setTreeArchived(
        workspaceId: WakeKit.ws,
        conversationId: 'conv-1',
        archived: true,
        withSpace: false,
      );
      expect(archivedRuns, ['run-main']);
      // The dispatch settles it with the archive's reason.
      await kit.finish('run-main', endReason: RunEndReason.archived);
      await service.setTreeArchived(
        workspaceId: WakeKit.ws,
        conversationId: 'conv-1',
        archived: false,
        withSpace: false,
      );
      expect(
        (await kit.queue.enqueueWake(wakeFor('w-after')))!.state,
        WakeState.pending,
      );

      // The same run stopped by a person holds the next wake.
      kit.run('run-again', conversationId: 'conv-1', requester: 'user-1');
      await kit.finish('run-again', endReason: RunEndReason.stoppedByUser);
      expect(
        (await kit.queue.enqueueWake(wakeFor('w-held')))!.state,
        WakeState.held,
      );
    });
  });

  group('boot recovery', () {
    test(
      'a run that ended without its report gets it and its notice once',
      () async {
        final scout = (await spawn('Scout')).child;
        // The server stops before the end is handled.
        await service.dispose();
        await kit.finish('run-1', answer: 'found it');
        expect(bus(from: scout.id), isEmpty);
        service = build();
        await service.settleAtBoot(WakeKit.ws);
        expect(await service.recoverAtBoot(WakeKit.ws), 1);
        final report = bus(from: scout.id).single;
        expect(report.id, SubAgentService.reportIdFor('run-1'));
        expect(report.body, 'found it');
        expect(report.isDelivered, isTrue);
        final notice = noticesFor('conv-1').single;
        expect(notice.dedupKey, 'run-1');
        expect(await service.recoverAtBoot(WakeKit.ws), 0);
        expect(bus(from: scout.id), hasLength(1));
        expect(noticesFor('conv-1'), hasLength(1));
      },
    );

    test("a person's stop the recovery replays writes the report but stops "
        'nothing: the children may have been started since', () async {
      final lead = (await spawn('Lead')).child;
      final helper = (await spawn('Helper', by: as('Lead', 'run-1'))).child;
      await service.dispose();
      await kit.finish('run-1', endReason: RunEndReason.stoppedByUser);
      service = build();
      expect(await service.recoverAtBoot(WakeKit.ws), 1);
      expect(
        bus(from: lead.id).where((m) => m.kind == AgentMessageKind.report),
        hasLength(1),
      );
      expect(stoppedRuns, isEmpty);
      expect(
        kit.conversations[helper.id]!.subAgentState,
        SubAgentState.running,
      );
      expect([
        for (final w in wakesFor(helper.id))
          if (w.state == WakeState.held) w,
      ], isEmpty);
    });

    test('a report written but never handed over wakes its parent', () async {
      final scout = (await spawn('Scout')).child;
      await service.dispose();
      await kit.finish('run-1', answer: 'found it');
      await messages.insert(
        AgentMessage(
          id: SubAgentService.reportIdFor('run-1'),
          workspaceId: WakeKit.ws,
          fromConversationId: scout.id,
          toConversationId: 'conv-1',
          kind: AgentMessageKind.report,
          body: 'found it',
          requestedByUserId: 'user-1',
          createdAt: kit.now,
        ),
      );
      service = build();
      expect(await service.recoverAtBoot(WakeKit.ws), 1);
      expect(bus(from: scout.id).single.isDelivered, isTrue);
      expect(noticesFor('conv-1').single.dedupKey, 'run-1');
    });

    test('a report whose parent receives nothing is not counted as '
        'finished at every boot', () async {
      final lead = (await spawn('Lead')).child;
      final helper = (await spawn('Helper', by: as('Lead', 'run-1'))).child;
      await service.dispose();
      await messages.insert(
        AgentMessage(
          id: SubAgentService.reportIdFor('run-2'),
          workspaceId: WakeKit.ws,
          fromConversationId: helper.id,
          toConversationId: lead.id,
          kind: AgentMessageKind.report,
          body: 'done',
          requestedByUserId: 'user-1',
          createdAt: kit.now,
        ),
      );
      await kit.finish('run-2', answer: 'done');
      kit.conversations[lead.id] = kit.conversations[lead.id]!.copyWith(
        subAgentState: SubAgentState.stopped,
      );
      service = build();
      expect(await service.recoverAtBoot(WakeKit.ws), 0);
      expect(await service.recoverAtBoot(WakeKit.ws), 0);
    });
  });

  group('review round 3: a waiting delivery is told as it is', () {
    test('a message whose wake waits on the budget is `waiting`, stays '
        'unread, and a wait on its child does not settle until a run takes '
        'it', () async {
      await spawn('A');
      await kit.finish('run-1', answer: 'first pass');
      await kit.pump();
      // The report of that run is read first.
      await service.wait(caller(), titles: const ['A'], timeout: Duration.zero);
      kit.budgetBlocked = true;
      final receipt = await service.send(
        caller(),
        to: 'A',
        text: 'one more thing',
      );
      expect(receipt.deliveries['A'], AgentDelivery.waiting);
      expect(receipt.waitingFor['A'], WakeStateReasons.budgetBlocked);
      final sentId = receipt.messages.single.id;
      bool delivered() =>
          messages.rows.singleWhere((m) => m.id == sentId).isDelivered;
      expect(delivered(), isFalse);
      final waited = await service.wait(
        caller(),
        titles: const ['A'],
        timeout: const Duration(milliseconds: 20),
      );
      expect(waited.end, AgentWaitEnd.timeout);

      kit.budgetBlocked = false;
      kit.now = kit.now.add(const Duration(minutes: 5));
      await kit.deliver();
      expect(
        kit.dispatched.where((d) => d.conversationId == child('A').id),
        hasLength(2),
      );
      expect(delivered(), isTrue);
    });

    test('a spawn whose first run waits is idle and says why; when its wake '
        'is cancelled the child stays idle, its slot frees and its parent '
        'is told', () async {
      final guard = _Defer(WakeStateReasons.takeOver);
      kit.queue.registerGuard(guard);
      final spawned = await spawn('A');
      expect(spawned.queued, isFalse);
      expect(spawned.waitingFor, WakeStateReasons.takeOver);
      expect(child('A').subAgentState, SubAgentState.idle);
      expect(kit.dispatched, isEmpty);
      final waited = await service.wait(
        caller(),
        titles: const ['A'],
        timeout: const Duration(milliseconds: 20),
      );
      expect(waited.end, AgentWaitEnd.timeout);

      final first = wakesFor(child('A').id).single;
      await kit.queue.cancelWhere(
        WakeKit.ws,
        conversationId: child('A').id,
        reason: 'cancelled_by_person',
      );
      await kit.pump();
      expect(child('A').subAgentState, SubAgentState.idle);
      expect(bus(to: child('A').id).single.isDelivered, isFalse);
      final report = bus(from: child('A').id).single;
      expect(report.id, SubAgentService.unstartedReportIdFor(first.id));
      expect(report.body, contains('did not start'));
      // A's slot is free: two more start at once.
      guard.reason = null;
      await spawn('B');
      await spawn('C');
      expect(child('C').subAgentState, SubAgentState.running);
    });

    test('a message whose wake ends without a run is told to its sender: '
        'the wait ends on a report, never on a silent settle', () async {
      await spawn('A');
      await kit.finish('run-1', answer: 'first pass');
      await kit.pump();
      await service.wait(caller(), titles: const ['A'], timeout: Duration.zero);
      kit.budgetBlocked = true;
      final receipt = await service.send(
        caller(),
        to: 'A',
        text: 'one more thing',
      );
      expect(receipt.deliveries['A'], AgentDelivery.waiting);
      final wake = wakesFor(
        child('A').id,
      ).singleWhere((w) => w.state == WakeState.pending);
      final waiting = service.wait(
        caller(),
        titles: const ['A'],
        timeout: const Duration(seconds: 5),
      );
      await kit.pump();
      await kit.queue.cancelWhere(
        WakeKit.ws,
        conversationId: child('A').id,
        reason: 'cancelled_by_person',
      );
      final waited = await waiting;
      expect(waited.end, AgentWaitEnd.message);
      expect(waited.settled, isEmpty);
      expect(
        waited.messages.single.id,
        SubAgentService.unstartedReportIdFor(wake.id),
      );
      expect(
        waited.messages.single.body,
        contains('did not read your message'),
      );
      expect(
        messages.rows
            .singleWhere((m) => m.id == receipt.messages.single.id)
            .isDelivered,
        isFalse,
      );
    });

    test('boot leaves no child queued or running without a run or a wake '
        'that may start one', () async {
      await spawn('A');
      await spawn('B');
      await spawn('C');
      expect(child('C').subAgentState, SubAgentState.queued);
      // Its wake ended while nothing heard it (the server went down before
      // the settlement was handed on).
      await service.dispose();
      await kit.wakes.cancel(
        WakeKit.ws,
        ids: [for (final w in wakesFor(child('C').id)) w.id],
        reason: 'lost',
        now: kit.now,
      );
      expect(bus(from: child('C').id), isEmpty);
      service = build();
      await service.recoverAtBoot(WakeKit.ws);
      expect(child('C').subAgentState, SubAgentState.idle);
      expect(child('A').subAgentState, SubAgentState.running);
      // Its parent is told, as when the first wake ends while heard; once.
      final report = bus(from: child('C').id).single;
      expect(report.body, contains('did not start'));
      expect(report.toConversationId, 'conv-1');
      await service.recoverAtBoot(WakeKit.ws);
      expect(bus(from: child('C').id), hasLength(1));
    });
  });

  test('a child the boot settle idled before its first run began still '
      'reports to its parent, once', () async {
    await spawn('A');
    await spawn('B');
    await spawn('C');
    // C was being started (running) when the server went down, and its
    // first wake ended unheard.
    await kit.conversationRepository.setSubAgentState(
      workspaceId: WakeKit.ws,
      conversationId: child('C').id,
      from: const {SubAgentState.queued},
      to: SubAgentState.running,
    );
    await service.dispose();
    await kit.wakes.cancel(
      WakeKit.ws,
      ids: [for (final w in wakesFor(child('C').id)) w.id],
      reason: 'lost',
      now: kit.now,
    );
    service = build();
    await service.settleAtBoot(WakeKit.ws);
    expect(child('C').subAgentState, SubAgentState.idle);
    await service.recoverAtBoot(WakeKit.ws);
    expect(bus(from: child('C').id).single.body, contains('did not start'));
    await service.recoverAtBoot(WakeKit.ws);
    expect(bus(from: child('C').id), hasLength(1));
    // A and B ran: no report about them not starting.
    expect(bus(from: child('A').id), isEmpty);
  });

  test('boot recovery reads the runs of every child of a workspace at once, '
      'never one read per child', () async {
    await spawn('A');
    await spawn('B');
    await kit.finish('run-1', answer: 'done');
    await kit.pump();
    await service.dispose();
    service = build();
    final before = kit.runLogRepository.digestReads;
    final perChild = kit.runLogRepository.conversationReads;
    await service.recoverAtBoot(WakeKit.ws);
    expect(kit.runLogRepository.digestReads, before + 1);
    expect(kit.runLogRepository.conversationReads, perChild);
  });

  test('a child whose run rows were pruned while its spawn wake row stays '
      'delivered is not reported as never started at boot', () async {
    await spawn('A');
    await kit.finish('run-1', answer: 'done');
    await kit.pump();
    final reports = bus(from: child('A').id).length;
    kit.runs.removeWhere((_, run) => run.conversationId == child('A').id);
    await service.dispose();
    service = build();
    await service.recoverAtBoot(WakeKit.ws);
    expect(bus(from: child('A').id), hasLength(reports));
    expect(
      bus(from: child('A').id).where((m) => m.body.contains('did not start')),
      isEmpty,
    );
  });

  test('boot archives the open trees of an archived space marked as its '
      'archive, and only those', () async {
    await spawn('A');
    final spaceTime = DateTime.utc(2026, 3, 4, 5, 6, 7);
    kit.conversation('conv-other', spaceId: 'sp-2');
    kit.messageRepository.archivedSpaces['sp-1'] = spaceTime;
    expect(await service.archiveTreesOfArchivedSpaces(WakeKit.ws), 1);
    expect(kit.conversations['conv-1']!.archivedWithSpace, isTrue);
    expect(child('A').archivedWithSpace, isTrue);
    expect(kit.conversations['conv-other']!.isArchived, isFalse);
    final root = await kit.conversationRepository.getById(
      workspaceId: WakeKit.ws,
      conversationId: 'conv-1',
    );
    expect(root!.isArchived, isTrue);
    expect(child('A').isArchived, isTrue);
    expect(await service.archiveTreesOfArchivedSpaces(WakeKit.ws), 0);
  });

  test('boot marks running children idle', () async {
    await spawn('Scout');
    expect(await service.settleAtBoot(WakeKit.ws), 1);
    expect(child('Scout').subAgentState, SubAgentState.idle);
  });
}

/// A guard that defers every wake with [reason] while it is set.
class _Defer implements WakeAdmissionGuard {
  _Defer(this.reason);

  String? reason;

  @override
  Future<WakeAdmission> admit(Wake wake, {required DateTime now}) async {
    final why = reason;
    return why == null
        ? const WakeAdmission.admit()
        : WakeAdmission.defer(reason: why);
  }
}
