import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        DocumentsNeedOwnerException,
        NotFoundException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/entities/agent_working_memory.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/user_activity_repository.dart';
import 'package:cc_domain/core/domain/repositories/user_preferences_repository.dart';
import 'package:cc_domain/core/domain/repositories/user_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_invite_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/agent_goal_run_repository.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_domain/features/governance/domain/repositories/approval_repository.dart';
import 'package:cc_domain/features/governance/domain/repositories/goal_repository.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_action_item.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_decision.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_segment.dart';
import 'package:cc_domain/features/meetings/domain/repositories/voice_profile_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_domain_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_fact_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_policy_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/newsfeed/domain/repositories/newsfeed_repository.dart';
import 'package:cc_domain/features/notifications/domain/repositories/notification_feed_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_finding_status_port.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_lifecycle_repository.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_collaborator.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/project_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_link_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_domain/features/todos/domain/repositories/todo_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show GoalSupervisor;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_persistence/repositories/dao_space_folder_repository.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:cc_server_core/src/catalog/space_repo_access.dart';
import 'package:cc_server_core/src/identity/workspace_invite_service.dart';
import 'package:cc_server_core/src/paired_device_secrets_port.dart';
import 'package:cc_server_core/src/remote_rpc_catalog.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';
import '../helpers/unused_workspace_defaults.dart';

/// Space, folder, ticket and meeting-watch authorization through the full RPC catalog,
/// over real workspace persistence and the real ReBAC engine.
void main() {
  const wsId = 'ws1';

  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoRebacRepository rebacRepo;
  late DaoWorkspaceMembershipRepository members;
  late DaoMessagingRepository messaging;
  late DaoMeetingRepository meetings;
  late RebacEngine rebac;
  late RemoteRpcCatalog catalog;
  late DocumentService documents;
  late _Tickets tickets;
  late _WorkingMemory workingMemory;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, wsId);
    rebacRepo = DaoRebacRepository(dbs);
    members = DaoWorkspaceMembershipRepository(dbs);
    messaging = DaoMessagingRepository(dbs);
    meetings = DaoMeetingRepository(dbs);
    final workspaces = DaoWorkspaceRepository(global.workspaceRegistryDao, dbs);
    tickets = _Tickets();
    workingMemory = _WorkingMemory();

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
      membership: ServerRebacMembershipLookup(members: members),
    );
    final spaceAccess = SpaceRepoAccess(
      dbs: dbs,
      messaging: messaging,
      workspaces: workspaces,
      members: members,
      forgeRead:
          ({required workspaceId, required userId, required repoId}) async {},
      rebac: rebac,
    );

    documents = DocumentService(
      repository: DaoDocumentRepository(dbs),
      rebacRepository: rebacRepo,
      rebac: rebac,
    );

    catalog = buildRemoteRpcCatalog(
      runModelAvailable: (_, _) async => false,
      workspaceDefaultRunSettings: unusedWorkspaceDefaults(),
      documentService: documents,
      reviewFindingStatus: _ReviewFindingStatus(),
      userRepository: _Users(),
      membershipRepository: members,
      inviteRepository: _Invites(),
      userActivityRepository: _Activity(),
      userPreferencesRepository: _Prefs(),
      inviteService: _InviteService(),
      ticketRepository: tickets,
      projectRepository: _Projects(),
      ticketWorkflow: _TicketWorkflow(),
      messagingRepository: messaging,
      workspaceRepository: workspaces,
      newsfeedRepository: _Newsfeed(),
      repoRepository: _Repos(),
      spaceRepoAccess: spaceAccess,
      memoryDomainRepository: _MemoryDomains(),
      agentWorkingMemoryRepository: workingMemory,
      conversationRepository: DaoConversationRepository(dbs),
      memoryFactRepository: _MemoryFacts(),
      memoryPolicyRepository: _MemoryPolicies(),
      reviewSpaceRepository: DaoReviewSpaceRepository(dbs),
      agentRunLogRepository: _RunLogs(),
      isolatedRepoRepository: _IsolatedRepos(),
      voiceProfileRepository: _VoiceProfiles(),
      meetingRepository: meetings,
      ticketLinkRepository: _TicketLinks(),
      pipelineRunRepository: _PipelineRuns(),
      pipelineRepository: _Pipelines(),
      pipelineTriggerRepository: _PipelineTriggers(),
      goalRepository: _Goals(),
      approvalRepository: _Approvals(),
      todoRepository: _Todos(),
      notificationFeedRepository: _NotificationFeed(),
      agentGoalRunRepository: _GoalRuns(),
      goalSupervisor: _GoalSupervisor(),
      pairedDeviceDao: _PairedDevices(),
      pairedDeviceSecretsPort: _PairedDeviceSecrets(),
      pairingServerUrl: '',
      calendarRepository: _Calendar(),
      prLifecycleRepositoryFor: (_) => _PrLifecycle(),
      rebacRepository: rebacRepo,
      rebacEngine: rebac,
    );
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<Map<String, dynamic>> call(
    String name,
    String userId,
    Map<String, dynamic> args,
  ) async {
    final op = catalog.ops.lookup(name);
    expect(op, isNotNull, reason: '$name is not in the catalog');
    final res = await op!.handler(
      RepoOpContext(
        args: {'workspace_id': wsId, ...args},
        workspaceId: wsId,
        deviceId: 'dev-1',
        userId: userId,
      ),
    );
    return (res as Map).cast<String, dynamic>();
  }

  Stream<Map<String, dynamic>> watch(
    String name,
    String userId,
    Map<String, dynamic> args,
  ) {
    final query = catalog.watch.lookup(name);
    expect(query, isNotNull, reason: '$name is not in the catalog');
    return query!
        .handler(
          WatchQueryContext(
            args: {'workspace_id': wsId, ...args},
            workspaceId: wsId,
            deviceId: 'dev-1',
            userId: userId,
          ),
        )
        .map((e) => (e as Map).cast<String, dynamic>());
  }

  Future<List<RebacTuple>> tuplesOf(RebacObject object) =>
      rebacRepo.tuplesForObject(wsId, object);

  bool has(List<RebacTuple> tuples, String relation, String subjectCanonical) =>
      tuples.any(
        (t) =>
            t.relation == relation && t.subject.canonical == subjectCanonical,
      );

  Future<String> createSpace(String userId, {bool private = false}) async {
    final res = await call('messaging.createSpace', userId, {
      'name': 'Room',
      'is_private': private,
    });
    return (res['space'] as Map)['id'] as String;
  }

  final throwsAuth = throwsA(isA<AuthException>());

  group('spaces', () {
    test(
      'a private space is its creator\'s, with no workspace grant',
      () async {
        final spaceId = await createSpace('member-a', private: true);

        final tuples = await tuplesOf(RebacObject.space(spaceId));
        expect(has(tuples, 'owner', 'user:member-a'), isTrue);
        expect(
          tuples.where((t) => t.subject.type == 'workspace'),
          isEmpty,
          reason: 'no editor workspace#member (or any workspace) tuple',
        );

        await call('messaging.getSpaceRepos', 'member-a', {
          'space_id': spaceId,
        });
        await expectLater(
          call('messaging.getSpaceRepos', 'member-b', {'space_id': spaceId}),
          throwsAuth,
        );
        await expectLater(
          call('messaging.getParticipants', 'member-b', {'space_id': spaceId}),
          throwsAuth,
        );
      },
    );

    test('addUserParticipant: member-b cannot seat themselves in a private '
        'space; its owner can', () async {
      final spaceId = await createSpace('member-a', private: true);

      await expectLater(
        call('messaging.addUserParticipant', 'member-b', {
          'space_id': spaceId,
          'user_id': 'member-b',
        }),
        throwsAuth,
      );
      expect(
        (await tuplesOf(
          RebacObject.space(spaceId),
        )).where((t) => t.subject.canonical == 'user:member-b'),
        isEmpty,
      );

      await call('messaging.addUserParticipant', 'member-a', {
        'space_id': spaceId,
        'user_id': 'member-b',
      });
      expect(
        has(
          await tuplesOf(RebacObject.space(spaceId)),
          'participant',
          'user:member-b',
        ),
        isTrue,
      );
      // Seated, member-b can now open the space.
      await call('messaging.getSpaceRepos', 'member-b', {'space_id': spaceId});
    });

    test('addUserParticipant: a workspace owner can seat a member in '
        'someone\'s private space', () async {
      final spaceId = await createSpace('member-a', private: true);
      await call('messaging.addUserParticipant', 'owner-u', {
        'space_id': spaceId,
        'user_id': 'member-b',
      });
      expect(
        has(
          await tuplesOf(RebacObject.space(spaceId)),
          'participant',
          'user:member-b',
        ),
        isTrue,
      );
    });

    test('addUserParticipant: a workspace owner can seat a member in an '
        'open space', () async {
      final spaceId = await createSpace('member-a');
      await call('messaging.addUserParticipant', 'owner-u', {
        'space_id': spaceId,
        'user_id': 'member-b',
      });
      expect(
        has(
          await tuplesOf(RebacObject.space(spaceId)),
          'participant',
          'user:member-b',
        ),
        isTrue,
      );
    });

    test('addUserParticipant needs share, not just post: an editor of an '
        'open space cannot seat anyone', () async {
      final spaceId = await createSpace('member-a');
      // member-b can view and post here (editor workspace#member)...
      await call('messaging.getSpaceRepos', 'member-b', {'space_id': spaceId});
      // ...but seating a person is sharing.
      await expectLater(
        call('messaging.addUserParticipant', 'member-b', {
          'space_id': spaceId,
          'user_id': 'member-b',
        }),
        throwsAuth,
      );
      expect(
        (await tuplesOf(
          RebacObject.space(spaceId),
        )).where((t) => t.subject.canonical == 'user:member-b'),
        isEmpty,
      );
    });

    test('removeParticipant cannot take away another person\'s owner '
        'tuple', () async {
      final spaceId = await createSpace('member-a');

      await expectLater(
        call('messaging.removeParticipant', 'member-b', {
          'space_id': spaceId,
          'user_id': 'member-a',
        }),
        throwsAuth,
      );
      expect(
        has(
          await tuplesOf(RebacObject.space(spaceId)),
          'owner',
          'user:member-a',
        ),
        isTrue,
      );
    });

    test('removeParticipant: a person may give up their own seat', () async {
      final spaceId = await createSpace('member-a');
      await call('messaging.addUserParticipant', 'member-a', {
        'space_id': spaceId,
        'user_id': 'member-b',
      });
      expect(
        has(
          await tuplesOf(RebacObject.space(spaceId)),
          'participant',
          'user:member-b',
        ),
        isTrue,
      );

      await call('messaging.removeParticipant', 'member-b', {
        'space_id': spaceId,
        'user_id': 'member-b',
      });
      final after = await tuplesOf(RebacObject.space(spaceId));
      expect(
        after.where((t) => t.subject.canonical == 'user:member-b'),
        isEmpty,
      );
      expect(has(after, 'owner', 'user:member-a'), isTrue);
    });

    test('a viewer can read a space but not post, rename, archive or seat '
        'people in it', () async {
      final spaceId = await createSpace('member-a', private: true);
      await rebacRepo.writeTuple(
        RebacTuple(
          workspaceId: wsId,
          object: RebacObject.space(spaceId),
          relation: 'viewer',
          subject: RebacSubject.user('member-b'),
          createdAt: DateTime.now().toUtc(),
        ),
      );

      // Reads work.
      await call('messaging.getSpaceRepos', 'member-b', {'space_id': spaceId});

      await expectLater(
        call('messaging.sendMessage', 'member-b', {
          'space_id': spaceId,
          'content': 'hello',
        }),
        throwsAuth,
      );
      await expectLater(
        call('messaging.updateSpaceName', 'member-b', {
          'space_id': spaceId,
          'name': 'Hijacked',
        }),
        throwsAuth,
      );
      await expectLater(
        call('messaging.archiveSpace', 'member-b', {'space_id': spaceId}),
        throwsAuth,
      );
      await expectLater(
        call('messaging.addParticipant', 'member-b', {
          'space_id': spaceId,
          'user_id': 'owner-u',
        }),
        throwsAuth,
      );

      final space = await messaging.getSpaceById(wsId, spaceId);
      expect(space!.name, 'Room');
      expect(
        (await tuplesOf(
          RebacObject.space(spaceId),
        )).where((t) => t.subject.canonical == 'user:owner-u'),
        isEmpty,
      );
    });

    test('deleting and clearing a space is its owner\'s or an admin\'s, not '
        'any editor\'s', () async {
      final first = await createSpace('member-a');
      final second = await createSpace('member-a');

      for (final op in [
        'messaging.deleteSpace',
        'messaging.clearSpaceMessages',
      ]) {
        await expectLater(
          call(op, 'member-b', {'space_id': first}),
          throwsAuth,
          reason: op,
        );
      }
      expect(await messaging.getSpaceById(wsId, first), isNotNull);

      // The owner.
      await call('messaging.clearSpaceMessages', 'member-a', {
        'space_id': first,
      });
      await call('messaging.deleteSpace', 'member-a', {'space_id': first});
      expect(await messaging.getSpaceById(wsId, first), isNull);

      // A workspace owner (admin).
      await call('messaging.clearSpaceMessages', 'owner-u', {
        'space_id': second,
      });
      await call('messaging.deleteSpace', 'owner-u', {'space_id': second});
      expect(await messaging.getSpaceById(wsId, second), isNull);
    });
  });

  group('folders through the generic grant ops', () {
    final folder = RebacObject.spaceFolder('f1');
    Map<String, dynamic> target() => {
      'object_type': 'space_folder',
      'object_id': 'f1',
    };

    setUp(() async {
      await DaoSpaceFolderRepository(dbs).insert(
        SpaceFolder(
          id: 'f1',
          workspaceId: wsId,
          name: 'Refactors',
          createdByUserId: 'member-a',
          createdAt: DateTime.utc(2026, 12),
          updatedAt: DateTime.utc(2026, 12),
        ),
      );
      await rebacRepo.writeTuple(
        RebacTuple(
          workspaceId: wsId,
          object: folder,
          relation: 'owner',
          subject: RebacSubject.user('member-a'),
          createdAt: DateTime.utc(2026, 12),
        ),
      );
    });

    test(
      'only someone who can share the folder grants, revokes or lists',
      () async {
        final grantB = {
          ...target(),
          'relation': 'viewer',
          'subject': RebacSubject.user('member-b').toJson(),
        };
        await expectLater(call('rebac.grant', 'member-b', grantB), throwsAuth);
        await expectLater(
          call('rebac.listGrants', 'member-b', target()),
          throwsAuth,
        );

        await call('rebac.grant', 'member-a', grantB);
        // A viewer sees who it is shared with and cannot change it.
        final listed = await call('rebac.listGrants', 'member-b', target());
        expect(listed['grants'], hasLength(2));
        await expectLater(
          call('rebac.grant', 'member-b', {...grantB, 'relation': 'editor'}),
          throwsAuth,
        );

        // One role per person: editor replaces viewer.
        await call('rebac.grant', 'member-a', {
          ...grantB,
          'relation': 'editor',
        });
        final tuples = await tuplesOf(folder);
        expect(has(tuples, 'editor', 'user:member-b'), isTrue);
        expect(has(tuples, 'viewer', 'user:member-b'), isFalse);

        await call('rebac.revoke', 'member-a', {
          ...grantB,
          'relation': 'editor',
        });
        expect(has(await tuplesOf(folder), 'editor', 'user:member-b'), isFalse);
      },
    );

    test('the last owner is neither revoked nor downgraded', () async {
      final owner = {
        ...target(),
        'subject': RebacSubject.user('member-a').toJson(),
      };
      await expectLater(
        call('rebac.revoke', 'member-a', {...owner, 'relation': 'owner'}),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        call('rebac.grant', 'member-a', {...owner, 'relation': 'viewer'}),
        throwsA(isA<ValidationException>()),
      );
      expect(has(await tuplesOf(folder), 'owner', 'user:member-a'), isTrue);
    });

    test(
      'filing is not a grant: the folder relation of a space is refused',
      () async {
        final spaceId = await createSpace('member-a', private: true);
        for (final op in ['rebac.grant', 'rebac.revoke']) {
          await expectLater(
            call(op, 'member-a', {
              'object_type': 'space',
              'object_id': spaceId,
              'relation': 'folder',
              'subject': const {'type': 'space_folder', 'id': 'f1'},
            }),
            throwsA(isA<ValidationException>()),
          );
        }
        expect(
          has(
            await tuplesOf(RebacObject.space(spaceId)),
            'folder',
            'space_folder:f1',
          ),
          isFalse,
        );
      },
    );

    test('a folder is shared with people or the workspace only', () async {
      await expectLater(
        call('rebac.grant', 'member-a', {
          ...target(),
          'relation': 'viewer',
          'subject': const {'type': 'team', 'id': 't1', 'relation': 'member'},
        }),
        throwsA(isA<ValidationException>()),
      );
      await call('rebac.grant', 'member-a', {
        ...target(),
        'relation': 'viewer',
        'subject': RebacSubject.workspaceMembers(wsId).toJson(),
      });
      expect(
        (await call('rebac.check', 'member-b', {
          ...target(),
          'permission': 'view',
        }))['allowed'],
        isTrue,
      );
    });
  });

  group('agent_working_memory.watchByConversation', () {
    Future<String> conversationIn(String spaceId) async {
      final conversation = await DaoConversationRepository(dbs).create(
        workspaceId: wsId,
        spaceId: spaceId,
        title: 'Thread',
        mode: Mode.chat,
        runSettings: null,
        instructions: null,
        skills: null,
      );
      workingMemory.byConversation[conversation.id] = AgentWorkingMemory(
        id: 'wm-${conversation.id}',
        workspaceId: wsId,
        conversationId: conversation.id,
        content: 'notes',
        updatedAt: DateTime.now().toUtc(),
      );
      return conversation.id;
    }

    test('a member who can read the space sees the notes', () async {
      final conversationId = await conversationIn(
        await createSpace('member-a'),
      );
      final frame = await watch(
        'agent_working_memory.watchByConversation',
        'member-b',
        {'conversation_id': conversationId},
      ).first.timeout(const Duration(seconds: 5));
      expect((frame['memory'] as Map)['content'], 'notes');
    });

    test('a private space\'s notes are refused to everyone else', () async {
      final conversationId = await conversationIn(
        await createSpace('member-a', private: true),
      );
      await expectLater(
        watch('agent_working_memory.watchByConversation', 'member-b', {
          'conversation_id': conversationId,
        }).first,
        throwsAuth,
      );
      final frame = await watch(
        'agent_working_memory.watchByConversation',
        'member-a',
        {'conversation_id': conversationId},
      ).first.timeout(const Duration(seconds: 5));
      expect((frame['memory'] as Map)['content'], 'notes');
    });

    test('an unknown conversation or a missing id is refused', () async {
      await expectLater(
        watch('agent_working_memory.watchByConversation', 'owner-u', {
          'conversation_id': 'conv-elsewhere',
        }).first,
        throwsA(isA<WorkspaceMismatchException>()),
      );
      await expectLater(
        watch('agent_working_memory.watchByConversation', 'owner-u', {}).first,
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('meeting watches', () {
    Future<void> seedMeeting(String id, {required bool restricted}) async {
      final now = DateTime.now().toUtc();
      await meetings.upsert(
        Meeting(
          id: id,
          workspaceId: wsId,
          title: 'Sync $id',
          status: MeetingStatus.done,
          createdAt: now,
          updatedAt: now,
          startedAt: now,
        ),
      );
      if (restricted) {
        await rebacRepo.deleteTuple(
          wsId,
          RebacObject.meeting(id),
          'editor',
          RebacSubject.workspaceMembers(wsId),
        );
        await rebacRepo.writeTuple(
          RebacTuple(
            workspaceId: wsId,
            object: RebacObject.meeting(id),
            relation: 'owner',
            subject: RebacSubject.user('owner-u'),
            createdAt: now,
          ),
        );
      }
      await meetings.appendSegment(
        MeetingSegment(
          id: 'seg-$id',
          meetingId: id,
          workspaceId: wsId,
          speaker: MeetingSpeaker.me,
          text: 'hello',
          startMs: 0,
          endMs: 1000,
          createdAt: now,
        ),
      );
      await meetings.addActionItem(
        MeetingActionItem(
          id: 'ai-$id',
          meetingId: id,
          workspaceId: wsId,
          content: 'ship it',
          createdAt: now,
        ),
      );
      await meetings.addDecision(
        MeetingDecision(
          id: 'dec-$id',
          meetingId: id,
          workspaceId: wsId,
          content: 'we ship',
          createdAt: now,
        ),
      );
    }

    const perMeeting = [
      'meeting.watchSegments',
      'meeting.watchActionItems',
      'meeting.watchDecisions',
      'meeting.watchSpeakers',
      'meeting.watchLiveText',
    ];

    test(
      'per-meeting watches refuse someone who cannot open the meeting',
      () async {
        await seedMeeting('mt-1', restricted: true);

        for (final name in perMeeting) {
          await expectLater(
            watch(name, 'member-b', {'meeting_id': 'mt-1'}).first,
            throwsAuth,
            reason: name,
          );
          final frame = await watch(name, 'owner-u', {
            'meeting_id': 'mt-1',
          }).first.timeout(const Duration(seconds: 5));
          expect(frame, isA<Map<String, dynamic>>(), reason: name);
        }
        expect(
          (await watch('meeting.watchSegments', 'owner-u', {
            'meeting_id': 'mt-1',
          }).first)['segments'],
          hasLength(1),
        );
        expect(
          (await watch('meeting.watchActionItems', 'owner-u', {
            'meeting_id': 'mt-1',
          }).first)['items'],
          hasLength(1),
        );
        expect(
          (await watch('meeting.watchDecisions', 'owner-u', {
            'meeting_id': 'mt-1',
          }).first)['decisions'],
          hasLength(1),
        );
      },
    );

    test(
      'per-meeting totals leave out meetings the caller cannot open',
      () async {
        await seedMeeting('mt-1', restricted: true);
        await seedMeeting('mt-2', restricted: false);

        final statsB = await watch(
          'meeting.watchActionItemStats',
          'member-b',
          {},
        ).first;
        final statsMapB = (statsB['stats'] as Map).cast<String, dynamic>();
        expect(statsMapB.keys, contains('mt-2'));
        expect(statsMapB.keys, isNot(contains('mt-1')));

        final countsB = await watch(
          'meeting.watchDecisionCounts',
          'member-b',
          {},
        ).first;
        final countsMapB = (countsB['counts'] as Map).cast<String, dynamic>();
        expect(countsMapB.keys, contains('mt-2'));
        expect(countsMapB.keys, isNot(contains('mt-1')));

        final statsU = await watch(
          'meeting.watchActionItemStats',
          'owner-u',
          {},
        ).first;
        expect(
          (statsU['stats'] as Map).keys,
          containsAll(<String>['mt-1', 'mt-2']),
        );
        final countsU = await watch(
          'meeting.watchDecisionCounts',
          'owner-u',
          {},
        ).first;
        expect(
          (countsU['counts'] as Map).keys,
          containsAll(<String>['mt-1', 'mt-2']),
        );
      },
    );

    test('an open watch errors once the viewer grant is taken away', () async {
      await seedMeeting('mt-1', restricted: true);
      await rebacRepo.writeTuple(
        RebacTuple(
          workspaceId: wsId,
          object: RebacObject.meeting('mt-1'),
          relation: 'viewer',
          subject: RebacSubject.user('member-b'),
          createdAt: DateTime.now().toUtc(),
        ),
      );

      final frames = <Map<String, dynamic>>[];
      final errors = <Object>[];
      final sub = watch('meeting.watchSegments', 'member-b', {
        'meeting_id': 'mt-1',
      }).listen(frames.add, onError: errors.add);
      addTearDown(sub.cancel);

      await _until(() => frames.isNotEmpty);
      expect(errors, isEmpty);
      expect(frames.first['segments'], hasLength(1));

      await rebacRepo.deleteTuple(
        wsId,
        RebacObject.meeting('mt-1'),
        'viewer',
        RebacSubject.user('member-b'),
      );
      await _until(() => errors.isNotEmpty);
      expect(errors.first, isA<AuthException>());
    });
  });
  group('seating a viewer', () {
    test('addUserParticipant turns a viewer into a participant who may '
        'post, in place of the viewer grant', () async {
      final spaceId = await createSpace('member-a', private: true);
      await rebacRepo.writeTuple(
        RebacTuple(
          workspaceId: wsId,
          object: RebacObject.space(spaceId),
          relation: 'viewer',
          subject: RebacSubject.user('member-b'),
          createdAt: DateTime.now().toUtc(),
        ),
      );
      final space = RebacObject.space(spaceId);
      final memberB = RebacSubject.user('member-b');
      expect(await rebac.check(wsId, memberB, space, 'post'), isFalse);

      await call('messaging.addUserParticipant', 'member-a', {
        'space_id': spaceId,
        'user_id': 'member-b',
      });

      final held = [
        for (final t in await tuplesOf(space))
          if (t.subject == memberB) t.relation,
      ];
      expect(held, ['participant']);
      expect(await rebac.check(wsId, memberB, space, 'post'), isTrue);
    });

    test('addUserParticipant leaves an editor an editor', () async {
      final spaceId = await createSpace('member-a', private: true);
      final space = RebacObject.space(spaceId);
      final memberB = RebacSubject.user('member-b');
      await rebacRepo.writeTuple(
        RebacTuple(
          workspaceId: wsId,
          object: space,
          relation: 'editor',
          subject: memberB,
          createdAt: DateTime.now().toUtc(),
        ),
      );

      await call('messaging.addUserParticipant', 'member-a', {
        'space_id': spaceId,
        'user_id': 'member-b',
      });

      expect(
        [
          for (final t in await tuplesOf(space))
            if (t.subject == memberB) t.relation,
        ],
        ['editor'],
      );
    });
  });

  group('ticket collaborators', () {
    Map<String, dynamic> seat(String userId, {String role = 'collaborator'}) =>
        {
          'id': 'c-$userId',
          'ticket_id': 't-1',
          'user_id': userId,
          'role': role,
          'joined_at': '2026-11-01T00:00:00Z',
        };

    test('a member who is not the assignee can neither seat nor unseat '
        'a collaborator', () async {
      await expectLater(
        call('tickets.addCollaborator', 'member-a', seat('member-b')),
        throwsAuth,
      );
      await expectLater(
        call('tickets.removeCollaborator', 'member-a', {
          'ticket_id': 't-1',
          'user_id': 'member-b',
        }),
        throwsAuth,
      );
      expect(tickets.added, isEmpty);
      expect(tickets.removed, isEmpty);
    });

    test('the assignee and a workspace admin change the '
        'collaborators', () async {
      await rebacRepo.writeTuple(
        RebacTuple(
          workspaceId: wsId,
          object: RebacObject.ticket('t-1'),
          relation: 'assignee',
          subject: RebacSubject.user('member-a'),
          createdAt: DateTime.now().toUtc(),
        ),
      );
      await call('tickets.addCollaborator', 'member-a', seat('owner-u'));
      await call(
        'tickets.addCollaborator',
        'owner-u',
        seat('member-b', role: 'reviewer'),
      );
      await call('tickets.removeCollaborator', 'owner-u', {
        'ticket_id': 't-1',
        'user_id': 'owner-u',
      });
      expect(
        [for (final c in tickets.added) c.userId],
        ['owner-u', 'member-b'],
      );
      expect(tickets.added.last.role, TicketCollaboratorRole.reviewer);
      expect(tickets.removed, ['owner-u']);
    });

    test('a person outside the workspace is never seated', () async {
      await expectLater(
        call('tickets.addCollaborator', 'owner-u', seat('stranger')),
        throwsA(isA<ValidationException>()),
      );
      expect(tickets.added, isEmpty);
    });

    test('a role the ticket does not take is refused', () async {
      await expectLater(
        call(
          'tickets.addCollaborator',
          'owner-u',
          seat('member-b', role: 'boss'),
        ),
        throwsA(isA<ValidationException>()),
      );
      expect(tickets.added, isEmpty);
    });
  });

  group('removing a member who alone owns documents', () {
    Future<String> privateDocument(String userId) async =>
        (await documents.create(
          workspaceId: wsId,
          actor: RebacSubject.user(userId),
          title: 'private',
        )).id;

    test('is refused until someone is named to take them over, and the '
        'member stays', () async {
      await privateDocument('member-a');

      expect(
        (await call('members.removalImpact', 'owner-u', {
          'user_id': 'member-a',
        }))['documents'],
        1,
      );
      await expectLater(
        call('members.remove', 'owner-u', {'user_id': 'member-a'}),
        throwsA(isA<DocumentsNeedOwnerException>()),
      );
      expect(await members.getMember(wsId, 'member-a'), isNotNull);
    });

    test('hands them to the named member and removes every grant the '
        'leaving member held', () async {
      final doc = await privateDocument('member-a');

      await call('members.remove', 'owner-u', {
        'user_id': 'member-a',
        'document_owner_id': 'member-b',
      });

      expect(await members.getMember(wsId, 'member-a'), isNull);
      expect(
        await rebac.check(
          wsId,
          RebacSubject.user('member-b'),
          RebacObject.document(doc),
          'share',
        ),
        isTrue,
      );
      expect(
        await rebacRepo.tuplesForSubject(wsId, RebacSubject.user('member-a')),
        isEmpty,
      );
    });

    test('names nobody when the member owns nothing alone', () async {
      await call('members.remove', 'owner-u', {'user_id': 'member-b'});
      expect(await members.getMember(wsId, 'member-b'), isNull);
    });
  });
}

Future<void> _until(bool Function() done) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!done()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('condition not met within 5s');
    }
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

mixin _Unused {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Users with _Unused implements UserRepository {}

class _Invites with _Unused implements WorkspaceInviteRepository {}

class _Activity with _Unused implements UserActivityRepository {}

class _Prefs with _Unused implements UserPreferencesRepository {}

class _InviteService with _Unused implements WorkspaceInviteService {}

class _ReviewFindingStatus with _Unused implements ReviewFindingStatusPort {}

/// Ticket `t-1` of `ws1`, recording the collaborators the ops change.
class _Tickets with _Unused implements TicketRepository {
  final added = <TicketCollaborator>[];
  final removed = <String>[];

  @override
  Future<Ticket?> getById(String workspaceId, String id) async =>
      workspaceId == 'ws1' && id == 't-1'
      ? Ticket(
          id: id,
          workspaceId: workspaceId,
          title: 'Fix it',
          status: TicketStatus.backlog,
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        )
      : null;

  @override
  Future<void> addCollaborator(
    String workspaceId,
    TicketCollaborator collaborator,
  ) async => added.add(collaborator);

  @override
  Future<void> removeCollaborator(
    String workspaceId,
    String ticketId,
    String principalId,
  ) async => removed.add(principalId);
}

class _Projects with _Unused implements ProjectRepository {}

class _TicketWorkflow with _Unused implements TicketWorkflowService {}

class _Newsfeed with _Unused implements NewsfeedRepository {}

class _Repos with _Unused implements RepoRepository {}

class _MemoryDomains with _Unused implements MemoryDomainRepository {}

class _WorkingMemory with _Unused implements AgentWorkingMemoryRepository {
  final byConversation = <String, AgentWorkingMemory>{};

  @override
  Stream<AgentWorkingMemory?> watchByConversation(
    String workspaceId,
    String conversationId,
  ) => Stream.value(byConversation[conversationId]);
}

class _MemoryFacts with _Unused implements MemoryFactRepository {}

class _MemoryPolicies with _Unused implements MemoryPolicyRepository {}

class _RunLogs with _Unused implements AgentRunLogRepository {}

class _IsolatedRepos with _Unused implements IsolatedRepoRepository {}

class _VoiceProfiles with _Unused implements VoiceProfileRepository {}

class _TicketLinks with _Unused implements TicketLinkRepository {}

class _PipelineRuns with _Unused implements PipelineRunRepository {}

class _Pipelines with _Unused implements PipelineRepository {}

class _PipelineTriggers with _Unused implements PipelineTriggerRepository {}

class _Goals with _Unused implements GoalRepository {}

class _Approvals with _Unused implements ApprovalRepository {}

class _Todos with _Unused implements TodoRepository {}

class _NotificationFeed with _Unused implements NotificationFeedRepository {}

class _GoalRuns with _Unused implements AgentGoalRunRepository {}

class _GoalSupervisor with _Unused implements GoalSupervisor {}

class _PairedDevices with _Unused implements PairedDeviceDao {}

class _PairedDeviceSecrets with _Unused implements PairedDeviceSecretsPort {}

class _Calendar with _Unused implements CalendarRepository {}

class _PrLifecycle with _Unused implements PrLifecycleRepository {}
