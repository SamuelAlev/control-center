import 'package:cc_domain/cc_domain.dart' show SpaceArchivedException;
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show kPipelineSpaceModeStateKey, kPipelineSpaceStateKey;
import 'package:cc_domain/features/pipelines/domain/builtin/dispatch_conversation_step.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_context.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_agent.dart';
import 'package:cc_domain/features/pipelines/domain/services/step_process_registry.dart';
import 'package:test/test.dart';

class _FakeMessagingPort implements MessagingPort {
  _FakeMessagingPort({
    this.existingSpaces = const {},
    this.onSpaceExists,
    this.onDispatch,
  });

  /// Space ids `spaceExists` reports as live.
  final Set<String> existingSpaces;

  /// Fired inside [spaceExists] — the first port call the body makes after
  /// registering its kill hook — so a test can stop the step mid-resolution.
  final void Function()? onSpaceExists;

  /// Fired inside [dispatchAgent], before it returns the run's id.
  final void Function()? onDispatch;

  /// Runs the step asked to stop, by id.
  final List<String> stoppedRuns = [];

  /// Set, every space is archived: no stream opens and no message naming
  /// no conversation is stored, as the server refuses them.
  bool archived = false;

  /// Spaces the step asked to stop provisioning.
  final List<String> cancelledProvisioning = [];

  final List<String> createdSpaces = [];
  final List<({String spaceId, String content, String? conversationId})>
  userMessages = [];
  final List<
    ({
      String spaceId,
      String? conversationId,
      RunSettings? settings,
      String? instructions,
      List<String>? skills,
    })
  >
  dispatched = [];

  /// The wake context of each dispatch, in order.
  final List<WakeContext?> wakeContexts = [];
  Mode? createdWithMode;

  /// The mode each [createConversation] call asked for, in order (a reused
  /// stream is set to it too).
  final List<Mode> conversationModes = [];

  /// Conversations opened inside an existing space, in order.
  final List<({String spaceId, String title})> createdConversations = [];

  /// What every [createConversation] call set the stream's agent to, reused
  /// streams included.
  final List<
    ({RunSettings? settings, String? instructions, List<String>? skills})
  >
  conversationAgents = [];

  /// The repo scope each created space was given (empty = all repos).
  final List<List<String>?> createdWithRepoIds = [];

  /// Every workspace id the port was called with, so a test can assert the step
  /// threads ONE workspace through the whole conversation setup rather than
  /// mixing (which, against real databases, would write to two files).
  final Set<String> seenWorkspaceIds = {};

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) async {
    seenWorkspaceIds.add(workspaceId);
    onSpaceExists?.call();
    return existingSpaces.contains(spaceId);
  }

  @override
  Future<Space> createSpace(
    String workspaceId,
    String name, {
    Mode mode = Mode.chat,
    String? pipelineRunId,
    String? createdByUserId,
    List<String>? repoIds,
    Map<String, String>? repoBranches,
    bool isHidden = false,
  }) async {
    seenWorkspaceIds.add(workspaceId);
    createdSpaces.add(name);
    createdWithMode = mode;
    createdWithRepoIds.add(repoIds);
    return Space(
      id: 'hidden-${createdSpaces.length}',
      name: name,
      workspaceId: workspaceId,
      pipelineRunId: pipelineRunId,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
  }

  @override
  Future<void> sendUserMessage(
    String workspaceId,
    String spaceId,
    String content, {
    String? senderUserId,
    String? conversationId,
    Map<String, dynamic>? metadata,
  }) async {
    seenWorkspaceIds.add(workspaceId);
    if (archived && conversationId == null) {
      throw const SpaceArchivedException();
    }
    userMessages.add((
      spaceId: spaceId,
      content: content,
      conversationId: conversationId,
    ));
  }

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
  }) async {
    seenWorkspaceIds.add(workspaceId);
    if (!existingSpaces.contains(spaceId)) {
      return null;
    }
    if (archived) {
      throw const SpaceArchivedException();
    }
    conversationModes.add(mode);
    conversationAgents.add((
      settings: runSettings,
      instructions: instructions,
      skills: skills,
    ));
    if (reuseExisting) {
      for (var i = 0; i < createdConversations.length; i++) {
        final c = createdConversations[i];
        if (c.spaceId == spaceId && c.title == title) {
          return 'conv-${i + 1}';
        }
      }
    }
    createdConversations.add((spaceId: spaceId, title: title));
    return 'conv-${createdConversations.length}';
  }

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
    seenWorkspaceIds.add(workspaceId);
    wakeContexts.add(wakeContext);
    dispatched.add((
      spaceId: spaceId,
      conversationId: conversationId,
      settings: runSettings,
      instructions: instructions,
      skills: skills,
    ));
    onDispatch?.call();
    return 'run-${dispatched.length}';
  }

  @override
  Future<void> stopRun(String workspaceId, String runLogId) async {
    seenWorkspaceIds.add(workspaceId);
    stoppedRuns.add(runLogId);
  }

  @override
  Future<void> cancelSpaceProvisioning(
    String workspaceId,
    String spaceId,
  ) async {
    seenWorkspaceIds.add(workspaceId);
    cancelledProvisioning.add(spaceId);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');

  /// Context and branch surfaces this fake does not exercise.
  @override
  Future<ConversationShakeResult> shakeConversation({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    String target = 'tool_output',
  }) async => const ConversationShakeResult();

  @override
  Future<ConversationSideChannelResult> askAside({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    required String kind,
    String input = '',
    String? requestedByUserId,
  }) async => const ConversationSideChannelResult();

  @override
  Future<GuidedGoalStepResult> guidedGoalStep({
    required String workspaceId,
    required String rough,
    List<String> transcript = const [],
    String? requestedByUserId,
  }) async => const GuidedGoalStepResult();
}

class _FakeRunRepository implements PipelineRunRepository {
  _FakeRunRepository({Map<String, PipelineStepRun>? rows}) : _rows = rows ?? {};

  final List<({String stepRunId, String? spaceId})> linked = [];

  /// Step-run rows by id — what a re-fired body reads back to find the room a
  /// previous attempt already opened.
  final Map<String, PipelineStepRun> _rows;

  @override
  Future<void> updateStepRun(
    String workspaceId,
    String stepRunId, {
    Object? status,
    String? inputJson,
    String? outputJson,
    String? spaceId,
    String? errorMessage,
    String? errorStackTrace,
    DateTime? finishedAt,
  }) async {
    linked.add((stepRunId: stepRunId, spaceId: spaceId));
    if (spaceId != null) {
      final current = _rows[stepRunId];
      _rows[stepRunId] = PipelineStepRun(
        id: stepRunId,
        pipelineRunId: current?.pipelineRunId ?? 'run-1',
        stepId: current?.stepId ?? 'step',
        status: PipelineStepStatus.running,
        spaceId: spaceId,
        startedAt: current?.startedAt ?? DateTime(2026),
      );
    }
  }

  @override
  Future<PipelineStepRun?> getStepRunById(
    String workspaceId,
    String stepRunId,
  ) async => _rows[stepRunId];

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

/// The agent every step here runs: a linked node's brief on a named model.
final _agent = ResolvedStepAgent(
  instructions: 'You build.',
  skills: const ['implementation'],
  settings: RunSettings(adapterId: 'cc-harness', modelId: 'm1'),
);

const _ctx = PipelineContext(
  pipelineRunId: 'run-1',
  pipelineId: 'orchestration_plan_p1',
  stepId: 'sub_a',
  stepRunId: 'steprun-1',
  workspaceId: 'ws-1',
  state: {},
);

void main() {
  group('dispatchConversationStep — where the work lands', () {
    test(
      'runs in the configured conversation instead of a hidden one',
      () async {
        final messaging = _FakeMessagingPort(existingSpaces: {'chan-plan'});
        final runs = _FakeRunRepository();

        final result = await dispatchConversationStep(
          ctx: _ctx,
          messagingPort: messaging,
          stepProcessRegistry: StepProcessRegistry(),
          runRepository: runs,
          agent: _agent,
          prompt: 'Do the work',
          modeName: null,
          label: 'Step one',
          spaceId: 'chan-plan',
        );

        expect(
          messaging.createdSpaces,
          isEmpty,
          reason:
              'the plan\'s room must be reused, not shadowed by a hidden one',
        );
        expect(messaging.userMessages.single.spaceId, 'chan-plan');
        expect(messaging.dispatched.single.spaceId, 'chan-plan');
        // The step's run is the pipeline's: no agent run started it.
        expect(
          messaging.wakeContexts.single?.wakeReason,
          WakeReason.pipelineStep,
        );
        expect(messaging.wakeContexts.single?.startedByRunId, isNull);
        // The run is the step's agent, in the room's own conversation; the
        // step-run links back.
        final run = messaging.dispatched.single;
        expect(run.settings, _agent.settings);
        expect(run.instructions, _agent.instructions);
        expect(run.skills, _agent.skills);
        expect(runs.linked.single.spaceId, 'chan-plan');
        expect(result.suspendUntilTaskIds, ['run-1']);
      },
    );

    test('a re-fired step continues in the room it already opened', () async {
      // A crash-resume and a retry both re-invoke the body on the SAME step-run
      // row. Creating a second hidden room there clones every repo again and
      // leaves the agent working somewhere the operator is not looking.
      final messaging = _FakeMessagingPort(existingSpaces: {'space-hidden-1'});
      final runs = _FakeRunRepository(
        rows: {
          'steprun-1': PipelineStepRun(
            id: 'steprun-1',
            pipelineRunId: 'run-1',
            stepId: 'sub_a',
            status: PipelineStepStatus.running,
            spaceId: 'space-hidden-1',
            startedAt: DateTime(2026),
          ),
        },
      );

      await dispatchConversationStep(
        ctx: _ctx,
        messagingPort: messaging,
        stepProcessRegistry: StepProcessRegistry(),
        runRepository: runs,
        agent: _agent,
        prompt: 'Do the work',
        modeName: null,
        label: 'Step one',
      );

      expect(messaging.createdSpaces, isEmpty);
      expect(messaging.dispatched.single.spaceId, 'space-hidden-1');
    });

    test(
      'a re-fired titled step reuses its stream, not a second one',
      () async {
        final messaging = _FakeMessagingPort(existingSpaces: {'space-pr-42'});
        final runs = _FakeRunRepository();

        Future<void> attempt() => dispatchConversationStep(
          ctx: _ctx,
          messagingPort: messaging,
          stepProcessRegistry: StepProcessRegistry(),
          runRepository: runs,
          agent: _agent,
          prompt: 'Review it',
          modeName: null,
          label: 'QA review',
          spaceId: 'space-pr-42',
          conversationTitle: 'QA review',
        );

        await attempt();
        await attempt();

        expect(
          messaging.createdConversations,
          hasLength(1),
          reason:
              'two "QA review" threads in one room leave nobody able to tell '
              'which one the live agent is in',
        );
        expect(messaging.dispatched.map((d) => d.conversationId), [
          'conv-1',
          'conv-1',
        ]);
        // The reused stream is set to the step's agent again.
        expect(messaging.conversationAgents, hasLength(2));
        expect(
          messaging.conversationAgents.last.instructions,
          _agent.instructions,
        );
      },
    );

    test('resolves a {{key}} space reference from pipeline state', () async {
      // The PR-review pipeline's reviewers name the room its first step
      // ensured. Without rendering, the step would look for a space literally
      // called `{{review_space_id}}`, find none, and mint a hidden room — which
      // is what made three reviewers clone the whole workspace three times.
      final messaging = _FakeMessagingPort(existingSpaces: {'space-pr-42'});

      await dispatchConversationStep(
        ctx: const PipelineContext(
          pipelineRunId: 'run-1',
          pipelineId: 'pr_review',
          stepId: 'qa_review',
          stepRunId: 'steprun-1',
          workspaceId: 'ws-1',
          state: {'review_space_id': 'space-pr-42'},
        ),
        messagingPort: messaging,
        stepProcessRegistry: StepProcessRegistry(),
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Review it',
        modeName: null,
        label: 'QA review',
        spaceId: '{{review_space_id}}',
      );

      expect(messaging.createdSpaces, isEmpty);
      expect(messaging.dispatched.single.spaceId, 'space-pr-42');
    });

    test('a titled step opens its own stream in the shared space', () async {
      final messaging = _FakeMessagingPort(existingSpaces: {'space-pr-42'});

      await dispatchConversationStep(
        ctx: _ctx,
        messagingPort: messaging,
        stepProcessRegistry: StepProcessRegistry(),
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Review it',
        modeName: null,
        label: 'QA review',
        spaceId: 'space-pr-42',
        conversationTitle: 'QA review',
      );

      expect(messaging.createdConversations.single, (
        spaceId: 'space-pr-42',
        title: 'QA review',
      ));
      // The stream is the step's agent: its brief, skills and model.
      final opened = messaging.conversationAgents.single;
      expect(
        opened.settings,
        RunSettings(adapterId: 'cc-harness', modelId: 'm1'),
      );
      expect(opened.instructions, 'You build.');
      expect(opened.skills, ['implementation']);
      // Both the seed message and the run must land in THAT stream — a seed
      // in the standing conversation and a run in the new one would split
      // the thread the reader is watching.
      expect(messaging.userMessages.single.conversationId, 'conv-1');
      expect(messaging.dispatched.single.conversationId, 'conv-1');
      expect(
        messaging.createdSpaces,
        isEmpty,
        reason: 'a named stream shares the space, it does not mint one',
      );
    });

    test(
      'an untitled step keeps writing to the standing conversation',
      () async {
        final messaging = _FakeMessagingPort(existingSpaces: {'chan-plan'});

        await dispatchConversationStep(
          ctx: _ctx,
          messagingPort: messaging,
          stepProcessRegistry: StepProcessRegistry(),
          runRepository: _FakeRunRepository(),
          agent: _agent,
          prompt: 'Do the work',
          modeName: null,
          label: 'Step one',
          spaceId: 'chan-plan',
        );

        expect(messaging.createdConversations, isEmpty);
        expect(messaging.userMessages.single.conversationId, isNull);
        expect(messaging.dispatched.single.conversationId, isNull);
        // The step's agent travels with the run; the room's conversation
        // keeps its own settings.
        expect(messaging.conversationAgents, isEmpty);
        expect(messaging.dispatched.single.settings, _agent.settings);
      },
    );

    test('a stream that cannot open falls back to the standing one, still '
        'as the step\'s agent', () async {
      final messaging = _FakeMessagingPort(existingSpaces: {'space-pr-42'});

      final result = await dispatchConversationStep(
        ctx: _ctx,
        messagingPort: _NoConversationPort(messaging),
        stepProcessRegistry: StepProcessRegistry(),
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Review it',
        modeName: null,
        label: 'QA review',
        spaceId: 'space-pr-42',
        conversationTitle: 'QA review',
      );

      expect(result.suspendUntilTaskIds, ['run-1']);
      expect(messaging.dispatched.single.conversationId, isNull);
      expect(messaging.dispatched.single.instructions, _agent.instructions);
    });

    for (final titled in [true, false]) {
      test(
        'a step whose room is archived fails: nothing is seeded or '
        'started (${titled ? 'its own stream' : 'the standing one'})',
        () async {
          final messaging = _FakeMessagingPort(existingSpaces: {'space-pr-42'})
            ..archived = true;

          final result = await dispatchConversationStep(
            ctx: _ctx,
            messagingPort: messaging,
            stepProcessRegistry: StepProcessRegistry(),
            runRepository: _FakeRunRepository(),
            agent: _agent,
            prompt: 'Review it',
            modeName: null,
            label: null,
            spaceId: 'space-pr-42',
            conversationTitle: titled ? 'QA review' : null,
          );

          expect(result.isFailed, isTrue);
          expect(result.errorMessage, contains('archived'));
          expect(messaging.userMessages, isEmpty);
          expect(messaging.dispatched, isEmpty);
        },
      );
    }

    test('fails when no conversation resolves', () async {
      // A room is a repo checkout. Opening one here would make the checkout a
      // side effect of dispatching an agent, and parallel steps all reach this
      // point before any of them has a room — so a fan-out would provision the
      // workspace once per branch. The pipeline names the room, once, in a node
      // the author can see.
      final messaging = _FakeMessagingPort();

      final result = await dispatchConversationStep(
        ctx: _ctx,
        messagingPort: messaging,
        stepProcessRegistry: StepProcessRegistry(),
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Do the work',
        modeName: null,
        label: 'Step one',
      );

      expect(result.isFailed, isTrue);
      expect(result.errorMessage, contains('no conversation to work in'));
      expect(result.errorMessage, contains('messaging.createSpace'));
      expect(messaging.createdSpaces, isEmpty);
      expect(messaging.dispatched, isEmpty);
    });

    test('fails when the configured room is gone', () async {
      // The operator deleted the room after the plan was authored. Silently
      // opening a replacement hands the agent a different checkout than the one
      // the pipeline meant; saying so is the honest outcome.
      final messaging = _FakeMessagingPort();

      final result = await dispatchConversationStep(
        ctx: _ctx,
        messagingPort: messaging,
        stepProcessRegistry: StepProcessRegistry(),
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Do the work',
        modeName: null,
        spaceId: 'chan-deleted',
      );

      expect(result.isFailed, isTrue);
      expect(messaging.createdSpaces, isEmpty);
      expect(messaging.dispatched, isEmpty);
    });
  });

  group('dispatchConversationStep — one room per run', () {
    // A room is a checkout. Every agent step of a run joins the SAME room —
    // opened once by a `messaging.createSpace` node — so a five-agent pipeline
    // provisions one copy of the repos rather than five.
    test('a later step joins that room instead of opening another', () async {
      final messaging = _FakeMessagingPort(existingSpaces: {'space-run-1'});

      final result = await dispatchConversationStep(
        ctx: const PipelineContext(
          pipelineRunId: 'run-1',
          pipelineId: 'ad_hoc',
          stepId: 'reviewer_b',
          stepRunId: 'steprun-2',
          workspaceId: 'ws-1',
          state: {kPipelineSpaceStateKey: 'space-run-1'},
        ),
        messagingPort: messaging,
        stepProcessRegistry: StepProcessRegistry(),
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Review it',
        modeName: null,
        label: 'Reviewer B',
      );

      expect(
        messaging.createdSpaces,
        isEmpty,
        reason: 'the run already has a room; a second one is a second checkout',
      );
      expect(messaging.dispatched.single.spaceId, 'space-run-1');
      // Sharing the room must not merge every agent's turns into one thread:
      // a step that did not declare a title gets one named after itself.
      expect(messaging.createdConversations.single.title, 'Reviewer B');
      // Only the step that opens the room publishes it.
      expect(result.mutatedState?[kPipelineSpaceStateKey], isNull);
    });

    test('a node that names its own room still wins', () async {
      final messaging = _FakeMessagingPort(
        existingSpaces: {'chan-plan', 'space-run-1'},
      );

      await dispatchConversationStep(
        ctx: const PipelineContext(
          pipelineRunId: 'run-1',
          pipelineId: 'orchestration_plan_p1',
          stepId: 'sub_a',
          stepRunId: 'steprun-1',
          workspaceId: 'ws-1',
          state: {kPipelineSpaceStateKey: 'space-run-1'},
        ),
        messagingPort: messaging,
        stepProcessRegistry: StepProcessRegistry(),
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Do the work',
        modeName: null,
        spaceId: 'chan-plan',
      );

      expect(messaging.dispatched.single.spaceId, 'chan-plan');
    });
  });

  group('dispatchConversationStep — the stream\'s mode', () {
    Future<Mode> modeOf({
      required Map<String, Object?> state,
      String? modeName,
      String? spaceId,
    }) async {
      final messaging = _FakeMessagingPort(
        existingSpaces: {'space-run-1', 'space-pr-42'},
      );
      await dispatchConversationStep(
        ctx: PipelineContext(
          pipelineRunId: 'run-1',
          pipelineId: 'ad_hoc',
          stepId: 'worker',
          stepRunId: 'steprun-9',
          workspaceId: 'ws-1',
          state: state,
        ),
        messagingPort: messaging,
        stepProcessRegistry: StepProcessRegistry(),
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Do the work',
        modeName: modeName,
        label: 'Worker',
        spaceId: spaceId,
        conversationTitle: 'Worker',
      );
      return messaging.conversationModes.single;
    }

    test('the step\'s own mode wins, so one room holds a writable stream '
        'beside a read-only one', () async {
      expect(
        await modeOf(
          state: const {
            kPipelineSpaceStateKey: 'space-run-1',
            kPipelineSpaceModeStateKey: 'review',
          },
          modeName: 'chat',
        ),
        Mode.chat,
      );
    });

    test('a step that names none takes the mode its run\'s room was opened '
        'under', () async {
      expect(
        await modeOf(
          state: const {
            kPipelineSpaceStateKey: 'space-run-1',
            kPipelineSpaceModeStateKey: 'chat',
          },
        ),
        Mode.chat,
      );
    });

    test('a room the run did not open is reviewed read-only: the run\'s own '
        'room mode does not follow the step into it', () async {
      // A pull request's space: its reviewers must not get the write access
      // of the conversation that fixes their findings.
      expect(
        await modeOf(
          state: const {
            kPipelineSpaceStateKey: 'space-run-1',
            kPipelineSpaceModeStateKey: 'chat',
          },
          spaceId: 'space-pr-42',
        ),
        Mode.review,
      );
    });

    test('a spelling that is no mode counts as none', () async {
      expect(
        await modeOf(
          state: const {kPipelineSpaceStateKey: 'space-run-1'},
          modeName: 'orchestrate',
        ),
        Mode.review,
      );
    });
  });

  group('dispatchConversationStep — stopping it', () {
    test('a stop before dispatch starts nobody', () async {
      // The kill hook is registered before any work, so a stop landing while
      // the step is still resolving its room stops the agents it was about to
      // dispatch rather than letting them start inside a cancelled run.
      final registry = StepProcessRegistry();
      late final _FakeMessagingPort messaging;
      messaging = _FakeMessagingPort(
        existingSpaces: {'chan-plan'},
        onSpaceExists: () => registry.kill(_ctx.stepRunId),
      );

      final result = await dispatchConversationStep(
        ctx: _ctx,
        messagingPort: messaging,
        stepProcessRegistry: registry,
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Do the work',
        modeName: null,
        spaceId: 'chan-plan',
      );

      expect(result.isFailed, isTrue);
      expect(
        messaging.dispatched,
        isEmpty,
        reason: 'a stopped step must not go on to dispatch its agent',
      );
      expect(messaging.stoppedRuns, isEmpty);
    });

    test(
      'a stop that lands during dispatch stops the run it started',
      () async {
        // The hook does not know the run until dispatch returns its id, so the
        // step stops it itself rather than leave it working for a step that has
        // already ended.
        final registry = StepProcessRegistry();
        final messaging = _FakeMessagingPort(
          existingSpaces: {'chan-plan'},
          onDispatch: () => registry.kill(_ctx.stepRunId),
        );

        final result = await dispatchConversationStep(
          ctx: _ctx,
          messagingPort: messaging,
          stepProcessRegistry: registry,
          runRepository: _FakeRunRepository(),
          agent: _agent,
          prompt: 'Do the work',
          modeName: null,
          spaceId: 'chan-plan',
        );

        expect(result.isFailed, isTrue);
        expect(messaging.stoppedRuns, ['run-1']);
      },
    );

    test('a stop after dispatch stops only the step\'s own run', () async {
      final registry = StepProcessRegistry();
      final messaging = _FakeMessagingPort(existingSpaces: {'chan-plan'});

      final result = await dispatchConversationStep(
        ctx: _ctx,
        messagingPort: messaging,
        stepProcessRegistry: registry,
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Do the work',
        modeName: null,
        spaceId: 'chan-plan',
      );
      expect(result.suspendUntilTaskIds, ['run-1']);
      await registry.kill(_ctx.stepRunId);

      expect(messaging.stoppedRuns, ['run-1']);
    });

    test('a stop leaves a REUSED room\'s own preparation alone', () async {
      // The room belongs to the operator: its worktree is what they work in,
      // and this step ending is no reason to interrupt that.
      final registry = StepProcessRegistry();
      final messaging = _FakeMessagingPort(existingSpaces: {'chan-plan'});

      await dispatchConversationStep(
        ctx: _ctx,
        messagingPort: messaging,
        stepProcessRegistry: registry,
        runRepository: _FakeRunRepository(),
        agent: _agent,
        prompt: 'Do the work',
        modeName: null,
        spaceId: 'chan-plan',
      );
      await registry.kill(_ctx.stepRunId);

      expect(messaging.cancelledProvisioning, isEmpty);
    });
  });
}

/// A messaging port whose [createConversation] opens nothing.
class _NoConversationPort implements MessagingPort {
  _NoConversationPort(this._inner);

  final _FakeMessagingPort _inner;

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) =>
      _inner.spaceExists(workspaceId, spaceId);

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
  }) async => null;

  @override
  Future<void> sendUserMessage(
    String workspaceId,
    String spaceId,
    String content, {
    String? senderUserId,
    String? conversationId,
    Map<String, dynamic>? metadata,
  }) => _inner.sendUserMessage(
    workspaceId,
    spaceId,
    content,
    conversationId: conversationId,
  );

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
  }) => _inner.dispatchAgent(
    workspaceId: workspaceId,
    spaceId: spaceId,
    prompt: prompt,
    conversationId: conversationId,
    wakeContext: wakeContext,
    runSettings: runSettings,
    instructions: instructions,
    skills: skills,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}
