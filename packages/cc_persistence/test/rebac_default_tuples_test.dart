import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/core/domain/value_objects/agent_visibility.dart';
import 'package:cc_domain/features/mcp/domain/entities/mcp_server_definition.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting.dart';
import 'package:cc_domain/features/teams/domain/entities/team.dart';
import 'package:cc_domain/features/teams/domain/entities/team_member.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/test_database.dart';

/// Default (workspace-wide) tuples are written once, when a row is new, and
/// never written back over a grant somebody narrowed: not by a later save,
/// not by converging the file.
void main() {
  const ws = 'ws1';

  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoRebacRepository rebac;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, ws);
    rebac = DaoRebacRepository(dbs);
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  final now = DateTime.utc(2026, 11, 30, 12);

  Future<List<RebacTuple>> tuplesOf(RebacObject object) =>
      rebac.tuplesForObject(ws, object);

  Set<String> shape(List<RebacTuple> tuples) => {
    for (final t in tuples) '${t.relation} ${t.subject.canonical}',
  };

  Meeting meeting(String id) => Meeting(
    id: id,
    workspaceId: ws,
    title: 'Sync',
    status: MeetingStatus.done,
    createdAt: now,
    updatedAt: now,
    startedAt: now,
  );

  McpServerDefinition mcp(
    String id, {
    String url = 'https://mcp.example.com',
  }) => McpServerDefinition(
    id: id,
    workspaceId: ws,
    name: 'figma',
    transport: McpServerTransport.http,
    url: url,
    createdAt: now,
    updatedAt: now,
  );

  Agent agent(String id, AgentVisibility visibility) => Agent(
    id: id,
    name: id,
    title: 'Bot',
    agentMdPath: '/tmp/$id/AGENTS.md',
    workspaceId: ws,
    skills: AgentSkills(const []),
    visibility: visibility,
    createdAt: now,
  );

  Future<void> write(RebacObject object, String relation, RebacSubject s) =>
      rebac.writeTuple(
        RebacTuple(
          workspaceId: ws,
          object: object,
          relation: relation,
          subject: s,
          createdAt: now,
        ),
      );

  group('DaoMeetingRepository.upsert', () {
    test('a new meeting is open to the workspace; a later save does not '
        'reopen it', () async {
      final meetings = DaoMeetingRepository(dbs);
      await meetings.upsert(meeting('mt-1'));
      expect(shape(await tuplesOf(RebacObject.meeting('mt-1'))), {
        'editor workspace:$ws#member',
      });

      await rebac.deleteTuple(
        ws,
        RebacObject.meeting('mt-1'),
        'editor',
        RebacSubject.workspaceMembers(ws),
      );
      await meetings.upsert(
        meeting('mt-1').copyWith(title: 'Renamed', status: MeetingStatus.done),
      );

      expect(await tuplesOf(RebacObject.meeting('mt-1')), isEmpty);
      expect((await meetings.getById(ws, 'mt-1'))!.title, 'Renamed');
    });
  });

  group('DaoWorkspaceMcpServerRepository.save', () {
    test('the first save grants the workspace; a later save leaves the '
        'grants as they are', () async {
      final servers = DaoWorkspaceMcpServerRepository(dbs);
      await servers.save(mcp('mcp-1'));
      expect(shape(await tuplesOf(RebacObject.mcpServer('mcp-1'))), {
        'owner workspace:$ws#admin',
        'caller workspace:$ws#member',
      });

      await rebac.deleteTuple(
        ws,
        RebacObject.mcpServer('mcp-1'),
        'caller',
        RebacSubject.workspaceMembers(ws),
      );
      await write(
        RebacObject.mcpServer('mcp-1'),
        'owner',
        RebacSubject.user('member-a'),
      );

      await servers.save(mcp('mcp-1', url: 'https://mcp2.example.com'));

      expect(shape(await tuplesOf(RebacObject.mcpServer('mcp-1'))), {
        'owner workspace:$ws#admin',
        'owner user:member-a',
      });
      expect((await servers.get(ws, 'mcp-1'))!.url, 'https://mcp2.example.com');
    });
  });

  group('DaoAgentRepository', () {
    test('an agent with no tuples reads as private, and saving it back does '
        'not share it', () async {
      final agents = DaoAgentRepository(dbs);
      await agents.upsert(agent('agent-1', AgentVisibility.workspace));
      expect(
        shape(await tuplesOf(RebacObject.agent('agent-1'))),
        contains('runner workspace:$ws#member'),
      );

      await rebac.deleteForObject(ws, RebacObject.agent('agent-1'));
      final readBack = await agents.getById(ws, 'agent-1');
      expect(readBack!.visibility, AgentVisibility.private);

      await agents.upsert(readBack);
      final after = shape(await tuplesOf(RebacObject.agent('agent-1')));
      expect(after, isNot(contains('runner workspace:$ws#member')));
      expect(after.where((s) => s.contains('workspace:$ws#member')), isEmpty);
      expect(
        (await agents.getById(ws, 'agent-1'))!.visibility,
        AgentVisibility.private,
      );
    });
  });

  group('TeamRepositoryImpl / TeamDao', () {
    late TeamRepositoryImpl teams;

    setUp(() async {
      teams = TeamRepositoryImpl(dbs);
      final agents = DaoAgentRepository(dbs);
      for (final id in ['a1', 'a2']) {
        await agents.upsert(agent(id, AgentVisibility.workspace));
      }
      await teams.insertTeam(
        Team(
          id: 'team-1',
          workspaceId: ws,
          name: 'Core',
          leaderId: 'a1',
          createdAt: now,
        ),
      );
      await teams.addMember(ws, TeamMember(teamId: 'team-1', agentId: 'a2'));
      await write(
        RebacObject.team('team-1'),
        'manager',
        RebacSubject.user('x'),
      );
      await write(RebacObject.team('team-1'), 'member', RebacSubject.user('y'));
    });

    test('membersOf lists agents only', () async {
      final roster = {
        for (final m in await teams.membersOf(ws, 'team-1')) m.agentId: m.role,
      };
      expect(roster, {
        'a1': TeamMemberRole.leader,
        'a2': TeamMemberRole.member,
      });
      final watched = await teams.watchMembersOf(ws, 'team-1').first;
      expect(watched.map((m) => m.agentId).toSet(), {'a1', 'a2'});
    });

    test('a new leader takes one seat, the old leader stays a member, and '
        'the manager is untouched', () async {
      await teams.updateTeam(
        Team(
          id: 'team-1',
          workspaceId: ws,
          name: 'Core',
          leaderId: 'a2',
          createdAt: now,
        ),
      );

      final tuples = shape(await tuplesOf(RebacObject.team('team-1')));
      expect(tuples, {
        'member agent:a1',
        'leader agent:a2',
        'manager user:x',
        'member user:y',
      });
      final roster = {
        for (final m in await teams.membersOf(ws, 'team-1')) m.agentId: m.role,
      };
      expect(roster, {
        'a1': TeamMemberRole.member,
        'a2': TeamMemberRole.leader,
      });
    });

    test('removeMember never removes a person\'s tuple', () async {
      await teams.removeMember(ws, 'team-1', 'x');
      await teams.removeMember(ws, 'team-1', 'y');
      final tuples = shape(await tuplesOf(RebacObject.team('team-1')));
      expect(tuples, containsAll(<String>['manager user:x', 'member user:y']));

      await teams.removeMember(ws, 'team-1', 'a2');
      expect(
        shape(await tuplesOf(RebacObject.team('team-1'))),
        isNot(contains('member agent:a2')),
      );
    });
  });

  group('MessagingDao.removeParticipant', () {
    test('deletes the participant seat only', () async {
      final messaging = DaoMessagingRepository(dbs);
      final space = await messaging.createSpace(
        ws,
        'Room',
        const [],
        createdByUserId: 'owner-1',
      );
      final obj = RebacObject.space(space.id);
      for (final relation in ['editor', 'viewer', 'participant']) {
        await write(obj, relation, RebacSubject.user('u1'));
      }
      await write(obj, 'participant', RebacSubject.agent('bot'));

      final dao = dbs.of(ws).messagingDao;
      await dao.removeParticipant(space.id, 'owner-1');
      await dao.removeParticipant(space.id, 'u1');
      await dao.removeParticipant(space.id, 'bot');

      final tuples = shape(await tuplesOf(obj));
      expect(tuples, contains('owner user:owner-1'));
      expect(tuples, contains('editor user:u1'));
      expect(tuples, contains('viewer user:u1'));
      expect(tuples, isNot(contains('participant user:u1')));
      expect(tuples, isNot(contains('participant agent:bot')));
    });
  });

  group('convergeSchema', () {
    late DaoMessagingRepository messaging;
    late String ownerOnly;
    late String noTuples;

    setUp(() async {
      messaging = DaoMessagingRepository(dbs);
      ownerOnly = (await messaging.createSpace(
        ws,
        'Owner only',
        const [],
        createdByUserId: 'owner-1',
      )).id;
      noTuples = (await messaging.createSpace(
        ws,
        'No tuples',
        const [],
        createdByUserId: 'owner-1',
      )).id;
      await rebac.deleteTuple(
        ws,
        RebacObject.space(ownerOnly),
        'editor',
        RebacSubject.workspaceMembers(ws),
      );
      await rebac.deleteForObject(ws, RebacObject.space(noTuples));

      await DaoMeetingRepository(dbs).upsert(meeting('mt-1'));
      await rebac.deleteTuple(
        ws,
        RebacObject.meeting('mt-1'),
        'editor',
        RebacSubject.workspaceMembers(ws),
      );

      await DaoWorkspaceMcpServerRepository(dbs).save(mcp('mcp-1'));
      await rebac.deleteTuple(
        ws,
        RebacObject.mcpServer('mcp-1'),
        'caller',
        RebacSubject.workspaceMembers(ws),
      );

      expect(shape(await tuplesOf(RebacObject.space(ownerOnly))), {
        'owner user:owner-1',
      });
      expect(await tuplesOf(RebacObject.space(noTuples)), isEmpty);
      expect(await tuplesOf(RebacObject.meeting('mt-1')), isEmpty);
      expect(shape(await tuplesOf(RebacObject.mcpServer('mcp-1'))), {
        'owner workspace:$ws#admin',
      });
    });

    test('on a current file is not a re-grant', () async {
      final db = dbs.of(ws);
      expect(
        (await db.customSelect('PRAGMA user_version').getSingle()).read<int>(
          'user_version',
        ),
        greaterThanOrEqualTo(44),
      );

      await db.convergeSchema();
      expect(db.lastConvergeReport, isNotNull);

      expect(shape(await tuplesOf(RebacObject.space(ownerOnly))), {
        'owner user:owner-1',
      });
      expect(await tuplesOf(RebacObject.space(noTuples)), isEmpty);
      expect(await tuplesOf(RebacObject.meeting('mt-1')), isEmpty);
      expect(shape(await tuplesOf(RebacObject.mcpServer('mcp-1'))), {
        'owner workspace:$ws#admin',
      });
      // The rows themselves are kept.
      expect(await messaging.getSpaceById(ws, ownerOnly), isNotNull);
      expect(await messaging.getSpaceById(ws, noTuples), isNotNull);
    });

    test('on a file from before tuples (control) does write the '
        'defaults', () async {
      // The same rows in a file claiming a pre-tuple version: the fills run,
      // which shows the current-file test above would catch a converge that
      // re-grants.
      final db = dbs.of(ws);
      await db.customStatement('PRAGMA user_version = 43');

      await db.convergeSchema();

      expect(
        shape(await tuplesOf(RebacObject.space(noTuples))),
        contains('editor workspace:$ws#member'),
      );
      expect(
        shape(await tuplesOf(RebacObject.meeting('mt-1'))),
        contains('editor workspace:$ws#member'),
      );
      expect(
        shape(await tuplesOf(RebacObject.mcpServer('mcp-1'))),
        contains('caller workspace:$ws#member'),
      );
    });
  });
}
