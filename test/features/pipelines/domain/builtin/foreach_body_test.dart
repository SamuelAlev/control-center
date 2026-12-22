import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/foreach_body.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_result.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_context.dart';
import 'package:cc_domain/features/pipelines/domain/services/step_process_registry.dart';
import 'package:flutter_test/flutter_test.dart';

/// A fake [PipelineRepository] that returns a single pipeline.
class _FakePipelineRepo implements PipelineRepository {
  _FakePipelineRepo(this._def);
  final PipelineDefinition _def;

  @override
  Future<PipelineDefinition?> getById(
    String workspaceId,
    String pipelineId,
  ) async => _def;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

/// The [MessagingPort] surface the forEach body touches: the run's room
/// exists, a conversation is opened for the step, and every dispatch returns a
/// fresh run id. Records what each dispatch carried.
class _FakeMessagingPort implements MessagingPort {
  int _n = 0;

  /// The instructions and skills each dispatch carried, in order.
  final List<({String prompt, String? instructions, List<String>? skills})>
  dispatched = [];

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) async => true;

  @override
  Future<String?> createConversation({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    String? createdByPrincipalId,
    RunSettings? runSettings,
    String? instructions,
    List<String>? skills,
    bool reuseExisting = false,
  }) async => 'conv-1';

  @override
  Future<void> sendUserMessage(
    String workspaceId,
    String spaceId,
    String content, {
    String? senderUserId,
    String? conversationId,
    Map<String, dynamic>? metadata,
  }) async {}

  @override
  Future<String?> dispatchAgent({
    required String workspaceId,
    required String spaceId,
    required String prompt,
    String? conversationId,
    String? ticketId,
    String? pipelineRunId,
    String? pipelineStepId,
    String? requestedByUserId,
    required WakeContext wakeContext,
    RunSettings? runSettings,
    String? instructions,
    List<String>? skills,
    Map<String, dynamic>? expectedOutputSchema,
    OutputContractMode outputContractMode = OutputContractMode.strict,
  }) async {
    dispatched.add((
      prompt: prompt,
      instructions: instructions,
      skills: skills,
    ));
    _n++;
    return 'run-$_n';
  }

  @override
  Future<void> stopRun(String workspaceId, String runLogId) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

/// No-op [PipelineRunRepository] so the dispatch path never throws.
class _FakeRunRepository implements PipelineRunRepository {
  @override
  Future<void> insertRun(PipelineRun run) async {}
  @override
  Future<void> updateRun(PipelineRun run) async {}
  @override
  Future<PipelineRun?> getRun(String id) async => null;
  @override
  Stream<PipelineRun?> watchRun(String id) => Stream.value(null);
  @override
  Future<void> updateRunState(String runId, Map<String, dynamic> state) async {}
  @override
  Future<void> incrementCost(String runId, int cents, int tokens) async {}
  @override
  Future<List<PipelineRun>> nonTerminalRuns() async => const [];
  @override
  Stream<List<PipelineRun>> watchAll() => Stream.value(const []);
  @override
  Stream<List<PipelineRun>> watchForWorkspace(String workspaceId) =>
      Stream.value(const []);
  @override
  Future<PipelineRun?> activeForDedupKey({
    required String pipelineId,
    required String workspaceId,
    required String dedupKey,
  }) async => null;
  @override
  Future<int> activeRunCountForPipeline({
    required String workspaceId,
    required String pipelineId,
  }) async => 0;
  @override
  Future<PipelineRun?> nextQueuedRunForPipeline({
    required String workspaceId,
    required String pipelineId,
  }) async => null;
  @override
  Future<void> deleteRun(String workspaceId, String runId) async {}
  @override
  Future<void> insertStepRun(PipelineStepRun stepRun) async {}
  @override
  Future<void> updateStepRun(
    String workspaceId,
    String stepRunId, {
    PipelineStepStatus? status,
    String? inputJson,
    String? outputJson,
    String? spaceId,
    String? errorMessage,
    String? errorStackTrace,
    DateTime? finishedAt,
  }) async {}
  @override
  Future<void> restartStepRun(
    String workspaceId,
    String stepRunId, {
    required DateTime startedAt,
  }) async {}
  @override
  Future<void> deleteStepRun(String workspaceId, String stepRunId) async {}
  @override
  Future<List<PipelineStepRun>> stepRunsForPipeline(String pipelineRunId) =>
      Future.value(const []);
  @override
  Future<PipelineStepRun?> getStepRunById(
    String workspaceId,
    String stepRunId,
  ) async => null;
  @override
  Stream<List<PipelineStepRun>> watchStepRunsForPipeline(
    String pipelineRunId,
  ) => Stream.value(const []);
}

/// Helper: build a step definition with the given config.
PipelineStepDefinition _step(String id, PipelineNodeConfig config) =>
    PipelineStepDefinition(
      id: id,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.forEach,
      config: config,
    );

/// Helper: build a pipeline definition containing one step.
PipelineDefinition _def(String stepId, PipelineNodeConfig config) =>
    PipelineDefinition(
      pipelineId: 'test-pipeline',
      workspaceId: 'ws',
      name: 'Test Pipeline',
      steps: [_step(stepId, config)],
    );

/// Helper: create a PipelineContext for a forEach step.
PipelineContext _ctx({
  required String stepId,
  required Map<String, dynamic> state,
  Map<String, dynamic>? triggerPayload,
  bool dryRun = false,
}) => PipelineContext(
  pipelineRunId: 'run-1',
  pipelineId: 'test-pipeline',
  stepId: stepId,
  stepRunId: 'steprun-1',
  workspaceId: 'ws',
  // A run always has a room before it dispatches an agent: a
  // `messaging.createSpace` node opens it and publishes the id under this
  // key. Agent steps join that room and never open one.
  state: {kPipelineSpaceStateKey: 'space-run-1', ...state},
  triggerPayload: triggerPayload,
  dryRun: dryRun,
);

/// The agent every forEach step in these tests defines inline.
const _agent = PipelineAgentSpec(
  prompt: 'You process one batch of items.',
  skills: ['triage'],
);

void main() {
  late PipelineBodyRegistry registry;
  late _FakePipelineRepo pipelineRepo;
  late _FakeMessagingPort messagingPort;
  late _FakeRunRepository runRepo;
  late StepProcessRegistry stepProcessRegistry;

  setUp(() {
    registry = PipelineBodyRegistry();
    messagingPort = _FakeMessagingPort();
    runRepo = _FakeRunRepository();
    stepProcessRegistry = StepProcessRegistry();
  });

  /// Registers the forEach body over a pipeline holding [config]'s step.
  Future<void> registerFor({required PipelineNodeConfig config}) async {
    pipelineRepo = _FakePipelineRepo(_def('step-1', config));
    registerForEachBody(
      registry,
      pipelineRepository: pipelineRepo,
      messagingPort: messagingPort,
      stepProcessRegistry: stepProcessRegistry,
      runRepository: runRepo,
    );
  }

  /// Runs the registered forEach body and returns the StepResult.
  Future<StepResult> run({
    String stepId = 'step-1',
    Map<String, dynamic>? state,
    Map<String, dynamic>? triggerPayload,
    bool dryRun = false,
  }) async {
    final body = registry.body(BuiltInBodyKeys.forEach);
    return body(
      _ctx(
        stepId: stepId,
        state: state ?? {},
        triggerPayload: triggerPayload,
        dryRun: dryRun,
      ),
    );
  }

  group('validation', () {
    test('fails when step config is missing', () async {
      await registerFor(config: PipelineNodeConfig.empty);
      final result = await run(stepId: 'nonexistent', state: {});
      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('missing config'));
    });

    test('fails when the step names no agent', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          prompt: 'Hello {{item}}',
          extras: {'iterableKey': 'items'},
        ),
      );
      final result = await run(
        state: {
          'items': [1, 2],
        },
      );
      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('names no agent'));
    });

    test('fails when the defined agent is empty', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          agent: PipelineAgentSpec(prompt: '  '),
          prompt: 'Hello {{item}}',
          extras: {'iterableKey': 'items'},
        ),
      );
      final result = await run(
        state: {
          'items': [1, 2],
        },
      );
      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('names no agent'));
    });

    test('fails when prompt is missing', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          agent: _agent,
          extras: {'iterableKey': 'items'},
        ),
      );
      final result = await run(
        state: {
          'items': [1, 2],
        },
      );
      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('missing prompt'));
    });

    test('fails when prompt is empty string', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          agent: _agent,
          prompt: '',
          extras: {'iterableKey': 'items'},
        ),
      );
      final result = await run(
        state: {
          'items': [1, 2],
        },
      );
      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('missing prompt'));
    });

    test('fails when iterableKey is missing', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          agent: _agent,
          prompt: 'Hello {{item}}',
        ),
      );
      final result = await run(
        state: {
          'items': [1, 2],
        },
      );
      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('missing extras.iterableKey'));
    });

    test('fails when iterableKey is empty string', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          agent: _agent,
          prompt: 'Hello {{item}}',
          extras: {'iterableKey': ''},
        ),
      );
      final result = await run(
        state: {
          'items': [1, 2],
        },
      );
      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('missing extras.iterableKey'));
    });
  });

  group('empty items', () {
    test(
      'completes with empty list in outputKey when items list is empty',
      () async {
        await registerFor(
          config: const PipelineNodeConfig(
            agent: _agent,
            prompt: 'Hello {{item}}',
            extras: {'iterableKey': 'items'},
            outputKey: 'results',
          ),
        );
        final result = await run(state: {'items': <int>[]});
        expect(result.isFailed, isFalse);
        expect(result.isSuspended, isFalse);
        expect(result.mutatedState, containsPair('results', <dynamic>[]));
      },
    );

    test(
      'completes immediately without outputKey when items list is empty',
      () async {
        await registerFor(
          config: const PipelineNodeConfig(
            agent: _agent,
            prompt: 'Hello {{item}}',
            extras: {'iterableKey': 'items'},
          ),
        );
        final result = await run(state: {'items': <int>[]});
        expect(result.isFailed, isFalse);
        expect(result.isSuspended, isFalse);
        expect(result.mutatedState, isEmpty);
      },
    );

    test(
      'completes immediately when iterableKey is absent from state and trigger',
      () async {
        await registerFor(
          config: const PipelineNodeConfig(
            agent: _agent,
            prompt: 'Hello {{item}}',
            extras: {'iterableKey': 'items'},
            outputKey: 'results',
          ),
        );
        final result = await run();
        expect(result.isFailed, isFalse);
        expect(result.isSuspended, isFalse);
        expect(result.mutatedState, containsPair('results', <dynamic>[]));
      },
    );
  });

  // The forEach body now dispatches one agent per item into a hidden
  // conversation (instead of creating tickets) and suspends until each
  // dispatched run completes.
  group('item dispatch', () {
    test('suspends when iterating items', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          agent: _agent,
          prompt: 'Process {{item}}',
          extras: {'iterableKey': 'items'},
        ),
      );
      final result = await run(
        state: {
          'items': ['a', 'b', 'c'],
        },
      );
      expect(result.isFailed, isFalse);
      expect(result.isSuspended, isTrue);
      expect(result.suspendUntilTaskIds, isNotEmpty);
    });

    test('dispatches one run carrying the defined agent', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          agent: _agent,
          prompt: 'Process {{item}}',
          extras: {'iterableKey': 'items'},
        ),
      );
      await run(
        state: {
          'items': ['a', 'b'],
        },
      );
      final sent = messagingPort.dispatched.single;
      expect(sent.instructions, 'You process one batch of items.');
      expect(sent.skills, ['triage']);
      expect(sent.prompt, contains('Process a'));
      expect(sent.prompt, contains('Process b'));
    });

    test('reads items from trigger payload when absent from state', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          agent: _agent,
          prompt: 'Do {{item}}',
          extras: {'iterableKey': 'items'},
        ),
      );
      final result = await run(
        triggerPayload: {
          'items': ['from-trigger'],
        },
      );
      expect(result.isSuspended, isTrue);
    });

    test('wraps a single non-list value in a list and suspends', () async {
      await registerFor(
        config: const PipelineNodeConfig(
          agent: _agent,
          prompt: 'Do {{item}}',
          extras: {'iterableKey': 'items'},
        ),
      );
      final result = await run(state: {'items': 'single-value'});
      expect(result.isSuspended, isTrue);
    });
  });
}
