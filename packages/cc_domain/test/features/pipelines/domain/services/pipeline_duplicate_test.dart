import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_ids.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_trigger_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_duplicate.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:test/test.dart';

const _ws = 'ws-1';

List<PipelineDefinition> _allSeeds() => [
  ...builtInPipelineSeeds(
    workspaceId: _ws,
    agentIds: const BuiltInAgentIds(
      qa: 'qa-id',
      architect: 'arch-id',
      engineer: 'eng-id',
      librarian: 'lib-id',
      ceo: 'ceo-id',
    ),
  ),
  workspaceBackupPipeline(_ws),
  skillAnalysisPipeline(_ws),
];

String Function() _ids() {
  var n = 0;
  return () => 'new-${n += 1}';
}

void main() {
  test('the reserved ids are exactly the seeded pipelines', () {
    expect({
      for (final s in _allSeeds()) s.pipelineId,
    }, kBuiltInPipelineIds);
    expect(builtInTriggerSeeds().keys.toSet(), kBuiltInPipelineIds);
  });

  test('a copy of every built-in is the member\'s own and saves', () {
    for (final seed in _allSeeds()) {
      final copy = duplicatePipeline(
        source: seed,
        triggers: const [],
        pipelineId: 'pipeline_1',
        name: '${seed.name} (copy)',
        newTriggerId: _ids(),
      ).pipeline;

      expect(copy.isBuiltIn, isFalse, reason: seed.pipelineId);
      expect(copy.pipelineId, 'pipeline_1');
      expect(copy.steps, seed.steps, reason: seed.pipelineId);
      expect(copy.inputs, seed.inputs);
      expect(copy.description, seed.description);
      // A built-in skips save validation; its copy does not.
      expect(
        const PipelineValidator().errors(copy),
        isEmpty,
        reason: seed.pipelineId,
      );
    }
  });

  test('trigger rows and their graph nodes are renamed together', () {
    final source = PipelineDefinition(
      pipelineId: 'pipeline_1',
      workspaceId: _ws,
      name: 'Mine',
      isEnabled: false,
      maxParallelRuns: 2,
      steps: [
        PipelineStepDefinition(
          id: 'row-manual',
          kind: StepKind.trigger,
          bodyKey: 'pipeline.trigger',
        ),
        PipelineStepDefinition(
          id: 'row-schedule',
          kind: StepKind.trigger,
          bodyKey: 'pipeline.trigger',
        ),
        PipelineStepDefinition(
          id: 'work',
          kind: StepKind.listen,
          bodyKey: 'notify',
          triggers: const [
            StepTrigger(sourceStepIds: ['row-manual']),
            StepTrigger(sourceStepIds: ['row-schedule'], routeKey: 'r'),
          ],
          waitForStepIds: const ['row-schedule'],
        ),
      ],
    );
    final copy = duplicatePipeline(
      source: source,
      triggers: [
        PipelineTrigger(
          id: 'row-manual',
          eventType: PipelineTrigger.manualEventType,
          pipelineId: 'pipeline_1',
          workspaceId: _ws,
          enabled: true,
        ),
        PipelineTrigger(
          id: 'row-schedule',
          eventType: PipelineTrigger.scheduleEventType,
          pipelineId: 'pipeline_1',
          workspaceId: _ws,
          enabled: true,
          cronExpression: '0 3 * * 0',
          timezone: 'Europe/Zurich',
          webhookToken: 'secret',
          armedByUserIds: const {'u1'},
        ),
        // Another pipeline's row is not part of the copy.
        PipelineTrigger(
          id: 'other',
          eventType: PipelineTrigger.manualEventType,
          pipelineId: 'pipeline_2',
          workspaceId: _ws,
          enabled: true,
        ),
      ],
      pipelineId: 'pipeline_3',
      name: 'Mine (copy)',
      newTriggerId: _ids(),
    );

    expect(copy.pipeline.name, 'Mine (copy)');
    expect(copy.pipeline.maxParallelRuns, 2);
    expect(copy.pipeline.isEnabled, isTrue);
    expect(
      [for (final s in copy.pipeline.steps) s.id],
      ['new-1', 'new-2', 'work'],
    );
    final work = copy.pipeline.steps.last;
    expect(work.triggers, const [
      StepTrigger(sourceStepIds: ['new-1']),
      StepTrigger(sourceStepIds: ['new-2'], routeKey: 'r'),
    ]);
    expect(work.waitForStepIds, ['new-2']);

    expect(copy.triggers, hasLength(2));
    final manual = copy.triggers[0];
    final schedule = copy.triggers[1];
    expect(manual.id, 'new-1');
    expect(manual.pipelineId, 'pipeline_3');
    expect(manual.enabled, isTrue);
    // Never armed by a copy: it would run beside its source.
    expect(schedule.id, 'new-2');
    expect(schedule.enabled, isFalse);
    expect(schedule.cronExpression, '0 3 * * 0');
    expect(schedule.timezone, 'Europe/Zurich');
    expect(schedule.webhookToken, isNull);
    expect(schedule.armedByUserIds, isEmpty);
  });
}
