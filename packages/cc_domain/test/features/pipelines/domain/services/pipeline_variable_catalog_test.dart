import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_trigger_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/services/event_payload_mapper.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_start.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_references.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_trigger_variables.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable_catalog.dart';
import 'package:test/test.dart';

PipelineStepDefinition _trigger(String id, [String? eventType]) =>
    PipelineStepDefinition(
      id: id,
      kind: StepKind.trigger,
      bodyKey: BuiltInBodyKeys.trigger,
      config: PipelineNodeConfig(extras: {'eventType': ?eventType}),
    );

PipelineStepDefinition _step(
  String id,
  String bodyKey, {
  List<String> after = const [],
  PipelineNodeConfig config = PipelineNodeConfig.empty,
  StepKind kind = StepKind.listen,
}) => PipelineStepDefinition(
  id: id,
  kind: kind,
  bodyKey: bodyKey,
  triggers: [
    for (final a in after) StepTrigger(sourceStepIds: [a]),
  ],
  config: config,
);

PipelineDefinition _def(
  List<PipelineStepDefinition> steps, {
  List<PipelineInput> inputs = const [],
}) => PipelineDefinition(
  pipelineId: 't',
  workspaceId: 'w',
  name: 'T',
  steps: steps,
  inputs: inputs,
);

void main() {
  test('every trigger a pipeline can start on has its variables listed', () {
    for (final eventType in [
      ...EventPayloadMapper.knownEventTypes,
      PipelineTrigger.manualEventType,
      PipelineTrigger.scheduleEventType,
      PipelineTrigger.webhookEventType,
    ]) {
      expect(
        kPipelineTriggerVariables.containsKey(eventType),
        isTrue,
        reason: 'add $eventType to kPipelineTriggerVariables',
      );
    }
  });

  test('a step reads what the steps before it write, nearest first', () {
    final catalog = PipelineVariableCatalog.of(
      _def([
        _trigger('start', PipelineTrigger.scheduleEventType),
        _step(
          'backup',
          BuiltInBodyKeys.backupWorkspace,
          after: ['start'],
          config: const PipelineNodeConfig(
            label: 'Back up workspace',
            outputKey: 'backup_path',
          ),
        ),
        _step(
          'prune',
          BuiltInBodyKeys.deleteOldBackups,
          after: ['backup'],
          config: const PipelineNodeConfig(outputKey: 'deleted_backups'),
        ),
        _step('side', BuiltInBodyKeys.bashScript, after: ['start']),
      ]),
    );
    final vars = catalog.forStep('prune');
    final path = vars.resolve('backup_path')!;
    expect(path.source, PipelineVariableSource.step);
    expect(path.sourceId, 'backup');
    expect(path.sourceLabel, 'Back up workspace');
    expect(path.type, PipelineVariableType.text);
    expect(vars.all.first.key, 'backup_path');
    expect(vars.resolve('planned_at')!.source, PipelineVariableSource.trigger);
    expect(vars.resolve('workspace_id')!.source, PipelineVariableSource.run);
    // Its own output and a sibling branch's are not readable here.
    expect(vars.resolve('deleted_backups'), isNull);
    expect(vars.writesItself('deleted_backups'), isTrue);
    expect(vars.resolve('side_runDir'), isNull);
    expect(vars.writtenElsewhere('side_runDir')!.sourceId, 'side');
    expect(catalog.forStep('backup').resolve('backup_path'), isNull);
  });

  test('a payload key only one of two triggers sends may be missing', () {
    final vars = PipelineVariableCatalog.of(
      _def([
        _trigger('pr', 'ExternalPrDetected'),
        _trigger('head', 'PrHeadChanged'),
        _step('work', BuiltInBodyKeys.bashScript, after: ['pr', 'head']),
      ]),
    ).forStep('work');
    expect(vars.resolve('pr_number')!.mayBeMissing, isFalse);
    expect(vars.resolve('author')!.mayBeMissing, isTrue);
    expect(vars.resolve(r'$trigger.head_sha')!.mayBeMissing, isTrue);
    expect(vars.resolve(r'$state.pr_number'), isNull);
    expect(vars.openPayload, isFalse);
  });

  test('run inputs appear behind a manual trigger; a repo input expands', () {
    final def = _def(
      [
        _trigger('manual', PipelineTrigger.manualEventType),
        _trigger('cron', PipelineTrigger.scheduleEventType),
        _step('a', BuiltInBodyKeys.bashScript, after: ['manual']),
        _step('b', BuiltInBodyKeys.bashScript, after: ['cron']),
      ],
      inputs: [
        PipelineInput(key: 'target', type: PipelineInputType.repo),
        PipelineInput(key: 'depth', type: PipelineInputType.number),
      ],
    );
    final a = PipelineVariableCatalog.of(def).forStep('a');
    expect(a.resolve('target'), isNull);
    expect(a.resolve('repo_full_name')!.source, PipelineVariableSource.input);
    expect(a.resolve('depth')!.type, PipelineVariableType.number);
    expect(
      PipelineVariableCatalog.of(def).forStep('b').resolve('depth'),
      isNull,
    );
  });

  test('a trigger without a kind leaves the payload open', () {
    final vars = PipelineVariableCatalog.of(
      _def([
        _trigger('start'),
        _step('a', BuiltInBodyKeys.bashScript, after: ['start']),
      ]),
    ).forStep('a');
    expect(vars.openPayload, isTrue);
  });

  test('a space node provides the room and a loop its item', () {
    final vars = PipelineVariableCatalog.of(
      _def([
        _trigger('start', PipelineTrigger.manualEventType),
        _step('room', BuiltInBodyKeys.createSpace, after: ['start']),
        _step(
          'each',
          BuiltInBodyKeys.forEach,
          after: ['room'],
          kind: StepKind.forEach,
          config: const PipelineNodeConfig(extras: {'itemKey': 'file'}),
        ),
      ]),
    ).forStep('each');
    expect(vars.resolve(kPipelineSpaceStateKey)!.sourceId, 'room');
    expect(vars.resolve('file')!.source, PipelineVariableSource.loop);
  });

  test('references cover rendered fields and bare-key fields', () {
    final refs = pipelineStepReferences(
      _step(
        'c',
        BuiltInBodyKeys.condition,
        kind: StepKind.router,
        config: const PipelineNodeConfig(
          label: 'PR #{{pr_number}}',
          inputKeys: ['a'],
          extras: {
            'predicate': {
              'type': 'and',
              'of': [
                {
                  'type': 'fileExists',
                  'paths': ['{{dir}}/x'],
                  'baseKey': 'base',
                },
                {'type': 'comparison', 'left': 'score', 'op': 'gt'},
              ],
            },
          },
        ),
      ),
    );
    expect(
      {for (final r in refs) r.ref},
      {'pr_number', 'a', 'dir', 'base', 'score'},
    );
  });

  test('the validator names the step that writes a key out of reach', () {
    final issues = const PipelineValidator().validate(
      _def([
        _trigger('start', PipelineTrigger.scheduleEventType),
        _step(
          'reader',
          BuiltInBodyKeys.notify,
          after: ['start'],
          config: const PipelineNodeConfig(
            extras: {'title': '{{late}} {{nowhere}} {{planned_at}}'},
          ),
        ),
        _step(
          'writer',
          BuiltInBodyKeys.bashScript,
          after: ['reader'],
          config: const PipelineNodeConfig(outputKey: 'late'),
        ),
      ]),
    );
    final byKey = {
      for (final i in issues)
        if (i.key != null) i.key!: i,
    };
    expect(byKey['late']!.kind, PipelineIssueKind.variableNotUpstream);
    expect(byKey['late']!.message, contains('"writer"'));
    expect(byKey['nowhere']!.kind, PipelineIssueKind.unknownVariable);
    expect(byKey.containsKey('planned_at'), isFalse);
  });

  test('a built-in pipeline reads only what its starts provide', () {
    final seeds = builtInPipelineSeeds(
      workspaceId: 'w',
      agentIds: const BuiltInAgentIds(
        qa: 'qa',
        architect: 'architect',
        engineer: 'engineer',
        librarian: 'librarian',
        ceo: 'ceo',
      ),
    );
    // Each seed as a workspace has it: one start node per trigger it ships
    // with, so the payload is the one those triggers and the run form send
    // and nothing is excused as "some trigger may send it". A key no start
    // and no upstream step provides is a prompt that fails its step.
    final triggers = builtInTriggerSeeds();
    final unknown = <String>[
      for (final seed in seeds)
        for (final issue in const PipelineValidator().validate(
          syncPipelineTriggerSteps(
            def: seed,
            rows: [
              for (final spec in triggers[seed.pipelineId]!)
                PipelineTrigger(
                  id: 'start_${spec.eventType}',
                  eventType: spec.eventType,
                  pipelineId: seed.pipelineId,
                  workspaceId: 'w',
                ),
            ],
          ),
        ))
          if (issue.kind == PipelineIssueKind.unknownVariable ||
              issue.kind == PipelineIssueKind.variableNotUpstream)
            '${seed.pipelineId}: ${issue.stepId} reads ${issue.key}',
    ];
    expect(unknown, isEmpty);
  });

  test('a run started by hand gives every required input', () {
    final inputs = [
      PipelineInput(
        key: 'repo_full_name',
        type: PipelineInputType.repo,
        required: true,
      ),
      PipelineInput(
        key: 'pr_number',
        type: PipelineInputType.number,
        required: true,
      ),
      PipelineInput(key: 'pr_title', required: true),
      PipelineInput(
        key: 'draft',
        type: PipelineInputType.boolean,
        required: true,
      ),
      PipelineInput(key: 'notes'),
    ];
    List<String> missing(Map<String, dynamic>? payload) => [
      for (final i in missingRequiredPipelineInputs(inputs, payload)) i.key,
    ];
    expect(missing(null), ['repo_full_name', 'pr_number', 'pr_title']);
    expect(
      missing({'repo_id': 'r1', 'pr_number': '12', 'pr_title': 'Add a cart'}),
      isEmpty,
    );
    expect(
      missing({'repo_full_name': 'o/n', 'pr_number': 12, 'pr_title': '  '}),
      ['pr_title'],
    );
    expect(
      missing({'repo_full_name': 'o/n', 'pr_number': 'x', 'pr_title': 't'}),
      ['pr_number'],
    );
  });
}
