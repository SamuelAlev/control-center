import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/entities/user.dart';
import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/repositories/user_activity_repository.dart';
import 'package:cc_domain/core/domain/repositories/user_preferences_repository.dart';
import 'package:cc_domain/core/domain/repositories/user_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_invite_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/agent_goal_run_repository.dart';
import 'package:cc_domain/features/governance/domain/repositories/approval_repository.dart';
import 'package:cc_domain/features/governance/domain/repositories/goal_repository.dart';
import 'package:cc_domain/features/governance/domain/services/agent_presence_service.dart';
import 'package:cc_domain/features/meetings/domain/repositories/meeting_repository.dart';
import 'package:cc_domain/features/meetings/domain/repositories/voice_profile_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_access_grant_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_domain_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_fact_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_policy_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/newsfeed/domain/repositories/newsfeed_repository.dart';
import 'package:cc_domain/features/notifications/domain/repositories/notification_feed_repository.dart';
import 'package:cc_domain/features/orchestration/domain/repositories/orchestration_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_template_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_finding_status_port.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_lifecycle_repository.dart';
import 'package:cc_domain/features/teams/domain/repositories/team_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/project_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_link_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_domain/features/todos/domain/repositories/todo_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show GoalSupervisor;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/space_repo_access.dart';
import 'package:cc_server_core/src/identity/workspace_invite_service.dart';
import 'package:cc_server_core/src/paired_device_secrets_port.dart';
import 'package:cc_server_core/src/remote_rpc_catalog.dart';
import 'package:cc_server_core/src/rpc_exception_mapper.dart';
import 'package:test/test.dart';

import '../helpers/rebac_fixture.dart';

/// What a client's malformed or stale arguments are answered with: a typed
/// refusal the client acts on, never an internal error, and never a database
/// opened for a workspace the registry does not know.
void main() {
  const user = 'ada';

  late RebacFixture rebac;
  late _Members members;
  late _Messaging messaging;
  late RemoteRpcCatalog catalog;
  late RepoOpDispatcher dispatcher;

  setUp(() async {
    members = _Members();
    messaging = _Messaging();
    rebac = await RebacFixture.open(members: members, agents: _Agents());
    addTearDown(rebac.close);
    catalog = _catalog(rebac, members, messaging);
    dispatcher = RepoOpDispatcher(
      registry: catalog.ops,
      resolveRole: (_, _) async => WorkspaceRole.admin,
      mapException: mapAppExceptionToRpc,
    );
  });

  Future<Map<String, dynamic>> call(
    String op, [
    Map<String, dynamic> args = const {},
  ]) => dispatcher.call(
    id: 1,
    params: {
      'op': op,
      'args': {'workspace_id': 'ws-1', ...args},
    },
    deviceId: 'device-1',
    userId: user,
    sessionCapability: SessionCapability.fullClient,
  );

  int? errorCode(Map<String, dynamic> response) =>
      (response['error'] as Map?)?['code'] as int?;

  group('identity.me', () {
    test(
      'an unregistered workspace overlays nothing and opens nothing',
      () async {
        final response = await call('identity.me', {
          'workspace_id': 'ws-ghost',
        });
        expect(response['error'], isNull);
        expect(
          ((response['result'] as Map)['data'] as Map)['user'],
          isA<Map<String, dynamic>>(),
        );
        expect(members.memberLookups, isNot(contains('ws-ghost')));
      },
    );

    test('a registered workspace still reads the overlay', () async {
      final response = await call('identity.me', {'workspace_id': 'ws-1'});
      expect(response['error'], isNull);
      expect(members.memberLookups, contains('ws-1'));
    });
  });

  group('watch arguments', () {
    Future<Object?> refusalOf(String name, Map<String, dynamic> args) async {
      try {
        await catalog.watch
            .lookup(name)!
            .handler(
              WatchQueryContext(
                args: args,
                workspaceId: 'ws-1',
                deviceId: 'device-1',
                userId: user,
              ),
            )
            .first;
      } on Object catch (e) {
        return e;
      }
      return null;
    }

    for (final (name, args) in <(String, Map<String, dynamic>)>[
      ('team.watchMembersOf', {}),
      ('ticket_link.watchForTicket', {'ticket_id': 7}),
      ('todos.watch', {}),
      ('calendar.watchEventsInRange', {'from': '2026-01-01'}),
      ('calendar.watchEventsInRange', {'from': 'soon', 'to': 'later'}),
    ]) {
      test('$name $args is a final refusal', () async {
        final error = await refusalOf(name, args);
        expect(error, isA<NotFoundException>());
        expect(mapAppExceptionToRpc(error!)!.code, RpcErrorCodes.notFound);
      });
    }
  });

  group('client-caused refusals', () {
    test('a repository selection on a repository-less server is a '
        'validation refusal', () async {
      final response = await call('messaging.createSpace', {
        'name': 'Space',
        'agent_ids': <String>[],
        'repo_ids': ['repo-1'],
      });
      expect(errorCode(response), RpcErrorCodes.validation);
      expect(
        (response['error'] as Map)['message'],
        'Repository worktrees require a real server.',
      );
    });

    test('a search asks for at most the bound the other searches '
        'use', () async {
      await rebac.openSpace('ws-1', 'space-1');
      for (final (asked, read) in [(-1, 1), (100000, 200), (30, 30)]) {
        await call('messaging.searchInSpace', {
          'space_id': 'space-1',
          'query': 'x',
          'limit': asked,
        });
        expect(messaging.searchLimits.last, read, reason: 'limit $asked');
      }
    });

    test('logo bytes that are not base64 are a validation refusal', () async {
      final response = await call('fs.persistLogoBytes', {
        'bytes': '%%% not base64 %%%',
        'extension': '.png',
      });
      expect(errorCode(response), RpcErrorCodes.validation);
      expect(
        (response['error'] as Map)['message'],
        'bytes must be a base64 string',
      );
    });
  });
}

RemoteRpcCatalog _catalog(
  RebacFixture rebac,
  _Members members,
  _Messaging messaging,
) => buildRemoteRpcCatalog(
  userRepository: _Users(),
  membershipRepository: members,
  inviteRepository: _Invites(),
  userActivityRepository: _Activity(),
  userPreferencesRepository: _Prefs(),
  inviteService: _InviteService(),
  reviewFindingStatus: _ReviewFindingStatus(),
  ticketRepository: _Tickets(),
  projectRepository: _Projects(),
  ticketWorkflow: _TicketWorkflow(),
  messagingRepository: messaging,
  workspaceRepository: _Workspaces(),
  newsfeedRepository: _Newsfeed(),
  agentRepository: _Agents(),
  repoRepository: _Repos(),
  spaceRepoAccess: SpaceRepoAccess(
    dbs: null,
    messaging: messaging,
    workspaces: _Workspaces(),
    members: members,
    forgeRead:
        ({required workspaceId, required userId, required repoId}) async {},
    rebac: rebac.engine,
  ),
  rebacEngine: rebac.engine,
  rebacRepository: rebac.tuples,
  memoryDomainRepository: _MemoryDomains(),
  memoryAccessGrantRepository: _MemoryGrants(),
  agentWorkingMemoryRepository: _WorkingMemory(),
  memoryFactRepository: _MemoryFacts(),
  memoryPolicyRepository: _MemoryPolicies(),
  reviewSpaceRepository: _ReviewSpaces(),
  agentRunLogRepository: _RunLogs(),
  isolatedRepoRepository: _IsolatedRepos(),
  voiceProfileRepository: _VoiceProfiles(),
  meetingRepository: _Meetings(),
  ticketLinkRepository: _TicketLinks(),
  pipelineRunRepository: _PipelineRuns(),
  pipelineTemplateRepository: _PipelineTemplates(),
  pipelineTriggerRepository: _PipelineTriggers(),
  teamRepository: _Teams(),
  orchestrationRepository: _Orchestrations(),
  goalRepository: _Goals(),
  approvalRepository: _Approvals(),
  agentPresenceService: _Presence(),
  todoRepository: _Todos(),
  notificationFeedRepository: _NotificationFeed(),
  agentGoalRunRepository: _GoalRuns(),
  goalSupervisor: _GoalSupervisor(),
  pairedDeviceDao: _PairedDevices(),
  pairedDeviceSecretsPort: _PairedDeviceSecrets(),
  pairingServerUrl: '',
  calendarRepository: _Calendar(),
  prLifecycleRepositoryFor: (_) => _PrLifecycle(),
  workspaceFilesystem: _Filesystem(),
  repoLessSpacesOnly: true,
);

mixin _Unused {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Users with _Unused implements UserRepository {
  @override
  Future<User?> getById(String id) async =>
      User(id: id, handle: id, displayName: id, createdAt: DateTime.utc(2026));
}

/// A member of `ws-1` only; records every workspace it is asked about.
class _Members with _Unused implements WorkspaceMembershipRepository {
  final List<String> memberLookups = [];

  @override
  Future<WorkspaceMember?> getMember(String workspaceId, String userId) async {
    memberLookups.add(workspaceId);
    return workspaceId == 'ws-1'
        ? WorkspaceMember(
            id: 'm-$userId',
            workspaceId: workspaceId,
            userId: userId,
            role: WorkspaceRole.admin,
            joinedAt: DateTime.utc(2026),
          )
        : null;
  }

  @override
  Future<List<WorkspaceMember>> getForUser(String userId) async => const [];
}

/// The registry knows `ws-1` only.
class _Workspaces with _Unused implements WorkspaceRepository {
  @override
  Future<Workspace?> getById(String id) async => id == 'ws-1'
      ? Workspace(
          id: id,
          name: 'One',
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        )
      : null;
}

class _Invites with _Unused implements WorkspaceInviteRepository {}

class _Activity with _Unused implements UserActivityRepository {}

class _Prefs with _Unused implements UserPreferencesRepository {}

class _InviteService with _Unused implements WorkspaceInviteService {}

class _ReviewFindingStatus with _Unused implements ReviewFindingStatusPort {}

class _Tickets with _Unused implements TicketRepository {}

class _Projects with _Unused implements ProjectRepository {}

class _TicketWorkflow with _Unused implements TicketWorkflowService {}

/// Knows `space-1` of `ws-1`; records the limit every search asks for.
class _Messaging with _Unused implements MessagingRepository {
  final List<int> searchLimits = [];

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async =>
      workspaceId == 'ws-1' && spaceId == 'space-1'
      ? Space(
          id: spaceId,
          name: 'Space',
          workspaceId: workspaceId,
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        )
      : null;

  @override
  Future<List<Message>> searchInSpace(
    String workspaceId,
    String spaceId,
    String query, {
    int limit = 50,
  }) async {
    searchLimits.add(limit);
    return const [];
  }
}

class _Newsfeed with _Unused implements NewsfeedRepository {}

class _Agents with _Unused implements AgentRepository {}

class _Repos with _Unused implements RepoRepository {}

class _MemoryDomains with _Unused implements MemoryDomainRepository {}

class _MemoryGrants with _Unused implements MemoryAccessGrantRepository {}

class _WorkingMemory with _Unused implements AgentWorkingMemoryRepository {}

class _MemoryFacts with _Unused implements MemoryFactRepository {}

class _MemoryPolicies with _Unused implements MemoryPolicyRepository {}

class _ReviewSpaces with _Unused implements ReviewSpaceRepository {
  @override
  Stream<List<ReviewSpaceAssociation>> watchAllBySpace(
    String workspaceId,
    String spaceId,
  ) => Stream.value(const []);
}

class _RunLogs with _Unused implements AgentRunLogRepository {}

class _IsolatedRepos with _Unused implements IsolatedRepoRepository {}

class _VoiceProfiles with _Unused implements VoiceProfileRepository {}

class _Meetings with _Unused implements MeetingRepository {}

class _TicketLinks with _Unused implements TicketLinkRepository {}

class _PipelineRuns with _Unused implements PipelineRunRepository {}

class _PipelineTemplates with _Unused implements PipelineTemplateRepository {}

class _PipelineTriggers with _Unused implements PipelineTriggerRepository {}

class _Teams with _Unused implements TeamRepository {}

class _Orchestrations with _Unused implements OrchestrationRepository {}

class _Goals with _Unused implements GoalRepository {}

class _Approvals with _Unused implements ApprovalRepository {}

class _Presence with _Unused implements AgentPresenceService {}

class _Todos with _Unused implements TodoRepository {}

class _NotificationFeed with _Unused implements NotificationFeedRepository {}

class _GoalRuns with _Unused implements AgentGoalRunRepository {}

class _GoalSupervisor with _Unused implements GoalSupervisor {}

class _PairedDevices with _Unused implements PairedDeviceDao {}

class _PairedDeviceSecrets with _Unused implements PairedDeviceSecretsPort {}

class _Calendar with _Unused implements CalendarRepository {}

class _PrLifecycle with _Unused implements PrLifecycleRepository {}

class _Filesystem with _Unused implements WorkspaceFilesystemPort {}
