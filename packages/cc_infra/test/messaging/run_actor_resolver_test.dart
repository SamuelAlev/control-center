import 'package:cc_domain/cc_domain.dart'
    show
        RunSettingsMissingException,
        RunSettingsSource,
        RunSettingsUnavailableException,
        ValidationException;
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_goal_run.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/agent_goal_run_repository.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_admission.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/goal_verification.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/space_checker_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_infra/src/messaging/run_actor_resolver.dart';
import 'package:test/test.dart';

final _sonnet = RunSettings(adapterId: 'cc-harness', modelId: 'sonnet');
final _opus = RunSettings(
  adapterId: 'cc-harness',
  modelId: 'opus',
  effort: 'high',
);
final _haiku = RunSettings(adapterId: 'claude-code', modelId: 'haiku');
final _gpt = RunSettings(adapterId: 'cc-harness', modelId: 'gpt');
final _at = DateTime.utc(2026, 12);

class _Conversations implements ConversationRepository {
  final Map<String, Conversation> byId = {};

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async => byId[conversationId];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Goals implements AgentGoalRunRepository {
  final Map<String, AgentGoalRun> byId = {};

  @override
  Future<AgentGoalRun?> getById(String workspaceId, String id) async {
    final goal = byId[id];
    return goal?.workspaceId == workspaceId ? goal : null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _SpaceCheckers implements SpaceCheckerRepository {
  final Map<String, RunSettings> bySpace = {};

  @override
  Future<RunSettings?> checkerOf(String workspaceId, String spaceId) async =>
      bySpace['$workspaceId/$spaceId'];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _Conversations conversations;
  late _Goals goals;
  late _SpaceCheckers checkers;
  late RunSettings? workspaceDefault;
  late RunActorResolver resolver;
  // What the workspace can run, as `lane/model` or `lane/model@effort`;
  // null runs anything.
  Set<String>? runnable;

  Conversation conversation(
    String id, {
    String workspaceId = 'ws-1',
    RunSettings? settings,
    List<String>? skills,
    String? instructions,
    String? parent,
    SubAgentState? state,
    bool readOnly = false,
  }) => conversations.byId[id] = Conversation(
    id: id,
    workspaceId: workspaceId,
    spaceId: 'sp-1',
    title: id,
    runSettings: settings,
    skills: skills,
    instructions: instructions,
    parentConversationId: parent,
    spawnDepth: parent == null ? 0 : 1,
    subAgentState: state,
    task: parent == null ? null : 'look',
    readOnly: readOnly,
    createdAt: _at,
    updatedAt: _at,
  );

  AgentGoalRun goal(
    String id, {
    String conversationId = 'conv-1',
    RunSettings? checker,
    RunSettings? reviewer,
  }) => goals.byId[id] = AgentGoalRun(
    id: id,
    workspaceId: 'ws-1',
    spaceId: 'sp-1',
    conversationId: conversationId,
    userText: 'ship it',
    costCapMicros: 1000000,
    checker: checker,
    verification: reviewer == null
        ? null
        : GoalVerification(
            round: 1,
            claimSummary: 'done',
            reviewer: reviewer,
            at: _at,
          ),
    createdAt: _at,
    updatedAt: _at,
  );

  setUp(() {
    conversations = _Conversations();
    goals = _Goals();
    checkers = _SpaceCheckers();
    workspaceDefault = null;
    resolver = RunActorResolver(
      conversations: conversations,
      workspaceDefault: (ws) async => ws == 'ws-1' ? workspaceDefault : null,
      spaceCheckers: checkers,
      goals: goals,
      mayRun: (ws, s) async =>
          runnable == null ||
          runnable!.contains(
            '${s.adapterId}/${s.modelId}'
            '${s.effort == null ? '' : '@${s.effort}'}',
          ),
    );
    runnable = null;
  });

  group("the conversation's agent", () {
    test("runs on the conversation's own settings, instructions and "
        'skills', () async {
      workspaceDefault = _opus;
      conversation(
        'conv-1',
        settings: _sonnet,
        skills: ['review'],
        instructions: 'Be brief.',
      );
      final actor = await resolver.forRole('ws-1', 'conv-1', RunRole.agent);
      expect(actor.role, RunRole.agent);
      expect(actor.settings, _sonnet);
      expect(actor.skills, ['review']);
      expect(actor.instructions, 'Be brief.');
      expect(actor.readOnly, isFalse);
    });

    test('falls back to the workspace default', () async {
      workspaceDefault = _opus;
      conversation('conv-1');
      expect(
        (await resolver.forConversation('ws-1', 'conv-1')).settings,
        _opus,
      );
      expect(await resolver.refusalFor('ws-1', 'conv-1'), isNull);
    });

    test(
      'with no model anywhere, or for another workspace, is refused',
      () async {
        conversation('conv-1');
        conversation('conv-2', workspaceId: 'ws-2', settings: _sonnet);
        await expectLater(
          resolver.forConversation('ws-1', 'conv-1'),
          throwsA(isA<RunSettingsMissingException>()),
        );
        expect(
          await resolver.refusalFor('ws-1', 'conv-1'),
          RunSettingsMissingException.kind,
        );
        await expectLater(
          resolver.forConversation('ws-1', 'conv-2'),
          throwsA(isA<RunSettingsMissingException>()),
        );
      },
    );
  });

  group("a person's message", () {
    test('settings set but not runnable here are refused as unavailable, '
        'saying they are the conversation\'s own', () async {
      workspaceDefault = _opus;
      conversation('conv-1', settings: _sonnet);
      runnable = {'cc-harness/sonnet'};
      expect((await resolver.forMessage('ws-1', 'conv-1')).settings, _sonnet);
      runnable = {'cc-harness/gpt'};
      await expectLater(
        resolver.forMessage('ws-1', 'conv-1'),
        throwsA(
          isA<RunSettingsUnavailableException>()
              .having((e) => e.source, 'source', RunSettingsSource.conversation)
              .having((e) => e.adapterId, 'adapterId', _sonnet.adapterId)
              .having((e) => e.modelId, 'modelId', _sonnet.modelId)
              .having((e) => e.code, 'code', 'run_settings_unavailable'),
        ),
      );
    });

    test('a workspace default that cannot run here is refused as '
        'unavailable from the default, not as missing', () async {
      workspaceDefault = _opus;
      conversation('conv-1');
      runnable = {'cc-harness/gpt'};
      await expectLater(
        resolver.forMessage('ws-1', 'conv-1'),
        throwsA(
          isA<RunSettingsUnavailableException>().having(
            (e) => e.source,
            'source',
            RunSettingsSource.workspaceDefault,
          ),
        ),
      );
      // Nothing set at all stays "missing".
      workspaceDefault = null;
      await expectLater(
        resolver.forMessage('ws-1', 'conv-1'),
        throwsA(isA<RunSettingsMissingException>()),
      );
    });

    test('a wake for an archived conversation starts no run, whatever its '
        'settings', () async {
      conversation('conv-1', settings: _sonnet);
      conversations.byId['conv-1'] = conversations.byId['conv-1']!.copyWith(
        status: ConversationStatus.archived,
      );
      expect(
        await resolver.refusalFor('ws-1', 'conv-1'),
        WakeStateReasons.conversationArchived,
      );
      expect(
        await resolver.refusalFor('ws-1', 'conv-1', role: RunRole.checker),
        WakeStateReasons.conversationArchived,
      );
    });

    test('a wake is refused on the same settings a message is', () async {
      conversation('conv-1', settings: _sonnet);
      runnable = {'cc-harness/gpt'};
      expect(
        await resolver.refusalFor('ws-1', 'conv-1'),
        RunSettingsUnavailableException.kind,
      );
      runnable = {'cc-harness/sonnet'};
      expect(await resolver.refusalFor('ws-1', 'conv-1'), isNull);
    });
  });

  group('a retry without an override', () {
    test("is refused, saying where they came from, when the agent's own "
        'settings cannot run here, as a message is', () async {
      conversation('conv-1', settings: _sonnet);
      runnable = {'cc-harness/gpt'};
      await expectLater(
        resolver.forRetry('ws-1', 'conv-1', RunRole.agent),
        throwsA(
          isA<RunSettingsUnavailableException>().having(
            (e) => e.source,
            'source',
            RunSettingsSource.conversation,
          ),
        ),
      );
      // The workspace default, when that is what the agent runs on.
      workspaceDefault = _opus;
      conversation('conv-2');
      await expectLater(
        resolver.forRetry('ws-1', 'conv-2', RunRole.agent),
        throwsA(
          isA<RunSettingsUnavailableException>().having(
            (e) => e.source,
            'source',
            RunSettingsSource.workspaceDefault,
          ),
        ),
      );
      // Nothing set at all is missing.
      workspaceDefault = null;
      await expectLater(
        resolver.forRetry('ws-1', 'conv-2', RunRole.agent),
        throwsA(isA<RunSettingsMissingException>()),
      );
      // Runnable again: the retry runs on them; an override is checked as
      // an override.
      runnable = {'cc-harness/sonnet', 'cc-harness/gpt'};
      expect(
        (await resolver.forRetry('ws-1', 'conv-1', RunRole.agent)).settings,
        _sonnet,
      );
      expect(
        (await resolver.forRetry(
          'ws-1',
          'conv-1',
          RunRole.agent,
          modelOverride: 'cc-harness/gpt',
        )).settings.modelId,
        'gpt',
      );
    });

    test("a checker's own settings are checked too, with no source", () async {
      conversation('conv-1', settings: _sonnet);
      runnable = {'cc-harness/gpt'};
      await expectLater(
        resolver.forRetry('ws-1', 'conv-1', RunRole.checker),
        throwsA(
          isA<RunSettingsUnavailableException>().having(
            (e) => e.source,
            'source',
            isNull,
          ),
        ),
      );
    });
  });

  group('a lane this server does not have', () {
    test('is refused as unavailable, from where the settings came', () async {
      final gone = RunSettings(adapterId: 'gone-lane', modelId: 'm');
      conversation('conv-1', settings: gone);
      await expectLater(
        resolver.forConversation('ws-1', 'conv-1'),
        throwsA(
          isA<RunSettingsUnavailableException>()
              .having((e) => e.source, 'source', RunSettingsSource.conversation)
              .having((e) => e.adapterId, 'adapterId', 'gone-lane'),
        ),
      );
      workspaceDefault = gone;
      conversation('conv-2');
      await expectLater(
        resolver.forConversation('ws-1', 'conv-2'),
        throwsA(
          isA<RunSettingsUnavailableException>().having(
            (e) => e.source,
            'source',
            RunSettingsSource.workspaceDefault,
          ),
        ),
      );
    });
  });

  group("a retry's overrides", () {
    Matcher refused(String code) =>
        throwsA(isA<ValidationException>().having((e) => e.code, 'code', code));

    test(
      'a model the workspace cannot run, or a malformed one, is refused',
      () async {
        conversation('conv-1', settings: _sonnet);
        final own = await resolver.forConversation('ws-1', 'conv-1');
        runnable = {'cc-harness/sonnet'};
        await expectLater(
          resolver.withOverrides(own, modelOverride: 'no-lane/model'),
          refused(RunActorResolver.unavailableKind),
        );
        await expectLater(
          resolver.withOverrides(own, modelOverride: 'cc-harness/gpt'),
          refused(RunActorResolver.unavailableKind),
        );
        await expectLater(
          resolver.withOverrides(own, modelOverride: 'nonsense'),
          refused('model_override_invalid'),
        );
        expect(await resolver.withOverrides(own), same(own));
      },
    );

    test('the effort carries over only to the same model and is checked '
        'against the model it runs on', () async {
      conversation('conv-1', settings: _opus);
      final own = await resolver.forConversation('ws-1', 'conv-1');
      runnable = {
        '${_opus.adapterId}/${_opus.modelId}@${_opus.effort}',
        'cc-harness/gpt',
        'cc-harness/gpt@low',
      };
      final other = await resolver.withOverrides(
        own,
        modelOverride: 'cc-harness/gpt',
      );
      expect(other.settings.modelId, 'gpt');
      expect(other.settings.effort, isNull);
      expect(
        (await resolver.withOverrides(
          own,
          modelOverride: '${_opus.adapterId}/${_opus.modelId}',
        )).settings,
        _opus,
      );
      expect(
        (await resolver.withOverrides(
          own,
          modelOverride: 'cc-harness/gpt',
          effortOverride: 'low',
        )).settings.effort,
        'low',
      );
      await expectLater(
        resolver.withOverrides(
          own,
          modelOverride: 'cc-harness/gpt',
          effortOverride: 'max',
        ),
        refused(RunActorResolver.unavailableKind),
      );
    });
  });

  group('checker', () {
    test("is read-only, on the verification's reviewer, else the goal's "
        "checker, else the space's, else the conversation's own", () async {
      conversation('conv-1', settings: _sonnet, skills: ['review']);
      checkers.bySpace['ws-1/sp-1'] = _gpt;
      goal('g-1', checker: _haiku, reviewer: _opus);
      goal('g-2', checker: _haiku);
      goal('g-3');
      Future<RunSettings> reviewerOf(String? goalId) async {
        final actor = await resolver.forRole(
          'ws-1',
          'conv-1',
          RunRole.checker,
          goalId: goalId,
        );
        expect(actor.readOnly, isTrue);
        expect(actor.role, RunRole.checker);
        expect(actor.skills, ['review']);
        return actor.settings;
      }

      expect(await reviewerOf('g-1'), _opus);
      expect(await reviewerOf('g-2'), _haiku);
      expect(await reviewerOf('g-3'), _gpt);
      expect(await reviewerOf(null), _sonnet);
    });

    test("ignores another conversation's goal", () async {
      conversation('conv-1', settings: _sonnet);
      goal('g-9', conversationId: 'conv-9', reviewer: _opus);
      expect(
        await resolver.checkerSettings('ws-1', 'conv-1', goalId: 'g-9'),
        _sonnet,
      );
    });

    test('with no model anywhere is refused', () async {
      conversation('conv-1');
      goal('g-3');
      expect(
        await resolver.refusalFor(
          'ws-1',
          'conv-1',
          role: RunRole.checker,
          goalId: 'g-3',
        ),
        RunSettingsMissingException.kind,
      );
      await expectLater(
        resolver.forRole('ws-1', 'conv-1', RunRole.checker, goalId: 'g-3'),
        throwsA(isA<RunSettingsMissingException>()),
      );
    });
  });

  group('child conversation', () {
    test('runs on its own settings, skills and read-only flag', () async {
      conversation('conv-1', settings: _sonnet);
      conversation(
        'child-1',
        parent: 'conv-1',
        state: SubAgentState.idle,
        settings: _haiku,
        skills: const ['lint'],
        readOnly: true,
      );
      final actor = await resolver.forRole('ws-1', 'child-1', RunRole.agent);
      expect(actor.role, RunRole.agent);
      expect(actor.conversationId, 'child-1');
      expect(actor.settings, _haiku);
      expect(actor.skills, ['lint']);
      expect(actor.readOnly, isTrue);
      expect(await resolver.refusalFor('ws-1', 'child-1'), isNull);
    });

    test('a missing one and a stopped one are refused', () async {
      conversation('conv-1', settings: _sonnet);
      conversation(
        'gone',
        parent: 'conv-1',
        state: SubAgentState.stopped,
        settings: _haiku,
      );
      expect(
        await resolver.refusalFor('ws-1', 'ghost'),
        WakeStateReasons.agentDeleted,
      );
      expect(
        await resolver.refusalFor('ws-1', 'gone'),
        WakeStateReasons.agentNotDispatchable,
      );
      await expectLater(
        resolver.forRole('ws-1', 'gone', RunRole.agent),
        throwsStateError,
      );
    });
  });
}
