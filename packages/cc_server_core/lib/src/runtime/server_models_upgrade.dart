import 'dart:async';

import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/workspace_events.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_host/cc_host.dart' show CcHostLog;
import 'package:cc_infra/cc_infra.dart'
    show
        AgentPromptSkillConversion,
        AgentPromptSource,
        WorkspaceDefaultRunSettings;
import 'package:cc_persistence/cc_persistence.dart'
    show AgentPromptsToConvert, WorkspaceDatabaseManager;

/// What the first boot after the upgrade to conversation run settings
/// finishes in one workspace, once its database converged:
///
/// 1. The instructions of the agents the upgrade removed become workspace
///    skills ([AgentPromptSkillConversion]); the saved prompts are discarded
///    only after the conversion succeeded, so a failed one is retried at the
///    next boot (the conversion skips what it already wrote).
/// 2. A workspace without default run settings gets the first model it can
///    run, so its conversations have something to run on.
///
/// Safe on every boot: with nothing saved and a default set it writes
/// nothing. Failures are logged per step, never thrown.
///
/// A workspace's run and a restore of that workspace never overlap
/// ([exclusive]): a restore writes the prompts of the file it brings in, and
/// a conversion running across it would discard them with its own.
class ServerModelsUpgrade {
  /// Creates the upgrade step.
  ServerModelsUpgrade({
    required this._readPrompts,
    required this._discardPrompts,
    required this._conversion,
    required this._settings,
    required this._defaults,
    required this._firstUsable,
  });

  /// The step over [workspaceDbs]: the prompts the schema upgrade saved
  /// beside each workspace's pre-upgrade copy.
  factory ServerModelsUpgrade.over(
    WorkspaceDatabaseManager workspaceDbs, {
    required AgentPromptSkillConversion conversion,
    required WorkspaceSettingsRepository settings,
    required WorkspaceDefaultRunSettings defaults,
    required Future<RunSettings?> Function(String workspaceId) firstUsable,
  }) => ServerModelsUpgrade(
    readPrompts: (workspaceId) async {
      final db = workspaceDbs.of(workspaceId);
      // The upgrade saves the prompts while the database converges, which
      // happens on its first query.
      await db.customSelect('SELECT 1').get();
      return db.readAgentPromptsToConvert();
    },
    discardPrompts: (workspaceId, token) =>
        workspaceDbs.of(workspaceId).discardAgentPromptsToConvert(token: token),
    conversion: conversion,
    settings: settings,
    defaults: defaults,
    firstUsable: firstUsable,
  );

  /// The prompts saved for a workspace with the token that ties them to
  /// its live database; a file another database left (a restore whose swap
  /// failed) reads as none.
  final Future<AgentPromptsToConvert> Function(String workspaceId) _readPrompts;

  /// Forgets the prompts of one token only: a file written since (a restore)
  /// carries another token and stays.
  final Future<void> Function(String workspaceId, String token) _discardPrompts;
  final AgentPromptSkillConversion _conversion;
  final WorkspaceSettingsRepository _settings;
  final WorkspaceDefaultRunSettings _defaults;
  final Future<RunSettings?> Function(String workspaceId) _firstUsable;

  /// Runs both steps for every workspace of [workspaceIds], in order, until
  /// [stopping] says the server is going down.
  Future<void> runAll(
    List<String> workspaceIds, {
    bool Function()? stopping,
  }) async {
    for (final workspaceId in workspaceIds) {
      if (stopping?.call() ?? false) {
        return;
      }
      await run(workspaceId);
    }
  }

  /// Runs both steps for each workspace [bus] reports restored: a backup
  /// from before the upgrade is converged on the way in, and its agents'
  /// instructions wait for this as they do after a boot.
  StreamSubscription<WorkspaceRestored> followRestores(DomainEventBus bus) =>
      bus.on<WorkspaceRestored>().listen((e) => unawaited(run(e.workspaceId)));

  /// Runs both steps for [workspaceId], after any restore of it in flight.
  Future<void> run(String workspaceId) => exclusive(workspaceId, () async {
    await _convertPrompts(workspaceId);
    await _seedDefaultRunSettings(workspaceId);
  });

  static final Map<String, Completer<void>> _tails = {};

  /// Runs [body] once nothing else holds [workspaceId]: this step's [run]
  /// and a workspace restore (`importWorkspace`) take it, so neither starts
  /// while the other is under way. Process-wide: one server, one data
  /// directory.
  static Future<T> exclusive<T>(
    String workspaceId,
    Future<T> Function() body,
  ) async {
    final previous = _tails[workspaceId]?.future;
    final done = Completer<void>();
    _tails[workspaceId] = done;
    try {
      await previous;
      return await body();
    } finally {
      done.complete();
      if (identical(_tails[workspaceId], done)) {
        _tails.remove(workspaceId);
      }
    }
  }

  Future<void> _convertPrompts(String workspaceId) async {
    try {
      final (:token, :prompts) = await _readPrompts(workspaceId);
      if (prompts.isEmpty) {
        return;
      }
      final slugs = await _conversion.convert(workspaceId, [
        for (final prompt in prompts)
          AgentPromptSource(
            id: prompt.id,
            name: prompt.name,
            title: prompt.title,
            persona: prompt.persona,
            systemPrompt: prompt.systemPrompt,
          ),
      ]);
      await _discardPrompts(workspaceId, token);
      if (slugs.isNotEmpty) {
        CcHostLog.info(
          'workspace $workspaceId: agent instructions became the skills '
          '${slugs.join(', ')}',
        );
      }
    } on Object catch (e) {
      CcHostLog.warning(
        'workspace $workspaceId: agent instructions not converted to skills '
        '(retried at the next boot): $e',
      );
    }
  }

  Future<void> _seedDefaultRunSettings(String workspaceId) async {
    try {
      final current = decodeRunSettingsSetting(
        await _settings.get(workspaceId, defaultRunSettingsSettingKey),
      );
      if (current != null) {
        return;
      }
      final first = await _firstUsable(workspaceId);
      if (first == null) {
        return;
      }
      // First write wins: a member's pick made meanwhile stands.
      await _defaults.seed(workspaceId, first);
    } on Object catch (e) {
      CcHostLog.warning(
        'workspace $workspaceId: default run settings not seeded: $e',
      );
    }
  }
}
