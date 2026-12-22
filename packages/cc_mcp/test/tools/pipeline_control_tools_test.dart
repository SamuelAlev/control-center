import 'dart:convert';

import 'package:cc_domain/cc_domain.dart'
    show AuthException, NotFoundException, WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_authoring_port.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_run_control_port.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/pipeline_control_tools.dart';
import 'package:cc_mcp/src/tools/pipeline_run_control_tools.dart';
import 'package:cc_mcp/src/tools/pipeline_tool_support.dart';
import 'package:test/test.dart';

final _t = DateTime.utc(2026);

PipelineDefinition _pipeline(String id, {bool enabled = true}) =>
    PipelineDefinition(
      pipelineId: id,
      workspaceId: 'ws1',
      name: 'Nightly $id',
      isEnabled: enabled,
      steps: [
        PipelineStepDefinition(
          id: 'trigger',
          kind: StepKind.trigger,
          bodyKey: 'trigger',
        ),
        PipelineStepDefinition(
          id: 'build',
          kind: StepKind.listen,
          bodyKey: 'prompt_agent',
        ),
      ],
    );

PipelineTrigger _trigger(String id, {bool enabled = true, String? token}) =>
    PipelineTrigger(
      id: id,
      eventType: token == null ? 'schedule' : PipelineTrigger.webhookEventType,
      pipelineId: 'nightly',
      workspaceId: 'ws1',
      enabled: enabled,
      cronExpression: token == null ? '0 3 * * *' : null,
      webhookToken: token,
      createdAt: _t,
    );

PipelineRun _run(String id, {PipelineRunStatus? status}) => PipelineRun(
  id: id,
  pipelineId: 'nightly',
  workspaceId: 'ws1',
  status: status ?? PipelineRunStatus.failed,
  startedAt: _t,
  errorMessage: 'build failed',
);

/// Pipelines of ws1; anything else answers as the real service does for a
/// missing or foreign one, and [selfModifying] refuses as a pipeline's own
/// run is refused.
class _Authoring implements PipelineAuthoringPort {
  final calls = <String>[];
  final pipelines = {'nightly': _pipeline('nightly', enabled: false)};
  final triggers = {
    't1': _trigger('t1', enabled: false),
    'hook': _trigger('hook', token: 'SECRET-TOKEN'),
  };
  bool selfModifying = false;

  PipelineDefinition _get(String ws, String id) {
    if (ws != 'ws1') {
      throw const WorkspaceMismatchException('elsewhere');
    }
    return pipelines[id] ?? (throw const NotFoundException('missing'));
  }

  PipelineTrigger _getTrigger(String ws, String id) {
    if (ws != 'ws1') {
      throw const WorkspaceMismatchException('elsewhere');
    }
    return triggers[id] ?? (throw const NotFoundException('missing'));
  }

  void _self(String? runLogId) {
    if (selfModifying && runLogId != null) {
      throw const AuthException(
        'A pipeline does not change itself.',
        code: kSelfModifyingAutomationKind,
      );
    }
  }

  List<PipelineTriggerView> _viewsOf(String pipelineId) => [
    for (final t in triggers.values)
      if (t.pipelineId == pipelineId) PipelineTriggerView.of(t),
  ];

  @override
  Future<List<PipelineEntry>> listPipelines({
    required String workspaceId,
    required String userId,
    GatedRole? gated,
  }) async => [
    for (final t in pipelines.values)
      PipelineEntry(pipeline: t, triggers: _viewsOf(t.pipelineId)),
  ];

  @override
  Future<PipelineEntry> getPipeline({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    GatedRole? gated,
  }) async => PipelineEntry(
    pipeline: _get(workspaceId, pipelineId),
    triggers: _viewsOf(pipelineId),
  );

  @override
  Future<PipelineValidationReport> validatePipeline({
    required String workspaceId,
    required String userId,
    required PipelineDefinition definition,
    GatedRole? gated,
  }) async {
    calls.add('validate ${definition.pipelineId}');
    return PipelineValidationReport(
      errors: [
        if (definition.steps.any((s) => s.bodyKey == 'bash_script'))
          const PipelineIssue(
            severity: PipelineIssueSeverity.error,
            message: 'Only a workspace admin can save a shell step',
          ),
      ],
      warnings: const [],
      diff: PipelineDiff.between(pipelines[definition.pipelineId], definition),
    );
  }

  @override
  Future<PipelineDiff> savePipeline({
    required String workspaceId,
    required String userId,
    required PipelineDefinition definition,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    _self(callerRunLogId);
    calls.add(
      'save ${definition.pipelineId} by $userId '
      'enabled=${definition.isEnabled}',
    );
    final diff = PipelineDiff.between(
      pipelines[definition.pipelineId],
      definition,
    );
    pipelines[definition.pipelineId] = definition;
    return diff;
  }

  @override
  Future<bool> setPipelineEnabled({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    required bool enabled,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    _get(workspaceId, pipelineId);
    if (enabled) {
      _self(callerRunLogId);
    }
    calls.add('enabled $pipelineId $enabled by $userId');
    return true;
  }

  @override
  Future<PipelineDeletionImpact> pipelineDeletionImpact({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    GatedRole? gated,
  }) async {
    final t = _get(workspaceId, pipelineId);
    return PipelineDeletionImpact(
      pipelineId: pipelineId,
      name: t.name,
      triggers: 2,
      armedTriggers: 1,
      runs: 7,
      activeRuns: 0,
    );
  }

  @override
  Future<int> deletePipeline({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    GatedRole? gated,
  }) async {
    _get(workspaceId, pipelineId);
    calls.add('delete $pipelineId by $userId');
    return 1;
  }

  @override
  Future<PipelineTriggerView> getTrigger({
    required String workspaceId,
    required String userId,
    required String triggerId,
    GatedRole? gated,
  }) async => PipelineTriggerView.of(_getTrigger(workspaceId, triggerId));

  @override
  Future<PipelineTriggerView> saveTrigger({
    required String workspaceId,
    required String userId,
    required PipelineTrigger trigger,
    required bool isNew,
    bool disarmed = false,
    GatedRole? gated,
  }) async {
    _get(workspaceId, trigger.pipelineId);
    calls.add(
      'trigger ${isNew ? 'new' : trigger.id} ${trigger.eventType} '
      'disarmed=$disarmed enabled=${trigger.enabled}',
    );
    final stored = trigger.copyWith(
      enabled: disarmed ? false : null,
      webhookToken: trigger.eventType == PipelineTrigger.webhookEventType
          ? 'MINTED-SECRET'
          : null,
    );
    triggers[stored.id] = stored;
    return PipelineTriggerView.of(stored);
  }

  @override
  Future<PipelineTriggerView> setTriggerArmed({
    required String workspaceId,
    required String userId,
    required String triggerId,
    required bool armed,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    final trigger = _getTrigger(workspaceId, triggerId);
    if (armed) {
      _self(callerRunLogId);
    }
    calls.add('armed $triggerId $armed by $userId');
    return PipelineTriggerView.of(trigger.copyWith(enabled: armed));
  }

  @override
  Future<void> deleteTrigger({
    required String workspaceId,
    required String userId,
    required String triggerId,
    GatedRole? gated,
  }) async {
    _getTrigger(workspaceId, triggerId);
    calls.add('delete trigger $triggerId by $userId');
  }
}

class _Runs implements PipelineRunControlPort {
  final calls = <String>[];
  final runs = {
    'r1': _run('r1'),
    'live': _run('live', status: PipelineRunStatus.running),
  };

  PipelineRun _get(String ws, String id) {
    if (ws != 'ws1') {
      throw const WorkspaceMismatchException('elsewhere');
    }
    return runs[id] ?? (throw const NotFoundException('missing'));
  }

  @override
  Future<PipelineRun> readableRun({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async => _get(workspaceId, runId);

  @override
  Future<List<PipelineRun>> listRuns({
    required String workspaceId,
    required String userId,
    String? pipelineId,
    Set<PipelineRunStatus> statuses = const {},
    int limit = 50,
    GatedRole? gated,
  }) async {
    calls.add('list $pipelineId ${statuses.map((s) => s.name)} $limit');
    return runs.values.take(limit).toList();
  }

  @override
  Future<PipelineRunDetail> runDetail({
    required String workspaceId,
    required String userId,
    required String runId,
    GatedRole? gated,
  }) async => PipelineRunDetail(
    run: _get(workspaceId, runId),
    steps: [
      PipelineStepRun(
        id: 'sr1',
        pipelineRunId: runId,
        stepId: 'build',
        status: PipelineStepStatus.failed,
        outputJson: 'x' * 5000,
        errorMessage: 'exit 1',
        startedAt: _t,
      ),
    ],
  );

  @override
  Future<PipelineRun?> start({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    String? triggerEventType,
    Map<String, dynamic>? triggerPayload,
    String? dedupKey,
    String? parentPipelineRunId,
    String? parentStepId,
    bool dryRun = false,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    calls.add(
      'start $pipelineId by $userId $triggerEventType '
      '${jsonEncode(triggerPayload)} dry=$dryRun log=$callerRunLogId',
    );
    return _run('new', status: PipelineRunStatus.running);
  }

  @override
  Future<void> cancel({
    required String workspaceId,
    required String userId,
    required String runId,
    GatedRole? gated,
  }) async {
    _get(workspaceId, runId);
    calls.add('cancel $runId by $userId');
  }

  @override
  Future<void> retry({
    required String workspaceId,
    required String userId,
    required String runId,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    _get(workspaceId, runId);
    calls.add('retry $runId by $userId log=$callerRunLogId');
  }

  @override
  Future<void> deleteRun({
    required String workspaceId,
    required String userId,
    required String runId,
    GatedRole? gated,
  }) async {
    _get(workspaceId, runId);
    calls.add('delete $runId by $userId');
  }
}

const _alice = McpCallScope(
  workspaceId: 'ws1',
  runRole: RunRole.agent,
  conversationId: 'c-own',
  spaceId: 's-own',
  attested: true,
  actingUserId: 'alice',
  runLogId: 'log-1',
);
const _nobody = McpCallScope(
  workspaceId: 'ws1',
  runRole: RunRole.agent,
  attested: true,
);

Future<CallResult> _call(
  McpTool tool,
  Map<String, dynamic> args, {
  McpCallScope scope = _alice,
}) => tool.callForRun({'workspace_id': 'ws1', ...args}, scope);

String _text(CallResult result) => result.content.first.text;
Map<String, dynamic> _json(CallResult result) {
  expect(result.isError, isFalse, reason: _text(result));
  return jsonDecode(_text(result)) as Map<String, dynamic>;
}

Map<String, dynamic> _pipelineArg(List<String> bodies) => {
  'name': 'Nightly',
  'steps': [
    {'id': 'trigger', 'kind': 'trigger', 'body_key': 'trigger'},
    for (final (i, body) in bodies.indexed)
      {'id': 's$i', 'kind': 'listen', 'body_key': body},
  ],
};

void main() {
  late _Authoring authoring;
  late _Runs runs;
  late List<McpTool> all;
  setUp(() {
    authoring = _Authoring();
    runs = _Runs();
    all = [
      ListPipelinesTool(authoring: authoring),
      GetPipelineTool(authoring: authoring),
      ValidatePipelineTool(authoring: authoring),
      SavePipelineTool(authoring: authoring),
      EnablePipelineTool(authoring: authoring),
      DisablePipelineTool(authoring: authoring),
      DeletePipelineTool(authoring: authoring),
      SavePipelineTriggerTool(authoring: authoring, newId: () => 't-new'),
      ArmPipelineTriggerTool(authoring: authoring),
      DisarmPipelineTriggerTool(authoring: authoring),
      DeletePipelineTriggerTool(authoring: authoring),
      ListPipelineRunsTool(runs: runs),
      GetPipelineRunTool(runs: runs),
      StartPipelineTool(authoring: authoring, runs: runs),
      CancelPipelineRunTool(runs: runs),
      RetryPipelineRunTool(runs: runs),
      DeletePipelineRunTool(runs: runs),
    ];
  });

  group('every tool', () {
    test('declares its class, needs a run and notes its result', () {
      final classes = {for (final t in all) t.name: t.actionClasses};
      expect(classes, {
        'list_pipelines': <ActionClass>{},
        'get_pipeline': <ActionClass>{},
        'validate_pipeline': <ActionClass>{},
        'save_pipeline': {ActionClass.automationChange},
        'enable_pipeline': {ActionClass.automationChange},
        'disable_pipeline': {ActionClass.controlPlaneWrite},
        'delete_pipeline': {ActionClass.controlPlaneDelete},
        'save_pipeline_trigger': {ActionClass.automationChange},
        'arm_pipeline_trigger': {ActionClass.automationChange},
        'disarm_pipeline_trigger': {ActionClass.controlPlaneWrite},
        'delete_pipeline_trigger': {ActionClass.controlPlaneDelete},
        'list_pipeline_runs': <ActionClass>{},
        'get_pipeline_run': <ActionClass>{},
        'start_pipeline': {ActionClass.runStart, ActionClass.processSpawn},
        'cancel_pipeline_run': {ActionClass.controlPlaneWrite},
        'retry_pipeline_run': {ActionClass.runStart, ActionClass.processSpawn},
        'delete_pipeline_run': {ActionClass.controlPlaneDelete},
      });
      expect(
        {
          for (final t in all)
            if (!t.scriptCallable) t.name,
        },
        {
          'save_pipeline',
          'enable_pipeline',
          'delete_pipeline',
          'save_pipeline_trigger',
          'arm_pipeline_trigger',
          'delete_pipeline_trigger',
          'start_pipeline',
          'retry_pipeline_run',
          'delete_pipeline_run',
        },
      );
      for (final tool in all) {
        expect(tool.requiresRunGrant, isTrue, reason: tool.name);
        expect(tool.resultNote, isNotEmpty, reason: tool.name);
        expect(
          (tool.inputSchema['required'] as List).first,
          'workspace_id',
          reason: tool.name,
        );
      }
    });

    test('a run that acts for nobody is refused, touching nothing', () async {
      for (final tool in all) {
        final result = await _call(tool, {
          'pipeline_id': 'nightly',
          'trigger_id': 't1',
          'run_id': 'r1',
          'pipeline': _pipelineArg(['human_gate']),
          'event_type': 'schedule',
        }, scope: _nobody);
        expect(result.isError, isTrue, reason: tool.name);
        expect(_text(result), ActionGuardService.kRequesterRequiredReason);
      }
      expect(authoring.calls, isEmpty);
      expect(runs.calls, isEmpty);
    });

    test('an unknown and a foreign target answer alike', () async {
      final cases = <(McpTool, Map<String, dynamic>)>[
        (GetPipelineTool(authoring: authoring), {'pipeline_id': 'nope'}),
        (EnablePipelineTool(authoring: authoring), {'pipeline_id': 'nope'}),
        (DeletePipelineTool(authoring: authoring), {'pipeline_id': 'nope'}),
        (ArmPipelineTriggerTool(authoring: authoring), {'trigger_id': 'nope'}),
        (GetPipelineRunTool(runs: runs), {'run_id': 'nope'}),
        (CancelPipelineRunTool(runs: runs), {'run_id': 'nope'}),
      ];
      for (final (tool, args) in cases) {
        final missing = await _call(tool, args);
        final foreign = await tool.callForRun(
          {...args, 'workspace_id': 'ws2'},
          const McpCallScope(
            workspaceId: 'ws2',
            attested: true,
            actingUserId: 'alice',
            runLogId: 'log-1',
          ),
        );
        expect(missing.isError, isTrue, reason: tool.name);
        expect(_text(missing), contains('No '), reason: tool.name);
        expect(_text(missing), contains('"nope"'), reason: tool.name);
        expect(_text(foreign), _text(missing), reason: tool.name);
      }
      expect(authoring.calls, isEmpty);
      expect(runs.calls, isEmpty);
    });
  });

  group('reading', () {
    test('list_pipelines never shows a webhook token', () async {
      final result = await _call(ListPipelinesTool(authoring: authoring), {});
      expect(_text(result), isNot(contains('SECRET-TOKEN')));
      final pipelines = _json(result)['pipelines'] as List;
      final triggers = (pipelines.single as Map)['triggers'] as List;
      expect(triggers, hasLength(2));
      expect(
        triggers.map((t) => (t as Map)['has_webhook_url']),
        containsAll([true, false]),
      );
    });

    test('get_pipeline_run shows the end of each step output', () async {
      final json = _json(
        await _call(GetPipelineRunTool(runs: runs), {'run_id': 'r1'}),
      );
      final step = (json['steps'] as List).single as Map;
      expect(step['output_tail'], hasLength(kPipelineStepOutputTail));
      expect(step['output_truncated'], isTrue);
      expect(step['error'], 'exit 1');
      expect((json['run'] as Map)['status'], 'failed');
    });

    test('list_pipeline_runs bounds the limit and reads statuses', () async {
      await _call(ListPipelineRunsTool(runs: runs), {
        'pipeline_id': 'nightly',
        'statuses': ['failed'],
        'limit': 5000,
      });
      expect(runs.calls.single, 'list nightly (failed) 100');
      final bad = await _call(ListPipelineRunsTool(runs: runs), {
        'statuses': ['exploded'],
      });
      expect(bad.isError, isTrue);
    });

    test('validate_pipeline writes nothing and reports the guard', () async {
      final json = _json(
        await _call(ValidatePipelineTool(authoring: authoring), {
          'pipeline_id': 'nightly',
          'pipeline': _pipelineArg(['bash_script']),
        }),
      );
      expect(json['ok'], isFalse);
      expect(authoring.calls, ['validate nightly']);
    });
  });

  group('save_pipeline', () {
    test('saves as the person, keeping whether it is enabled', () async {
      final json = _json(
        await _call(SavePipelineTool(authoring: authoring), {
          'pipeline_id': 'nightly',
          'pipeline': {
            ..._pipelineArg(['human_gate']),
            'is_enabled': true,
          },
        }),
      );
      expect(authoring.calls, ['save nightly by alice enabled=false']);
      expect((json['saved'] as Map)['added_steps'], hasLength(1));
    });

    test('a new pipeline starts disabled', () async {
      await _call(SavePipelineTool(authoring: authoring), {
        'pipeline_id': 'fresh',
        'pipeline': _pipelineArg(['human_gate']),
      });
      expect(authoring.calls, ['save fresh by alice enabled=false']);
    });

    test('an unreadable definition is the model\'s to fix', () async {
      final result = await _call(SavePipelineTool(authoring: authoring), {
        'pipeline_id': 'fresh',
        'pipeline': {
          'name': 'x',
          'steps': [
            {'id': 'a', 'kind': 'teleport', 'body_key': 'x'},
          ],
        },
      });
      expect(result.isError, isTrue);
      expect(_text(result), contains('not a valid definition'));
      expect(authoring.calls, isEmpty);
    });

    test('its own run is refused with the kind', () async {
      authoring.selfModifying = true;
      final result = await _call(SavePipelineTool(authoring: authoring), {
        'pipeline_id': 'nightly',
        'pipeline': _pipelineArg(['human_gate']),
      });
      expect(result.isError, isTrue);
      expect(
        result.structured,
        containsPair('kind', 'self_modifying_automation'),
      );
    });

    test('the card names the pipeline and the step changes', () async {
      final card = await SavePipelineTool(authoring: authoring)
          .describeForApproval({
            'workspace_id': 'ws1',
            'pipeline_id': 'nightly',
            'pipeline': _pipelineArg(['human_gate', 'bash_script']),
          }, _alice);
      expect(card!.title, 'Change the pipeline "Nightly"?');
      expect(card.detail, contains('Adds s0 (human_gate), s1 (bash_script)'));
      expect(card.detail, contains('Removes build (prompt_agent)'));
      expect(card.detail, contains('will be refused'));
    });
  });

  group('enable, disable and delete', () {
    test('enable carries the run, disable does not need it', () async {
      authoring.selfModifying = true;
      final refused = await _call(EnablePipelineTool(authoring: authoring), {
        'pipeline_id': 'nightly',
      });
      expect(
        refused.structured,
        containsPair('kind', kSelfModifyingAutomationKind),
      );
      _json(
        await _call(DisablePipelineTool(authoring: authoring), {
          'pipeline_id': 'nightly',
        }),
      );
      expect(authoring.calls, ['enabled nightly false by alice']);
    });

    test('the enable card counts the armed triggers', () async {
      authoring.triggers['t1'] = _trigger('t1');
      final card = await EnablePipelineTool(authoring: authoring)
          .describeForApproval({
            'workspace_id': 'ws1',
            'pipeline_id': 'nightly',
          }, _alice);
      expect(card!.title, 'Enable the pipeline "Nightly nightly"?');
      expect(card.detail, contains('2 armed triggers'));
    });

    test('the delete card counts triggers and runs', () async {
      final card = await DeletePipelineTool(authoring: authoring)
          .describeForApproval({
            'workspace_id': 'ws1',
            'pipeline_id': 'nightly',
          }, _alice);
      expect(card!.isDestructive, isTrue);
      expect(card.title, 'Delete the pipeline "Nightly nightly"?');
      expect(card.detail, contains('2 triggers (1 armed)'));
      expect(card.detail, contains('7 recent runs stay in the history'));
      _json(
        await _call(DeletePipelineTool(authoring: authoring), {
          'pipeline_id': 'nightly',
        }),
      );
      expect(authoring.calls, ['delete nightly by alice']);
    });
  });

  group('triggers', () {
    test('a saved trigger is always disarmed', () async {
      final json = _json(
        await _call(
          SavePipelineTriggerTool(authoring: authoring, newId: () => 't-new'),
          {
            'pipeline_id': 'nightly',
            'event_type': 'schedule',
            'cron_expression': '0 4 * * *',
          },
        ),
      );
      expect(authoring.calls, [
        'trigger new schedule disarmed=true enabled=false',
      ]);
      expect((json['trigger'] as Map)['armed'], isFalse);
    });

    test('a webhook URL is never returned to the model', () async {
      final result = await _call(
        SavePipelineTriggerTool(authoring: authoring, newId: () => 't-new'),
        {'pipeline_id': 'nightly', 'event_type': 'webhook'},
      );
      expect(_text(result), isNot(contains('MINTED-SECRET')));
      expect(_text(result), contains("copy it from the trigger's page"));
      expect(((_json(result)['trigger']) as Map)['has_webhook_url'], isTrue);
    });

    test('editing a trigger keeps its type and disarms it', () async {
      await _call(SavePipelineTriggerTool(authoring: authoring), {
        'pipeline_id': 'nightly',
        'trigger_id': 't1',
        'cron_expression': '0 5 * * *',
      });
      expect(authoring.calls, [
        'trigger t1 schedule disarmed=true enabled=false',
      ]);
      expect(authoring.triggers['t1']!.cronExpression, '0 5 * * *');
    });

    test('arm, disarm and delete act as the person', () async {
      _json(
        await _call(ArmPipelineTriggerTool(authoring: authoring), {
          'trigger_id': 't1',
        }),
      );
      _json(
        await _call(DisarmPipelineTriggerTool(authoring: authoring), {
          'trigger_id': 't1',
        }),
      );
      _json(
        await _call(DeletePipelineTriggerTool(authoring: authoring), {
          'trigger_id': 'hook',
        }),
      );
      expect(authoring.calls, [
        'armed t1 true by alice',
        'armed t1 false by alice',
        'delete trigger hook by alice',
      ]);
    });

    test('the arm card says it runs with nobody starting it', () async {
      final card = await ArmPipelineTriggerTool(authoring: authoring)
          .describeForApproval({
            'workspace_id': 'ws1',
            'trigger_id': 't1',
          }, _alice);
      expect(card!.title, 'Arm a trigger of the pipeline "Nightly nightly"?');
      expect(card.detail, contains('nobody starting it'));
      expect(card.detail, contains('0 3 * * *'));
    });
  });

  test(
    'a run with no run record changes nothing that runs unattended',
    () async {
      const unrecorded = McpCallScope(
        workspaceId: 'ws1',
        runRole: RunRole.agent,
        attested: true,
        actingUserId: 'alice',
      );
      final cases = <(McpTool, Map<String, dynamic>)>[
        (
          SavePipelineTool(authoring: authoring),
          {
            'pipeline_id': 'nightly',
            'pipeline': _pipelineArg(['human_gate']),
          },
        ),
        (EnablePipelineTool(authoring: authoring), {'pipeline_id': 'nightly'}),
        (ArmPipelineTriggerTool(authoring: authoring), {'trigger_id': 't1'}),
        (
          StartPipelineTool(authoring: authoring, runs: runs),
          {'pipeline_id': 'nightly'},
        ),
        (RetryPipelineRunTool(runs: runs), {'run_id': 'r1'}),
      ];
      for (final (tool, args) in cases) {
        final result = await _call(tool, args, scope: unrecorded);
        expect(result.isError, isTrue, reason: tool.name);
        expect(
          result.structured,
          containsPair('kind', kSelfModifyingAutomationKind),
          reason: tool.name,
        );
      }
      // Stopping things needs no proof.
      _json(
        await _call(DisablePipelineTool(authoring: authoring), {
          'pipeline_id': 'nightly',
        }, scope: unrecorded),
      );
      _json(
        await _call(CancelPipelineRunTool(runs: runs), {
          'run_id': 'r1',
        }, scope: unrecorded),
      );
      expect(authoring.calls, ['enabled nightly false by alice']);
      expect(runs.calls, ['cancel r1 by alice']);
    },
  );

  group('runs', () {
    test('start_pipeline starts by hand in the bound workspace', () async {
      final json = _json(
        await _call(StartPipelineTool(authoring: authoring, runs: runs), {
          'pipeline_id': 'nightly',
          'inputs': {'branch': 'main', 'workspace_id': 'ws-evil'},
        }),
      );
      expect((json['run'] as Map)['id'], 'new');
      expect(runs.calls.single, startsWith('start nightly by alice manual'));
      expect(runs.calls.single, contains('"workspace_id":"ws1"'));
      expect(runs.calls.single, endsWith('dry=false log=log-1'));
    });

    test('the start card names the pipeline and says it is off', () async {
      final card = await StartPipelineTool(authoring: authoring, runs: runs)
          .describeForApproval({
            'workspace_id': 'ws1',
            'pipeline_id': 'nightly',
            'inputs': {'branch': 'main'},
          }, _alice);
      expect(card!.title, 'Start the pipeline "Nightly nightly"?');
      expect(card.detail, contains('With the inputs branch.'));
      expect(card.detail, contains('disabled'));
    });

    test('cancel, retry and delete act as the person', () async {
      for (final tool in [
        CancelPipelineRunTool(runs: runs),
        RetryPipelineRunTool(runs: runs),
        DeletePipelineRunTool(runs: runs),
      ]) {
        _json(await _call(tool, {'run_id': 'r1'}));
      }
      expect(runs.calls, [
        'cancel r1 by alice',
        'retry r1 by alice log=log-1',
        'delete r1 by alice',
      ]);
    });

    test('the delete card warns about a live run', () async {
      final card = await DeletePipelineRunTool(
        runs: runs,
      ).describeForApproval({'workspace_id': 'ws1', 'run_id': 'live'}, _alice);
      expect(card!.isDestructive, isTrue);
      expect(card.detail, contains('will be refused'));
    });
  });
}
