import 'dart:convert';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_ids.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_trigger_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/workspaces/create_ceo_agent.dart';
import 'package:cc_infra/src/workspaces/create_specialist_agents.dart';
import 'package:uuid/uuid.dart';

/// Seeds a workspace's default bootstrap: the CEO + specialist agents and the
/// built-in pipelines (wiring per-node `agentId` config to the seeded
/// specialists) and their triggers.
///
/// This is the SERVER's workspace bootstrap — it owns the database and the
/// on-disk agent/skill files directly, so it runs where `cc_server` creates a
/// workspace (reacting to `WorkspaceCreated`), not on the thin client. Every
/// step is idempotent (agents return existing rows by slug; pipelines upsert,
/// preserving the user's enabled choice), so a re-seed never duplicates.
class WorkspaceSeeder {
  /// Creates a [WorkspaceSeeder] over the workspace-scoped write surfaces.
  ///
  /// [settingsRepository] holds the ledger of built-in triggers already seeded
  /// (see [seededTriggersSettingKey]); without one, a deleted built-in trigger
  /// is re-created on the next reconcile.
  const WorkspaceSeeder({
    required this._agentRepository,
    required this._filesystem,
    required this._pipelineRepository,
    required this._triggerRepository,
    WorkspaceSettingsRepository? settingsRepository,
  }) : _settings = settingsRepository;

  final AgentRepository _agentRepository;
  final WorkspaceFilesystemPort _filesystem;
  final PipelineRepository _pipelineRepository;
  final PipelineTriggerRepository _triggerRepository;
  final WorkspaceSettingsRepository? _settings;

  /// Workspace setting holding the `pipelineId|eventType` keys of every
  /// built-in trigger this workspace has had, as a JSON list.
  ///
  /// It is the tombstone that makes deleting a built-in trigger stick: a
  /// key in the ledger with no row is one the user removed, so the reconcile
  /// that runs on every boot leaves it removed instead of re-creating it.
  static const String seededTriggersSettingKey =
      'pipelines.seeded_builtin_triggers';

  /// Seeds the CEO + specialist agents and the built-in pipelines for a
  /// freshly created [workspaceId]. [adapterId]/[modelId] are stamped on the
  /// created agents when supplied (the inference backend); null leaves them
  /// unset for the user to configure. Failures are logged, never thrown — a new
  /// workspace must not be left half-seeded with an unhandled error.
  Future<void> seed(
    String workspaceId, {
    String? adapterId,
    String? modelId,
    Set<String>? onlyPipelineIds,
  }) async {
    try {
      final ceo = await CreateCeoAgentUseCase(
        agentRepository: _agentRepository,
        filesystemService: _filesystem,
      ).execute(workspaceId, adapterId: adapterId, modelId: modelId);
      final specialists =
          await CreateSpecialistAgentsUseCase(
            agentRepository: _agentRepository,
            filesystemService: _filesystem,
          ).execute(
            workspaceId,
            ceoAgentId: ceo.id,
            adapterId: adapterId,
            modelId: modelId,
          );
      await seedBuiltInPipelines(
        workspaceId: workspaceId,
        ceo: ceo,
        specialists: specialists,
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

  /// Reconciles the built-in pipelines into an EXISTING [workspaceId]
  /// — the launch path, so a seed that CHANGED in a newer version reaches
  /// workspaces created before it (a pipeline added in a newer version has no
  /// other delivery path either). Looks up the workspace's existing
  /// CEO/specialists to wire the agent-bearing pipelines.
  ///
  /// Safe to run on every boot: [_upsertBuiltIn] skips a pipeline the user took
  /// over and writes nothing when the installed row already matches the seed.
  Future<void> reseedPipelines(
    String workspaceId, {
    Set<String>? onlyPipelineIds,
  }) async {
    try {
      final ceo = await _agentRepository.findByWorkspaceAndName(
        workspaceId,
        'ceo',
      );
      final specialists = await _agentRepository
          .watchByWorkspace(workspaceId)
          .first;
      await seedBuiltInPipelines(
        workspaceId: workspaceId,
        ceo: ceo,
        specialists: specialists,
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

  /// Seeds the built-in pipelines for a workspace, wiring per-node
  /// `agentId` config to the supplied specialist agents. The agentless
  /// `skill_analysis` and `index_code` pipelines are always ensured; the
  /// agent-bearing pipelines are skipped when the specialists aren't all
  /// available.
  Future<void> seedBuiltInPipelines({
    required String workspaceId,
    Agent? ceo,
    List<Agent> specialists = const [],
    Set<String>? onlyPipelineIds,
  }) async {
    bool wanted(String id) =>
        onlyPipelineIds == null || onlyPipelineIds.contains(id);

    // The skills-antivirus pipeline is agentless — always ensure it, even for
    // workspaces whose specialist agents aren't available.
    if (wanted('skill_analysis')) {
      await ensureSkillAnalysisPipeline(workspaceId);
    }

    if (wanted('workspace_backup')) {
      await _upsertBuiltIn(workspaceBackupPipeline(workspaceId));
      final existingKeys = (await _triggerRepository.forWorkspace(
        workspaceId,
      )).map((t) => '${t.pipelineId}|${t.eventType}').toSet();
      await _seedBuiltInTriggers(
        workspaceId: workspaceId,
        pipelineId: 'workspace_backup',
        existingKeys: existingKeys,
      );
    }

    Agent? bySlug(String slug) {
      for (final a in specialists) {
        if (a.name == slug) {
          return a;
        }
      }
      return null;
    }

    final qa = bySlug('qa');
    final architect = bySlug('architect');
    final engineer = bySlug('engineer');
    final librarian = bySlug('librarian');
    if (ceo == null ||
        qa == null ||
        architect == null ||
        engineer == null ||
        librarian == null) {
      // Specialists weren't fully created — skip the agent-based pipelines, but
      // still seed the code indexer: it is agentless in this form.
      //
      // With the specialists present the indexer is seeded by the loop below
      // instead, in its richer librarian-bearing form. Seeding both forms in
      // one pass would rewrite the pipeline on every boot and briefly strip
      // its `analyze` node, so exactly one of the two paths runs.
      if (wanted('index_code')) {
        await _ensureIndexCodePipeline(workspaceId);
      }
      return;
    }

    final ids = BuiltInAgentIds(
      qa: qa.id,
      architect: architect.id,
      engineer: engineer.id,
      librarian: librarian.id,
      ceo: ceo.id,
    );
    // Reconcile each pipeline's built-in trigger rows. Existing rows are left
    // untouched so the user's enable/filter choices survive a re-seed.
    final existingTriggerKeys = (await _triggerRepository.forWorkspace(
      workspaceId,
    )).map((t) => '${t.pipelineId}|${t.eventType}').toSet();

    for (final seed in builtInPipelineSeeds(
      workspaceId: workspaceId,
      agentIds: ids,
    )) {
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
    final settings = _settings;
    if (settings == null) {
      return <String>{};
    }
    try {
      final raw = await settings.get(workspaceId, seededTriggersSettingKey);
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
    final settings = _settings;
    if (settings == null) {
      return;
    }
    await settings.set(
      workspaceId,
      seededTriggersSettingKey,
      jsonEncode(keys.toList()..sort()),
    );
  }

  /// Ensures the agentless `index_code` pipeline + its `RepoAdded` trigger exist
  /// for [workspaceId] (idempotent; preserves the user's enabled choice).
  Future<void> _ensureIndexCodePipeline(String workspaceId) async {
    await _upsertBuiltIn(indexCodePipeline(workspaceId));

    final existingKeys = (await _triggerRepository.forWorkspace(
      workspaceId,
    )).map((t) => '${t.pipelineId}|${t.eventType}').toSet();
    await _seedBuiltInTriggers(
      workspaceId: workspaceId,
      pipelineId: 'index_code',
      existingKeys: existingKeys,
    );
  }

  /// Ensures the agentless `skill_analysis` pipeline (the skills antivirus as
  /// a pipeline) + its manual/`SkillUpdated` triggers exist for [workspaceId].
  ///
  /// PUBLIC (unlike [_ensureIndexCodePipeline]) so a caller holding no agents
  /// can install it on its own. Read-only in steady state and never clobbers a
  /// user-owned copy — see [_upsertBuiltIn].
  Future<void> ensureSkillAnalysisPipeline(String workspaceId) async {
    final seed = skillAnalysisPipeline(workspaceId);
    await _upsertBuiltIn(seed);

    final existingKeys = (await _triggerRepository.forWorkspace(
      workspaceId,
    )).map((t) => '${t.pipelineId}|${t.eventType}').toSet();
    await _seedBuiltInTriggers(
      workspaceId: workspaceId,
      pipelineId: seed.pipelineId,
      existingKeys: existingKeys,
    );
  }
}
