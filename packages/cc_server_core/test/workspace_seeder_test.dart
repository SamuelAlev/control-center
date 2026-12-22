import 'dart:io';

import 'package:cc_domain/core/domain/ports/secret_store_port.dart';
import 'package:cc_domain/core/domain/services/webhook_secret_vault.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/workspaces/domain/constants/workspace_skill_seeds.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/best_effort_delete.dart';
import 'helpers/native_staging.dart';
import 'helpers/test_database.dart';

/// Proves the server-side workspace bootstrap: [WorkspaceSeeder] seeds the
/// default skills, the workspace's default run settings and the built-in
/// pipelines/triggers for a new workspace. This is what `runCcServer` runs on
/// `WorkspaceCreated`, so a thin client's freshly created workspace comes up
/// with them.
void main() {
  test('WorkspaceSeeder seeds the default skills, the default model and the '
      'built-in pipelines, once', () async {
    final tmp = Directory.systemTemp.createTempSync('cc_seeder');
    // The boot preflight refuses to start without the native libraries;
    // stage whatever this machine has into the data dir (see the helper).
    await stageServerNatives(tmp.path);
    addTearDown(() => deleteDirBestEffort(tmp));
    final seed = openSeedDatabases(tmp.path);
    addTearDown(seed.close);
    final global = seed.global;
    final dbs = seed.workspaces;

    const workspaceId = 'ws-seed';
    await global.workspaceRegistryDao.upsertWorkspace(
      const WorkspacesTableCompanion(
        id: Value(workspaceId),
        name: Value('Seeded'),
      ),
    );
    await dbs.create(workspaceId);

    final settings = DaoWorkspaceSettingsRepository(dbs);
    final firstUsable = RunSettings(
      adapterId: 'cc-harness',
      modelId: 'openai/gpt-5',
    );
    final pipelineRepo = PipelineRepositoryImpl(dbs);
    final triggerRepo = PipelineTriggerRepositoryImpl(
      dbs,
      global.workspaceRouteDao,
      WebhookSecretVault(InMemorySecretStore()),
    );

    final filesystem = WorkspaceFilesystemService(CcPaths(tmp.path));
    final seeder = WorkspaceSeeder(
      filesystem: filesystem,
      pipelineRepository: pipelineRepo,
      triggerRepository: triggerRepo,
      settingsRepository: settings,
      defaults: WorkspaceDefaultRunSettings(store: settings),
      firstUsableRunSettings: (_) async => firstUsable,
    );

    await seeder.seed(workspaceId);

    // The default skills are written.
    final skills = await filesystem.listSkillSlugs(workspaceId);
    expect(skills, containsAll(kDefaultWorkspaceSkills.keys));
    // The workspace runs on the first usable model until someone picks.
    expect(
      decodeRunSettingsSetting(
        await settings.get(workspaceId, defaultRunSettingsSettingKey),
      ),
      firstUsable,
    );

    // Built-in pipelines are seeded: the agentless index_code and the
    // ones with Agent nodes.
    final pipelines = await pipelineRepo.forWorkspace(workspaceId);
    expect(
      pipelines.any((t) => t.pipelineId == 'index_code'),
      isTrue,
      reason: 'the agentless index_code pipeline must always seed',
    );
    expect(
      pipelines.length,
      greaterThan(1),
      reason: 'pipelines with Agent nodes seed too',
    );

    // Idempotent: a second seed (e.g. an event re-fire) does not duplicate,
    // and a chosen default model is left alone.
    final chosen = RunSettings(adapterId: 'claude-code', modelId: 'sonnet');
    await settings.set(
      workspaceId,
      defaultRunSettingsSettingKey,
      encodeRunSettingsSetting(chosen),
    );
    await seeder.seed(workspaceId);
    expect(
      (await filesystem.listSkillSlugs(workspaceId)).length,
      skills.length,
    );
    expect(
      decodeRunSettingsSetting(
        await settings.get(workspaceId, defaultRunSettingsSettingKey),
      ),
      chosen,
    );
    final pipelinesAfter = await pipelineRepo.forWorkspace(workspaceId);
    expect(pipelinesAfter.length, pipelines.length);
  });
  test('a built-in trigger deleted when that was possible comes back, '
      'switched off', () async {
    final tmp = Directory.systemTemp.createTempSync('cc_seeder_tomb');
    await stageServerNatives(tmp.path);
    addTearDown(() => deleteDirBestEffort(tmp));
    final seed = openSeedDatabases(tmp.path);
    addTearDown(seed.close);
    final global = seed.global;
    final dbs = seed.workspaces;

    const workspaceId = 'ws-tomb';
    await global.workspaceRegistryDao.upsertWorkspace(
      const WorkspacesTableCompanion(
        id: Value(workspaceId),
        name: Value('Tomb'),
      ),
    );
    await dbs.create(workspaceId);

    final pipelineRepo = PipelineRepositoryImpl(dbs);
    final triggerRepo = PipelineTriggerRepositoryImpl(
      dbs,
      global.workspaceRouteDao,
      WebhookSecretVault(InMemorySecretStore()),
    );
    final seeder = WorkspaceSeeder(
      filesystem: WorkspaceFilesystemService(CcPaths(tmp.path)),
      pipelineRepository: pipelineRepo,
      triggerRepository: triggerRepo,
      settingsRepository: DaoWorkspaceSettingsRepository(dbs),
      defaults: WorkspaceDefaultRunSettings(
        store: DaoWorkspaceSettingsRepository(dbs),
      ),
      firstUsableRunSettings: (_) async => null,
    );

    await seeder.seed(workspaceId);
    final seeded = await triggerRepo.forWorkspace(workspaceId);
    final victim = seeded.firstWhere((t) => t.pipelineId == 'index_code');
    await triggerRepo.deleteById(workspaceId, victim.id);

    await seeder.reseedPipelines(workspaceId);
    await seeder.seed(workspaceId);

    final after = await triggerRepo.forWorkspace(workspaceId);
    final restored = after.where(
      (t) =>
          t.pipelineId == victim.pipelineId && t.eventType == victim.eventType,
    );
    // The set is the seed's, so the row returns; deleting it was how it was
    // stopped, so it returns off, and exactly once.
    expect(restored, hasLength(1));
    expect(restored.single.enabled, isFalse);
    expect(after.length, seeded.length);
  });
}
