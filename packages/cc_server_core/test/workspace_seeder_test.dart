import 'dart:io';

import 'package:cc_domain/core/domain/ports/secret_store_port.dart';
import 'package:cc_domain/core/domain/services/webhook_secret_vault.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/best_effort_delete.dart';
import 'helpers/native_staging.dart';
import 'helpers/test_database.dart';

/// Proves the server-side workspace bootstrap: [WorkspaceSeeder] seeds the CEO +
/// specialist agents AND the built-in pipelines/triggers for a new
/// workspace. This is what `runCcServer` runs on `WorkspaceCreated` so a thin
/// client's freshly created workspace comes up with pipelines (the old in-process
/// desktop seeder no longer runs on a thin client).
void main() {
  test(
    'WorkspaceSeeder seeds CEO + specialists + built-in pipelines',
    () async {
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

      final agentRepo = DaoAgentRepository(dbs);
      final pipelineRepo = PipelineRepositoryImpl(dbs);
      final triggerRepo = PipelineTriggerRepositoryImpl(
        dbs,
        global.workspaceRouteDao,
        WebhookSecretVault(InMemorySecretStore()),
      );

      final seeder = WorkspaceSeeder(
        agentRepository: agentRepo,
        filesystem: WorkspaceFilesystemService(CcPaths(tmp.path)),
        pipelineRepository: pipelineRepo,
        triggerRepository: triggerRepo,
      );

      await seeder.seed(workspaceId);

      // CEO + the four specialists are created.
      final agents = await agentRepo.watchByWorkspace(workspaceId).first;
      expect(
        agents.map((a) => a.name).toSet(),
        containsAll(<String>[
          'ceo',
          'qa',
          'architect',
          'engineer',
          'librarian',
        ]),
      );

      // Built-in pipelines are seeded — the agentless index_code AND
      // the agent-bearing ones (specialists exist, so they aren't skipped).
      final pipelines = await pipelineRepo.forWorkspace(workspaceId);
      expect(
        pipelines.any((t) => t.pipelineId == 'index_code'),
        isTrue,
        reason: 'the agentless index_code pipeline must always seed',
      );
      expect(
        pipelines.length,
        greaterThan(1),
        reason: 'agent-bearing pipelines seed once specialists exist',
      );

      // Idempotent: a second seed (e.g. an event re-fire) does not duplicate.
      await seeder.seed(workspaceId);
      final agentsAfter = await agentRepo.watchByWorkspace(workspaceId).first;
      expect(agentsAfter.length, agents.length);
      final pipelinesAfter = await pipelineRepo.forWorkspace(workspaceId);
      expect(pipelinesAfter.length, pipelines.length);
    },
  );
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
      agentRepository: DaoAgentRepository(dbs),
      filesystem: WorkspaceFilesystemService(CcPaths(tmp.path)),
      pipelineRepository: pipelineRepo,
      triggerRepository: triggerRepo,
      settingsRepository: DaoWorkspaceSettingsRepository(dbs),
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
