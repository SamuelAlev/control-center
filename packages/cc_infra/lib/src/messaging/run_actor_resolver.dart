import 'package:cc_domain/cc_domain.dart'
    show
        RunSettingsMissingException,
        RunSettingsSource,
        RunSettingsUnavailableException,
        ValidationException;
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_goal_run.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/agent_goal_run_repository.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_admission.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/space_checker_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/effective_run_settings.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart'
    show predefinedAdapters;
import 'package:cc_infra/src/messaging/workspace_run_settings_reader.dart';

/// Resolves who a run in a conversation is ([RunActor]) from the stored
/// records, per call: the conversation's own settings, the workspace
/// default and the goal's checker. Nothing is cached, so an edit applies to
/// the next run.
///
/// - [RunRole.agent]: the conversation's one agent, on its effective
///   settings ([effectiveRunSettings]) with its instructions and skills; a
///   child conversation's agent is read-only when the child is.
/// - [RunRole.checker]: the goal review's run in the conversation it
///   checks: read-only, on the reviewer the goal's verification recorded,
///   else the goal's checker, else the space's, else the conversation's own
///   settings.
class RunActorResolver {
  /// Creates the resolver. `mayRun` says whether the workspace can run a
  /// lane, model and effort (`RunModelCatalog.mayRun`).
  const RunActorResolver({
    required this._conversations,
    required this._workspaceDefault,
    required this._spaceCheckers,
    required this._goals,
    required this._mayRun,
  });

  /// The `data.kind` of a refusal for run settings the workspace cannot run
  /// (a retry's model or effort, `conversation.setRunSettings`, and
  /// [RunSettingsUnavailableException]).
  static const String unavailableKind = RunSettingsUnavailableException.kind;

  final Future<bool> Function(String workspaceId, RunSettings settings) _mayRun;
  final ConversationRepository _conversations;
  final WorkspaceDefaultSettingsOf _workspaceDefault;
  final SpaceCheckerRepository? _spaceCheckers;
  final AgentGoalRunRepository? _goals;

  /// The conversation [conversationId] of [workspaceId], or null.
  Future<Conversation?> conversation(
    String workspaceId,
    String conversationId,
  ) async {
    final found = await _conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    return found == null || found.workspaceId != workspaceId ? null : found;
  }

  /// The settings the agent of [conversationId] runs on now: its own, else
  /// the workspace default; null with neither.
  Future<RunSettings?> settingsOf(
    String workspaceId,
    String conversationId,
  ) async {
    final found = await conversation(workspaceId, conversationId);
    if (found == null) {
      return null;
    }
    return effectiveRunSettings(found, await _workspaceDefault(workspaceId));
  }

  /// The agent of [conversationId] (a root or a child). Throws
  /// [RunSettingsMissingException] when neither the conversation nor the
  /// workspace names a model, or the conversation is not the workspace's,
  /// and [RunSettingsUnavailableException] (with its source) when the
  /// settings name a lane this server does not have.
  Future<RunActor> forConversation(
    String workspaceId,
    String conversationId,
  ) async {
    final found = await conversation(workspaceId, conversationId);
    final actor = found == null
        ? null
        : conversationRunActor(
            workspaceId: workspaceId,
            conversation: found,
            workspaceDefault: await _workspaceDefault(workspaceId),
          );
    if (actor == null) {
      throw const RunSettingsMissingException();
    }
    final settings = actor.settings;
    if (!predefinedAdapters.any((a) => a.id == settings.adapterId)) {
      throw unavailable(settings, own: found?.runSettings != null);
    }
    return actor;
  }

  /// The agent of [conversationId] (the conversation the person writes in,
  /// a child included) for a person's message, checked before the message
  /// is stored. Throws [RunSettingsMissingException] when no model is set,
  /// and [RunSettingsUnavailableException] when the one set (the
  /// conversation's own, or the workspace default) is not one this server
  /// can run now (a lane not installed, a model withdrawn, an effort it no
  /// longer takes): the composer answers both with a model picker.
  Future<RunActor> forMessage(String workspaceId, String conversationId) async {
    final found = await conversation(workspaceId, conversationId);
    final actor = await forConversation(workspaceId, conversationId);
    if (!await _mayRun(workspaceId, actor.settings)) {
      throw unavailable(actor.settings, own: found?.runSettings != null);
    }
    return actor;
  }

  /// The refusal of [settings] a server cannot run: the conversation's
  /// own ([own]) or the workspace default.
  static RunSettingsUnavailableException unavailable(
    RunSettings settings, {
    required bool own,
  }) => RunSettingsUnavailableException(
    adapterId: settings.adapterId,
    modelId: settings.modelId,
    effort: settings.effort,
    source: own
        ? RunSettingsSource.conversation
        : RunSettingsSource.workspaceDefault,
  );

  /// The actor a retry of a failed turn of [role] in [conversationId] runs:
  /// [withOverrides] of [forRole]'s actor. Without an override the agent's
  /// own settings are checked as a person's message is ([forMessage]):
  /// [RunSettingsUnavailableException], with its source, when they cannot
  /// run here now. A checker's settings are its goal's, checked as a wake
  /// checks them.
  Future<RunActor> forRetry(
    String workspaceId,
    String conversationId,
    RunRole role, {
    String? modelOverride,
    String? effortOverride,
  }) async {
    final own = await forRole(workspaceId, conversationId, role);
    if ((modelOverride?.trim() ?? '').isNotEmpty ||
        (effortOverride?.trim() ?? '').isNotEmpty) {
      return withOverrides(
        own,
        modelOverride: modelOverride,
        effortOverride: effortOverride,
      );
    }
    if (!await _mayRun(workspaceId, own.settings)) {
      if (role == RunRole.checker) {
        throw RunSettingsUnavailableException(
          adapterId: own.settings.adapterId,
          modelId: own.settings.modelId,
          effort: own.settings.effort,
          source: null,
        );
      }
      final found = await conversation(workspaceId, conversationId);
      throw unavailable(own.settings, own: found?.runSettings != null);
    }
    return own;
  }

  /// [own] with a retry's [modelOverride] (`adapter/model`) and
  /// [effortOverride], for that one run. The effort carries over only to the
  /// same model; another model runs at its default unless an effort is given.
  /// Throws a [ValidationException]: [modelOverrideInvalidKind] for an override
  /// that is not `adapter/model`, [unavailableKind] for a lane, model or
  /// effort the workspace cannot run.
  Future<RunActor> withOverrides(
    RunActor own, {
    String? modelOverride,
    String? effortOverride,
  }) async {
    final model = modelOverride?.trim() ?? '';
    final effort = effortOverride?.trim() ?? '';
    if (model.isEmpty && effort.isEmpty) {
      return own;
    }
    var settings = own.settings;
    if (model.isNotEmpty) {
      final ref = splitModelRef(model);
      if (ref == null) {
        throw const ValidationException(
          'A model override is adapter/model.',
          code: modelOverrideInvalidKind,
        );
      }
      final same =
          ref.adapterId == settings.adapterId &&
          ref.modelId == settings.modelId;
      settings = RunSettings(
        adapterId: ref.adapterId,
        modelId: ref.modelId,
        effort: same ? settings.effort : null,
      );
    }
    if (effort.isNotEmpty) {
      settings = RunSettings(
        adapterId: settings.adapterId,
        modelId: settings.modelId,
        effort: effort,
      );
    }
    if (!await _mayRun(own.workspaceId, settings)) {
      throw ValidationException(
        '${settings.adapterId}/${settings.modelId}'
        '${settings.effort == null ? '' : ' at ${settings.effort} effort'} '
        'is not something this workspace can run.',
        code: unavailableKind,
      );
    }
    return own.withSettings(settings);
  }

  /// The reviewer of [goalId]'s claim (see the class doc), or null when the
  /// goal is not the conversation's or no model is set anywhere.
  Future<RunSettings?> checkerSettings(
    String workspaceId,
    String conversationId, {
    required String? goalId,
  }) async {
    final goal = goalId == null
        ? null
        : await _goals?.getById(workspaceId, goalId);
    final own = goal != null && goal.conversationId == conversationId
        ? goal
        : null;
    return own?.verification?.reviewer ??
        own?.checker ??
        await _spaceCheckerOf(workspaceId, own) ??
        await settingsOf(workspaceId, conversationId);
  }

  Future<RunSettings?> _spaceCheckerOf(
    String workspaceId,
    AgentGoalRun? goal,
  ) async {
    if (goal == null) {
      return null;
    }
    return _spaceCheckers?.checkerOf(workspaceId, goal.spaceId);
  }

  /// The checker of [conversationId]: a read-only run in the conversation
  /// it checks, on [checkerSettings] for [goalId]. Throws
  /// [RunSettingsMissingException] when no model is set anywhere.
  Future<RunActor> checker(
    String workspaceId,
    String conversationId, {
    String? goalId,
  }) async {
    final settings = await checkerSettings(
      workspaceId,
      conversationId,
      goalId: goalId,
    );
    if (settings == null) {
      throw const RunSettingsMissingException();
    }
    final found = await conversation(workspaceId, conversationId);
    return RunActor(
      workspaceId: workspaceId,
      conversationId: conversationId,
      role: RunRole.checker,
      settings: settings,
      skills: found?.skills,
      readOnly: true,
    );
  }

  /// The actor of [role] in [conversationId]: [forConversation] for the
  /// agent, [checker] (reviewing [goalId]) for a checker. Throws
  /// [RunSettingsMissingException] when no model is set, and [StateError]
  /// for a child conversation that was closed (check [refusalFor] first).
  Future<RunActor> forRole(
    String workspaceId,
    String conversationId,
    RunRole role, {
    String? goalId,
  }) async {
    if (role == RunRole.checker) {
      return checker(workspaceId, conversationId, goalId: goalId);
    }
    final found = await conversation(workspaceId, conversationId);
    if (found?.subAgentState == SubAgentState.stopped) {
      throw StateError('Conversation $conversationId was closed');
    }
    return forConversation(workspaceId, conversationId);
  }

  /// Why a wake for [role] in [conversationId] cannot start a run (a
  /// `WakeStateReasons` kind), or null when it can: the conversation must
  /// exist ([WakeStateReasons.agentDeleted]) and not be archived with its
  /// tree ([WakeStateReasons.conversationArchived]), a child must not be
  /// closed ([WakeStateReasons.agentNotDispatchable]), and the run needs
  /// settings ([RunSettingsMissingException.kind]) the workspace can run
  /// ([RunSettingsUnavailableException.kind]).
  Future<String?> refusalFor(
    String workspaceId,
    String conversationId, {
    RunRole role = RunRole.agent,
    String? goalId,
  }) async {
    // Settings that a person's message would be refused on are refused
    // here too ([forMessage]): a wake and a send agree.
    Future<String?> runnable(RunSettings? settings) async => settings == null
        ? RunSettingsMissingException.kind
        : !await _mayRun(workspaceId, settings)
        ? RunSettingsUnavailableException.kind
        : null;
    final found = await conversation(workspaceId, conversationId);
    if (found == null) {
      return WakeStateReasons.agentDeleted;
    }
    if (found.status == ConversationStatus.archived) {
      return WakeStateReasons.conversationArchived;
    }
    if (role == RunRole.checker) {
      return runnable(
        await checkerSettings(workspaceId, conversationId, goalId: goalId),
      );
    }
    if (found.subAgentState == SubAgentState.stopped) {
      return WakeStateReasons.agentNotDispatchable;
    }
    return runnable(
      effectiveRunSettings(found, await _workspaceDefault(workspaceId)),
    );
  }
}
