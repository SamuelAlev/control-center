import 'dart:async';
import 'dart:io';

import 'package:cc_domain/cc_domain.dart'
    show AuthException, ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/core/domain/value_objects/agent_visibility.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/calendar/domain/entities/calendar_event.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_action_item.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_decision.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_segment.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show CcPaths, WorkspaceFilesystemService;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/agents/agent_create_rpc.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:cc_server_core/src/catalog/meeting_ops.dart';
import 'package:cc_server_core/src/catalog/meeting_wire.dart';
import 'package:cc_server_core/src/catalog/rebac_ops.dart';
import 'package:cc_server_core/src/catalog/space_repo_access.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';

void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late Directory tempDir;
  late DomainEventBus eventBus;
  late DaoRebacRepository rebacRepo;
  late DaoWorkspaceMembershipRepository members;
  late DaoAgentRepository agents;
  late DaoMessagingRepository messaging;
  late DaoMeetingRepository meetings;
  late DaoCalendarRepository calendar;
  late DaoRepoRepository repos;
  late DaoWorkspaceRepository workspaces;
  late RebacEngine rebac;
  late SpaceRepoAccess spaceAccess;
  late Map<String, RepoOp> ops;
  late Map<String, WatchQuery> watches;

  const wsId = 'ws1';

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('cc_rebac_unified_test_');
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, wsId);
    eventBus = DomainEventBus();
    rebacRepo = DaoRebacRepository(dbs);
    members = DaoWorkspaceMembershipRepository(dbs);
    agents = DaoAgentRepository(dbs);
    messaging = DaoMessagingRepository(dbs);
    meetings = DaoMeetingRepository(dbs);
    calendar = DaoCalendarRepository(dbs);
    repos = DaoRepoRepository(dbs);
    workspaces = DaoWorkspaceRepository(global.workspaceRegistryDao, dbs);

    final now = DateTime.now().toUtc();
    for (final (userId, role) in [
      ('owner-u', WorkspaceRole.owner),
      ('member-a', WorkspaceRole.member),
      ('member-b', WorkspaceRole.member),
    ]) {
      await members.upsert(
        WorkspaceMember(
          id: 'm-$userId',
          workspaceId: wsId,
          userId: userId,
          role: role,
          joinedAt: now,
        ),
      );
    }

    rebac = RebacEngine(
      repository: rebacRepo,
      membership: ServerRebacMembershipLookup(
        members: members,
        agents: agents,
        teams: TeamRepositoryImpl(dbs),
      ),
    );
    spaceAccess = SpaceRepoAccess(
      dbs: dbs,
      messaging: messaging,
      workspaces: workspaces,
      members: members,
      forgeRead: ({required workspaceId, required userId, required repoId}) async {},
      rebac: rebac,
    );

    final docRepo = DaoDocumentRepository(dbs);
    ops = {
      for (final op in buildRebacOps(
        rebac: rebac,
        rebacRepository: rebacRepo,
        documentRepository: docRepo,
        eventBus: eventBus,
      ))
        op.name: op,
      for (final op in buildMeetingOps(
        meetingRepository: meetings,
        rebac: rebac,
        rebacRepository: rebacRepo,
      ))
        op.name: op,
      for (final op in buildAgentCreateOps(
        agentRepository: agents,
        filesystem: WorkspaceFilesystemService(CcPaths(tempDir.path)),
        rebacRepository: rebacRepo,
      ))
        op.name: op,
    };
    watches = {
      for (final w in buildRebacWatches(
        rebac: rebac,
        rebacRepository: rebacRepo,
        documentRepository: docRepo,
      ))
        w.name: w,
    };
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  Future<Map<String, dynamic>> callOp(
    String name,
    String userId,
    Map<String, dynamic> args,
  ) async {
    final res = await ops[name]!.handler(
      RepoOpContext(
        args: {'workspace_id': wsId, ...args},
        workspaceId: wsId,
        deviceId: 'dev-1',
        userId: userId,
      ),
    );
    return (res as Map).cast<String, dynamic>();
  }

  test('private space denies non-members via SpaceRepoAccess until granted', () async {
    final space = await messaging.createSpace(
      wsId,
      'Secret Room',
      const [],
      createdByUserId: 'member-a',
    );
    // Simulate `is_private: true` dropping workspace#member default editor.
    await rebacRepo.deleteTuple(
      wsId,
      RebacObject.space(space.id),
      'editor',
      RebacSubject.workspaceMembers(wsId),
    );

    // Owner member-a can view and post; member-b is denied.
    await spaceAccess.require(wsId, 'member-a', space.id);
    await spaceAccess.requireWrite(wsId, 'member-a', space.id);
    expect(await spaceAccess.unreadable(wsId, 'member-b'), contains(space.id));
    await expectLater(
      spaceAccess.require(wsId, 'member-b', space.id),
      throwsA(isA<AuthException>()),
    );

    // Watch streams initial grants and updates live on grant/revoke.
    final grantSnapshots = <Map<String, Object?>>[];
    final sub = watches['rebac.watchGrants']!
        .handler(
          WatchQueryContext(
            args: {
              'workspace_id': wsId,
              'object_type': 'space',
              'object_id': space.id,
            },
            workspaceId: wsId,
            deviceId: 'dev-1',
            userId: 'member-a',
          ),
        )
        .listen(grantSnapshots.add);
    await Future<void>.delayed(const Duration(milliseconds: 50));

    // Grant viewer to member-b -> can view, cannot post yet.
    await callOp('rebac.grant', 'member-a', {
      'object_type': 'space',
      'object_id': space.id,
      'relation': 'viewer',
      'subject': 'user:member-b',
    });
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(
      await spaceAccess.unreadable(wsId, 'member-b'),
      isNot(contains(space.id)),
    );
    await spaceAccess.require(wsId, 'member-b', space.id);
    await expectLater(
      spaceAccess.requireWrite(wsId, 'member-b', space.id),
      throwsA(isA<AuthException>()),
    );

    // Upgrade to participant -> can post.
    await callOp('rebac.grant', 'member-a', {
      'object_type': 'space',
      'object_id': space.id,
      'relation': 'participant',
      'subject': 'user:member-b',
    });
    await spaceAccess.requireWrite(wsId, 'member-b', space.id);

    final grantsRes = await callOp('rebac.listGrants', 'member-a', {
      'object_type': 'space',
      'object_id': space.id,
    });
    final grants = (grantsRes['grants'] as List).cast<Map<Object?, Object?>>();
    expect(grants.length, greaterThanOrEqualTo(2));
    expect(grantSnapshots.length, greaterThanOrEqualTo(2));
    await sub.cancel();
  });

  test('private agent restricts view & manage until granted via rebac.grant', () async {
    final created = await callOp('agents.create', 'member-a', {
      'name': 'PrivBot',
      'title': 'Private Engineer',
      'visibility': 'private',
    });
    final agentId = (created['agent'] as Map)['id'] as String;

    // Creator can view and manage; member-b cannot view; owner-u (admin) can.
    expect(
      (await callOp('rebac.check', 'member-a', {
        'object_type': 'agent',
        'object_id': agentId,
        'permission': 'manage',
      }))['allowed'],
      isTrue,
    );
    expect(
      (await callOp('rebac.check', 'member-b', {
        'object_type': 'agent',
        'object_id': agentId,
        'permission': 'view',
      }))['allowed'],
      isFalse,
    );
    expect(
      (await callOp('rebac.check', 'owner-u', {
        'object_type': 'agent',
        'object_id': agentId,
        'permission': 'view',
      }))['allowed'],
      isTrue,
    );

    // Grant viewer to member-b -> can view, still cannot manage.
    await callOp('rebac.grant', 'member-a', {
      'object_type': 'agent',
      'object_id': agentId,
      'relation': 'viewer',
      'subject': 'user:member-b',
    });
    expect(
      (await callOp('rebac.check', 'member-b', {
        'object_type': 'agent',
        'object_id': agentId,
        'permission': 'view',
      }))['allowed'],
      isTrue,
    );
    expect(
      (await callOp('rebac.check', 'member-b', {
        'object_type': 'agent',
        'object_id': agentId,
        'permission': 'manage',
      }))['allowed'],
      isFalse,
    );

    // Direct private agent via repository honors visibility tuples too.
    final now = DateTime.now().toUtc();
    await agents.upsert(
      Agent(
        id: 'agent-direct',
        name: 'DirectBot',
        title: 'Bot',
        agentMdPath: '${tempDir.path}/direct/AGENTS.md',
        workspaceId: wsId,
        skills: AgentSkills(const []),
        visibility: AgentVisibility.private,
        createdAt: now,
      ),
    );
    expect(
      await rebac.check(
        wsId,
        RebacSubject.user('member-b'),
        RebacObject.agent('agent-direct'),
        'view',
      ),
      isFalse,
    );
  });

  test('repository grants are refused on the generic path', () async {
    final now = DateTime.now().toUtc();
    await repos.upsert(
      wsId,
      Repo(
        id: 'repo-1',
        name: 'core',
        path: tempDir.path,
        remoteOwner: 'org',
        remoteName: 'core',
        createdAt: now,
        updatedAt: now,
      ),
    );

    // `members.setRepoGrant` is the one door (it checks the link and the
    // member, and tells the open lists): not even an owner writes a
    // repository tuple here, in any subject shape.
    for (final (user, subject) in [
      ('member-a', 'user:member-a'),
      ('owner-u', 'user:member-a'),
      ('owner-u', 'workspace:$wsId#member'),
    ]) {
      await expectLater(
        callOp('rebac.grant', user, {
          'object_type': 'repo',
          'object_id': 'repo-1',
          'relation': 'write',
          'subject': subject,
        }),
        throwsA(anyOf(isA<ValidationException>(), isA<AuthException>())),
      );
    }
    await expectLater(
      callOp('rebac.revoke', 'owner-u', {
        'object_type': 'repo',
        'object_id': 'repo-1',
        'subject': 'user:member-a',
      }),
      throwsA(isA<ValidationException>()),
    );
    expect(await rebacRepo.tuplesForObject(wsId, RebacObject.repo('repo-1')),
        isEmpty);

    // Who holds a repository is not every member's to list.
    await expectLater(
      callOp('rebac.listGrants', 'member-a', {
        'object_type': 'repo',
        'object_id': 'repo-1',
      }),
      throwsA(isA<AuthException>()),
    );
  });

  test('a grant is only taken in a shape its feature enforces', () async {
    // Memory access is read per agent role; a person's tuple would be listed
    // and never applied.
    await expectLater(
      callOp('rebac.grant', 'owner-u', {
        'object_type': 'memory_domain',
        'object_id': 'ops',
        'relation': 'reader',
        'subject': 'user:member-a',
      }),
      throwsA(isA<ValidationException>()),
    );
    // A team is made of agents: a whole-workspace seat would hand every
    // member whatever is shared with the team.
    await expectLater(
      callOp('rebac.grant', 'owner-u', {
        'object_type': 'team',
        'object_id': 'team-1',
        'relation': 'member',
        'subject': 'workspace:$wsId#member',
      }),
      throwsA(isA<ValidationException>()),
    );
    // An admin cannot hand themselves someone's calendar.
    await calendar.upsertAccount(
      const CalendarAccount(
        id: 'cal-9',
        workspaceId: wsId,
        userId: 'member-a',
        providerId: 'google',
        accountEmail: 'a@example.com',
      ),
    );
    await expectLater(
      callOp('rebac.grant', 'owner-u', {
        'object_type': 'calendar_account',
        'object_id': 'cal-9',
        'relation': 'viewer',
        'subject': 'user:owner-u',
      }),
      throwsA(isA<AuthException>()),
    );
  });

  test('meetings and calendar accounts enforce ReBAC permissions', () async {
    final now = DateTime.now().toUtc();
    await meetings.upsert(
      Meeting(
        id: 'mt-1',
        workspaceId: wsId,
        title: 'Private Sync',
        status: MeetingStatus.done,
        createdAt: now,
        updatedAt: now,
        startedAt: now,
      ),
    );
    // Restrict mt-1 to owner-u only.
    await rebacRepo.deleteTuple(
      wsId,
      RebacObject.meeting('mt-1'),
      'editor',
      RebacSubject.workspaceMembers(wsId),
    );
    await rebacRepo.writeTuple(
      RebacTuple(
        workspaceId: wsId,
        object: RebacObject.meeting('mt-1'),
        relation: 'owner',
        subject: RebacSubject.user('owner-u'),
        createdAt: now,
      ),
    );

    // member-b sees nothing and cannot edit.
    final listBefore = await callOp('meeting.getByWorkspace', 'member-b', {});
    expect(listBefore['meetings'], isEmpty);
    await expectLater(
      callOp('meeting.updateTitle', 'member-b', {
        'meeting_id': 'mt-1',
        'title': 'Hijack',
      }),
      throwsA(isA<AuthException>()),
    );

    // Grant viewer -> appears in list, edit still denied.
    await callOp('rebac.grant', 'owner-u', {
      'object_type': 'meeting',
      'object_id': 'mt-1',
      'relation': 'viewer',
      'subject': 'user:member-b',
    });
    final listAfter = await callOp('meeting.getByWorkspace', 'member-b', {});
    expect(listAfter['meetings'], hasLength(1));
    await expectLater(
      callOp('meeting.updateTitle', 'member-b', {
        'meeting_id': 'mt-1',
        'title': 'Hijack',
      }),
      throwsA(isA<AuthException>()),
    );

    // Calendar account seeded via upsert gives owner-u owner access.
    await calendar.upsertAccount(
      const CalendarAccount(
        id: 'cal-1',
        workspaceId: wsId,
        userId: 'owner-u',
        providerId: 'google',
        accountEmail: 'owner@example.com',
      ),
    );
    expect(
      (await callOp('rebac.check', 'member-b', {
        'object_type': 'calendar_account',
        'object_id': 'cal-1',
        'permission': 'view',
      }))['allowed'],
      isFalse,
    );
    await callOp('rebac.grant', 'owner-u', {
      'object_type': 'calendar_account',
      'object_id': 'cal-1',
      'relation': 'viewer',
      'subject': 'user:member-b',
    });
    expect(
      (await callOp('rebac.check', 'member-b', {
        'object_type': 'calendar_account',
        'object_id': 'cal-1',
        'permission': 'view',
      }))['allowed'],
      isTrue,
    );
    expect(
      (await callOp('rebac.check', 'member-b', {
        'object_type': 'calendar_account',
        'object_id': 'cal-1',
        'permission': 'write',
      }))['allowed'],
      isFalse,
    );
  });

  test('meeting items are judged by their meeting\'s access', () async {
    final now = DateTime.now().toUtc();
    await meetings.upsert(
      Meeting(
        id: 'mt-1',
        workspaceId: wsId,
        title: 'Private Sync',
        status: MeetingStatus.done,
        createdAt: now,
        updatedAt: now,
        startedAt: now,
      ),
    );
    await rebacRepo.deleteTuple(
      wsId,
      RebacObject.meeting('mt-1'),
      'editor',
      RebacSubject.workspaceMembers(wsId),
    );
    await rebacRepo.writeTuple(
      RebacTuple(
        workspaceId: wsId,
        object: RebacObject.meeting('mt-1'),
        relation: 'owner',
        subject: RebacSubject.user('owner-u'),
        createdAt: now,
      ),
    );
    await meetings.appendSegment(
      MeetingSegment(
        id: 'seg-1',
        meetingId: 'mt-1',
        workspaceId: wsId,
        speaker: MeetingSpeaker.them,
        text: 'hello',
        startMs: 0,
        endMs: 1000,
        createdAt: now,
      ),
    );
    await meetings.addActionItem(
      MeetingActionItem(
        id: 'ai-1',
        meetingId: 'mt-1',
        workspaceId: wsId,
        content: 'ship it',
        createdAt: now,
      ),
    );
    await meetings.addDecision(
      MeetingDecision(
        id: 'dec-1',
        meetingId: 'mt-1',
        workspaceId: wsId,
        content: 'we ship',
        createdAt: now,
      ),
    );
    Map<String, dynamic> decision(String id) => meetingDecisionToWire(
      MeetingDecision(
        id: id,
        meetingId: 'mt-1',
        workspaceId: wsId,
        content: 'added',
        createdAt: now,
      ),
    );

    final denied = <(String, Map<String, dynamic>)>[
      ('meeting.setSegmentSpeakerName', {'segment_id': 'seg-1', 'name': 'X'}),
      ('meeting.updateActionItem', {'id': 'ai-1', 'content': 'hijack'}),
      ('meeting.setActionItemDone', {'id': 'ai-1', 'done': true}),
      ('meeting.deleteActionItem', {'id': 'ai-1'}),
      ('meeting.addDecision', {'decision': decision('dec-b')}),
      ('meeting.updateDecision', {'id': 'dec-1', 'content': 'hijack'}),
      ('meeting.deleteDecision', {'id': 'dec-1'}),
    ];
    for (final (op, args) in denied) {
      await expectLater(
        callOp(op, 'member-b', args),
        throwsA(isA<AuthException>()),
        reason: op,
      );
    }
    final segments = await meetings.getSegments(wsId, 'mt-1');
    expect(segments.single.speakerNameOverride, isNull);
    final items = await meetings.watchActionItems(wsId, 'mt-1').first;
    expect(items.single.content, 'ship it');
    expect(items.single.done, isFalse);
    final decisions = await meetings.watchDecisions(wsId, 'mt-1').first;
    expect(decisions.map((d) => (d.id, d.content)), [('dec-1', 'we ship')]);

    // An unknown item id is refused the same way, for anyone.
    for (final user in ['member-b', 'owner-u']) {
      for (final (op, args) in <(String, Map<String, dynamic>)>[
        ('meeting.setSegmentSpeakerName', {'segment_id': 'nope'}),
        ('meeting.updateActionItem', {'id': 'nope', 'content': 'x'}),
        ('meeting.setActionItemDone', {'id': 'nope', 'done': true}),
        ('meeting.deleteActionItem', {'id': 'nope'}),
        ('meeting.updateDecision', {'id': 'nope', 'content': 'x'}),
        ('meeting.deleteDecision', {'id': 'nope'}),
      ]) {
        await expectLater(
          callOp(op, user, args),
          throwsA(isA<AuthException>()),
          reason: '$op by $user',
        );
      }
    }

    // The meeting's owner can do all of it.
    await callOp('meeting.setSegmentSpeakerName', 'owner-u', {
      'segment_id': 'seg-1',
      'name': 'Ada',
    });
    await callOp('meeting.updateActionItem', 'owner-u', {
      'id': 'ai-1',
      'content': 'ship it today',
    });
    await callOp('meeting.setActionItemDone', 'owner-u', {
      'id': 'ai-1',
      'done': true,
    });
    await callOp('meeting.addDecision', 'owner-u', {
      'decision': decision('dec-u'),
    });
    await callOp('meeting.updateDecision', 'owner-u', {
      'id': 'dec-1',
      'content': 'we ship today',
    });
    expect(
      (await meetings.getSegments(wsId, 'mt-1')).single.speakerNameOverride,
      'Ada',
    );
    final itemsAfter = await meetings.watchActionItems(wsId, 'mt-1').first;
    expect(itemsAfter.single.content, 'ship it today');
    expect(itemsAfter.single.done, isTrue);
    final decisionsAfter = {
      for (final d in await meetings.watchDecisions(wsId, 'mt-1').first)
        d.id: d.content,
    };
    expect(decisionsAfter, {'dec-1': 'we ship today', 'dec-u': 'added'});

    await callOp('meeting.deleteActionItem', 'owner-u', {'id': 'ai-1'});
    await callOp('meeting.deleteDecision', 'owner-u', {'id': 'dec-1'});
    expect(await meetings.watchActionItems(wsId, 'mt-1').first, isEmpty);
    expect(
      (await meetings.watchDecisions(wsId, 'mt-1').first).map((d) => d.id),
      ['dec-u'],
    );
  });
}
