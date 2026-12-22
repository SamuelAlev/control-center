import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/test_database.dart';

PipelineDefinition _makeDef({
  String id = 'tpl-1',
  String workspaceId = 'ws-1',
  String name = 'Test Pipeline',
  String? description = 'A test',
  bool builtIn = false,
}) {
  final steps = [
    PipelineStepDefinition(
      id: 'trigger',
      kind: StepKind.trigger,
      bodyKey: 'pipeline.trigger',
    ),
    PipelineStepDefinition(
      id: 'step1',
      kind: StepKind.listen,
      bodyKey: 'conversation.promptAgent',
      config: const PipelineNodeConfig(
        prompt: 'Index the repo.',
        agent: PipelineAgentSpec(prompt: 'You keep the code index current.'),
        // A step that dispatches agents must name the conversation it works
        // in; a literal room id satisfies validation (a pipeline reference
        // would need a `messaging.createSpace` provider in this fixture).
        extras: {'spaceId': 'space-1'},
      ),
      triggers: [
        const StepTrigger(sourceStepIds: ['trigger']),
      ],
    ),
    PipelineStepDefinition(
      id: 'terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal',
      triggers: [
        const StepTrigger(sourceStepIds: ['step1']),
      ],
    ),
  ];
  return PipelineDefinition(
    pipelineId: id,
    workspaceId: workspaceId,
    name: name,
    description: description,
    steps: steps,
    isBuiltIn: builtIn,
    isEnabled: true,
    version: 1,
  );
}

void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late PipelineRepositoryImpl repo;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, 'ws-1');
    await seedTestWorkspace(global, dbs, 'ws-2');
    repo = PipelineRepositoryImpl(dbs);
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  group('upsert', () {
    test('inserts a new pipeline', () async {
      final def = _makeDef();
      await repo.upsert(def);

      final result = await repo.getById('ws-1', 'tpl-1');
      expect(result, isNotNull);
      expect(result!.name, 'Test Pipeline');
      expect(result.steps.length, 3);
    });

    test('updates an existing pipeline increments version', () async {
      await repo.upsert(_makeDef());

      final updated = _makeDef(name: 'Updated Pipeline');
      await repo.upsert(updated);

      final result = await repo.getById('ws-1', 'tpl-1');
      expect(result!.name, 'Updated Pipeline');
      // Version should have incremented
      expect(result.version, 2);
    });

    test('built-in pipelines keep version 1', () async {
      final def = _makeDef(builtIn: true);
      await repo.upsert(def);

      // Upsert again — built-in stays at version 1
      await repo.upsert(
        _makeDef(
          id: 'tpl-1',
          workspaceId: 'ws-1',
          builtIn: true,
          name: 'New Name',
        ),
      );

      final result = await repo.getById('ws-1', 'tpl-1');
      expect(result!.version, 1);
    });

    test('throws validation error on invalid non-built-in pipeline', () async {
      // A pipeline with no trigger step is invalid
      final invalidDef = PipelineDefinition(
        pipelineId: 'bad-1',
        workspaceId: 'ws-1',
        name: 'Bad Pipeline',
        steps: [
          PipelineStepDefinition(
            id: 'step1',
            kind: StepKind.listen,
            bodyKey: 'conversation.promptAgent',
            // No triggers, no trigger node — invalid
          ),
        ],
        isBuiltIn: false,
        isEnabled: true,
        version: 1,
      );

      expect(() => repo.upsert(invalidDef), throwsA(isA<Exception>()));
    });

    test('built-in pipelines bypass validation', () async {
      final builtIn = PipelineDefinition(
        pipelineId: 'builtin-1',
        workspaceId: 'ws-1',
        name: 'Built-in',
        steps: [
          PipelineStepDefinition(
            id: 'step1',
            kind: StepKind.listen,
            bodyKey: 'conversation.promptAgent',
          ),
        ],
        isBuiltIn: true,
        isEnabled: true,
        version: 1,
      );
      // Should not throw even though it lacks a trigger
      await repo.upsert(builtIn);
      final result = await repo.getById('ws-1', 'builtin-1');
      expect(result, isNotNull);
    });
  });

  group('getById', () {
    test('returns null for unknown pipeline', () async {
      final result = await repo.getById('ws-1', 'nonexistent');
      expect(result, isNull);
    });

    test('scoped to workspace', () async {
      await repo.upsert(_makeDef(id: 't-1', workspaceId: 'ws-1'));
      final result = await repo.getById('ws-2', 't-1');
      expect(result, isNull);
    });
  });

  group('forWorkspace', () {
    test('returns pipelines scoped to workspace', () async {
      await repo.upsert(_makeDef(id: 'a', workspaceId: 'ws-1', name: 'Alpha'));
      await repo.upsert(_makeDef(id: 'b', workspaceId: 'ws-1', name: 'Beta'));
      await repo.upsert(_makeDef(id: 'c', workspaceId: 'ws-2', name: 'Gamma'));

      final ws1 = await repo.forWorkspace('ws-1');
      expect(ws1.length, 2);

      final ws2 = await repo.forWorkspace('ws-2');
      expect(ws2.length, 1);
    });

    test('returns empty for unused workspace', () async {
      final results = await repo.forWorkspace('empty');
      expect(results, isEmpty);
    });
  });

  group('deleteById', () {
    test('removes pipeline', () async {
      await repo.upsert(_makeDef());
      await repo.deleteById('ws-1', 'tpl-1');

      final result = await repo.getById('ws-1', 'tpl-1');
      expect(result, isNull);
    });

    test('returns 0 for nonexistent pipeline', () async {
      final count = await repo.deleteById('ws-1', 'nonexistent');
      expect(count, 0);
    });
  });

  group('watchForWorkspace', () {
    test('emits current pipelines', () async {
      await repo.upsert(_makeDef());

      final results = await repo.watchForWorkspace('ws-1').first;
      expect(results.length, 1);
    });
  });
}
