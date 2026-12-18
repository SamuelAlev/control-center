import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/call_flow_body.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_context.dart';
import 'package:cc_domain/features/pipelines/domain/services/sub_pipeline_launcher.dart';
import 'package:test/test.dart';

/// `flow.callPipeline`: one child per calling step, and no cross-pipeline
/// cycles (audit: callFlow dedup + cycle detection).
void main() {
  late _Runs runs;
  late _Engine engine;
  late PipelineBodyRegistry registry;

  setUp(() {
    runs = _Runs();
    engine = _Engine();
    registry = PipelineBodyRegistry();
    registerCallFlowBody(
      registry,
      pipelineRepository: _NoPipelines(),
      runRepository: runs,
      launcher: SubPipelineLauncher()..engine = engine,
    );
  });

  PipelineRun run(String id, String pipelineId, {String? parent}) =>
      PipelineRun(
        id: id,
        pipelineId: pipelineId,
        workspaceId: 'ws',
        status: PipelineRunStatus.running,
        parentPipelineRunId: parent,
        parentStepId: parent == null ? null : 'call',
        startedAt: DateTime(2026),
      );

  PipelineContext ctx(String runId, String pipelineId, String target) =>
      PipelineContext(
        pipelineRunId: runId,
        pipelineId: pipelineId,
        stepId: 'call',
        stepRunId: 'sr-$runId',
        workspaceId: 'ws',
        state: const {},
        step: PipelineStepDefinition(
          id: 'call',
          kind: StepKind.listen,
          bodyKey: BuiltInBodyKeys.callFlow,
          config: PipelineNodeConfig(extras: {'pipelineId': target}),
        ),
      );

  StepBodyFn body() => registry.body(BuiltInBodyKeys.callFlow);

  test('starts the child with a per-step dedup key', () async {
    runs.rows['r1'] = run('r1', 'A');
    final result = await body()(ctx('r1', 'A', 'B'));
    expect(result.isSuspended, isTrue);
    expect(engine.starts.single.dedupKey, callFlowDedupKey('r1', 'call'));
    expect(engine.starts.single.parentPipelineRunId, 'r1');
  });

  group('inputs', () {
    PipelineContext withInputs(
      Map<String, dynamic> inputs, {
      List<String> inputKeys = const [],
    }) => PipelineContext(
      pipelineRunId: 'r1',
      pipelineId: 'A',
      stepId: 'call',
      stepRunId: 'sr',
      workspaceId: 'ws',
      state: const {
        'pr_number': 42,
        'files': ['a.dart', 'b.dart'],
        'title': 'Fix login',
      },
      triggerPayload: const {'branch': 'main'},
      step: PipelineStepDefinition(
        id: 'call',
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.callFlow,
        config: PipelineNodeConfig(
          inputKeys: inputKeys,
          extras: {'pipelineId': 'B', 'inputs': inputs},
        ),
      ),
    );

    setUp(() => runs.rows['r1'] = run('r1', 'A'));

    test('a lone placeholder passes the value as it is', () async {
      await body()(
        withInputs({'number': '{{pr_number}}', 'paths': ' {{ files }} '}),
      );
      expect(engine.starts.single.payload, {
        'number': 42,
        'paths': ['a.dart', 'b.dart'],
      });
    });

    test('text around placeholders renders to a string', () async {
      await body()(
        withInputs({
          'summary': 'PR #{{pr_number}} on {{\$trigger.branch}}: {{title}}',
          'fixed': 'release',
        }),
      );
      expect(engine.starts.single.payload, {
        'summary': 'PR #42 on main: Fix login',
        'fixed': 'release',
      });
    });

    test('a lone placeholder nothing resolves is left out', () async {
      await body()(withInputs({'gone': '{{missing}}', 'kept': 'x'}));
      expect(engine.starts.single.payload, {'kept': 'x'});
    });

    test('an input value wins over an input key of the same name', () async {
      await body()(
        withInputs(
          {'title': 'Review: {{title}}'},
          inputKeys: ['title', 'pr_number'],
        ),
      );
      expect(engine.starts.single.payload, {
        'title': 'Review: Fix login',
        'pr_number': 42,
      });
    });

    test('entries that are not text are dropped', () async {
      await body()(withInputs({'n': 3, '': 'x', 'ok': 'y', 'empty': ''}));
      expect(engine.starts.single.payload, {'ok': 'y'});
    });

    test('the inputs survive a JSON round trip of the node config', () {
      const config = PipelineNodeConfig(
        extras: {
          'pipelineId': 'B',
          'inputs': {'number': '{{pr_number}}'},
        },
      );
      final back = PipelineNodeConfig.fromJson(config.toJson());
      expect(back, config);
      expect(callFlowInputTemplates(back), {'number': '{{pr_number}}'});
    });
  });

  test('a re-fired step re-attaches to its running child', () async {
    runs.rows['r1'] = run('r1', 'A');
    runs.active[callFlowDedupKey('r1', 'call')] = run('child', 'B');
    final result = await body()(ctx('r1', 'A', 'B'));
    expect(result.suspendUntilEvent, 'childFlow:child');
    expect(engine.starts, isEmpty);
  });

  test('A → B → A is refused as a cycle', () async {
    runs.rows['ra'] = run('ra', 'A');
    runs.rows['rb'] = run('rb', 'B', parent: 'ra');
    final result = await body()(ctx('rb', 'B', 'A'));
    expect(result.isFailed, isTrue);
    expect(result.errorMessage, contains('cycle'));
    expect(engine.starts, isEmpty);
  });

  test('nesting is bounded', () async {
    String? parent;
    for (var i = 0; i < kMaxSubPipelineDepth; i++) {
      runs.rows['r$i'] = run('r$i', 'T$i', parent: parent);
      parent = 'r$i';
    }
    const deepest = kMaxSubPipelineDepth - 1;
    final result = await body()(ctx('r$deepest', 'T$deepest', 'Fresh'));
    expect(result.isFailed, isTrue);
    expect(result.errorMessage, contains('deep'));
  });
}

class _Runs implements PipelineRunReader {
  final Map<String, PipelineRun> rows = {};
  final Map<String, PipelineRun> active = {};

  @override
  Future<PipelineRun?> getRun(String id) async => rows[id];

  @override
  Future<PipelineRun?> activeForDedupKey({
    required String pipelineId,
    required String workspaceId,
    required String dedupKey,
  }) async => active[dedupKey];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoPipelines implements PipelineRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

typedef _Start = ({String? dedupKey, String? parentPipelineRunId, Map<String, dynamic> payload});

class _Engine implements PipelineEnginePort {
  final List<_Start> starts = [];

  @override
  Future<PipelineRun?> start(
    String pipelineId, {
    required String workspaceId,
    String? triggerEventType,
    Map<String, dynamic>? triggerPayload,
    String? dedupKey,
    String? parentPipelineRunId,
    String? parentStepId,
    bool dryRun = false,
    String? requestedByUserId,
  }) async {
    starts.add((
      dedupKey: dedupKey,
      parentPipelineRunId: parentPipelineRunId,
      payload: triggerPayload ?? const {},
    ));
    return PipelineRun(
      id: 'child-${starts.length}',
      pipelineId: pipelineId,
      workspaceId: workspaceId,
      status: PipelineRunStatus.pending,
      startedAt: DateTime(2026),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
