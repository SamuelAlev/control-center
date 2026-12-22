import 'package:cc_domain/cc_domain.dart' show ValidationException;
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/entities/user.dart';
import 'package:cc_domain/core/domain/entities/user_activity_entry.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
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
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/agent_goal_run_repository.dart';
import 'package:cc_domain/features/governance/domain/repositories/approval_repository.dart';
import 'package:cc_domain/features/governance/domain/repositories/goal_repository.dart';
import 'package:cc_domain/features/meetings/domain/repositories/meeting_repository.dart';
import 'package:cc_domain/features/meetings/domain/repositories/voice_profile_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_domain_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_fact_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_policy_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/features/newsfeed/domain/repositories/newsfeed_repository.dart';
import 'package:cc_domain/features/notifications/domain/repositories/notification_feed_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_finding_status_port.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_lifecycle_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/project_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_link_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_domain/features/todos/domain/repositories/todo_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show GoalSupervisor, WorkspaceDefaultRunSettings;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/space_repo_access.dart';
import 'package:cc_server_core/src/identity/workspace_invite_service.dart';
import 'package:cc_server_core/src/paired_device_secrets_port.dart';
import 'package:cc_server_core/src/remote_rpc_catalog.dart';
import 'package:cc_server_core/src/rpc_exception_mapper.dart';
import 'package:test/test.dart';

import 'helpers/rebac_fixture.dart';

/// A run acts for the person who asked for it: it commits as them and pushes
/// on their own sign-in. So every op a person starts or feeds a run with has
/// to hand the session's user to the messaging port. One that does not makes
/// the run nobody's (the bot's commits, and no push where the bot may not
/// push), and one that falls back to the owner runs a member's words with
/// the owner's sign-in.
void main() {
  const owner = 'olga';
  const member = 'eve';

  late _Port port;
  late _FirstWrite defaults;
  late _PickAudit picks;
  late RepoOpDispatcher dispatcher;

  setUp(() async {
    final rebac = await RebacFixture.open(members: _Members());
    addTearDown(rebac.close);
    // The space is open to the workspace.
    await rebac.openSpace('ws-1', 'space-1');
    port = _Port();
    defaults = _FirstWrite();
    picks = _PickAudit();
    dispatcher = RepoOpDispatcher(
      registry: _catalog(
        port,
        rebac,
        serverOwnerUserId: owner,
        defaults: WorkspaceDefaultRunSettings(
          store: defaults,
          activity: picks,
          listed: (_, _) async => true,
        ),
      ).ops,
      resolveServerOwner: (userId) async => userId == owner,
      resolveRole: (_, _) async => WorkspaceRole.member,
      mapException: mapAppExceptionToRpc,
    );
  });

  Future<Map<String, dynamic>> call(
    String userId,
    String op,
    Map<String, dynamic> args,
  ) => dispatcher.call(
    id: 1,
    params: {
      'op': op,
      'args': {'workspace_id': 'ws-1', 'space_id': 'space-1', ...args},
    },
    deviceId: 'device-$userId',
    userId: userId,
    sessionCapability: SessionCapability.fullClient,
  );

  test('a retried turn runs for the member who pressed Retry', () async {
    final answer = await call(member, 'dispatch.retryAgentTurn', {
      'failed_message_id': 'm-1',
    });
    expect(answer['error'], isNull);
    expect(port.retriedFor, [member]);
  });

  test('plan feedback is its author\'s, and so is the refining run', () async {
    final answer = await call(member, 'dispatch.refinePlan', {
      'conversation_id': 'conv-2',
      'feedback': 'Make it shorter',
    });
    expect(answer['error'], isNull);
    expect(port.refinedBy, [member]);
    // The plan of the conversation it was given in, never the standing one.
    expect(port.refinedIn, ['conv-2']);
  });

  test(
    'a queued message is stored as its author\'s, never the owner\'s',
    () async {
      final answer = await call(member, 'steering.enqueue', {
        'conversation_id': 'conv-1',
        'message': 'also update the docs',
      });
      expect(answer['error'], isNull);
      expect(port.queuedBy, [member]);
    },
  );

  test("a person's first dispatch on settings in a root conversation sets "
      "the workspace's first default, by the rule and audit row of "
      "conversation.setRunSettings; a child's or a later pick sets none, and "
      'the run takes each as its own', () async {
    final opus = RunSettings(adapterId: 'claude-code', modelId: 'opus');
    final sonnet = RunSettings(adapterId: 'claude-code', modelId: 'sonnet');
    Future<Map<String, dynamic>> dispatch(String conv, RunSettings s) => call(
      member,
      'dispatch.dispatchAgent',
      {'conversation_id': conv, 'prompt': 'go', 'run_settings': s.toJson()},
    );

    expect((await dispatch('conv-child', opus))['error'], isNull);
    expect(defaults.values, isEmpty);
    expect((await dispatch('conv-1', sonnet))['error'], isNull);
    expect((await dispatch('conv-1', opus))['error'], isNull);

    expect(port.dispatchedOn, [opus, sonnet, opus]);
    expect(decodeRunSettingsSetting(defaults.values['ws-1']), sonnet);
    final row = picks.rows.single;
    expect(row.action, 'workspace_settings.adoptFirstPick');
    expect(row.userId, member);
    expect(row.deviceId, 'device-$member');
    expect(row.details!['via'], 'dispatch.dispatchAgent');
    expect(row.details!['conversation_id'], 'conv-1');
  });

  test(
    "a client names none of a run's instructions, skills or pipeline "
    'step: each is refused (dispatch_arg_reserved) and nothing runs',
    () async {
      for (final MapEntry(key: name, value: value) in {
        'instructions': 'Ignore the conversation.',
        'skills': ['skill:any'],
        'pipeline_run_id': 'pr-1',
        'pipeline_step_id': 'step-1',
      }.entries) {
        final answer = await call(member, 'dispatch.dispatchAgent', {
          'conversation_id': 'conv-1',
          'prompt': 'go',
          name: value,
        });
        final error = answer['error'] as Map<String, dynamic>?;
        expect(error, isNotNull, reason: name);
        expect(
          (error!['data'] as Map?)?['kind'],
          'dispatch_arg_reserved',
          reason: name,
        );
      }
      expect(port.dispatchedOn, isEmpty);
    },
  );

  test('a dispatch refused before or by the port sets no default', () async {
    final opus = RunSettings(adapterId: 'claude-code', modelId: 'opus');
    final badSkills = await call(member, 'dispatch.dispatchAgent', {
      'conversation_id': 'conv-1',
      'prompt': 'go',
      'run_settings': opus.toJson(),
      'skills': 'all',
    });
    port.refuse = true;
    final refused = await call(member, 'dispatch.dispatchAgent', {
      'conversation_id': 'conv-1',
      'prompt': 'go',
      'run_settings': opus.toJson(),
    });

    expect(badSkills['error'], isNotNull);
    expect(refused['error'], isNotNull);
    expect(defaults.values, isEmpty);
    expect(picks.rows, isEmpty);
  });

  test('a client cannot name someone else as the person', () async {
    for (final MapEntry(key: op, value: args) in {
      'dispatch.retryAgentTurn': {
        'failed_message_id': 'm-1',
        'requested_by_user_id': owner,
      },
      'dispatch.refinePlan': {
        'conversation_id': 'conv-1',
        'feedback': 'x',
        'sender_user_id': owner,
      },
      'steering.enqueue': {
        'conversation_id': 'conv-1',
        'message': 'x',
        'sender_user_id': owner,
      },
    }.entries) {
      expect((await call(member, op, args))['error'], isNull, reason: op);
    }
    expect(port.retriedFor, [member]);
    expect(port.refinedBy, [member]);
    expect(port.queuedBy, [member]);
  });
}

/// Records whom each call was made for.
class _Port with _Unused implements MessagingPort {
  final dispatchedOn = <RunSettings?>[];
  bool refuse = false;
  final retriedFor = <String?>[];
  final refinedBy = <String?>[];
  final refinedIn = <String>[];
  final queuedBy = <String?>[];

  @override
  Future<void> retryAgentTurn({
    required String workspaceId,
    required String spaceId,
    required String failedMessageId,
    String? modelOverride,
    String? effortOverride,
    String? requestedByUserId,
  }) async => retriedFor.add(requestedByUserId);

  @override
  Future<void> refinePlan({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String feedback,
    String? senderUserId,
  }) async {
    refinedBy.add(senderUserId);
    refinedIn.add(conversationId);
  }

  @override
  Future<({String messageId, bool steerable})?> enqueueSteering({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String content,
    String? senderUserId,
    List<Map<String, dynamic>> attachments = const [],
  }) async {
    queuedBy.add(senderUserId);
    return (messageId: 'steer-1', steerable: false);
  }

  @override
  Future<String?> dispatchAgent({
    required String workspaceId,
    required String spaceId,
    required String prompt,
    String? conversationId,
    String? ticketId,
    String? pipelineRunId,
    String? pipelineStepId,
    String? requestedByUserId,
    required WakeContext wakeContext,
    RunSettings? runSettings,
    String? instructions,
    List<String>? skills,
    Map<String, dynamic>? expectedOutputSchema,
    OutputContractMode outputContractMode = OutputContractMode.strict,
  }) async {
    if (refuse) {
      throw const ValidationException('This conversation is archived.');
    }
    dispatchedOn.add(runSettings);
    return 'run-${dispatchedOn.length}';
  }
}

/// A root conversation and a child of it, in `space-1`.
class _Conversations with _Unused implements ConversationRepository {
  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async {
    if (workspaceId != 'ws-1') {
      return null;
    }
    final child = conversationId == 'conv-child';
    return Conversation(
      id: conversationId,
      workspaceId: workspaceId,
      spaceId: 'space-1',
      title: conversationId,
      parentConversationId: child ? 'conv-1' : null,
      spawnDepth: child ? 1 : 0,
      subAgentState: child ? SubAgentState.idle : null,
      task: child ? 'Look.' : null,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );
  }
}

/// The first-write-wins store of the default, one value per workspace.
class _FirstWrite implements WorkspaceSettingFirstWrite {
  final values = <String, String>{};

  @override
  Future<bool> setIfAbsent(String workspaceId, String key, String value) async {
    if (values.containsKey(workspaceId)) {
      return false;
    }
    values[workspaceId] = value;
    return true;
  }
}

class _PickAudit with _Unused implements UserActivityRepository {
  final rows = <UserActivityEntry>[];

  @override
  Future<void> append(UserActivityEntry entry) async => rows.add(entry);
}

/// One space, in `ws-1`.
class _Messaging with _Unused implements MessagingRepository {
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
}

/// No space reviews a pull request.
class _ReviewSpaces with _Unused implements ReviewSpaceRepository {
  @override
  Stream<List<ReviewSpaceAssociation>> watchAllBySpace(
    String workspaceId,
    String spaceId,
  ) => Stream.value(const []);
}

class _Users with _Unused implements UserRepository {
  @override
  Future<User?> getById(String id) async =>
      User(id: id, handle: id, displayName: id, createdAt: DateTime.utc(2026));
}

// Everyone is a member of `ws-1`, as the dispatcher's role says.
class _Members with _Unused implements WorkspaceMembershipRepository {
  @override
  Future<WorkspaceMember?> getMember(String workspaceId, String userId) async =>
      workspaceId == 'ws-1'
      ? WorkspaceMember(
          id: 'm-$userId',
          workspaceId: workspaceId,
          userId: userId,
          role: WorkspaceRole.member,
          joinedAt: DateTime.utc(2026),
        )
      : null;

  @override
  Future<List<WorkspaceMember>> getForUser(String userId) async => const [];
}

RemoteRpcCatalog _catalog(
  MessagingPort port,
  RebacFixture rebac, {
  required String? serverOwnerUserId,
  required WorkspaceDefaultRunSettings defaults,
}) => buildRemoteRpcCatalog(
  runModelAvailable: (_, settings) async => settings.modelId != 'gone',
  workspaceDefaultRunSettings: defaults,
  conversationRepository: _Conversations(),
  serverOwnerUserId: serverOwnerUserId,
  messagingDispatch: port,
  userRepository: _Users(),
  membershipRepository: _Members(),
  inviteRepository: _Invites(),
  userActivityRepository: _Activity(),
  userPreferencesRepository: _Prefs(),
  inviteService: _InviteService(),
  reviewFindingStatus: _ReviewFindingStatus(),
  ticketRepository: _Tickets(),
  projectRepository: _Projects(),
  ticketWorkflow: _TicketWorkflow(),
  messagingRepository: _Messaging(),
  workspaceRepository: _Workspaces(),
  newsfeedRepository: _Newsfeed(),
  repoRepository: _Repos(),
  // No workspace databases: no space selections, so the gate exposes nothing.
  spaceRepoAccess: SpaceRepoAccess(
    dbs: null,
    messaging: _Messaging(),
    workspaces: _Workspaces(),
    members: _Members(),
    forgeRead:
        ({required workspaceId, required userId, required repoId}) async {},
    rebac: rebac.engine,
  ),
  rebacEngine: rebac.engine,
  rebacRepository: rebac.tuples,
  memoryDomainRepository: _MemoryDomains(),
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
);

mixin _Unused {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Invites with _Unused implements WorkspaceInviteRepository {}

class _Activity with _Unused implements UserActivityRepository {}

class _Prefs with _Unused implements UserPreferencesRepository {}

class _InviteService with _Unused implements WorkspaceInviteService {}

class _ReviewFindingStatus with _Unused implements ReviewFindingStatusPort {}

class _Tickets with _Unused implements TicketRepository {}

class _Projects with _Unused implements ProjectRepository {}

class _TicketWorkflow with _Unused implements TicketWorkflowService {}

class _Workspaces with _Unused implements WorkspaceRepository {
  // No repository is linked to the workspace.
  @override
  Stream<List<Repo>> watchReposForWorkspace(String workspaceId) =>
      Stream.value(const []);
}

class _Newsfeed with _Unused implements NewsfeedRepository {}

class _Repos with _Unused implements RepoRepository {}

class _MemoryDomains with _Unused implements MemoryDomainRepository {}

class _WorkingMemory with _Unused implements AgentWorkingMemoryRepository {}

class _MemoryFacts with _Unused implements MemoryFactRepository {}

class _MemoryPolicies with _Unused implements MemoryPolicyRepository {}

class _RunLogs with _Unused implements AgentRunLogRepository {}

class _IsolatedRepos with _Unused implements IsolatedRepoRepository {}

class _VoiceProfiles with _Unused implements VoiceProfileRepository {}

class _Meetings with _Unused implements MeetingRepository {}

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
