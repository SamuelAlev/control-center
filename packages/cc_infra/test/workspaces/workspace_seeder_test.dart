import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/model_routing/domain/services/model_catalog.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_domain/features/workspaces/domain/constants/workspace_skill_seeds.dart';
import 'package:cc_harness/provider.dart' show HarnessModelInfo;
import 'package:cc_infra/src/detection/acp_models_service.dart';
import 'package:cc_infra/src/detection/claude_code_model_catalog.dart';
import 'package:cc_infra/src/detection/claude_code_model_probe.dart';
import 'package:cc_infra/src/messaging/workspace_default_run_settings.dart';
import 'package:cc_infra/src/model_routing/run_model_catalog.dart';
import 'package:cc_infra/src/workspaces/workspace_seeder.dart';
import 'package:test/test.dart';

class _SkillFs implements WorkspaceFilesystemPort {
  _SkillFs([Map<String, String>? skills]) : skills = skills ?? {};

  final Map<String, String> skills;
  final List<String> written = [];
  final List<String> ensured = [];

  @override
  Future<void> ensureWorkspaceDirs(String workspaceId) async =>
      ensured.add(workspaceId);

  @override
  Future<List<String>> listSkillSlugs(String workspaceId) async =>
      skills.keys.toList();

  @override
  Future<void> writeSkillFile(
    String workspaceId,
    String slug,
    String content,
  ) async {
    written.add(slug);
    skills[slug] = content;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ThrowingFs implements WorkspaceFilesystemPort {
  @override
  Future<void> ensureWorkspaceDirs(String workspaceId) async =>
      throw StateError('boom');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Settings
    implements WorkspaceSettingsRepository, WorkspaceSettingFirstWrite {
  final Map<String, String> values = {};

  @override
  Future<bool> setIfAbsent(String workspaceId, String key, String value) async {
    if (values.containsKey('$workspaceId|$key')) {
      return false;
    }
    values['$workspaceId|$key'] = value;
    return true;
  }

  @override
  Future<String?> get(String workspaceId, String key) async =>
      values['$workspaceId|$key'];

  @override
  Future<void> set(String workspaceId, String key, String? value) async {
    if (value == null) {
      values.remove('$workspaceId|$key');
    } else {
      values['$workspaceId|$key'] = value;
    }
  }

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

final RunSettings _first = RunSettings(
  adapterId: 'cc-harness',
  modelId: 'openai/gpt-5',
  effort: 'medium',
);

WorkspaceSeeder _seeder({
  WorkspaceFilesystemPort? filesystem,
  _RecordingPipelineRepo? pipelines,
  _RecordingTriggerRepo? triggers,
  _Settings? settings,
  RunSettings? firstUsable,
  List<String>? lookups,
  Future<void> Function()? duringLookup,
}) {
  final store = settings ?? _Settings();
  return WorkspaceSeeder(
    filesystem: filesystem ?? _SkillFs(),
    pipelineRepository: pipelines ?? _RecordingPipelineRepo(),
    triggerRepository: triggers ?? _RecordingTriggerRepo(),
    settingsRepository: store,
    defaults: WorkspaceDefaultRunSettings(store: store),
    firstUsableRunSettings: (workspaceId) async {
      lookups?.add(workspaceId);
      await duringLookup?.call();
      return firstUsable;
    },
  );
}

void main() {
  group('WorkspaceSeeder.seedBuiltInPipelines', () {
    test('seeds every built-in pipeline, with no agents to wait for', () async {
      final repo = _RecordingPipelineRepo();
      await _seeder(pipelines: repo).seedBuiltInPipelines(workspaceId: 'ws');

      final ids = repo.upserted.map((d) => d.pipelineId).toSet();
      expect(ids, containsAll(['skill_analysis', 'workspace_backup']));
      expect(
        ids,
        containsAll(
          builtInPipelineSeeds(workspaceId: 'ws').map((d) => d.pipelineId),
        ),
      );
      expect(ids, contains('index_code'));
      expect(repo.upserted.every((d) => d.isBuiltIn), isTrue);
    });

    test('narrows to the pipelines asked for', () async {
      final repo = _RecordingPipelineRepo();
      await _seeder(pipelines: repo).seedBuiltInPipelines(
        workspaceId: 'ws',
        onlyPipelineIds: {'index_code'},
      );
      expect(repo.upserted.map((d) => d.pipelineId).toSet(), {'index_code'});
    });

    test('seeds the weekly backup on, on its schedule', () async {
      final pipelines = _RecordingPipelineRepo();
      final triggers = _RecordingTriggerRepo();
      await _seeder(
        pipelines: pipelines,
        triggers: triggers,
      ).seedBuiltInPipelines(workspaceId: 'ws');

      expect(pipelines.byId['ws|workspace_backup']?.isEnabled, isTrue);
      final schedule = triggers.inserted.singleWhere(
        (t) => t.pipelineId == 'workspace_backup',
      );
      expect(schedule.enabled, isTrue);
      expect(schedule.catchUpPolicy, CronCatchUpPolicy.catchUpLatestOnly);
      expect(schedule.cronExpression, '0 3 * * 0');
    });

    test('preserves the existing isEnabled choice on re-seed', () async {
      final repo = _RecordingPipelineRepo();
      await _seeder(pipelines: repo).seedBuiltInPipelines(workspaceId: 'ws');
      await repo.upsert(
        repo.byId['ws|workspace_backup']!.copyWith(isEnabled: false),
      );

      await _seeder(pipelines: repo).seedBuiltInPipelines(workspaceId: 'ws');

      expect(
        repo.byId['ws|workspace_backup']!.isEnabled,
        isFalse,
        reason: 're-seed must preserve the user\'s isEnabled choice',
      );
    });

    test('does not double-insert triggers that already exist', () async {
      final triggers = _RecordingTriggerRepo();
      await triggers.insert(
        PipelineTrigger(
          id: 'existing',
          eventType: 'RepoAdded',
          pipelineId: 'index_code',
          workspaceId: 'ws',
        ),
      );

      await _seeder(triggers: triggers).seedBuiltInPipelines(workspaceId: 'ws');

      expect(
        triggers.inserted.where(
          (t) => t.pipelineId == 'index_code' && t.eventType == 'RepoAdded',
        ),
        hasLength(1),
      );
    });

    test('the skill analysis pipeline is always on: one switched off '
        'earlier is switched back on, without duplicate triggers', () async {
      final pipelines = _RecordingPipelineRepo();
      final triggers = _RecordingTriggerRepo();
      final seeder = _seeder(pipelines: pipelines, triggers: triggers);
      await seeder.seedBuiltInPipelines(workspaceId: 'ws');
      expect(
        triggers.inserted
            .where((t) => t.pipelineId == 'skill_analysis')
            .map((t) => t.eventType),
        containsAll(['manual', 'SkillUpdated']),
      );
      final triggerCount = triggers.inserted.length;
      await pipelines.upsert(
        pipelines.byId['ws|skill_analysis']!.copyWith(isEnabled: false),
      );

      await seeder.seedBuiltInPipelines(workspaceId: 'ws');

      expect(pipelines.byId['ws|skill_analysis']!.isEnabled, isTrue);
      expect(triggers.inserted, hasLength(triggerCount));
    });
  });

  group('WorkspaceSeeder.seed', () {
    test('writes the default skills, the default run settings and the '
        'pipelines', () async {
      final fs = _SkillFs();
      final settings = _Settings();
      final pipelines = _RecordingPipelineRepo();
      final lookups = <String>[];

      await _seeder(
        filesystem: fs,
        settings: settings,
        pipelines: pipelines,
        firstUsable: _first,
        lookups: lookups,
      ).seed('ws');

      expect(fs.ensured, ['ws']);
      expect(fs.written.toSet(), kDefaultWorkspaceSkills.keys.toSet());
      expect(fs.skills, kDefaultWorkspaceSkills);
      expect(lookups, ['ws']);
      expect(
        decodeRunSettingsSetting(
          settings.values['ws|$defaultRunSettingsSettingKey'],
        ),
        _first,
      );
      expect(
        pipelines.upserted.map((d) => d.pipelineId),
        contains('index_code'),
      );
    });

    test('leaves a skill the workspace already has alone', () async {
      final slug = kDefaultWorkspaceSkills.keys.first;
      final fs = _SkillFs({slug: 'my own'});

      await _seeder(filesystem: fs).seed('ws');

      expect(fs.skills[slug], 'my own');
      expect(fs.written, isNot(contains(slug)));
      expect(fs.written, hasLength(kDefaultWorkspaceSkills.length - 1));
    });

    test('no usable model leaves the default unset', () async {
      final settings = _Settings();
      final pipelines = _RecordingPipelineRepo();

      await _seeder(settings: settings, pipelines: pipelines).seed('ws');

      expect(
        settings.values.containsKey('ws|$defaultRunSettingsSettingKey'),
        isFalse,
      );
      expect(pipelines.upserted, isNotEmpty);
    });

    test(
      'a default already set is kept, and the lookup is not asked',
      () async {
        final settings = _Settings();
        final own = RunSettings(adapterId: 'claude-code', modelId: 'opus');
        await settings.set(
          'ws',
          defaultRunSettingsSettingKey,
          encodeRunSettingsSetting(own),
        );
        final lookups = <String>[];

        await _seeder(
          settings: settings,
          firstUsable: _first,
          lookups: lookups,
        ).seed('ws');

        expect(lookups, isEmpty);
        expect(
          decodeRunSettingsSetting(
            settings.values['ws|$defaultRunSettingsSettingKey'],
          ),
          own,
        );
      },
    );

    test("a member's pick that lands while the lookup runs stands: the seed "
        'writes only where no default is', () async {
      final settings = _Settings();
      final picked = RunSettings(adapterId: 'claude-code', modelId: 'opus');

      await _seeder(
        settings: settings,
        firstUsable: _first,
        duringLookup: () =>
            WorkspaceDefaultRunSettings(store: settings).seed('ws', picked),
      ).seed('ws');

      expect(
        decodeRunSettingsSetting(
          settings.values['ws|$defaultRunSettingsSettingKey'],
        ),
        picked,
      );
    });

    test('does not throw when an inner step fails', () async {
      await _seeder(filesystem: _ThrowingFs()).seed('ws');
    });
  });

  // The real chain from the installed CLI to the stored default: the Claude
  // Code catalog, the runs' model list, the seed and the first pick.
  group('the default a new workspace starts on', () {
    RunModelCatalog runModels({
      required bool claudeInstalled,
      bool probeAnswers = true,
      List<HarnessModelInfo> harness = const [],
    }) {
      Future<String?> resolve(String binary) async =>
          claudeInstalled ? '/opt/bin/$binary' : null;
      return RunModelCatalog(
        harnessModels: (_, {fresh = false}) async =>
            (models: harness, unanswered: false),
        laneModels: AcpModelsService(
          claudeCode: ClaudeCodeModelCatalog(
            probe: probeAnswers ? _AnsweringProbe() : _FailingProbe(),
            resolveBinary: resolve,
          ),
        ).runLane,
        catalog: () async => ModelCatalog.empty,
        settings: _Settings(),
        resolveBinary: resolve,
      );
    }

    final conversation = Conversation(
      id: 'c-1',
      workspaceId: 'ws',
      spaceId: 's-1',
      title: 'Root',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

    test('no Claude Code binary and no provider: no model is listed, no '
        'default is seeded, and a pick becomes it only once its lane lists '
        'it', () async {
      final models = runModels(claudeInstalled: false);
      final settings = _Settings();
      final defaults = WorkspaceDefaultRunSettings(
        store: settings,
        listed: models.isListed,
      );
      expect(await models.list('ws'), isEmpty);

      await WorkspaceSeeder(
        filesystem: _SkillFs(),
        pipelineRepository: _RecordingPipelineRepo(),
        triggerRepository: _RecordingTriggerRepo(),
        settingsRepository: settings,
        defaults: defaults,
        firstUsableRunSettings: models.firstUsable,
      ).seed('ws');
      expect(
        settings.values.containsKey('ws|$defaultRunSettingsSettingKey'),
        isFalse,
      );

      Future<bool> pick(WorkspaceDefaultRunSettings defaults) =>
          defaults.adoptPick(
            workspaceId: 'ws',
            settings: _first,
            conversation: conversation,
            userId: 'u-1',
            deviceId: 'd-1',
            via: 'conversation.setRunSettings',
          );
      // Its provider lists nothing (not connected): nobody's default.
      expect(await pick(defaults), isFalse);
      expect(
        settings.values.containsKey('ws|$defaultRunSettingsSettingKey'),
        isFalse,
      );
      // Unwired, nothing is adopted either.
      expect(await pick(WorkspaceDefaultRunSettings(store: settings)), isFalse);

      // Connected: listed, so the pick becomes the default.
      final connected = runModels(
        claudeInstalled: false,
        harness: const [
          HarnessModelInfo(id: 'openai/gpt-5', providerId: 'openai'),
        ],
      );
      expect(
        await pick(
          WorkspaceDefaultRunSettings(
            store: settings,
            listed: connected.isListed,
          ),
        ),
        isTrue,
      );
      expect(
        decodeRunSettingsSetting(
          settings.values['ws|$defaultRunSettingsSettingKey'],
        ),
        _first,
      );
    });

    test('a pick on a lane whose list failed runs, but never becomes the '
        "workspace's default", () async {
      final models = runModels(claudeInstalled: true, probeAnswers: false);
      final settings = _Settings();
      final opus = RunSettings(
        adapterId: 'claude-code',
        modelId: 'opus',
        effort: 'high',
      );
      expect(await models.isAvailable('ws', opus), isTrue);
      expect(
        await WorkspaceDefaultRunSettings(
          store: settings,
          listed: models.isListed,
        ).adoptPick(
          workspaceId: 'ws',
          settings: opus,
          conversation: conversation,
          userId: 'u-1',
          deviceId: 'd-1',
          via: 'conversation.setRunSettings',
        ),
        isFalse,
      );
      expect(
        settings.values.containsKey('ws|$defaultRunSettingsSettingKey'),
        isFalse,
      );
    });

    test('Claude Code installed and its probe failed: the family aliases '
        'are listed for picking, the lane is unknown, and no default is '
        'seeded from them', () async {
      final models = runModels(claudeInstalled: true, probeAnswers: false);
      final settings = _Settings();
      final listing = await models.listing('ws');
      expect(listing.models.map((m) => m.ref), [
        for (final m in ClaudeCodeModelCatalog.fallback) 'claude-code/${m.id}',
      ]);
      expect(listing.failedLanes.map((a) => a.id), ['claude-code']);

      await WorkspaceSeeder(
        filesystem: _SkillFs(),
        pipelineRepository: _RecordingPipelineRepo(),
        triggerRepository: _RecordingTriggerRepo(),
        settingsRepository: settings,
        defaults: WorkspaceDefaultRunSettings(store: settings),
        firstUsableRunSettings: models.firstUsable,
      ).seed('ws');
      expect(
        settings.values.containsKey('ws|$defaultRunSettingsSettingKey'),
        isFalse,
      );
    });

    test('Claude Code installed and probed: its first model is the default, '
        'as before', () async {
      final models = runModels(claudeInstalled: true);
      final settings = _Settings();
      expect((await models.list('ws')).map((m) => m.ref), ['claude-code/opus']);

      await WorkspaceSeeder(
        filesystem: _SkillFs(),
        pipelineRepository: _RecordingPipelineRepo(),
        triggerRepository: _RecordingTriggerRepo(),
        settingsRepository: settings,
        defaults: WorkspaceDefaultRunSettings(store: settings),
        firstUsableRunSettings: models.firstUsable,
      ).seed('ws');
      expect(
        decodeRunSettingsSetting(
          settings.values['ws|$defaultRunSettingsSettingKey'],
        ),
        RunSettings(adapterId: 'claude-code', modelId: 'opus', effort: 'high'),
      );
    });

    test('a connected harness provider comes first', () async {
      final models = runModels(
        claudeInstalled: false,
        harness: const [
          HarnessModelInfo(id: 'openai/gpt-5', providerId: 'openai'),
        ],
      );
      expect((await models.firstUsable('ws'))?.adapterId, builtInAdapter.id);
    });
  });

  group('WorkspaceSeeder.reseedPipelines', () {
    test('reconciles pipelines only: no skills, no default', () async {
      final fs = _SkillFs();
      final settings = _Settings();
      final pipelines = _RecordingPipelineRepo();
      final lookups = <String>[];

      await _seeder(
        filesystem: fs,
        settings: settings,
        pipelines: pipelines,
        firstUsable: _first,
        lookups: lookups,
      ).reseedPipelines('ws');

      expect(
        pipelines.upserted.map((d) => d.pipelineId),
        contains('index_code'),
      );
      expect(fs.written, isEmpty);
      expect(lookups, isEmpty);
      expect(
        settings.values.containsKey('ws|$defaultRunSettingsSettingKey'),
        isFalse,
      );
    });

    test('an always-on built-in switched off earlier is switched back on; '
        'another keeps its switch', () async {
      final pipelines = _RecordingPipelineRepo();
      final seeder = _seeder(pipelines: pipelines);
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
      await triggers.insert(
        PipelineTrigger(
          id: 'release-notes',
          eventType: 'PullRequestStatusChanged',
          pipelineId: 'release_notes',
          workspaceId: 'ws',
        ),
      );
      final seeder = _seeder(triggers: triggers);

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

    test(
      'a built-in trigger the user deleted comes back switched off',
      () async {
        final triggers = _RecordingTriggerRepo();
        final settings = _Settings();
        final seeder = _seeder(triggers: triggers, settings: settings);
        await seeder.reseedPipelines('ws');
        final backup = (await triggers.forWorkspace(
          'ws',
        )).singleWhere((t) => t.pipelineId == 'workspace_backup');
        await triggers.deleteById('ws', backup.id);

        await seeder.reseedPipelines('ws');

        final back = (await triggers.forWorkspace(
          'ws',
        )).singleWhere((t) => t.pipelineId == 'workspace_backup');
        expect(back.id, isNot(backup.id));
        expect(back.enabled, isFalse);
      },
    );

    test('a second reconcile writes nothing (steady state)', () async {
      final pipelines = _RecordingPipelineRepo();
      final seeder = _seeder(pipelines: pipelines);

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
      final seeder = _seeder(pipelines: pipelines);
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
      final seeder = _seeder(pipelines: pipelines);
      await seeder.reseedPipelines('ws');
      final seeded = pipelines.byId['ws|workspace_backup']!;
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
}

class _AnsweringProbe implements ClaudeCodeModelProbe {
  @override
  Future<ClaudeCodeProbeResult> probe({
    required String binaryPath,
    String? configDir,
    bool listCatalog = true,
    List<String> extraIds = const [],
  }) async => const ClaudeCodeProbeResult(
    models: [
      ClaudeCodeProbedModel(
        value: 'opus',
        displayName: 'Opus',
        effortLevels: ['high'],
      ),
    ],
    defaultWindow: null,
    extras: {},
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FailingProbe implements ClaudeCodeModelProbe {
  @override
  Future<ClaudeCodeProbeResult> probe({
    required String binaryPath,
    String? configDir,
    bool listCatalog = true,
    List<String> extraIds = const [],
  }) async => throw StateError('no such CLI here');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
