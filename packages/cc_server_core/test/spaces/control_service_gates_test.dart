import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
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
      agents: _Agents(),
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
}

AgentRunLog _run(String id, {required String space}) => AgentRunLog(
  id: id,
  agentId: 'agent-1',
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

class _Agents implements AgentRepository {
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

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async =>
      workspaceOf[spaceId] == workspaceId
      ? Space(
          id: spaceId,
          name: spaceId,
          workspaceId: workspaceId,
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        )
      : null;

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
