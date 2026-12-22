import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_persistence/cc_persistence.dart'
    show DaoConversationRepository;
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';
import 'package:cc_server_core/src/catalog/pr_repo_visibility.dart';
import 'package:cc_server_core/src/catalog/space_repo_access.dart';
import 'package:cc_server_core/src/spaces/run_control_service.dart';
import 'package:cc_server_core/src/spaces/space_control_service.dart';
import 'package:test/test.dart';

import '../helpers/rebac_fixture.dart';

/// The space and run services as an agent's tool reaches them: with only
/// the member the run acts for. The RPC dispatcher is not in front, so the
/// service itself refuses someone who left the workspace, a read-only member
/// on a change, a space the person may not read, a space of another
/// workspace and a deletion the person's role in the space does not carry.
void main() {
  late RebacFixture rebac;
  late _Members members;
  late _Messaging messaging;
  late _Dispatch dispatch;
  late SpaceControlService spaces;
  late RunControlService runs;

  setUp(() async {
    members = _Members({
      'ada': WorkspaceRole.member,
      'vera': WorkspaceRole.viewer,
      'olga': WorkspaceRole.admin,
    });
    messaging = _Messaging({
      'open': 'ws-1',
      'private': 'ws-1',
      'elsewhere': 'ws-2',
    });
    dispatch = _Dispatch();
    rebac = await RebacFixture.open(
      members: members,
      workspaceIds: const ['ws-1', 'ws-2'],
    );
    addTearDown(rebac.close);
    // `open` is every member's; `private` has no grant at all.
    await rebac.openSpace('ws-1', 'open');
    await rebac.openSpace('ws-2', 'elsewhere');

    final access = SpaceRepoAccess(
      dbs: null,
      messaging: messaging,
      workspaces: _Workspaces(),
      members: members,
      forgeRead:
          ({required workspaceId, required userId, required repoId}) async {},
      rebac: rebac.engine,
    );
    final gate = PrDataGate(
      reviewSpaces: const _NoReviewSpaces(),
      resolve: (_, _) async => RepoVisibility.empty,
      watch: (_, _) => const Stream.empty(),
      spaceRead: access,
    );
    Future<WorkspaceRole?> roleOf(String workspaceId, String userId) async =>
        workspaceId == 'ws-1' ? members.roles[userId] : null;
    spaces = SpaceControlService(
      messaging: messaging,
      spaceData: gate,
      spaceRepoAccess: access,
      rebac: rebac.engine,
      rebacRepository: rebac.tuples,
      roleOf: roleOf,
    );
    runs = RunControlService(
      runLogs: _RunLogs({
        'run-open': _run('run-open', space: 'open'),
        'run-private': _run('run-private', space: 'private'),
      }),
      spaceData: gate,
      dispatch: () => dispatch,
      roleOf: roleOf,
    );
  });

  Future<void> rename(String user, String space) => spaces.renameSpace(
    workspaceId: 'ws-1',
    userId: user,
    spaceId: space,
    name: 'Renamed',
  );

  group('spaces', () {
    test('a member changes a space they may post in', () async {
      await rename('ada', 'open');
      expect(messaging.renamed, {'open': 'Renamed'});
    });

    test('a read-only member reads and changes nothing', () async {
      final space = await spaces.readableSpace(
        workspaceId: 'ws-1',
        userId: 'vera',
        spaceId: 'open',
      );
      expect(space.id, 'open');
      await expectLater(rename('vera', 'open'), throwsA(isA<AuthException>()));
      expect(messaging.renamed, isEmpty);
    });

    test('someone who left the workspace neither reads nor changes', () async {
      members.roles.remove('ada');
      await expectLater(
        spaces.readableSpace(
          workspaceId: 'ws-1',
          userId: 'ada',
          spaceId: 'open',
        ),
        throwsA(isA<AuthException>()),
      );
      await expectLater(rename('ada', 'open'), throwsA(isA<AuthException>()));
      expect(messaging.renamed, isEmpty);
    });

    test('a space nobody shared with the person stays closed', () async {
      await expectLater(
        spaces.readableSpace(
          workspaceId: 'ws-1',
          userId: 'ada',
          spaceId: 'private',
        ),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        rename('ada', 'private'),
        throwsA(isA<AuthException>()),
      );
      expect(messaging.renamed, isEmpty);
    });

    test('a space of another workspace is refused by id', () async {
      await expectLater(
        rename('ada', 'elsewhere'),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      await expectLater(
        spaces.deleteSpace(
          workspaceId: 'ws-1',
          userId: 'olga',
          spaceId: 'elsewhere',
        ),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      expect(messaging.renamed, isEmpty);
      expect(messaging.deleted, isEmpty);
    });

    test('posting in a space is not deleting it', () async {
      await expectLater(
        spaces.deleteSpace(workspaceId: 'ws-1', userId: 'ada', spaceId: 'open'),
        throwsA(isA<AuthException>()),
      );
      expect(messaging.deleted, isEmpty);
    });
  });

  group('runs', () {
    Future<void> stop(String user, String run) =>
        runs.stop(workspaceId: 'ws-1', userId: user, runId: run);

    test('a member stops a run in a space they may read', () async {
      await stop('ada', 'run-open');
      expect(dispatch.stopped, ['run-open']);
    });

    test('a read-only member stops nothing', () async {
      await expectLater(
        stop('vera', 'run-open'),
        throwsA(isA<AuthException>()),
      );
      expect(dispatch.stopped, isEmpty);
    });

    test('someone who left the workspace stops and reads nothing', () async {
      members.roles.remove('ada');
      await expectLater(stop('ada', 'run-open'), throwsA(isA<AuthException>()));
      await expectLater(
        runs.readableRun(workspaceId: 'ws-1', userId: 'ada', runId: 'run-open'),
        throwsA(isA<AuthException>()),
      );
      expect(dispatch.stopped, isEmpty);
    });

    test('a run in a space the person may not read is not theirs', () async {
      await expectLater(
        stop('ada', 'run-private'),
        throwsA(isA<AuthException>()),
      );
      expect(dispatch.stopped, isEmpty);
    });

    test('a run id of no run in this workspace is refused', () async {
      await expectLater(
        stop('ada', 'run-unknown'),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      expect(dispatch.stopped, isEmpty);
    });
  });

  // The one chokepoint the op (`conversation.*`) and the agent's tools
  // share, over the real conversation store.
  group('conversation trees', () {
    late _Trees trees;
    late SpaceControlService withConversations;

    setUp(() async {
      final db = rebac.dbs.of('ws-1');
      await db.customStatement(
        "INSERT INTO spaces (id, name, workspace_id) VALUES ('open', 'open', "
        "'ws-1')",
      );
      await db.customStatement(
        'INSERT INTO conversations (id, space_id, workspace_id, title) '
        "VALUES ('c-root', 'open', 'ws-1', 'Root')",
      );
      for (final (id, title, key) in [
        ('c-kid', 'Straße', 'strasse'),
        ('c-other', 'Other', 'other'),
      ]) {
        await db.customStatement(
          'INSERT INTO conversations (id, space_id, workspace_id, title, '
          'parent_conversation_id, spawn_depth, sub_agent_state, task, '
          "title_key) VALUES (?, 'open', 'ws-1', ?, 'c-root', 1, 'idle', "
          "'Look.', ?)",
          [id, title, key],
        );
      }
      trees = _Trees();
      withConversations = SpaceControlService(
        messaging: messaging,
        spaceData: PrDataGate(
          reviewSpaces: const _NoReviewSpaces(),
          resolve: (_, _) async => RepoVisibility.empty,
          watch: (_, _) => const Stream.empty(),
          spaceRead: SpaceRepoAccess(
            dbs: null,
            messaging: messaging,
            workspaces: _Workspaces(),
            members: members,
            forgeRead:
                ({
                  required workspaceId,
                  required userId,
                  required repoId,
                }) async {},
            rebac: rebac.engine,
          ),
        ),
        spaceRepoAccess: SpaceRepoAccess(
          dbs: null,
          messaging: messaging,
          workspaces: _Workspaces(),
          members: members,
          forgeRead:
              ({
                required workspaceId,
                required userId,
                required repoId,
              }) async {},
          rebac: rebac.engine,
        ),
        rebac: rebac.engine,
        rebacRepository: rebac.tuples,
        conversations: DaoConversationRepository(rebac.dbs),
        roleOf: (ws, user) async => members.roles[user],
      )..trees = trees;
    });

    Matcher refusedAs(String kind) =>
        throwsA(isA<AppException>().having((e) => e.code, 'kind', kind));

    Future<Conversation> read(String id) async =>
        (await DaoConversationRepository(
          rebac.dbs,
        ).getById(workspaceId: 'ws-1', conversationId: id))!;

    test('a root is archived and reopened with its tree, through the run '
        'stopper; a child alone is refused', () async {
      await withConversations.setConversationArchived(
        workspaceId: 'ws-1',
        userId: 'ada',
        conversationId: 'c-root',
        archived: true,
      );
      await withConversations.setConversationArchived(
        workspaceId: 'ws-1',
        userId: 'ada',
        conversationId: 'c-root',
        archived: false,
      );
      expect(trees.calls, ['c-root archive', 'c-root reopen']);
      await expectLater(
        withConversations.setConversationArchived(
          workspaceId: 'ws-1',
          userId: 'ada',
          conversationId: 'c-kid',
          archived: true,
        ),
        refusedAs(ChildConversationRefusedException.childArchiveKind),
      );
      expect(trees.calls, hasLength(2));
    });

    test(
      'without a run stopper the rows of the whole tree go and come back',
      () async {
        withConversations.trees = null;
        await withConversations.setConversationArchived(
          workspaceId: 'ws-1',
          userId: 'ada',
          conversationId: 'c-root',
          archived: true,
        );
        for (final id in ['c-root', 'c-kid', 'c-other']) {
          expect((await read(id)).isArchived, isTrue, reason: id);
        }
      },
    );

    test("a child's mode does not change", () async {
      await expectLater(
        withConversations.setConversationMode(
          workspaceId: 'ws-1',
          userId: 'ada',
          conversationId: 'c-kid',
          mode: Mode.plan,
        ),
        refusedAs(ChildConversationRefusedException.childModeKind),
      );
      expect((await read('c-kid')).mode, Mode.chat);
    });

    test("a child's rename follows a spawn's title rules", () async {
      Future<void> rename(String title) => withConversations.renameConversation(
        workspaceId: 'ws-1',
        userId: 'ada',
        conversationId: 'c-other',
        title: title,
      );
      await expectLater(
        rename('STRASSE'),
        refusedAs(AgentBusRefusal.titleTakenKind),
      );
      await expectLater(
        rename('parent'),
        refusedAs(AgentBusRefusal.titleInvalidKind),
      );
      await rename('  Fresh   look ');
      expect((await read('c-other')).title, 'Fresh look');
      // Its own title in another spelling is no clash.
      await rename('FRESH LOOK');
      expect((await read('c-other')).title, 'FRESH LOOK');
    });

    test('a list of roots only leaves the children out', () async {
      final all = await withConversations.listConversations(
        workspaceId: 'ws-1',
        userId: 'ada',
        spaceId: 'open',
        rootsOnly: false,
      );
      final roots = await withConversations.listConversations(
        workspaceId: 'ws-1',
        userId: 'ada',
        spaceId: 'open',
        rootsOnly: true,
      );
      expect(
        all.map((c) => c.id),
        unorderedEquals(['c-root', 'c-kid', 'c-other']),
      );
      expect(roots.map((c) => c.id), ['c-root']);
    });

    test("a space's archive carries every open tree through the chokepoint; "
        'its restore reopens those, never a tree archived before it', () async {
      final db = rebac.dbs.of('ws-1');
      await db.customStatement(
        'INSERT INTO conversations (id, space_id, workspace_id, title) '
        "VALUES ('c-old', 'open', 'ws-1', 'Old')",
      );
      final repo = DaoConversationRepository(rebac.dbs);
      await repo.archiveTree(workspaceId: 'ws-1', rootConversationId: 'c-old');
      await db.customStatement(
        'UPDATE conversations SET archived_at = archived_at - 3600 '
        "WHERE id = 'c-old'",
      );
      Future<void> archive(bool archived) => withConversations.setSpaceArchived(
        workspaceId: 'ws-1',
        userId: 'ada',
        spaceId: 'open',
        archived: archived,
      );

      // Every root goes through the chokepoint, one archived before too
      // (its mark stays; a run an earlier archive left is stopped).
      await archive(true);
      expect(
        trees.calls,
        unorderedEquals([
          'c-root archive with space',
          'c-old archive with space',
        ]),
      );
      await archive(false);
      expect(trees.calls, hasLength(2));

      // Over the real rows: the tree goes and comes back, the old one stays.
      withConversations.trees = _RepoTrees(repo);
      await archive(true);
      for (final id in ['c-root', 'c-kid', 'c-other', 'c-old']) {
        expect((await read(id)).isArchived, isTrue, reason: id);
      }
      await archive(false);
      for (final id in ['c-root', 'c-kid', 'c-other']) {
        expect((await read(id)).isArchived, isFalse, reason: id);
      }
      expect((await read('c-old')).isArchived, isTrue);
    });

    test('a space archived twice reopens on restore every tree its first '
        'archive took, never one archived before it', () async {
      final db = rebac.dbs.of('ws-1');
      await db.customStatement(
        'INSERT INTO conversations (id, space_id, workspace_id, title) '
        "VALUES ('c-old', 'open', 'ws-1', 'Old')",
      );
      final repo = DaoConversationRepository(rebac.dbs);
      await repo.archiveTree(workspaceId: 'ws-1', rootConversationId: 'c-old');
      await db.customStatement(
        'UPDATE conversations SET archived_at = archived_at - 3600 '
        "WHERE id = 'c-old'",
      );
      withConversations.trees = _RepoTrees(repo);
      Future<void> archive(bool archived) => withConversations.setSpaceArchived(
        workspaceId: 'ws-1',
        userId: 'ada',
        spaceId: 'open',
        archived: archived,
      );

      await archive(true);
      final first = messaging.archivedAt['open'];
      await Future<void>.delayed(const Duration(milliseconds: 1100));
      await archive(true);
      expect(messaging.archivedAt['open'], first);

      await archive(false);
      for (final id in ['c-root', 'c-kid', 'c-other']) {
        expect((await read(id)).isArchived, isFalse, reason: id);
      }
      expect((await read('c-old')).isArchived, isTrue);
      expect(messaging.archivedAt, isEmpty);
    });

    test("a space's restore reopens the trees its archive marked, never one "
        'a person archived in the same second before it, nor one archived '
        'while it was archived', () async {
      final db = rebac.dbs.of('ws-1');
      final repo = DaoConversationRepository(rebac.dbs);
      withConversations.trees = _RepoTrees(repo);
      // A person's archive, the same second as the space's (no time apart).
      await db.customStatement(
        'INSERT INTO conversations (id, space_id, workspace_id, title) '
        "VALUES ('c-mine', 'open', 'ws-1', 'Mine')",
      );
      await repo.archiveTree(workspaceId: 'ws-1', rootConversationId: 'c-mine');
      Future<void> archive(bool archived) => withConversations.setSpaceArchived(
        workspaceId: 'ws-1',
        userId: 'ada',
        spaceId: 'open',
        archived: archived,
      );
      await archive(true);
      expect((await read('c-root')).archivedWithSpace, isTrue);
      expect((await read('c-kid')).archivedWithSpace, isTrue);
      expect((await read('c-mine')).archivedWithSpace, isFalse);

      // A tree the archive did not take (made since), archived by a person.
      await db.customStatement(
        'INSERT INTO conversations (id, space_id, workspace_id, title) '
        "VALUES ('c-late', 'open', 'ws-1', 'Late')",
      );
      await repo.archiveTree(workspaceId: 'ws-1', rootConversationId: 'c-late');

      await archive(false);
      for (final id in ['c-root', 'c-kid', 'c-other']) {
        expect((await read(id)).isArchived, isFalse, reason: id);
        expect((await read(id)).archivedWithSpace, isFalse, reason: id);
      }
      expect((await read('c-mine')).isArchived, isTrue);
      expect((await read('c-late')).isArchived, isTrue);
    });

    test('a restore whose reopen failed keeps the space archived, and the '
        'retried restore reopens the trees', () async {
      final repoTrees = _RepoTrees(DaoConversationRepository(rebac.dbs));
      withConversations.trees = repoTrees;
      Future<void> archive(bool archived) => withConversations.setSpaceArchived(
        workspaceId: 'ws-1',
        userId: 'ada',
        spaceId: 'open',
        archived: archived,
      );
      await archive(true);
      expect((await read('c-root')).isArchived, isTrue);

      repoTrees.failReopen = true;
      await expectLater(archive(false), throwsA(isA<StateError>()));
      expect(messaging.archivedAt, contains('open'));
      expect((await read('c-root')).isArchived, isTrue);

      repoTrees.failReopen = false;
      await archive(false);
      for (final id in ['c-root', 'c-kid', 'c-other']) {
        expect((await read(id)).isArchived, isFalse, reason: id);
      }
      expect(messaging.archivedAt, isEmpty);
    });

    test('a tree of an archived space reopens only with the space '
        '(space_archived)', () async {
      withConversations.trees = _RepoTrees(
        DaoConversationRepository(rebac.dbs),
      );
      await withConversations.setSpaceArchived(
        workspaceId: 'ws-1',
        userId: 'ada',
        spaceId: 'open',
        archived: true,
      );
      await expectLater(
        withConversations.setConversationArchived(
          workspaceId: 'ws-1',
          userId: 'ada',
          conversationId: 'c-root',
          archived: false,
        ),
        refusedAs('space_archived'),
      );
      expect((await read('c-root')).isArchived, isTrue);
    });

    test(
      "a space's deletion first stops and archives each of its trees",
      () async {
        await withConversations.deleteSpace(
          workspaceId: 'ws-1',
          userId: 'olga',
          spaceId: 'open',
        );
        expect(trees.calls, ['c-root archive with space']);
        expect(messaging.deleted, ['open']);
      },
    );
  });
}

AgentRunLog _run(String id, {required String space}) => AgentRunLog(
  id: id,
  workspaceId: 'ws-1',
  spaceId: space,
  startedAt: DateTime.utc(2026),
  status: RunStatus.running,
);

class _Members implements WorkspaceMembershipRepository {
  _Members(this.roles);

  final Map<String, WorkspaceRole> roles;

  @override
  Future<WorkspaceMember?> getMember(String workspaceId, String userId) async {
    final role = roles[userId];
    return role == null
        ? null
        : WorkspaceMember(
            id: 'm-$userId',
            workspaceId: workspaceId,
            userId: userId,
            role: role,
            joinedAt: DateTime.utc(2026),
          );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Workspaces implements WorkspaceRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Messaging implements MessagingRepository {
  _Messaging(this.workspaceOf);

  final Map<String, String> workspaceOf;
  final renamed = <String, String>{};
  final deleted = <String>[];
  final archivedAt = <String, DateTime>{};

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async =>
      workspaceOf[spaceId] == workspaceId
      ? Space(
          id: spaceId,
          name: spaceId,
          workspaceId: workspaceId,
          archivedAt: archivedAt[spaceId],
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        )
      : null;

  /// Stamped once, as the store does: a repeated archive keeps the time.
  @override
  Future<void> archiveSpace(String workspaceId, String spaceId) async =>
      archivedAt.putIfAbsent(spaceId, DateTime.now);

  @override
  Future<void> unarchiveSpace(String workspaceId, String spaceId) async =>
      archivedAt.remove(spaceId);

  @override
  Future<void> updateSpaceName(
    String workspaceId,
    String spaceId,
    String name,
  ) async => renamed[spaceId] = name;

  @override
  Future<void> deleteSpace(String workspaceId, String spaceId) async =>
      deleted.add(spaceId);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RunLogs implements AgentRunLogRepository {
  _RunLogs(this.logs);

  final Map<String, AgentRunLog> logs;

  @override
  Future<AgentRunLog?> getById(String workspaceId, String id) async => logs[id];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Dispatch implements MessagingPort {
  final stopped = <String>[];

  @override
  Future<void> stopRun(String workspaceId, String runLogId) async =>
      stopped.add(runLogId);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoReviewSpaces implements ReviewSpaceRepository {
  const _NoReviewSpaces();

  @override
  Stream<List<ReviewSpaceAssociation>> watchAllBySpace(
    String workspaceId,
    String spaceId,
  ) => Stream.value(const []);

  @override
  Stream<List<ReviewSpaceAssociation>> watchByWorkspace(String workspaceId) =>
      Stream.value(const []);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The tree archive of the sub-agent service, recorded: the service under
/// test is the space control service.
class _Trees implements SubAgentPort {
  final calls = <String>[];

  @override
  Future<List<String>> setTreeArchived({
    required String workspaceId,
    required String conversationId,
    required bool archived,
    required bool withSpace,
  }) async {
    calls.add(
      '$conversationId ${archived ? 'archive' : 'reopen'}'
      '${withSpace ? ' with space' : ''}',
    );
    return [conversationId];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The tree chokepoint over the real rows; its reopen fails while
/// [failReopen] is set.
class _RepoTrees implements SubAgentPort {
  _RepoTrees(this._repo);

  final DaoConversationRepository _repo;
  bool failReopen = false;

  @override
  Future<List<String>> setTreeArchived({
    required String workspaceId,
    required String conversationId,
    required bool archived,
    required bool withSpace,
  }) {
    if (archived) {
      return withSpace
          ? _repo.archiveTreeWithSpace(
              workspaceId: workspaceId,
              rootConversationId: conversationId,
            )
          : _repo.archiveTree(
              workspaceId: workspaceId,
              rootConversationId: conversationId,
            );
    }
    if (failReopen) {
      throw StateError('reopen failed');
    }
    return _repo.reopenTree(
      workspaceId: workspaceId,
      rootConversationId: conversationId,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
