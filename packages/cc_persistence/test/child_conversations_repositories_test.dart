import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        ChildConversationRefusedException,
        ConcurrencyConflictException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:sqlite3/sqlite3.dart' show SqliteException;
import 'package:test/test.dart';

import 'helpers/seed_parents.dart';
import 'helpers/test_database.dart';

/// Child conversations (`conversations.parent_conversation_id`), the agent
/// bus between the conversations of one tree (`agent_messages`) and the run
/// settings a conversation carries.
void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoConversationRepository conversations;
  late DaoAgentMessageRepository bus;
  final t0 = DateTime.utc(2026, 12, 1, 9);

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    for (final ws in ['w-1', 'w-2']) {
      await seedTestWorkspace(global, dbs, ws);
      final db = dbs.of(ws);
      await seedConversation(db, 'conv-1', spaceId: 'sp-1');
      await seedConversation(db, 'conv-2', spaceId: 'sp-1');
      await seedConversation(db, 'other-space', spaceId: 'sp-2');
    }
    conversations = DaoConversationRepository(dbs);
    bus = DaoAgentMessageRepository(dbs);
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Conversation child(
    String id, {
    String workspaceId = 'w-1',
    String parent = 'conv-1',
    int depth = 1,
    String? title,
    String spaceId = 'sp-1',
    SubAgentState state = SubAgentState.running,
    Duration after = Duration.zero,
  }) => Conversation(
    id: id,
    workspaceId: workspaceId,
    spaceId: spaceId,
    title: title ?? 'Child $id',
    parentConversationId: parent,
    spawnDepth: depth,
    subAgentState: state,
    task: 'Find the failing test',
    runSettings: RunSettings(adapterId: 'claude', modelId: 'sonnet'),
    createdAt: t0.add(after),
    updatedAt: t0.add(after),
  );

  Future<Conversation> spawn(
    Conversation c, {
    String root = 'conv-1',
    int cap = 8,
  }) => conversations.insertChildWithinCap(
    child: c,
    rootConversationId: root,
    maxChildren: cap,
  );

  group('child conversations', () {
    test(
      'a child round-trips with its parent, depth, state and task',
      () async {
        final full = Conversation(
          id: 'kid',
          workspaceId: 'w-1',
          spaceId: 'sp-1',
          title: 'Audit auth',
          parentConversationId: 'conv-1',
          spawnDepth: 1,
          subAgentState: SubAgentState.queued,
          task: 'Map the module',
          readOnly: true,
          requestedByUserId: 'user-1',
          createdByRunId: 'run-1',
          runSettings: RunSettings(
            adapterId: 'claude',
            modelId: 'opus',
            effort: 'high',
          ),
          skills: const ['review'],
          createdAt: t0,
          updatedAt: t0,
        );
        await spawn(full);
        final read = (await conversations.getById(
          workspaceId: 'w-1',
          conversationId: 'kid',
        ))!;
        expect(read.parentConversationId, 'conv-1');
        expect(read.spawnDepth, 1);
        expect(read.subAgentState, SubAgentState.queued);
        expect(read.task, 'Map the module');
        expect(read.readOnly, isTrue);
        expect(read.requestedByUserId, 'user-1');
        expect(read.createdByRunId, 'run-1');
        expect(read.runSettings, full.runSettings);
        expect(read.skills, ['review']);
        expect(read.isChild, isTrue);
      },
    );

    test('the tree is the root, then its children and grandchildren', () async {
      await spawn(child('a', after: const Duration(seconds: 1)));
      await spawn(child('b', after: const Duration(seconds: 2)));
      await spawn(
        child('a1', parent: 'a', depth: 2, after: const Duration(seconds: 3)),
      );
      final tree = await conversations.treeOf(
        workspaceId: 'w-1',
        rootConversationId: 'conv-1',
      );
      expect([for (final c in tree) c.id], ['conv-1', 'a', 'b', 'a1']);
      expect(
        [
          for (final c in await conversations.childrenOf(
            workspaceId: 'w-1',
            parentConversationId: 'conv-1',
          ))
            c.id,
        ],
        ['a', 'b'],
      );
      expect(
        (await conversations.rootOf(
          workspaceId: 'w-1',
          conversationId: 'a1',
        ))?.id,
        'conv-1',
      );
      expect(
        await conversations.treeOf(workspaceId: 'w-1', rootConversationId: 'a'),
        isEmpty,
        reason: 'a child roots no tree',
      );
      // Listing a space's conversations can leave the children out.
      final roots = await conversations.listForSpace(
        workspaceId: 'w-1',
        spaceId: 'sp-1',
        rootsOnly: true,
      );
      expect([for (final c in roots) c.id]..sort(), ['conv-1', 'conv-2']);
    });

    test(
      'the cap counts the whole tree, and stopped children do not count',
      () async {
        await spawn(child('a'), cap: 2);
        await spawn(child('a1', parent: 'a', depth: 2), cap: 2);
        await expectLater(
          spawn(child('b'), cap: 2),
          throwsA(
            isA<ConcurrencyConflictException>().having(
              (e) => e.code,
              'code',
              AgentBusRefusal.rosterFullKind,
            ),
          ),
        );
        expect(
          await conversations.setSubAgentState(
            workspaceId: 'w-1',
            conversationId: 'a1',
            from: SubAgentState.values.toSet(),
            to: SubAgentState.stopped,
          ),
          isTrue,
        );
        await spawn(child('b'), cap: 2);
      },
    );

    test(
      'overlapping spawns under the cap: exactly one passes the count',
      () async {
        await spawn(child('a'), cap: 2);
        final results = await Future.wait([
          for (final id in ['b', 'c', 'd'])
            spawn(
              child(id),
              cap: 2,
            ).then<Object>((c) => c, onError: (Object e) => e),
        ]);
        expect(results.whereType<Conversation>(), hasLength(1));
        expect(
          results.whereType<ConcurrencyConflictException>().map((e) => e.code),
          everyElement(AgentBusRefusal.rosterFullKind),
        );
        expect(
          await conversations.childrenOf(
            workspaceId: 'w-1',
            parentConversationId: 'conv-1',
          ),
          hasLength(2),
        );
      },
    );

    test('a title is unique among siblings, case-insensitively', () async {
      await spawn(child('a', title: 'Audit auth'));
      await expectLater(
        spawn(child('b', title: '  audit AUTH ')),
        throwsA(
          isA<ConcurrencyConflictException>().having(
            (e) => e.code,
            'code',
            AgentBusRefusal.titleTakenKind,
          ),
        ),
      );
      // Another parent's child may share it.
      await spawn(child('c', title: 'Audit auth', parent: 'a', depth: 2));
      // A rename into a sibling's title is refused the same way.
      await spawn(child('d', title: 'Review'));
      await expectLater(
        conversations.rename(
          workspaceId: 'w-1',
          conversationId: 'd',
          title: 'AUDIT AUTH',
        ),
        throwsA(
          isA<ConcurrencyConflictException>().having(
            (e) => e.code,
            'code',
            AgentBusRefusal.titleTakenKind,
          ),
        ),
      );
      await conversations.rename(
        workspaceId: 'w-1',
        conversationId: 'd',
        title: 'review',
      );
    });

    test(
      'the index is the backstop when a write skips the sibling check',
      () async {
        await spawn(child('a', title: 'Audit auth'));
        await expectLater(
          dbs
              .of('w-1')
              .customStatement(
                'INSERT INTO conversations (id, space_id, workspace_id, title, '
                'parent_conversation_id, spawn_depth, sub_agent_state, task, '
                'title_key) '
                "VALUES ('b', 'sp-1', 'w-1', 'AUDIT AUTH', 'conv-1', 1, 'idle', "
                "'work', 'audit auth')",
              ),
          throwsA(isA<SqliteException>()),
        );
        // Two roots may share a title: the index covers children only.
        await dbs
            .of('w-1')
            .customStatement(
              "UPDATE conversations SET title = 'Same' WHERE id IN "
              "('conv-1', 'conv-2')",
            );
      },
    );

    test(
      'a parent outside the tree, the space or the workspace is refused',
      () async {
        await expectLater(
          spawn(child('a', parent: 'conv-2')),
          throwsA(isA<WorkspaceMismatchException>()),
        );
        await expectLater(
          spawn(
            child('a', parent: 'other-space', spaceId: 'sp-1'),
            root: 'other-space',
          ),
          throwsA(isA<WorkspaceMismatchException>()),
        );
        await expectLater(
          spawn(child('a', parent: 'missing'), root: 'missing'),
          throwsA(isA<WorkspaceMismatchException>()),
        );
        // conv-1 of w-2 is another file's row: the child lands in w-2 only.
        await spawn(child('a', workspaceId: 'w-2'));
        expect(
          await conversations.getById(workspaceId: 'w-1', conversationId: 'a'),
          isNull,
        );
        expect(
          await conversations.childrenOf(
            workspaceId: 'w-1',
            parentConversationId: 'conv-1',
          ),
          isEmpty,
        );
      },
    );

    test('a state write is a compare-and-set: a stop that landed first '
        'sticks', () async {
      await spawn(child('a', state: SubAgentState.queued));
      expect(
        await conversations.setSubAgentState(
          workspaceId: 'w-1',
          conversationId: 'a',
          from: {SubAgentState.queued, SubAgentState.running},
          to: SubAgentState.stopped,
        ),
        isTrue,
      );
      // The start that read `queued` before the stop now loses.
      expect(
        await conversations.setSubAgentState(
          workspaceId: 'w-1',
          conversationId: 'a',
          from: {SubAgentState.queued},
          to: SubAgentState.running,
        ),
        isFalse,
      );
      expect(
        (await conversations.getById(
          workspaceId: 'w-1',
          conversationId: 'a',
        ))!.subAgentState,
        SubAgentState.stopped,
      );
      // A root has no state to set; another workspace's id changes nothing.
      expect(
        await conversations.setSubAgentState(
          workspaceId: 'w-1',
          conversationId: 'conv-1',
          from: SubAgentState.values.toSet(),
          to: SubAgentState.idle,
        ),
        isFalse,
      );
      expect(
        await conversations.setSubAgentState(
          workspaceId: 'w-2',
          conversationId: 'a',
          from: SubAgentState.values.toSet(),
          to: SubAgentState.idle,
        ),
        isFalse,
      );
    });

    test('the boot settle moves running children to idle', () async {
      await spawn(child('a'));
      await spawn(child('b', state: SubAgentState.queued));
      expect(
        await conversations.settleRunningChildrenAtBoot(workspaceId: 'w-1'),
        1,
      );
      final states = {
        for (final c in await conversations.listChildrenForWorkspace(
          workspaceId: 'w-1',
        ))
          c.id: c.subAgentState,
      };
      expect(states, {'a': SubAgentState.idle, 'b': SubAgentState.queued});
    });

    test(
      'archive and reopen take the whole tree; a child alone cannot',
      () async {
        await spawn(child('a'));
        await spawn(
          child('a1', parent: 'a', depth: 2, state: SubAgentState.queued),
        );
        expect(
          await conversations.archiveTree(
            workspaceId: 'w-1',
            rootConversationId: 'conv-1',
          ),
          ['conv-1', 'a', 'a1'],
        );
        await expectLater(
          conversations.reopenTree(workspaceId: 'w-1', rootConversationId: 'a'),
          throwsA(isA<ChildConversationRefusedException>()),
        );
        await expectLater(
          conversations.archiveTree(
            workspaceId: 'w-1',
            rootConversationId: 'a',
          ),
          throwsA(isA<ChildConversationRefusedException>()),
        );
        expect(
          await conversations.reopenTree(
            workspaceId: 'w-1',
            rootConversationId: 'conv-1',
          ),
          ['conv-1', 'a', 'a1'],
        );
        final tree = await conversations.treeOf(
          workspaceId: 'w-1',
          rootConversationId: 'conv-1',
        );
        expect(
          [for (final c in tree.skip(1)) c.subAgentState],
          [SubAgentState.idle, SubAgentState.idle],
        );
      },
    );

    test("a space's archive marks only the rows it archives; a reopen or a "
        "person's archive clears the mark", () async {
      await spawn(child('a'));
      Future<Map<String, bool>> marks() async => {
        for (final c in await conversations.treeOf(
          workspaceId: 'w-1',
          rootConversationId: 'conv-1',
        ))
          c.id: c.archivedWithSpace,
      };
      // A person archived the tree first: the space's archive leaves it so.
      await conversations.archiveTree(
        workspaceId: 'w-1',
        rootConversationId: 'conv-1',
      );
      await conversations.archiveTreeWithSpace(
        workspaceId: 'w-1',
        rootConversationId: 'conv-1',
      );
      expect(await marks(), {'conv-1': false, 'a': false});
      await conversations.reopenTree(
        workspaceId: 'w-1',
        rootConversationId: 'conv-1',
      );
      expect(
        await conversations.archiveTreeWithSpace(
          workspaceId: 'w-1',
          rootConversationId: 'conv-1',
        ),
        ['conv-1', 'a'],
      );
      expect(await marks(), {'conv-1': true, 'a': true});
      // A repeated space archive keeps the mark.
      await conversations.archiveTreeWithSpace(
        workspaceId: 'w-1',
        rootConversationId: 'conv-1',
      );
      expect(await marks(), {'conv-1': true, 'a': true});
      await conversations.reopenTree(
        workspaceId: 'w-1',
        rootConversationId: 'conv-1',
      );
      expect(await marks(), {'conv-1': false, 'a': false});
    });

    test('deleting a root deletes its children with it', () async {
      await spawn(child('a'));
      await spawn(child('a1', parent: 'a', depth: 2));
      await dbs.of('w-1').customStatement('PRAGMA foreign_keys = ON');
      await dbs
          .of('w-1')
          .customStatement("DELETE FROM conversations WHERE id = 'conv-1'");
      expect(
        await conversations.listChildrenForWorkspace(workspaceId: 'w-1'),
        isEmpty,
      );
    });
  });

  group('conversations schema', () {
    Future<void> raw({
      String? parent = 'conv-1',
      int depth = 1,
      String? state = 'idle',
      String? task = 'work',
      String mode = 'chat',
      String title = 'Kid',
      int readOnly = 0,
      String? anchor,
      String? Function(String title)? key,
    }) => dbs.of('w-1').customStatement(
      'INSERT INTO conversations (id, space_id, workspace_id, title, mode, '
      'parent_conversation_id, spawn_depth, sub_agent_state, task, read_only, '
      'anchor_message_id, title_key) '
      "VALUES (lower(hex(randomblob(8))), 'sp-1', 'w-1', ?, ?, ?, ?, ?, ?, ?, "
      '?, ?)',
      [
        title,
        mode,
        parent,
        depth,
        state,
        task,
        readOnly,
        anchor,
        (key ?? (t) => parent == null ? null : t.trim().toLowerCase())(title),
      ],
    );

    test('a well-formed child and a plain root are accepted', () async {
      await raw();
      await raw(
        parent: null,
        depth: 0,
        state: null,
        task: null,
        mode: 'plan',
        title: '',
      );
    });

    test('refuses the shapes a child or a root cannot have', () async {
      for (final (label, insert) in [
        ('a child in another mode', () => raw(mode: 'plan')),
        ('a child with no task', () => raw(task: '  ')),
        ('a child with no state', () => raw(state: null)),
        ('a child at depth 0', () => raw(depth: 0)),
        ('a child at depth 3', () => raw(depth: 3)),
        ('a child with no title', () => raw(title: ' ')),
        ('a child anchored on a message', () => raw(anchor: 'm-1')),
        ('a child with no title key', () => raw(key: (_) => null)),
        (
          'a root with a title key',
          () => raw(
            parent: null,
            depth: 0,
            state: null,
            task: null,
            key: (t) => t,
          ),
        ),
        ('an unknown state', () => raw(state: 'sleeping')),
        (
          'a root with a task',
          () => raw(parent: null, depth: 0, state: null, task: 'work'),
        ),
        (
          'a root that is read-only',
          () =>
              raw(parent: null, depth: 0, state: null, task: null, readOnly: 1),
        ),
        ('a root with a state', () => raw(parent: null, depth: 0, task: null)),
        ('a root at depth 1', () => raw(parent: null, state: null, task: null)),
      ]) {
        await expectLater(
          insert(),
          throwsA(isA<SqliteException>()),
          reason: label,
        );
      }
    });
  });

  group('DaoAgentMessageRepository', () {
    setUp(() async {
      for (final ws in ['w-1', 'w-2']) {
        await spawn(child('kid', workspaceId: ws));
      }
    });

    AgentMessage message(
      String id, {
      String workspaceId = 'w-1',
      String from = 'conv-1',
      String to = 'kid',
      AgentMessageKind kind = AgentMessageKind.message,
      String? replyTo,
      Duration after = Duration.zero,
      DateTime? deliveredAt,
    }) => AgentMessage(
      id: id,
      workspaceId: workspaceId,
      fromConversationId: from,
      toConversationId: to,
      kind: kind,
      body: 'body of $id',
      replyTo: replyTo,
      createdAt: t0.add(after),
      deliveredAt: deliveredAt,
    );

    test('every field round-trips, to the millisecond', () async {
      await bus.insert(
        message(
          'q-1',
          from: 'conv-1',
          to: 'kid',
          kind: AgentMessageKind.question,
        ),
      );
      final full = AgentMessage(
        id: 'm-1',
        workspaceId: 'w-1',
        fromConversationId: 'kid',
        toConversationId: 'conv-1',
        kind: AgentMessageKind.answer,
        body: 'It is the cache.',
        replyTo: 'q-1',
        requestedByUserId: 'user-1',
        createdAt: t0.add(const Duration(milliseconds: 7)),
        deliveredAt: t0.add(const Duration(seconds: 2, milliseconds: 3)),
      );
      await bus.insert(full);
      for (final side in ['conv-1', 'kid']) {
        expect(
          await bus.getById(
            workspaceId: 'w-1',
            conversationId: side,
            id: 'm-1',
          ),
          full,
          reason: side,
        );
      }
      expect(
        await bus.getById(
          workspaceId: 'w-1',
          conversationId: 'conv-2',
          id: 'm-1',
        ),
        isNull,
      );
    });

    test('a second insert of the same id is a no-op', () async {
      await bus.insert(message('m-1'));
      await bus.insert(message('m-1', from: 'kid', to: 'conv-1'));
      final read = await bus.getById(
        workspaceId: 'w-1',
        conversationId: 'conv-1',
        id: 'm-1',
      );
      expect(read!.toConversationId, 'kid');
    });

    test('a conversation of another workspace or space is refused', () async {
      await expectLater(
        bus.insert(message('m-1', to: 'ghost')),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      await expectLater(
        bus.insert(message('m-1', to: 'other-space')),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      await seedConversation(dbs.of('w-2'), 'only-in-w2', spaceId: 'sp-1');
      await expectLater(
        bus.insert(message('m-1', to: 'only-in-w2')),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      expect(
        await bus.listForConversations(
          workspaceId: 'w-1',
          conversationIds: ['conv-1', 'kid'],
        ),
        isEmpty,
      );
    });

    test('undelivered mail is what was sent to the conversation', () async {
      await bus.insert(message('to-kid'));
      await bus.insert(message('to-root', from: 'kid', to: 'conv-1'));
      await bus.insert(
        message('delivered', deliveredAt: t0.add(const Duration(seconds: 1))),
      );
      expect(
        [
          for (final m in await bus.undeliveredFor(
            workspaceId: 'w-1',
            toConversationId: 'kid',
          ))
            m.id,
        ],
        ['to-kid'],
      );
      expect(
        await bus.unreadCount(workspaceId: 'w-1', toConversationId: 'conv-1'),
        1,
      );
      expect(
        await bus.unreadCount(
          workspaceId: 'w-1',
          toConversationId: 'conv-1',
          fromConversationId: 'conv-2',
        ),
        0,
      );
    });

    test('markDelivered stamps once and keeps the first time', () async {
      await bus.insert(message('m-1'));
      final first = t0.add(const Duration(seconds: 5));
      await bus.markDelivered(workspaceId: 'w-1', ids: ['m-1'], at: first);
      await bus.markDelivered(
        workspaceId: 'w-1',
        ids: ['m-1'],
        at: first.add(const Duration(minutes: 1)),
      );
      final read = await bus.getById(
        workspaceId: 'w-1',
        conversationId: 'kid',
        id: 'm-1',
      );
      expect(read!.deliveredAt, first);
    });

    test(
      'a question takes one answer, from the conversation it was asked of',
      () async {
        await bus.insert(message('q-1', kind: AgentMessageKind.question));
        final answers = await Future.wait([
          for (final id in ['a-1', 'a-2'])
            bus.insertAnswer(
              message(
                id,
                from: 'kid',
                to: 'conv-1',
                kind: AgentMessageKind.answer,
                replyTo: 'q-1',
                after: const Duration(seconds: 1),
              ),
            ),
        ]);
        expect(answers.where((ok) => ok), hasLength(1));
        final question = (await bus.getById(
          workspaceId: 'w-1',
          conversationId: 'conv-1',
          id: 'q-1',
        ))!;
        expect(question.isAnswered, isTrue);
        expect(['a-1', 'a-2'], contains(question.answeredBy));
        final losing = answers.first ? 'a-2' : 'a-1';
        expect(
          await bus.getById(
            workspaceId: 'w-1',
            conversationId: 'kid',
            id: losing,
          ),
          isNull,
          reason: 'the refused answer writes nothing',
        );
        // An answer from a conversation the question was not asked of closes
        // nothing.
        await bus.insert(message('q-2', kind: AgentMessageKind.question));
        expect(
          await bus.insertAnswer(
            message(
              'a-3',
              from: 'conv-2',
              to: 'conv-1',
              kind: AgentMessageKind.answer,
              replyTo: 'q-2',
            ),
          ),
          isFalse,
        );
      },
    );

    test('pair counts, and the ceiling counts the whole tree but no '
        'reports or answers', () async {
      await spawn(child('grand', parent: 'kid', depth: 2));
      await bus.insert(message('m-1'));
      await bus.insert(message('m-2', after: const Duration(seconds: 30)));
      await bus.insert(message('m-3', from: 'grand', to: 'kid'));
      await bus.insert(
        message(
          'r-1',
          from: 'kid',
          to: 'conv-1',
          kind: AgentMessageKind.report,
        ),
      );
      await bus.insert(
        message(
          'q-1',
          from: 'kid',
          to: 'conv-1',
          kind: AgentMessageKind.question,
        ),
      );
      expect(
        await bus.pairCountSince(
          workspaceId: 'w-1',
          fromConversationId: 'conv-1',
          toConversationId: 'kid',
          since: t0.add(const Duration(seconds: 10)),
        ),
        1,
      );
      expect(
        await bus.countForRootSince(
          workspaceId: 'w-1',
          rootConversationId: 'conv-1',
        ),
        4,
      );
      expect(
        await bus.countForRootSince(
          workspaceId: 'w-1',
          rootConversationId: 'conv-1',
          since: t0.add(const Duration(seconds: 10)),
        ),
        1,
      );
    });

    test('lists a tree oldest first, after a time', () async {
      await bus.insert(message('m-2', after: const Duration(seconds: 2)));
      await bus.insert(message('m-1', after: const Duration(seconds: 1)));
      await bus.insert(
        message(
          'm-3',
          from: 'kid',
          to: 'conv-1',
          after: const Duration(seconds: 3),
        ),
      );
      expect(
        [
          for (final m in await bus.listForConversations(
            workspaceId: 'w-1',
            conversationIds: ['conv-1', 'kid'],
          ))
            m.id,
        ],
        ['m-1', 'm-2', 'm-3'],
      );
      expect(
        [
          for (final m in await bus.listForConversations(
            workspaceId: 'w-1',
            conversationIds: ['conv-1'],
            since: t0.add(const Duration(milliseconds: 1500)),
          ))
            m.id,
        ],
        ['m-2', 'm-3'],
      );
    });

    test('the bus is invisible from another workspace', () async {
      await bus.insert(message('m-1'));
      expect(
        await bus.getById(workspaceId: 'w-2', conversationId: 'kid', id: 'm-1'),
        isNull,
      );
      expect(
        await bus.listForConversations(
          workspaceId: 'w-2',
          conversationIds: ['conv-1', 'kid'],
        ),
        isEmpty,
      );
      expect(
        await bus.unreadCount(workspaceId: 'w-2', toConversationId: 'kid'),
        0,
      );
    });
  });

  group('agent_messages schema', () {
    setUp(() async {
      await spawn(child('kid'));
    });

    Future<void> raw({
      String from = 'conv-1',
      String to = 'kid',
      String kind = 'message',
      String body = 'hi',
      String? replyTo,
      String? answeredBy,
      int? answeredAt,
    }) => dbs.of('w-1').customStatement(
      'INSERT INTO agent_messages (id, workspace_id, from_conversation_id, '
      'to_conversation_id, kind, body, reply_to, answered_by, answered_at_ms, '
      'created_at_ms) '
      "VALUES (lower(hex(randomblob(8))), 'w-1', ?, ?, ?, ?, ?, ?, ?, 0)",
      [from, to, kind, body, replyTo, answeredBy, answeredAt],
    );

    test('an answer names its question, and only an answer does', () async {
      await expectLater(raw(kind: 'answer'), throwsA(isA<SqliteException>()));
      await expectLater(raw(replyTo: 'q-1'), throwsA(isA<SqliteException>()));
      await raw(kind: 'answer', replyTo: 'q-1');
    });

    test(
      'only a question carries the answer that closed it, with its time',
      () async {
        await expectLater(
          raw(answeredBy: 'a-1', answeredAt: 1),
          throwsA(isA<SqliteException>()),
        );
        await expectLater(
          raw(kind: 'question', answeredBy: 'a-1'),
          throwsA(isA<SqliteException>()),
        );
        await raw(kind: 'question', answeredBy: 'a-1', answeredAt: 1);
      },
    );

    test(
      'refuses a message to itself, a blank body and an unknown kind',
      () async {
        for (final (label, insert) in [
          ('to itself', () => raw(to: 'conv-1')),
          ('blank body', () => raw(body: '  ')),
          ('unknown kind', () => raw(kind: 'broadcast')),
        ]) {
          await expectLater(
            insert(),
            throwsA(isA<SqliteException>()),
            reason: label,
          );
        }
      },
    );
  });

  group('conversation run settings', () {
    late DaoConversationRepository conversations;

    setUp(() {
      conversations = DaoConversationRepository(dbs);
    });

    test('create keeps the settings, instructions and skills', () async {
      final settings = RunSettings(
        adapterId: 'claude',
        modelId: 'opus',
        effort: 'high',
      );
      final created = await conversations.create(
        workspaceId: 'w-1',
        spaceId: 'sp-1',
        title: 'Release',
        mode: Mode.orchestrate,
        runSettings: settings,
        instructions: 'Answer in short sentences.',
        skills: const ['release', 'changelog'],
      );

      final read = (await conversations.getById(
        workspaceId: 'w-1',
        conversationId: created.id,
      ))!;
      expect(read.runSettings, settings);
      expect(read.instructions, 'Answer in short sentences.');
      expect(read.skills, ['release', 'changelog']);
    });

    test('a conversation with nothing set reads nothing', () async {
      final created = await conversations.create(
        workspaceId: 'w-1',
        spaceId: 'sp-1',
        title: 'Plain',
        mode: Mode.chat,
        runSettings: null,
        instructions: null,
        skills: null,
      );
      final read = (await conversations.getById(
        workspaceId: 'w-1',
        conversationId: created.id,
      ))!;
      expect(read.runSettings, isNull);
      expect(read.instructions, isNull);
      expect(read.skills, isNull);
    });

    test('blank instructions are refused', () async {
      await expectLater(
        conversations.create(
          workspaceId: 'w-1',
          spaceId: 'sp-1',
          title: 'Blank',
          mode: Mode.chat,
          runSettings: null,
          instructions: '   ',
          skills: null,
        ),
        throwsArgumentError,
      );
    });

    test('setRunSettings replaces and clears, in its workspace only', () async {
      final created = await conversations.create(
        workspaceId: 'w-1',
        spaceId: 'sp-1',
        title: 'Switch',
        mode: Mode.orchestrate,
        runSettings: RunSettings(
          adapterId: 'claude',
          modelId: 'opus',
          effort: 'high',
        ),
        instructions: null,
        skills: null,
      );
      Future<RunSettings?> settings() async => (await conversations.getById(
        workspaceId: 'w-1',
        conversationId: created.id,
      ))!.runSettings;

      final codex = RunSettings(adapterId: 'codex', modelId: 'gpt-5');
      await conversations.setRunSettings(
        workspaceId: 'w-1',
        conversationId: created.id,
        runSettings: codex,
      );
      expect(await settings(), codex);

      // The same id in another workspace's file is not this conversation.
      await conversations.setRunSettings(
        workspaceId: 'w-2',
        conversationId: created.id,
        runSettings: null,
      );
      expect(await settings(), codex);

      await conversations.setRunSettings(
        workspaceId: 'w-1',
        conversationId: created.id,
        runSettings: null,
      );
      expect(await settings(), isNull);
    });

    test('the schema refuses half-set settings', () async {
      await expectLater(
        dbs
            .of('w-1')
            .customStatement(
              "UPDATE conversations SET adapter_id = 'claude', model_id = NULL "
              "WHERE id = 'conv-1'",
            ),
        throwsA(isA<SqliteException>()),
      );
      await expectLater(
        dbs
            .of('w-1')
            .customStatement(
              "UPDATE conversations SET skills_json = 'not json' "
              "WHERE id = 'conv-1'",
            ),
        throwsA(isA<SqliteException>()),
      );
    });
  });
}
