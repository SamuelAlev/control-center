import 'dart:convert';

import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_ids.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_trigger_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/workspaces/domain/constants/workspace_skill_seeds.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/messaging/workspace_default_run_settings.dart';
import 'package:uuid/uuid.dart';

/// The run settings a new workspace starts on: the first model the server
/// can run for [workspaceId], or null when it can run none yet.
typedef FirstUsableRunSettings =
    Future<RunSettings?> Function(String workspaceId);

/// Seeds a workspace's default bootstrap: the default workspace skills, the
/// default run settings and the built-in pipelines with their triggers.
///
/// This is the SERVER's workspace bootstrap: it owns the database and the
/// on-disk skill files directly, so it runs where `cc_server` creates a
/// workspace (reacting to `WorkspaceCreated`), not on the thin client. Every
/// step is idempotent (a skill or a default that exists is left alone;
/// pipelines upsert, preserving the user's enabled choice), so a re-seed
/// never duplicates.
class WorkspaceSeeder {
  /// Creates a [WorkspaceSeeder] over the workspace-scoped write surfaces.
  ///
  /// [settingsRepository] holds the workspace's default run settings and the
  /// ledger of built-in triggers already seeded (see
  /// [seededTriggersSettingKey]). `firstUsableRunSettings` answers the model
  /// a new workspace defaults to.
  const WorkspaceSeeder({
    required this._filesystem,
    required this._pipelineRepository,
    required this._triggerRepository,
    required WorkspaceSettingsRepository settingsRepository,
    required this._firstUsableRunSettings,
    required this._defaults,
  }) : _settings = settingsRepository;

  final WorkspaceFilesystemPort _filesystem;
  final PipelineRepository _pipelineRepository;
  final PipelineTriggerRepository _triggerRepository;
  final WorkspaceSettingsRepository _settings;
  final FirstUsableRunSettings _firstUsableRunSettings;
  final WorkspaceDefaultRunSettings _defaults;

  /// Workspace setting holding the `pipelineId|eventType` keys of every
  /// built-in trigger this workspace has had, as a JSON list.
  ///
  /// It is the tombstone that keeps a deleted built-in trigger quiet: a key
  /// in the ledger with no row is one the user removed, so the reconcile
  /// that runs on every boot re-creates it switched off.
  static const String seededTriggersSettingKey =
      'pipelines.seeded_builtin_triggers';

  /// Seeds a freshly created [workspaceId]: its directories, the default
  /// workspace skills ([kDefaultWorkspaceSkills], each only when no skill of
  /// that slug exists), the workspace's default run settings (only when
  /// unset, from the first usable model; none leaves it unset) and the
  /// built-in pipelines. Failures are logged, never thrown: a new workspace must not
  /// be left half-seeded with an unhandled error.
  Future<void> seed(String workspaceId, {Set<String>? onlyPipelineIds}) async {
    try {
      await _filesystem.ensureWorkspaceDirs(workspaceId);
      await _seedSkills(workspaceId);
      await _seedDefaultRunSettings(workspaceId);
      await seedBuiltInPipelines(
        workspaceId: workspaceId,
        onlyPipelineIds: onlyPipelineIds,
      );
    } on Object catch (e, st) {
      CcInfraLog.error(
        'WorkspaceSeeder: failed to seed workspace $workspaceId',
        e,
        st,
      );
    }
  }

  /// Reconciles the built-in pipelines into an EXISTING [workspaceId]: the
  /// launch path, so a seed that CHANGED in a newer version reaches
  /// workspaces created before it (a pipeline added in a newer version has no
  /// other delivery path either). Skills and the default run settings are
  /// creation-time seeds and are not touched here, so a skill the workspace
  /// deleted stays deleted.
  ///
  /// Safe to run on every boot: [_upsertBuiltIn] writes nothing when the
  /// installed row already matches the seed.
  Future<void> reseedPipelines(
    String workspaceId, {
    Set<String>? onlyPipelineIds,
  }) async {
    try {
      await seedBuiltInPipelines(
        workspaceId: workspaceId,
        onlyPipelineIds: onlyPipelineIds,
      );
    } on Object catch (e, st) {
      CcInfraLog.error(
        'WorkspaceSeeder: failed to re-seed pipelines for workspace '
        '$workspaceId',
        e,
        st,
      );
    }
  }

  /// Seeds the built-in pipelines for a workspace with their triggers: the
  /// `skill_analysis` and `workspace_backup` pipelines and every pipeline of
  /// [builtInPipelineSeeds], each carrying its own Agent nodes.
  /// [onlyPipelineIds] narrows the set (the public demo keeps a few).
  Future<void> seedBuiltInPipelines({
    required String workspaceId,
    Set<String>? onlyPipelineIds,
  }) async {
    bool wanted(String id) =>
        onlyPipelineIds == null || onlyPipelineIds.contains(id);

    // Reconcile each pipeline's built-in trigger rows. Existing rows are left
    // untouched so the user's enable/filter choices survive a re-seed.
    final existingTriggerKeys = (await _triggerRepository.forWorkspace(
      workspaceId,
    )).map((t) => '${t.pipelineId}|${t.eventType}').toSet();

    for (final seed in [
      skillAnalysisPipeline(workspaceId),
      workspaceBackupPipeline(workspaceId),
      ...builtInPipelineSeeds(workspaceId: workspaceId),
    ]) {
      // A narrowed reconcile (the public demo keeps exactly two pipelines)
      // must not re-add everything it skipped at seed time.
      if (!wanted(seed.pipelineId)) {
        continue;
      }
      await _upsertBuiltIn(seed);
      await _seedBuiltInTriggers(
        workspaceId: workspaceId,
        pipelineId: seed.pipelineId,
        existingKeys: existingTriggerKeys,
      );
    }
  }

  /// Writes each default workspace skill whose slug the workspace does not
  /// have yet.
  Future<void> _seedSkills(String workspaceId) async {
    final existing = (await _filesystem.listSkillSlugs(workspaceId)).toSet();
    for (final MapEntry(key: slug, value: content)
        in kDefaultWorkspaceSkills.entries) {
      if (!existing.contains(slug)) {
        await _filesystem.writeSkillFile(workspaceId, slug, content);
      }
    }
  }

  /// Sets [defaultRunSettingsSettingKey] from the first usable model, unless
  /// the workspace already has a default: the first write wins
  /// ([WorkspaceDefaultRunSettings.seed]), so a member's pick made meanwhile
  /// stands.
  Future<void> _seedDefaultRunSettings(String workspaceId) async {
    final current = await _settings.get(
      workspaceId,
      defaultRunSettingsSettingKey,
    );
    if (decodeRunSettingsSetting(current) != null) {
      return;
    }
    final first = await _firstUsableRunSettings(workspaceId);
    if (first == null) {
      return;
    }
    await _defaults.seed(workspaceId, first);
  }

  /// Installs a built-in [seed] over whatever row holds its id.
  ///
  /// A built-in's id is the server's and its row read-only, so the stored row
  /// is the seed with one choice kept: `isEnabled`, and not even that for the
  /// always-on ones ([kAlwaysOnPipelineIds]). A row that differs in any
  /// other way (an older seed, or an edit from before built-ins were
  /// read-only) is replaced. Skip when unchanged (no boot write churn; `==`
  /// ignores `version`).
  Future<void> _upsertBuiltIn(PipelineDefinition seed) async {
    final existing = await _pipelineRepository.getById(
      seed.workspaceId,
      seed.pipelineId,
    );
    final next = seed.copyWith(
      isBuiltIn: true,
      isEnabled:
          kAlwaysOnPipelineIds.contains(seed.pipelineId) ||
          (existing?.isEnabled ?? seed.isEnabled),
    );
    if (existing == next) {
      return;
    }
    await _pipelineRepository.upsert(next);
  }

  /// Makes [pipelineId]'s trigger rows the set its seed ships: one row per
  /// seeded event type, no others. A built-in's triggers cannot be added or
  /// removed by anyone else, so a row for another event type is left over
  /// (an older seed's, or one added before built-ins were read-only) and goes.
  ///
  /// A row that is there keeps the workspace's settings for it: on or off,
  /// its schedule, its filters. Records inserted `pipelineId|eventType` keys
  /// in [existingKeys] so a single seed pass never double-inserts.
  Future<void> _seedBuiltInTriggers({
    required String workspaceId,
    required String pipelineId,
    required Set<String> existingKeys,
  }) async {
    final specs = builtInTriggerSeeds()[pipelineId];
    if (specs == null) {
      return;
    }
    final existing = await _triggerRepository.forWorkspace(workspaceId);
    final ledger = await _readSeededLedger(workspaceId);
    final ledgerBefore = ledger.length;
    final shipped = {for (final spec in specs) spec.eventType};
    for (final row in existing) {
      if (row.pipelineId == pipelineId && !shipped.contains(row.eventType)) {
        await _triggerRepository.deleteById(workspaceId, row.id);
        existingKeys.remove('$pipelineId|${row.eventType}');
      }
    }
    for (final spec in specs) {
      final key = '$pipelineId|${spec.eventType}';
      if (existingKeys.contains(key)) {
        ledger.add(key);
        // One repair, deliberately narrow: the repository-cleanup sweep shipped
        // as an opt-in weekly schedule, so on every existing workspace the row
        // sits DISABLED and the garbage collection never runs — worktree rows,
        // their code-graph partitions and their CoW copies just accumulate
        // (117 rows on a real host). It was never a user choice, so a seed that
        // now ships it enabled repairs the row rather than leaving it dead.
        // Scoped to this one pipeline + schedule trigger; every other trigger's
        // enable/disable state is still the user's.
        if (pipelineId == 'pr_merged_cleanup' &&
            spec.eventType == PipelineTrigger.scheduleEventType &&
            spec.enabled) {
          final row = existing
              .where(
                (t) =>
                    t.pipelineId == pipelineId &&
                    t.eventType == PipelineTrigger.scheduleEventType,
              )
              .firstOrNull;
          if (row != null && !row.enabled) {
            await _triggerRepository.update(row.copyWith(enabled: true));
          }
        }
        continue;
      }
      await _triggerRepository.insert(
        PipelineTrigger(
          id: const Uuid().v4(),
          eventType: spec.eventType,
          pipelineId: pipelineId,
          workspaceId: workspaceId,
          // Seeded before and gone now: someone deleted it, back when that
          // was possible. The row returns, since the set is the seed's, but
          // off: deleting it was how they stopped it firing.
          enabled: spec.enabled && !ledger.contains(key),
          cronExpression: spec.cronExpression,
          match: spec.match,
        ),
      );
      existingKeys.add(key);
      ledger.add(key);
    }
    if (ledger.length != ledgerBefore) {
      await _writeSeededLedger(workspaceId, ledger);
    }
  }

  Future<Set<String>> _readSeededLedger(String workspaceId) async {
    try {
      final raw = await _settings.get(workspaceId, seededTriggersSettingKey);
      if (raw == null || raw.isEmpty) {
        return <String>{};
      }
      final decoded = jsonDecode(raw);
      return decoded is List ? decoded.whereType<String>().toSet() : <String>{};
    } on Object catch (e) {
      CcInfraLog.warning(
        'WorkspaceSeeder: unreadable seeded-trigger ledger for $workspaceId: '
        '$e',
      );
      return <String>{};
    }
  }

  Future<void> _writeSeededLedger(String workspaceId, Set<String> keys) async {
    await _settings.set(
      workspaceId,
      seededTriggersSettingKey,
      jsonEncode(keys.toList()..sort()),
    );
  }
}
