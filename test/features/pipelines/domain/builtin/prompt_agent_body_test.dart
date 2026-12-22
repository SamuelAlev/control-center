import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/prompt_agent_body.dart';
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

/// The agent the steps in these tests define inline.
const _agent = PipelineAgentSpec(prompt: 'You review code.');

// ── Fakes ────────────────────────────────────────────────────────────────────

class _FakePipelineRepo implements PipelineRepository {
  final Map<String, PipelineDefinition> _pipelines = {};

  void seed(PipelineDefinition def) {
    _pipelines['${def.workspaceId}/${def.pipelineId}'] = def;
  }

  @override
  Future<PipelineDefinition?> getById(
    String workspaceId,
    String pipelineId,
  ) async => _pipelines['$workspaceId/$pipelineId'];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The [MessagingPort] surface the promptAgent body touches: the run's room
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

// ── Helpers ──────────────────────────────────────────────────────────────────

/// Creates a PipelineDefinition with one step having [config].
PipelineDefinition _definitionWithConfig({
  String pipelineId = 'tpl',
  String workspaceId = 'ws-1',
  String stepId = 'step-1',
  required PipelineNodeConfig config,
  List<PipelineStepDefinition> extraSteps = const [],
}) {
  return PipelineDefinition(
    pipelineId: pipelineId,
    workspaceId: workspaceId,
    name: 'Test Pipeline',
    steps: [
      PipelineStepDefinition(
        id: stepId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.promptAgent,
        config: config,
      ),
      ...extraSteps,
    ],
  );
}

/// Creates a PipelineContext with sensible defaults for tests.
PipelineContext _testContext({
  String pipelineRunId = 'run-1',
  String pipelineId = 'tpl',
  String stepId = 'step-1',
  String stepRunId = 'steprun-1',
  String workspaceId = 'ws-1',
  Map<String, dynamic> state = const {},
  Map<String, dynamic>? triggerPayload,
  bool dryRun = false,
}) {
  return PipelineContext(
    pipelineRunId: pipelineRunId,
    pipelineId: pipelineId,
    stepId: stepId,
    stepRunId: stepRunId,
    workspaceId: workspaceId,
    // A run always has a room before it dispatches an agent: a
    // `messaging.createSpace` node opens it and publishes the id under this
    // key. Agent steps join that room and never open one.
    state: {kPipelineSpaceStateKey: 'space-run-1', ...state},
    triggerPayload: triggerPayload,
    dryRun: dryRun,
  );
}

/// Registers the promptAgent body with the conversation-dispatch dependencies
/// and returns the body closure.
Future<StepResult> Function(PipelineContext) _registerAndGetBody({
  required _FakePipelineRepo pipelineRepo,
  required _FakeMessagingPort messagingPort,
  required StepProcessRegistry stepProcessRegistry,
  required _FakeRunRepository runRepository,
}) {
  final registry = PipelineBodyRegistry();
  registerPromptAgentBody(
    registry,
    pipelineRepository: pipelineRepo,
    messagingPort: messagingPort,
    stepProcessRegistry: stepProcessRegistry,
    runRepository: runRepository,
  );
  return registry.body(BuiltInBodyKeys.promptAgent);
}

// ── Tests ────────────────────────────────────────────────────────────────────

void main() {
  group('promptAgent body', () {
    late _FakePipelineRepo pipelineRepo;
    late _FakeMessagingPort messagingPort;
    late StepProcessRegistry stepProcessRegistry;
    late _FakeRunRepository runRepository;

    setUp(() {
      pipelineRepo = _FakePipelineRepo();
      messagingPort = _FakeMessagingPort();
      stepProcessRegistry = StepProcessRegistry();
      runRepository = _FakeRunRepository();
    });

    Future<StepResult> Function(PipelineContext) getBody() =>
        _registerAndGetBody(
          pipelineRepo: pipelineRepo,
          messagingPort: messagingPort,
          stepProcessRegistry: stepProcessRegistry,
          runRepository: runRepository,
        );

    // ── Validation ───────────────────────────────────────────────────────────

    test('fails when step config is missing', () async {
      pipelineRepo.seed(
        PipelineDefinition(
          pipelineId: 'tpl',
          workspaceId: 'ws-1',
          name: 'Empty Pipeline',
          steps: [],
        ),
      );

      final body = getBody();
      final result = await body(_testContext());

      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('missing config'));
    });

    test('fails when pipeline is not found', () async {
      final body = getBody();
      final result = await body(_testContext());

      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('missing config'));
    });

    test('fails when prompt is null', () async {
      const config = PipelineNodeConfig(prompt: null, agent: _agent);
      pipelineRepo.seed(_definitionWithConfig(config: config));

      final body = getBody();
      final result = await body(_testContext());

      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('missing prompt template'));
    });

    test('fails when prompt is empty', () async {
      const config = PipelineNodeConfig(prompt: '', agent: _agent);
      pipelineRepo.seed(_definitionWithConfig(config: config));

      final body = getBody();
      final result = await body(_testContext());

      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('missing prompt template'));
    });

    test('fails when the step names no agent', () async {
      const config = PipelineNodeConfig(prompt: 'Do something');
      pipelineRepo.seed(_definitionWithConfig(config: config));

      final body = getBody();
      final result = await body(_testContext());

      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('names no agent'));
    });

    test('fails when the defined agent is empty', () async {
      const config = PipelineNodeConfig(
        prompt: 'Do something',
        agent: PipelineAgentSpec(prompt: ' ', skills: []),
      );
      pipelineRepo.seed(_definitionWithConfig(config: config));

      final body = getBody();
      final result = await body(_testContext());

      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('names no agent'));
    });

    test(
      'a linked Agent node and the inline agent both reach the run',
      () async {
        const config = PipelineNodeConfig(
          prompt: 'Do something',
          agentRefs: ['reviewer'],
          agent: PipelineAgentSpec(prompt: 'Focus on the tests.'),
        );
        pipelineRepo.seed(
          _definitionWithConfig(
            config: config,
            extraSteps: [
              PipelineStepDefinition(
                id: 'reviewer',
                kind: StepKind.resource,
                bodyKey: BuiltInBodyKeys.agentDefine,
                config: const PipelineNodeConfig(
                  agent: PipelineAgentSpec(
                    prompt: 'You review code.',
                    skills: ['code-review'],
                  ),
                ),
              ),
            ],
          ),
        );

        final body = getBody();
        final result = await body(_testContext());

        expect(result.isSuspended, isTrue);
        final sent = messagingPort.dispatched.single;
        expect(sent.instructions, 'You review code.\n\nFocus on the tests.');
        expect(sent.skills, ['code-review']);
      },
    );

    test(
      'unresolved placeholders fail the step (no truncated prompt sent)',
      () async {
        const config = PipelineNodeConfig(
          prompt: 'Hello {{missing}} world',
          agent: _agent,
        );
        pipelineRepo.seed(_definitionWithConfig(config: config));

        final body = getBody();
        final result = await body(_testContext());

        // An unresolved placeholder would silently truncate the agent's prompt,
        // so the step fails loudly instead of dispatching.
        expect(result.isFailed, isTrue);
        expect(result.errorMessage, contains('unresolved'));
        expect(result.errorMessage, contains('missing'));
      },
    );

    // ── Conversation dispatch ─────────────────────────────────────────────────
    //
    // The body dispatches the agent into the run's conversation — opened by a
    // `messaging.createSpace` node, never by this step — and suspends until the
    // run completes.

    test(
      'renders prompt and suspends, dispatching into the run\'s conversation',
      () async {
        const config = PipelineNodeConfig(
          prompt: 'Review {{repo_name}} for {{issue}}',
          agent: _agent,
          outputKey: 'review_result',
          label: 'Code Review',
        );
        pipelineRepo.seed(_definitionWithConfig(config: config));

        final body = getBody();
        final ctx = _testContext(
          state: {'repo_name': 'my-repo', 'issue': 'security'},
        );

        final result = await body(ctx);

        expect(result.isFailed, isFalse);
        expect(result.isSuspended, isTrue);
        expect(result.suspendUntilTaskIds, hasLength(1));
      },
    );

    test('registers kill hook with stepProcessRegistry', () async {
      const config = PipelineNodeConfig(prompt: 'Do something', agent: _agent);
      pipelineRepo.seed(_definitionWithConfig(config: config));

      final body = getBody();
      await body(_testContext(stepRunId: 'sr-1'));

      expect(stepProcessRegistry.isLive('sr-1'), isTrue);
    });

    test('whitespace prompt proceeds and suspends', () async {
      const config = PipelineNodeConfig(prompt: '   ', agent: _agent);
      pipelineRepo.seed(_definitionWithConfig(config: config));

      final body = getBody();
      final result = await body(_testContext());

      // Whitespace is not empty, so it proceeds to dispatch.
      expect(result.isFailed, isFalse);
      expect(result.isSuspended, isTrue);
    });

    test('triggerPayload handled when null', () async {
      const config = PipelineNodeConfig(prompt: 'Just do it', agent: _agent);
      pipelineRepo.seed(_definitionWithConfig(config: config));

      final body = getBody();
      final result = await body(_testContext(triggerPayload: null));

      expect(result.isSuspended, isTrue);
    });

    // ── Dry run ──────────────────────────────────────────────────────────────

    test('dry run does not suspend', () async {
      const config = PipelineNodeConfig(
        prompt: 'Review {{project}}',
        agent: _agent,
        outputKey: 'review',
      );
      pipelineRepo.seed(_definitionWithConfig(config: config));

      final body = getBody();
      final result = await body(
        _testContext(state: {'project': 'my-app'}, dryRun: true),
      );

      expect(result.isFailed, isFalse);
      expect(result.isSuspended, isFalse);
    });
  });
}
