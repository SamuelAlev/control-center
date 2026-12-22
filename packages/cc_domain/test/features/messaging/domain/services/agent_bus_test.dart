import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_message_label.dart';
import 'package:cc_domain/features/messaging/domain/services/effective_run_settings.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/src/errors/app_exceptions.dart';
import 'package:test/test.dart';

final _t0 = DateTime.utc(2026, 12, 20, 9);

RunSettings _lane(String model) =>
    RunSettings(adapterId: 'claude-code', modelId: model);

Conversation _root({String id = 'root'}) => Conversation(
  id: id,
  workspaceId: 'ws',
  spaceId: 'sp',
  title: 'Root',
  createdAt: _t0,
  updatedAt: _t0,
);

Conversation _child(
  String id, {
  String parent = 'root',
  int depth = 1,
  SubAgentState state = SubAgentState.running,
  String? title,
  DateTime? at,
}) => Conversation(
  id: id,
  workspaceId: 'ws',
  spaceId: 'sp',
  title: title ?? 'Child $id',
  parentConversationId: parent,
  spawnDepth: depth,
  subAgentState: state,
  task: 'Do $id work',
  createdAt: at ?? _t0,
  updatedAt: at ?? _t0,
);

int _ids = 0;

AgentMessage _message(
  String from,
  String to, {
  AgentMessageKind kind = AgentMessageKind.message,
  String? replyTo,
  String? id,
  DateTime? at,
}) => AgentMessage(
  id: id ?? 'am-${_ids++}',
  workspaceId: 'ws',
  fromConversationId: from,
  toConversationId: to,
  kind: kind,
  body: 'text',
  replyTo: replyTo,
  createdAt: at ?? _t0,
);

void main() {
  group('Conversation as a child', () {
    test('a child has a parent, a depth, a state, a task and a title', () {
      final child = _child('scout');
      expect(child.isChild, isTrue);
      expect(child.canSpawn, isTrue);
      expect(_child('leaf', parent: 'scout', depth: 2).canSpawn, isFalse);
      expect(_root().isChild, isFalse);
      expect(() => _child('scout', parent: 'scout'), throwsArgumentError);
      expect(() => _child('scout', depth: 0), throwsArgumentError);
      expect(() => _child('scout', depth: 3), throwsArgumentError);
      expect(() => _child('scout', title: '  '), throwsArgumentError);
      expect(
        () => Conversation(
          id: 'c',
          workspaceId: 'ws',
          spaceId: 'sp',
          title: 'T',
          parentConversationId: 'root',
          spawnDepth: 1,
          subAgentState: SubAgentState.idle,
          task: 'Work',
          mode: Mode.plan,
          createdAt: _t0,
          updatedAt: _t0,
        ),
        throwsArgumentError,
      );
    });

    test('a root carries none of the child fields', () {
      expect(
        () => Conversation(
          id: 'c',
          workspaceId: 'ws',
          spaceId: 'sp',
          title: 'T',
          task: 'Work',
          createdAt: _t0,
          updatedAt: _t0,
        ),
        throwsArgumentError,
      );
      expect(
        () => Conversation(
          id: 'c',
          workspaceId: 'ws',
          spaceId: 'sp',
          title: 'T',
          readOnly: true,
          createdAt: _t0,
          updatedAt: _t0,
        ),
        throwsArgumentError,
      );
      expect(
        SubAgentState.tryParse('from-the-future'),
        isNull,
        reason: 'a state this build cannot read is never guessed',
      );
      expect(SubAgentState.stopped.countsTowardCap, isFalse);
      expect(SubAgentState.queued.countsTowardCap, isTrue);
    });
  });

  group('AgentMessage', () {
    test('a message goes from one conversation to another', () {
      expect(() => _message('root', 'root'), throwsArgumentError);
      expect(() => _message('', 'root'), throwsArgumentError);
      final m = _message('scout', 'root');
      expect(m.fromConversationId, 'scout');
      expect(m.toConversationId, 'root');
    });

    test('only an answer replies, and an answer always does', () {
      expect(
        () => _message('scout', 'root', kind: AgentMessageKind.answer),
        throwsArgumentError,
      );
      expect(
        () => _message('scout', 'root', replyTo: 'am-x'),
        throwsArgumentError,
      );
      expect(
        _message(
          'scout',
          'root',
          kind: AgentMessageKind.answer,
          replyTo: 'am-x',
        ).replyTo,
        'am-x',
      );
    });

    test('a question expects a reply; delivery is recorded', () {
      final q = _message('root', 'scout', kind: AgentMessageKind.question);
      expect(q.expectsReply, isTrue);
      expect(q.isDelivered, isFalse);
      final delivered = q.delivered(_t0.add(const Duration(seconds: 1)));
      expect(delivered.isDelivered, isTrue);
      expect(delivered, isNot(q));
      expect(AgentMessageKind.fromWire('report'), AgentMessageKind.report);
      expect(AgentMessageKind.fromWire('bogus'), AgentMessageKind.message);
    });
  });

  group('AgentBusLimits.checkSpawn', () {
    const limits = AgentBusLimits();
    final root = _root();

    test('a root and a child may spawn; a grandchild may not', () {
      final scout = _child('scout');
      final leaf = _child('leaf', parent: 'scout', depth: 2);
      final tree = [root, scout, leaf];
      expect(limits.checkSpawn(parent: root, tree: tree), isA<SpawnNow>());
      expect(limits.checkSpawn(parent: scout, tree: tree), isA<SpawnNow>());
      final deep = limits.checkSpawn(parent: leaf, tree: tree);
      expect(
        (deep as SpawnRefused).refusal.kind,
        AgentBusRefusal.depthExceededKind,
      );
    });

    test('eight children per root; stopped ones do not count', () {
      final full = [root, for (var i = 0; i < 8; i++) _child('a$i')];
      final verdict = limits.checkSpawn(parent: root, tree: full);
      expect(
        (verdict as SpawnRefused).refusal.kind,
        AgentBusRefusal.rosterFullKind,
      );
      // Grandchildren count toward the same root.
      final nested = [
        root,
        for (var i = 0; i < 4; i++) _child('a$i', state: SubAgentState.idle),
        for (var i = 0; i < 4; i++)
          _child('g$i', parent: 'a0', depth: 2, state: SubAgentState.idle),
      ];
      expect(
        (limits.checkSpawn(parent: root, tree: nested) as SpawnRefused)
            .refusal
            .kind,
        AgentBusRefusal.rosterFullKind,
      );
      final stopped = [
        root,
        for (var i = 0; i < 8; i++) _child('a$i', state: SubAgentState.stopped),
      ];
      expect(limits.checkSpawn(parent: root, tree: stopped), isA<SpawnNow>());
    });

    test('a parent with four running children queues the fifth', () {
      final tree = [
        root,
        for (var i = 0; i < 4; i++) _child('a$i'),
        _child('idle', state: SubAgentState.idle),
      ];
      expect(limits.checkSpawn(parent: root, tree: tree), isA<SpawnQueued>());
      expect(
        limits.checkSpawn(parent: tree[1], tree: tree),
        isA<SpawnNow>(),
        reason: 'running children are counted per parent',
      );
    });
  });

  group('AgentBusLimits.checkTitle', () {
    const limits = AgentBusLimits();
    final siblings = [_child('a', title: 'Audit the auth module')];

    test('a title is short, non-empty and unique among siblings', () {
      expect(limits.checkTitle('Write tests', siblings: siblings), isNull);
      expect(
        limits.checkTitle('  ', siblings: siblings)?.kind,
        AgentBusRefusal.titleInvalidKind,
      );
      expect(
        limits
            .checkTitle('x' * (AgentBusLimits.maxTitleLength + 1), siblings: [])
            ?.kind,
        AgentBusRefusal.titleInvalidKind,
      );
      expect(
        limits.checkTitle(' audit THE auth module ', siblings: siblings)?.kind,
        AgentBusRefusal.titleTakenKind,
      );
      // Renaming a child to its own title is no clash.
      expect(
        limits.checkTitle(
          'Audit the auth module',
          siblings: siblings,
          exceptConversationId: 'a',
        ),
        isNull,
      );
    });

    test('one key for every spelling: Unicode case folding, inner blanks '
        'collapsed; the bus addresses are reserved', () {
      expect(AgentBusLimits.normaliseTitle('  Two   words\t'), 'Two words');
      expect(
        AgentBusLimits.titleKey('STRASSE  Team'),
        AgentBusLimits.titleKey('straße team'),
      );
      expect(AgentBusLimits.titleKey('ﬁle ΣΑΣ'), 'file σασ');
      expect(
        limits
            .checkTitle(
              'AUDIT THE AUTH MODULE',
              siblings: [_child('b', title: 'Audit the auth module')],
            )
            ?.kind,
        AgentBusRefusal.titleTakenKind,
      );
      // Invisible characters, decomposed letters and full-width forms are
      // the same title; nothing visible is no title.
      expect(
        AgentBusLimits.titleKey('Pru\u0308fung'),
        AgentBusLimits.titleKey('Prüfung'),
      );
      expect(AgentBusLimits.titleKey('\u1100\u1161\u11A8'), '각');
      expect(AgentBusLimits.titleKey('ａｌｌ'), 'all');
      expect(AgentBusLimits.titleKey('Scout\u200Bteam'), 'scoutteam');
      expect(AgentBusLimits.normaliseTitle(' Scout\u200B '), 'Scout\u200B');
      expect(
        limits.checkTitle('\u200B\u2066', siblings: const [])?.kind,
        AgentBusRefusal.titleInvalidKind,
      );
      for (final reserved in [
        'parent',
        ' ALL ',
        'You',
        'all\u200B',
        '\u200Eparent',
        'ａｌｌ',
      ]) {
        expect(
          limits.checkTitle(reserved, siblings: const [])?.kind,
          AgentBusRefusal.titleInvalidKind,
          reason: reserved,
        );
      }
    });
  });

  group('AgentBusLimits.checkMessage', () {
    const limits = AgentBusLimits();
    final root = _root();
    final scout = _child('scout');
    final critic = _child('critic');
    final gone = _child('gone', state: SubAgentState.stopped);
    final byId = {
      for (final c in [root, scout, critic, gone]) c.id: c,
    };

    AgentBusRefusal? check(
      String from,
      String to, {
      AgentMessageKind kind = AgentMessageKind.message,
      String body = 'hi',
      String? replyTo,
      List<AgentMessage> messages = const [],
    }) => limits.checkMessage(
      from: byId[from]!,
      to: byId[to]!,
      toLabel: to,
      kind: kind,
      body: body,
      replyTo: replyTo,
      messages: messages,
      now: _t0,
    );

    test('a plain message to a live conversation passes', () {
      expect(check('scout', 'root'), isNull);
      expect(check('root', 'scout'), isNull);
    });

    test('size and a closed recipient', () {
      expect(
        check('root', 'scout', body: 'x' * 16385)?.kind,
        AgentBusRefusal.tooLongKind,
      );
      expect(check('root', 'gone')?.kind, AgentBusRefusal.childClosedKind);
      expect(limits.checkSize('x' * 10, label: 'task'), isNull);
    });

    test('an answer must reply to a question its recipient asked', () {
      final question = _message(
        'root',
        'scout',
        kind: AgentMessageKind.question,
        id: 'q-1',
      );
      expect(
        check(
          'scout',
          'root',
          kind: AgentMessageKind.answer,
          replyTo: 'q-1',
          messages: [question],
        ),
        isNull,
      );
      expect(
        check(
          'scout',
          'critic',
          kind: AgentMessageKind.answer,
          replyTo: 'q-1',
          messages: [question],
        )?.kind,
        AgentBusRefusal.badReplyKind,
      );
      expect(
        check(
          'scout',
          'root',
          kind: AgentMessageKind.answer,
          replyTo: 'nope',
          messages: [question],
        )?.kind,
        AgentBusRefusal.badReplyKind,
      );
    });

    test('one answer per question, from the conversation it was asked of', () {
      final asked = _message(
        'root',
        'scout',
        kind: AgentMessageKind.question,
        id: 'q-2',
      );
      expect(
        check(
          'critic',
          'root',
          kind: AgentMessageKind.answer,
          replyTo: 'q-2',
          messages: [asked],
        )?.kind,
        AgentBusRefusal.badReplyKind,
      );
      final closed = asked.answered('am-answer', _t0);
      expect(closed.answeredBy, 'am-answer');
      expect(closed.answeredAt, _t0);
      expect(closed.isAnswered, isTrue);
      expect(closed.delivered(_t0).answeredBy, 'am-answer');
      expect(
        check(
          'scout',
          'root',
          kind: AgentMessageKind.answer,
          replyTo: 'q-2',
          messages: [closed],
        )?.kind,
        AgentBusRefusal.answeredKind,
      );
      // A closed question is no wait any more.
      expect(AgentBusLimits.openWaits([closed]), isEmpty);
      expect(
        () => _message('scout', 'root').answered('am-x', _t0),
        throwsArgumentError,
      );
    });

    test('ten messages a minute to one recipient, then a refusal', () {
      final burst = [
        for (var i = 0; i < 10; i++)
          _message('scout', 'root', at: _t0.subtract(Duration(seconds: i))),
      ];
      expect(
        check('scout', 'root', messages: burst)?.kind,
        AgentBusRefusal.rateLimitedKind,
      );
      expect(check('scout', 'critic', messages: burst), isNull);
      final old = [
        for (var i = 0; i < 10; i++)
          _message(
            'scout',
            'root',
            at: _t0.subtract(const Duration(minutes: 2)),
          ),
      ];
      expect(check('scout', 'root', messages: old), isNull);
    });

    test('a question that closes a wait cycle is refused', () {
      final waits = [
        _message('root', 'scout', kind: AgentMessageKind.question, id: 'q-1'),
        _message('scout', 'critic', kind: AgentMessageKind.question, id: 'q-2'),
      ];
      expect(
        check(
          'critic',
          'root',
          kind: AgentMessageKind.question,
          messages: waits,
        )?.kind,
        AgentBusRefusal.replyCycleKind,
      );
      expect(
        AgentBusLimits.waitCycle(
          fromConversationId: 'critic',
          toConversationId: 'root',
          messages: waits,
        ),
        ['critic', 'root', 'scout', 'critic'],
      );
      final answered = [
        ...waits,
        _message(
          'critic',
          'scout',
          kind: AgentMessageKind.answer,
          replyTo: 'q-2',
        ),
      ];
      expect(
        check(
          'critic',
          'root',
          kind: AgentMessageKind.question,
          messages: answered,
        ),
        isNull,
      );
    });
  });

  group('AgentBusLimits turn ceiling', () {
    AgentRunLog run(
      String id,
      DateTime at, {
      RunRole role = RunRole.agent,
      WakeReason? reason,
    }) => AgentRunLog(
      id: id,
      runRole: role,
      startedAt: at,
      status: RunStatus.completed,
      wakeReason: reason,
    );

    test("a turn begins at the root's newest run that bus traffic did not "
        'start; a checker run is no turn', () {
      final person = _t0;
      final runs = [
        run('r1', person.subtract(const Duration(hours: 1))),
        run('r2', person, reason: WakeReason.userMessage),
        run(
          'r3',
          person.add(const Duration(minutes: 1)),
          reason: WakeReason.childCompleted,
        ),
        run(
          'r4',
          person.add(const Duration(minutes: 2)),
          reason: WakeReason.peerMessage,
        ),
        run(
          'r5',
          person.add(const Duration(minutes: 3)),
          role: RunRole.checker,
        ),
      ];
      expect(AgentBusLimits.turnStartOf(runs), person);
      expect(AgentBusLimits.turnStartOf(const []), isNull);
    });

    test('everything an agent sent counts, a run report and an answer do '
        'not; the ceiling refuses what would pass it', () {
      expect(
        AgentBusLimits.countsTowardCeiling(_message('root', 'scout')),
        isTrue,
      );
      expect(
        AgentBusLimits.countsTowardCeiling(
          _message('scout', 'root', kind: AgentMessageKind.report),
        ),
        isFalse,
      );
      expect(
        AgentBusLimits.countsTowardCeiling(
          _message(
            'scout',
            'root',
            kind: AgentMessageKind.answer,
            replyTo: 'am-question',
          ),
        ),
        isFalse,
      );
      const limits = AgentBusLimits(maxMessagesPerTurn: 5);
      expect(limits.checkTurnCeiling(sentThisTurn: 3, adding: 2), isNull);
      expect(
        limits.checkTurnCeiling(sentThisTurn: 3, adding: 3)?.kind,
        AgentBusRefusal.turnCeilingKind,
      );
    });
  });

  group('effective run settings', () {
    Conversation conversation({RunSettings? settings, bool child = false}) =>
        Conversation(
          id: 'conv',
          workspaceId: 'ws',
          spaceId: 'sp',
          title: 'T',
          runSettings: settings,
          instructions: 'Be brief.',
          skills: const ['review'],
          parentConversationId: child ? 'root' : null,
          spawnDepth: child ? 1 : 0,
          subAgentState: child ? SubAgentState.idle : null,
          task: child ? 'Read the code' : null,
          readOnly: child,
          createdAt: _t0,
          updatedAt: _t0,
        );

    test("the conversation's own settings win over the default", () {
      expect(
        effectiveRunSettings(conversation(settings: _lane('opus')), _lane('x')),
        _lane('opus'),
      );
      expect(effectiveRunSettings(conversation(), _lane('x')), _lane('x'));
      expect(effectiveRunSettings(conversation(), null), isNull);
    });

    test("the conversation's actor carries instructions, skills and the "
        "child's read-only flag", () {
      final actor = conversationRunActor(
        workspaceId: 'ws',
        conversation: conversation(),
        workspaceDefault: _lane('opus'),
      )!;
      expect(actor.role, RunRole.agent);
      expect(actor.isChecker, isFalse);
      expect(actor.conversationId, 'conv');
      expect(actor.settings, _lane('opus'));
      expect(actor.instructions, 'Be brief.');
      expect(actor.skills, ['review']);
      expect(actor.readOnly, isFalse);
      expect(actor.task, isNull);
      final child = conversationRunActor(
        workspaceId: 'ws',
        conversation: conversation(child: true),
        workspaceDefault: _lane('opus'),
      )!;
      expect(child.readOnly, isTrue);
      // Every run of a child carries its brief, not only the first.
      expect(child.task, isNotNull);
      expect(
        conversationRunActor(
          workspaceId: 'ws',
          conversation: conversation(),
          workspaceDefault: null,
        ),
        isNull,
      );
    });

    test('a missing lane refuses with its own kind', () {
      const e = RunSettingsMissingException();
      expect(e.code, 'run_settings_missing');
      expect(e.toString(), contains('Pick a model'));
      const bus = AgentBusRefusedException(
        'too deep',
        kind: AgentBusRefusal.depthExceededKind,
      );
      expect(bus.code, 'agent_depth_exceeded');
      expect(bus.toString(), 'too deep');
    });
  });

  group('agentMessageLabel', () {
    Message message({Map<String, dynamic>? metadata}) => Message(
      id: 'm',
      spaceId: 'sp',
      conversationId: 'conv',
      senderId: 'conv',
      senderType: SenderType.agent,
      content: '',
      messageType: MessageType.agentTurn,
      metadata: metadata,
      createdAt: _t0,
    );

    test("the model name, with the child's title outside the child", () {
      final named = {agentModelLabelKey: 'Claude Opus'};
      expect(agentMessageLabel(message(metadata: named)), 'Claude Opus');
      expect(
        agentMessageLabel(message(metadata: named), childTitle: 'Audit'),
        'Claude Opus · Audit',
      );
      expect(agentMessageLabel(message()), 'Assistant');
      expect(
        agentMessageLabel(message(), childTitle: 'Audit'),
        'Assistant · Audit',
      );
      expect(
        agentMessageLabel(message(metadata: {agentModelLabelKey: ' '})),
        'Assistant',
      );
    });
  });
}
