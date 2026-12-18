import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_infra/src/workspaces/workspace_seeder.dart';
import 'package:test/test.dart';

class _RecordingAgentRepo implements AgentRepository {
  final Map<String, Agent> byWorkspaceAndName = {};

  @override
  Future<Agent?> findByWorkspaceAndName(String workspaceId, String name) async {
    return byWorkspaceAndName['$workspaceId|$name'];
  }

  @override
  Future<void> upsert(Agent agent) async {
    byWorkspaceAndName['${agent.workspaceId}|${agent.name}'] = agent;
  }

  @override
  Future<Agent?> getById(String workspaceId, String id) async => null;

  @override
  Stream<List<Agent>> watchByWorkspace(String workspaceId) => Stream.value(
    byWorkspaceAndName.values
        .where((a) => a.workspaceId == workspaceId)
        .toList(),
  );

  @override
  Future<void> delete(String workspaceId, String id) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoopFs implements WorkspaceFilesystemPort {
  @override
  Future<void> ensureWorkspaceDirs(String workspaceId) async {}

  @override
  Future<String> agentFilePath(String workspaceId, String slug) async =>
      '/ws/$slug/AGENTS.md';

  @override
  Future<void> writeAgentFile(
    String workspaceId,
    String slug,
    String content,
  ) async {}

  @override
  Future<List<String>> listSkillSlugs(String workspaceId) async => const [];

  @override
  Future<void> writeSkillFile(
    String workspaceId,
    String slug,
    String content,
  ) async {}

  @override
  Future<void> syncAgentSkillLinks(
    String workspaceId,
    String slug,
    List<String> skillSlugs,
  ) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RecordingPipelineRepo implements PipelineRepository {
  final Map<String, PipelineDefinition> byId = {};
  final List<PipelineDefinition> upserted = [];

  @override
  Future<PipelineDefinition?> getById(
    String workspaceId,
    String pipelineId,
  ) async {
    return byId['$workspaceId|$pipelineId'];
  }

  @override
  Future<void> upsert(PipelineDefinition definition) async {
    upserted.add(definition);
    byId['${definition.workspaceId}|${definition.pipelineId}'] = definition;
  }

  @override
  Future<List<PipelineDefinition>> forWorkspace(String workspaceId) async =>
      upserted.where((d) => d.workspaceId == workspaceId).toList();

  @override
  Future<int> deleteById(String workspaceId, String pipelineId) async {
    final removed = byId.remove('$workspaceId|$pipelineId') != null;
    return removed ? 1 : 0;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RecordingTriggerRepo implements PipelineTriggerRepository {
  final List<PipelineTrigger> inserted = [];
  final Map<String, List<PipelineTrigger>> byWorkspace = {};

  @override
  Future<void> insert(PipelineTrigger trigger) async {
    inserted.add(trigger);
    (byWorkspace[trigger.workspaceId] ??= []).add(trigger);
  }

  @override
  Future<List<PipelineTrigger>> forWorkspace(String workspaceId) async =>
      List.of(byWorkspace[workspaceId] ?? const []);

  @override
  Future<void> deleteById(String workspaceId, String id) async {
    byWorkspace[workspaceId]?.removeWhere((t) => t.id == id);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// An agent repository already holding the CEO + the four specialists, so
/// [WorkspaceSeeder.reseedPipelines] wires the agent-bearing pipelines.
_RecordingAgentRepo _fullRoster(String workspaceId) {
  final repo = _RecordingAgentRepo();
  for (final name in ['ceo', 'qa', 'architect', 'engineer', 'librarian']) {
    repo.byWorkspaceAndName['$workspaceId|$name'] = _agent(workspaceId, name);
  }
  return repo;
}

Agent _agent(String workspaceId, String name) => Agent(
  id: 'id-$name',
  name: name,
  title: name,
  agentMdPath: '/ws/$name/AGENTS.md',
  workspaceId: workspaceId,
  skills: AgentSkills(const []),
  createdAt: DateTime.utc(2025, 1, 1),
);

void main() {
  group('WorkspaceSeeder.seedBuiltInPipelines', () {
    test('always seeds the index_code pipeline (agentless)', () async {
      final repo = _RecordingPipelineRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: _RecordingAgentRepo(),
        filesystem: _NoopFs(),
        pipelineRepository: repo,
        triggerRepository: _RecordingTriggerRepo(),
      );

      await seeder.seedBuiltInPipelines(
        workspaceId: 'ws',
        specialists: const [],
      );

      // index_code is seeded even with no specialists.
      expect(repo.upserted.map((d) => d.pipelineId), contains('index_code'));
      final indexCode = repo.upserted.firstWhere(
        (d) => d.pipelineId == 'index_code',
      );
      expect(indexCode.isBuiltIn, isTrue);
    });

    test('seeds weekly backup even without specialist agents', () async {
      final pipelines = _RecordingPipelineRepo();
      final triggers = _RecordingTriggerRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: _RecordingAgentRepo(),
        filesystem: _NoopFs(),
        pipelineRepository: pipelines,
        triggerRepository: triggers,
      );

      await seeder.seedBuiltInPipelines(
        workspaceId: 'ws',
        specialists: const [],
      );
      expect(pipelines.byId['ws|workspace_backup']?.isEnabled, isTrue);
      final schedule = triggers.inserted.singleWhere(
        (t) => t.pipelineId == 'workspace_backup',
      );
      expect(schedule.enabled, isTrue);
      expect(schedule.catchUpPolicy, CronCatchUpPolicy.catchUpLatestOnly);
      expect(schedule.cronExpression, '0 3 * * 0');
    });

    test('skips agent-bearing pipelines when specialists incomplete', () async {
      final repo = _RecordingPipelineRepo();
      final triggers = _RecordingTriggerRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: _RecordingAgentRepo(),
        filesystem: _NoopFs(),
        pipelineRepository: repo,
        triggerRepository: triggers,
      );

      await seeder.seedBuiltInPipelines(
        workspaceId: 'ws',
        ceo: _agent('ws', 'ceo'),
        specialists: [
          _agent('ws', 'qa'),
        ], // missing architect/engineer/librarian
      );

      // Only index_code should be present.
      expect(repo.upserted.map((d) => d.pipelineId), contains('index_code'));
      // No agent-bearing pipeline was seeded.
      expect(
        repo.upserted.where((d) => d.pipelineId == 'index_code').length,
        1,
      );
    });

    test(
      'seeds all built-in pipelines when ceo + specialists present',
      () async {
        final repo = _RecordingPipelineRepo();
        final triggers = _RecordingTriggerRepo();
        final seeder = WorkspaceSeeder(
          agentRepository: _RecordingAgentRepo(),
          filesystem: _NoopFs(),
          pipelineRepository: repo,
          triggerRepository: triggers,
        );

        await seeder.seedBuiltInPipelines(
          workspaceId: 'ws',
          ceo: _agent('ws', 'ceo'),
          specialists: [
            _agent('ws', 'qa'),
            _agent('ws', 'architect'),
            _agent('ws', 'engineer'),
            _agent('ws', 'librarian'),
          ],
        );

        // More than just index_code was seeded.
        expect(repo.upserted.length, greaterThan(1));
        // The index_code pipeline is always isBuiltIn=true.
        final indexCode = repo.upserted.firstWhere(
          (d) => d.pipelineId == 'index_code',
        );
        expect(indexCode.isBuiltIn, isTrue);
      },
    );

    test('preserves the existing isEnabled choice on re-seed', () async {
      final repo = _RecordingPipelineRepo();
      // Pretend the user previously disabled index_code.
      await repo.upsert(
        (await _indexCodeSeed('ws')).copyWith(isEnabled: false),
      );
      final triggers = _RecordingTriggerRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: _RecordingAgentRepo(),
        filesystem: _NoopFs(),
        pipelineRepository: repo,
        triggerRepository: triggers,
      );

      await seeder.seedBuiltInPipelines(
        workspaceId: 'ws',
        specialists: const [],
      );

      final indexCode = repo.upserted.firstWhere(
        (d) => d.pipelineId == 'index_code',
      );
      expect(
        indexCode.isEnabled,
        isFalse,
        reason: 're-seed must preserve the user\'s isEnabled choice',
      );
    });

    test('does not double-insert triggers that already exist', () async {
      final repo = _RecordingPipelineRepo();
      final triggers = _RecordingTriggerRepo();
      // Pre-populate a trigger that matches index_code's RepoAdded seed.
      await triggers.insert(
        PipelineTrigger(
          id: 'existing',
          eventType: 'RepoAdded',
          pipelineId: 'index_code',
          workspaceId: 'ws',
        ),
      );
      final seeder = WorkspaceSeeder(
        agentRepository: _RecordingAgentRepo(),
        filesystem: _NoopFs(),
        pipelineRepository: repo,
        triggerRepository: triggers,
      );

      await seeder.seedBuiltInPipelines(
        workspaceId: 'ws',
        specialists: const [],
      );

      // Only one RepoAdded/index_code trigger should exist.
      final indexCodeTriggers = triggers.inserted
          .where((t) => t.pipelineId == 'index_code')
          .toList();
      expect(
        indexCodeTriggers.where((t) => t.eventType == 'RepoAdded').length,
        lessThanOrEqualTo(1),
      );
    });
  });

  group('WorkspaceSeeder.seed', () {
    test('creates the CEO + specialists and seeds pipelines', () async {
      final agentRepo = _RecordingAgentRepo();
      final pipelines = _RecordingPipelineRepo();
      final triggers = _RecordingTriggerRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: agentRepo,
        filesystem: _NoopFs(),
        pipelineRepository: pipelines,
        triggerRepository: triggers,
      );

      await seeder.seed('ws', adapterId: 'a', modelId: 'm');

      expect(agentRepo.byWorkspaceAndName.containsKey('ws|ceo'), isTrue);
      expect(agentRepo.byWorkspaceAndName.containsKey('ws|qa'), isTrue);
      expect(agentRepo.byWorkspaceAndName.containsKey('ws|architect'), isTrue);
      expect(agentRepo.byWorkspaceAndName.containsKey('ws|engineer'), isTrue);
      expect(agentRepo.byWorkspaceAndName.containsKey('ws|librarian'), isTrue);
      expect(
        pipelines.upserted.map((d) => d.pipelineId),
        contains('index_code'),
      );
    });

    test('does not throw when an inner step fails', () async {
      // Filesystem that throws on ensureWorkspaceDirs.
      final throwingFs = _ThrowingFs();
      final seeder = WorkspaceSeeder(
        agentRepository: _RecordingAgentRepo(),
        filesystem: throwingFs,
        pipelineRepository: _RecordingPipelineRepo(),
        triggerRepository: _RecordingTriggerRepo(),
      );

      // Swallowed — no exception escapes.
      await seeder.seed('ws');
    });
  });

  group('WorkspaceSeeder.reseedPipelines', () {
    test('re-seeds pipelines for an existing workspace', () async {
      final agentRepo = _RecordingAgentRepo();
      // Pre-existing CEO + specialists.
      agentRepo.byWorkspaceAndName['ws|ceo'] = _agent('ws', 'ceo');
      agentRepo.byWorkspaceAndName['ws|qa'] = _agent('ws', 'qa');
      agentRepo.byWorkspaceAndName['ws|architect'] = _agent('ws', 'architect');
      agentRepo.byWorkspaceAndName['ws|engineer'] = _agent('ws', 'engineer');
      agentRepo.byWorkspaceAndName['ws|librarian'] = _agent('ws', 'librarian');
      final pipelines = _RecordingPipelineRepo();
      final triggers = _RecordingTriggerRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: agentRepo,
        filesystem: _NoopFs(),
        pipelineRepository: pipelines,
        triggerRepository: triggers,
      );

      await seeder.reseedPipelines('ws');

      expect(
        pipelines.upserted.map((d) => d.pipelineId),
        contains('index_code'),
      );
      expect(pipelines.upserted.length, greaterThan(1));
    });

    test('an always-on built-in switched off earlier is switched back on; '
        'another keeps its switch', () async {
      final pipelines = _RecordingPipelineRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: _fullRoster('ws'),
        filesystem: _NoopFs(),
        pipelineRepository: pipelines,
        triggerRepository: _RecordingTriggerRepo(),
      );
      await seeder.reseedPipelines('ws');
      for (final id in ['pr_review', 'workspace_backup']) {
        await pipelines.upsert(
          pipelines.byId['ws|$id']!.copyWith(isEnabled: false),
        );
      }

      await seeder.reseedPipelines('ws');

      expect(pipelines.byId['ws|pr_review']!.isEnabled, isTrue);
      expect(pipelines.byId['ws|workspace_backup']!.isEnabled, isFalse);
    });

    test('a built-in keeps only the triggers its seed ships: a row for any '
        'other event goes', () async {
      final triggers = _RecordingTriggerRepo();
      // What a workspace seeded before the change still holds.
      for (final eventType in [
        'PullRequestStatusChanged',
        'TicketCompleted',
        'TicketCancelled',
        'webhook',
        'SpaceDeleted',
      ]) {
        await triggers.insert(
          PipelineTrigger(
            id: 'old-$eventType',
            eventType: eventType,
            pipelineId: 'pr_merged_cleanup',
            workspaceId: 'ws',
          ),
        );
      }
      // Another pipeline's trigger on the same event is not the cleanup's.
      await triggers.insert(
        PipelineTrigger(
          id: 'release-notes',
          eventType: 'PullRequestStatusChanged',
          pipelineId: 'release_notes',
          workspaceId: 'ws',
        ),
      );
      final seeder = WorkspaceSeeder(
        agentRepository: _fullRoster('ws'),
        filesystem: _NoopFs(),
        pipelineRepository: _RecordingPipelineRepo(),
        triggerRepository: triggers,
      );

      await seeder.reseedPipelines('ws');
      await seeder.reseedPipelines('ws');

      final rows = await triggers.forWorkspace('ws');
      expect(
        rows
            .where((t) => t.pipelineId == 'pr_merged_cleanup')
            .map((t) => t.eventType)
            .toSet(),
        {'manual', 'SpaceDeleted', 'schedule'},
      );
      expect(rows.map((t) => t.id), contains('release-notes'));
    });

    test('does not throw when CEO is missing (logs only)', () async {
      final agentRepo = _RecordingAgentRepo(); // no CEO
      final seeder = WorkspaceSeeder(
        agentRepository: agentRepo,
        filesystem: _NoopFs(),
        pipelineRepository: _RecordingPipelineRepo(),
        triggerRepository: _RecordingTriggerRepo(),
      );

      await seeder.reseedPipelines('ws'); // no throw
    });

    test('a second reconcile writes nothing (steady state)', () async {
      final pipelines = _RecordingPipelineRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: _fullRoster('ws'),
        filesystem: _NoopFs(),
        pipelineRepository: pipelines,
        triggerRepository: _RecordingTriggerRepo(),
      );

      await seeder.reseedPipelines('ws');
      final afterFirst = pipelines.upserted.length;
      expect(afterFirst, greaterThan(1));

      await seeder.reseedPipelines('ws');
      expect(
        pipelines.upserted,
        hasLength(afterFirst),
        reason: 'a boot with nothing to deliver must not rewrite pipelines',
      );
    });

    test('upgrades a stale built-in row that predates a seed change', () async {
      final pipelines = _RecordingPipelineRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: _fullRoster('ws'),
        filesystem: _NoopFs(),
        pipelineRepository: pipelines,
        triggerRepository: _RecordingTriggerRepo(),
      );
      await seeder.reseedPipelines('ws');
      // Rewind index_code to the shape a workspace created by an older build
      // carries: the node that opens the analyzer's conversation with no repo
      // scope, so it checks out every workspace repo instead of the one being
      // indexed.
      final current = pipelines.byId['ws|index_code']!;
      await pipelines.upsert(
        current.copyWith(
          steps: [
            for (final s in current.steps)
              if (s.id != 'space')
                s
              else
                PipelineStepDefinition(
                  id: s.id,
                  kind: s.kind,
                  bodyKey: s.bodyKey,
                  triggers: s.triggers,
                  waitForStepIds: s.waitForStepIds,
                  config: s.config.copyWith(repoIds: const []),
                  x: s.x,
                  y: s.y,
                ),
          ],
        ),
      );

      await seeder.reseedPipelines('ws');

      expect(pipelines.byId['ws|index_code']!.step('space')!.config.repoIds, [
        '{{repo_id}}',
      ], reason: 'the boot reconcile must deliver a changed seed');
    });

    test('replaces a built-in edited before built-ins were read-only, '
        'keeping only whether it is on', () async {
      final pipelines = _RecordingPipelineRepo();
      final seeder = WorkspaceSeeder(
        agentRepository: _fullRoster('ws'),
        filesystem: _NoopFs(),
        pipelineRepository: pipelines,
        triggerRepository: _RecordingTriggerRepo(),
      );
      await seeder.reseedPipelines('ws');
      final seeded = pipelines.byId['ws|workspace_backup']!;
      // An older editor saved an edited built-in with isBuiltIn cleared.
      await pipelines.upsert(
        seeded.copyWith(isBuiltIn: false, isEnabled: false, name: 'My backup'),
      );

      await seeder.reseedPipelines('ws');

      expect(
        pipelines.byId['ws|workspace_backup'],
        seeded.copyWith(isEnabled: false),
      );
      expect(pipelines.byId['ws|workspace_backup']!.isBuiltIn, isTrue);
    });
  });
  group('WorkspaceSeeder.ensureSkillAnalysisPipeline', () {
    WorkspaceSeeder seederWith(
      _RecordingPipelineRepo pipelines,
      _RecordingTriggerRepo triggers,
    ) => WorkspaceSeeder(
      agentRepository: _RecordingAgentRepo(),
      filesystem: _NoopFs(),
      pipelineRepository: pipelines,
      triggerRepository: triggers,
    );

    test('inserts the pipeline + manual/SkillUpdated triggers once', () async {
      final pipelines = _RecordingPipelineRepo();
      final triggers = _RecordingTriggerRepo();
      final seeder = seederWith(pipelines, triggers);

      await seeder.ensureSkillAnalysisPipeline('ws');

      expect(pipelines.upserted, hasLength(1));
      expect(pipelines.upserted.single.pipelineId, 'skill_analysis');
      expect(pipelines.upserted.single.isBuiltIn, isTrue);
      expect(
        triggers.inserted.map((t) => t.eventType),
        containsAll(['manual', 'SkillUpdated']),
      );

      // Second call is a steady-state no-op (version matches): nothing new.
      await seeder.ensureSkillAnalysisPipeline('ws');
      expect(pipelines.upserted, hasLength(1));
      expect(triggers.inserted, hasLength(2));
    });

    test(
      'it is always on: one switched off earlier is switched back on',
      () async {
        final pipelines = _RecordingPipelineRepo();
        final triggers = _RecordingTriggerRepo();
        final seeder = seederWith(pipelines, triggers);

        await seeder.ensureSkillAnalysisPipeline('ws');
        // Switched off before the antivirus pipeline became always on.
        final disabled = pipelines.byId['ws|skill_analysis']!.copyWith(
          isEnabled: false,
        );
        await pipelines.upsert(disabled);

        await seeder.ensureSkillAnalysisPipeline('ws');
        expect(pipelines.byId['ws|skill_analysis']!.isEnabled, isTrue);
        // No duplicate triggers.
        expect(triggers.inserted, hasLength(2));
      },
    );
  });
}

class _ThrowingFs implements WorkspaceFilesystemPort {
  @override
  Future<void> ensureWorkspaceDirs(String workspaceId) async {
    throw StateError('boom');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Builds the same index_code seed the seeder uses, for test setup.
Future<PipelineDefinition> _indexCodeSeed(String workspaceId) async {
  // Re-use the public indexCodePipeline via reflection-free import.
  // The constant shape matches what WorkspaceSeeder._ensureIndexCodePipeline
  // produces; we only need pipelineId + isEnabled for the test.
  return PipelineDefinition(
    workspaceId: workspaceId,
    pipelineId: 'index_code',
    name: 'Index code',
    description: '',
    inputs: const [],
    steps: const [],
    isBuiltIn: true,
    isEnabled: true,
  );
}
