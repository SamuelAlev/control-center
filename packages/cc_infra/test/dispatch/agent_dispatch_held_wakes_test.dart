import 'dart:async';

import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_infra/src/dispatch/agent_dispatch_service.dart';
import 'package:cc_infra/src/dispatch/person_run_held_wakes.dart';
import 'package:test/test.dart';

import '../helpers/no_space_memory.dart';
import '../helpers/test_run_actor.dart';

/// Records the context a run is prepared with; fails when told to.
class _UseCase implements DispatchAgentUseCase {
  WakeContext? seen;
  bool fail = false;

  @override
  Future<PreparedDispatch> execute({
    required RunActor actor,
    required String prompt,
    required bool freshHistory,
    required WakeContext wakeContext,
    String? spaceId,
    String? spaceMemory,
    List<PromptSkill> skills = const [],
  }) async {
    seen = wakeContext;
    if (fail) {
      throw StateError('preparation failed');
    }
    return PreparedDispatch(
      effectivePrompt: prompt,
      promptParts: AgentPromptParts(
        userText: prompt,
        standing: '',
        turnContext: '',
        conversationContext: '',
        fullPrompt: prompt,
        standingRevision: '',
        conversationEntries: const [],
        turnSections: const [],
      ),
      actor: actor,
      adapter: const Adapter(
        id: 'cc-harness',
        name: 'cc',
        description: '',
        cliName: 'cc',
        transport: AdapterTransport.harness,
      ),
      mode: Mode.chat,
      rawUserText: prompt,
    );
  }
}

class _Port implements AgentDispatchPort {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #start) {
      return DispatchHandle(
        dispatchId: 'd-1',
        events: const Stream<AgentProcessEvent>.empty(),
      );
    }
    return super.noSuchMethod(invocation);
  }
}

class _Held implements PersonRunHeldWakes {
  _Held(this.context);

  final WakeContext? context;
  final List<String> taken = [];
  final List<String> calls = [];

  @override
  Future<WakeContext?> takeForPersonRun(
    String workspaceId,
    String conversationId, {
    required String userId,
  }) async {
    calls.add('take $conversationId $userId');
    return context;
  }

  @override
  Future<void> takenBy(
    String workspaceId,
    WakeContext taken, {
    required String runId,
  }) async => this.taken.add(runId);

  @override
  Future<void> notTaken(String workspaceId, WakeContext taken) async =>
      calls.add('not taken');
}

void main() {
  final held = WakeContext.personMessageTaking([
    Wake(
      id: 'wk-1',
      workspaceId: 'ws-1',
      spaceId: 'sp-1',
      conversationId: 'conv-1',
      reason: WakeReason.childCompleted,
      payload: 'scout finished',
      dedupKey: 'run-scout',
      notBefore: DateTime.utc(2026, 12, 21),
      requestedByUserId: 'user-1',
      createdAt: DateTime.utc(2026, 12, 21),
    ),
  ], nonce: 'abcde1');

  late _UseCase useCase;
  late _Held store;

  Future<String> dispatch({
    RunActor? actor,
    String? requestedByUserId = 'user-1',
    WakeContext wakeContext = const WakeContext.userMessage(),
  }) async {
    final service = AgentDispatchService(
      spaceMemory: const NoSpaceMemory(),
      agentDispatch: _Port(),
      dispatchUseCase: useCase,
    )..heldWakes = store;
    final result = await service.dispatch(
      actor: actor ?? testRunActor(adapterId: 'cc-harness'),
      prompt: 'Use the other branch',
      freshHistory: false,
      requestedByUserId: requestedByUserId,
      wakeContext: wakeContext,
    );
    return result.runLog.id;
  }

  setUp(() {
    useCase = _UseCase();
    store = _Held(held);
  });

  test("a person's message to the agent is prepared with what their stop held, "
      'and the run takes it', () async {
    final runId = await dispatch();
    expect(store.calls, ['take conv-1 user-1']);
    expect(useCase.seen, held);
    expect(useCase.seen!.allowsCommands(requestedByUserId: 'user-1'), isTrue);
    expect(store.taken, [runId]);
  });

  test('a run that does not start gives them back', () async {
    useCase.fail = true;
    await expectLater(dispatch(), throwsStateError);
    expect(store.calls, ['take conv-1 user-1', 'not taken']);
    expect(store.taken, isEmpty);
  });

  test("a bot run, a checker's run and a wake run take nothing", () async {
    await dispatch(requestedByUserId: null);
    await dispatch(
      actor: testRunActor(adapterId: 'cc-harness', role: RunRole.checker),
    );
    await dispatch(wakeContext: held);
    expect(store.calls, isEmpty);
  });

  test('with nothing held, the context is the plain message', () async {
    store = _Held(null);
    await dispatch();
    expect(useCase.seen, const WakeContext.userMessage());
    expect(store.taken, isEmpty);
  });
}
