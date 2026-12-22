import 'dart:async';

import 'package:cc_domain/core/domain/ports/mode_resolver.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/code_mode/domain/ports/code_execution_port.dart';
import 'package:cc_domain/features/code_mode/domain/value_objects/code_mode.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/ports/goal_turn_text_port.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_conversation_context_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_memory_context_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/src/errors/app_exceptions.dart';
import 'package:test/test.dart';

RunActor _actor({
  String workspaceId = 'ws-1',
  String conversationId = 'conv-1',
  String adapterId = 'cc-harness',
  String modelId = 'model-a',
  String? effort,
  RunRole role = RunRole.agent,
}) => RunActor(
  workspaceId: workspaceId,
  conversationId: conversationId,
  role: role,
  settings: RunSettings(adapterId: adapterId, modelId: modelId, effort: effort),
);

Conversation _conversation(String workspaceId, String id) => Conversation(
  id: id,
  workspaceId: workspaceId,
  spaceId: 'space-1',
  title: 'Root',
  createdAt: DateTime.utc(2026, 12),
  updatedAt: DateTime.utc(2026, 12),
);

Conversation _scout() => Conversation(
  id: 'conv-scout',
  workspaceId: 'ws-1',
  spaceId: 'space-1',
  title: 'Map the parser',
  parentConversationId: 'conv-1',
  spawnDepth: 1,
  subAgentState: SubAgentState.running,
  runSettings: RunSettings(adapterId: 'cc-harness', modelId: 'model-b'),
  task: 'Map the parser and report its entry points',
  createdAt: DateTime.utc(2026, 12),
  updatedAt: DateTime.utc(2026, 12),
);

class _FakeConversations implements ConversationRepository {
  _FakeConversations({this.onChildren});

  final Future<List<Conversation>> Function()? onChildren;

  final List<String> calls = [];

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async {
    calls.add('$workspaceId/$conversationId');
    return _conversation(workspaceId, conversationId);
  }

  @override
  Future<List<Conversation>> childrenOf({
    required String workspaceId,
    required String parentConversationId,
  }) => onChildren?.call() ?? Future.value(const []);

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

class _StubMemory implements BuildMemoryContextUseCase {
  _StubMemory(this.onExecute);

  final Future<String> Function(
    String workspaceId,
    String conversationId,
    String? task,
  )
  onExecute;

  final List<({String workspaceId, String conversationId, String? task})>
  calls = [];

  @override
  Future<String> execute({
    required String workspaceId,
    required String conversationId,
    String? taskDescription,
    String? repoSlug,
  }) {
    calls.add((
      workspaceId: workspaceId,
      conversationId: conversationId,
      task: taskDescription,
    ));
    return onExecute(workspaceId, conversationId, taskDescription);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

class _StubConversation implements BuildConversationContextUseCase {
  _StubConversation({required this.onExecute});

  final Future<String> Function(
    String workspaceId,
    String spaceId,
    RunRole readerRole,
    int characterBudget,
  )
  onExecute;

  final List<
    ({
      String workspaceId,
      String spaceId,
      RunRole readerRole,
      String conversationId,
      int characterBudget,
    })
  >
  calls = [];

  @override
  Future<String> execute({
    required String workspaceId,
    required String spaceId,
    RunRole readerRole = RunRole.agent,
    required String taskDescription,
    required int characterBudget,
    required String conversationId,
  }) {
    calls.add((
      workspaceId: workspaceId,
      spaceId: spaceId,
      readerRole: readerRole,
      conversationId: conversationId,
      characterBudget: characterBudget,
    ));
    return onExecute(workspaceId, spaceId, readerRole, characterBudget);
  }

  @override
  Future<ConversationContextParts> executeStructured({
    required String workspaceId,
    required String spaceId,
    RunRole readerRole = RunRole.agent,
    required String taskDescription,
    required int characterBudget,
    required String conversationId,
  }) async => ConversationContextParts(
    text: await execute(
      workspaceId: workspaceId,
      spaceId: spaceId,
      readerRole: readerRole,
      taskDescription: taskDescription,
      characterBudget: characterBudget,
      conversationId: conversationId,
    ),
    entries: const [],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

class _StubModeResolver implements ModeResolver {
  _StubModeResolver(this.onResolve);

  final Future<Mode> Function(String workspaceId, String? conversationId)
  onResolve;

  final List<({String workspaceId, String? conversationId})> calls = [];

  @override
  Future<Mode> resolveForConversation(
    String workspaceId,
    String? conversationId,
  ) {
    calls.add((workspaceId: workspaceId, conversationId: conversationId));
    return onResolve(workspaceId, conversationId);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

void main() {
  group('DispatchAgentUseCase — independent reads run concurrently', () {
    test(
      'memory, conversation, mode and children are all in flight together',
      () async {
        final entered = <String>[];
        final gate = Completer<void>();
        Future<String> gated(String name, String value) async {
          entered.add(name);
          await gate.future;
          return value;
        }

        final memory = _StubMemory(
          (w, c, t) => gated('memory', 'MEMORY-LAYER'),
        );
        final conversation = _StubConversation(
          onExecute: (w, s, h, b) =>
              gated('conversation', 'CONVERSATION-LAYER'),
        );
        final modeResolver = _StubModeResolver((w, s) async {
          entered.add('mode');
          await gate.future;
          return Mode.chat;
        });
        final conversations = _FakeConversations(
          onChildren: () async {
            entered.add('children');
            await gate.future;
            return [_scout()];
          },
        );

        final useCase = DispatchAgentUseCase(
          codeExecutions: null,
          goalTurnText: null,
          conversations: conversations,
          memoryContextUseCase: memory,
          conversationContextUseCase: conversation,
          modeResolver: modeResolver,
        );

        final future = useCase.execute(
          spaceMemory: null,
          wakeContext: const WakeContext.userMessage(),
          freshHistory: false,
          actor: _actor(),
          prompt: 'Fix the bug',
          spaceId: 'space-1',
        );

        // Every independent read is entered BEFORE any of them is released. A
        // sequential implementation would leave the later ones unentered (the
        // first read holds the gate), so this assertion is the concurrency proof.
        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(
          entered,
          containsAll(['memory', 'conversation', 'mode', 'children']),
          reason: 'independent reads must overlap',
        );

        gate.complete();
        final prepared = await future;

        expect(prepared.actor, _actor());
        expect(prepared.conversationId, 'conv-1');
        expect(prepared.promptParts.fullPrompt, prepared.effectivePrompt);
        expect(prepared.effectivePrompt, contains('MEMORY-LAYER'));
        expect(prepared.effectivePrompt, contains('CONVERSATION-LAYER'));
        expect(prepared.promptParts.turnContext, contains('"Map the parser"'));
      },
    );

    test(
      'one failing read never loses the others or aborts the dispatch',
      () async {
        final memory = _StubMemory(
          (w, c, t) => Future<String>.error(StateError('memory store down')),
        );
        final conversation = _StubConversation(
          onExecute: (w, s, h, b) async => 'CONVERSATION-LAYER',
        );
        final conversations = _FakeConversations(
          onChildren: () => Future.error(StateError('children lookup down')),
        );

        final prepared =
            await DispatchAgentUseCase(
              codeExecutions: null,
              goalTurnText: null,
              conversations: conversations,
              memoryContextUseCase: memory,
              conversationContextUseCase: conversation,
            ).execute(
              spaceMemory: null,
              wakeContext: const WakeContext.userMessage(),
              freshHistory: false,
              actor: _actor(),
              prompt: 'Fix the bug',
              spaceId: 'space-1',
            );

        // The failed layers are absent; everything else is intact.
        expect(prepared.effectivePrompt, contains('CONVERSATION-LAYER'));
        expect(prepared.effectivePrompt, contains('## Run scope'));
        expect(prepared.effectivePrompt, isNot(contains('MEMORY-LAYER')));
        expect(prepared.promptParts.standing, contains('## Run scope'));
      },
    );

    test('a failing conversation read leaves the history out and keeps the '
        'rest', () async {
      final prepared =
          await DispatchAgentUseCase(
            codeExecutions: null,
            goalTurnText: null,
            conversations: _FakeConversations(),
            memoryContextUseCase: _StubMemory(
              (w, c, t) async => 'MEMORY-LAYER',
            ),
            conversationContextUseCase: _StubConversation(
              onExecute: (w, s, h, b) =>
                  Future<String>.error(StateError('history store down')),
            ),
          ).execute(
            spaceMemory: null,
            wakeContext: const WakeContext.userMessage(),
            freshHistory: false,
            actor: _actor(),
            prompt: 'Fix the bug',
            spaceId: 'space-1',
          );

      expect(prepared.effectivePrompt, contains('MEMORY-LAYER'));
      expect(prepared.effectivePrompt, contains('Fix the bug'));
      expect(prepared.promptParts.conversationContext, isEmpty);
    });
  });

  group('DispatchAgentUseCase — scoping', () {
    test('every read is the actor\'s workspace and conversation', () async {
      final memory = _StubMemory((w, c, t) async => 'MEMORY-LAYER');
      final conversation = _StubConversation(
        onExecute: (w, s, h, b) async => 'CONVERSATION-LAYER',
      );
      final conversations = _FakeConversations();

      await DispatchAgentUseCase(
        codeExecutions: null,
        goalTurnText: null,
        conversations: conversations,
        memoryContextUseCase: memory,
        conversationContextUseCase: conversation,
      ).execute(
        spaceMemory: null,
        wakeContext: const WakeContext.userMessage(),
        freshHistory: false,
        actor: _actor(
          workspaceId: 'ws-2',
          conversationId: 'conv-9',
          role: RunRole.checker,
        ),
        prompt: 'Fix the bug',
        spaceId: 'space-1',
      );

      expect(memory.calls.single.workspaceId, 'ws-2');
      expect(memory.calls.single.conversationId, 'conv-9');
      final read = conversation.calls.single;
      expect(read.workspaceId, 'ws-2');
      expect(read.spaceId, 'space-1');
      // Its own conversation, by id: a space holds several, and a read
      // that names none answers with another one's history.
      expect(read.conversationId, 'conv-9');
      // The window's "you" is the actor's own role.
      expect(read.readerRole, RunRole.checker);
      expect(read.characterBudget, maxConversationContextChars);
      expect(conversations.calls, ['ws-2/conv-9']);
    });

    for (final (name, actor) in [
      ('a lane this server does not have', _actor(adapterId: 'no-such-lane')),
      ('a model that reads as an option', _actor(modelId: '--dangerously')),
      ('an effort that reads as an option', _actor(effort: '-x')),
    ]) {
      test('$name refuses with run_settings_unavailable (no source) and '
          'reads nothing', () async {
        final memory = _StubMemory((w, c, t) async => 'MEMORY-LAYER');
        final conversations = _FakeConversations();
        await expectLater(
          DispatchAgentUseCase(
            codeExecutions: null,
            goalTurnText: null,
            conversations: conversations,
            memoryContextUseCase: memory,
          ).execute(
            spaceMemory: null,
            wakeContext: const WakeContext.userMessage(),
            freshHistory: false,
            actor: actor,
            prompt: 'Fix the bug',
            spaceId: 'space-1',
          ),
          throwsA(
            isA<RunSettingsUnavailableException>()
                .having(
                  (e) => e.code,
                  'code',
                  RunSettingsUnavailableException.kind,
                )
                .having((e) => e.source, 'source', isNull),
          ),
        );
        expect(memory.calls, isEmpty);
        expect(conversations.calls, isEmpty);
      });
    }

    test('the actor\'s lane decides the adapter and its transport', () async {
      final prepared =
          await DispatchAgentUseCase(
            codeExecutions: null,
            goalTurnText: null,
            conversations: null,
          ).execute(
            spaceMemory: null,
            wakeContext: const WakeContext.userMessage(),
            freshHistory: false,
            actor: _actor(adapterId: 'claude-code'),
            prompt: 'Fix the bug',
          );
      expect(prepared.adapter.id, 'claude-code');
      expect(prepared.cliName, 'claude');
    });
  });

  group('DispatchAgentUseCase — structured parts', () {
    test(
      'publishes the focused native-resume delta alongside the full prompt',
      () async {
        final memory = _StubMemory(
          (w, c, t) async => '## Agent Memory\n\n- a fact',
        );
        final conversation = _StubConversation(
          onExecute: (w, s, h, b) async => '## Recent conversation\n\nhello',
        );

        final prepared =
            await DispatchAgentUseCase(
              codeExecutions: null,
              goalTurnText: null,
              conversations: _FakeConversations(),
              memoryContextUseCase: memory,
              conversationContextUseCase: conversation,
            ).execute(
              spaceMemory: null,
              wakeContext: const WakeContext.userMessage(),
              freshHistory: false,
              actor: _actor(),
              prompt: 'Fix the bug',
              spaceId: 'space-1',
            );

        expect(prepared.rawUserText, 'Fix the bug');
        expect(prepared.promptParts.fullPrompt, prepared.effectivePrompt);
        expect(prepared.promptParts.standing, contains('## Run scope'));
        expect(prepared.promptParts.conversationContext, contains('hello'));
        // The delta keeps the required per-turn instructions and drops both the
        // standing brief and the whole-conversation replay.
        expect(prepared.promptParts.resumePrompt, contains('a fact'));
        expect(prepared.promptParts.resumePrompt, endsWith('Fix the bug'));
        expect(
          prepared.promptParts.resumePrompt,
          isNot(contains('## Run scope')),
        );
        expect(
          prepared.promptParts.resumePrompt,
          isNot(contains('Recent conversation')),
        );
      },
    );

    test('resolves the deterministic mode for the conversation', () async {
      final modeResolver = _StubModeResolver((w, s) async => Mode.plan);

      final prepared =
          await DispatchAgentUseCase(
            codeExecutions: null,
            goalTurnText: null,
            conversations: _FakeConversations(),
            modeResolver: modeResolver,
          ).execute(
            spaceMemory: null,
            wakeContext: const WakeContext.userMessage(),
            freshHistory: false,
            actor: _actor(),
            prompt: 'Ship the plan',
            spaceId: 'space-1',
          );

      expect(prepared.mode, Mode.plan);
      expect(modeResolver.calls.single.workspaceId, 'ws-1');
      // The run's own conversation, never its space: two conversations of one
      // space can be in different modes.
      expect(modeResolver.calls.single.conversationId, 'conv-1');
      // Plan mode's contract rides the standing brief; the goal is the prompt.
      expect(prepared.promptParts.standing, contains('## Mode'));
    });
  });

  test('with no mode resolver wired a run is in chat mode', () async {
    final prepared =
        await DispatchAgentUseCase(
          codeExecutions: null,
          goalTurnText: null,
          conversations: null,
        ).execute(
          spaceMemory: null,
          wakeContext: const WakeContext.userMessage(),
          freshHistory: false,
          actor: _actor(),
          prompt: 'Hello',
        );
    expect(prepared.mode, Mode.chat);
    expect(prepared.effectivePrompt, isNotEmpty);
  });

  test('a wake is framed as data in the per-turn half of the prompt', () async {
    final prepared =
        await DispatchAgentUseCase(
          codeExecutions: null,
          goalTurnText: null,
          conversations: null,
        ).execute(
          spaceMemory: null,
          wakeContext: WakeContext.fromWakes([
            Wake(
              id: 'wk-1',
              workspaceId: 'ws-1',
              spaceId: 'space-1',
              conversationId: 'conv-1',
              reason: WakeReason.peerMessage,
              payload: 'wake-payload-unique',
              dedupKey: 'msg:wk-1',
              notBefore: DateTime.utc(2026),
              createdAt: DateTime.utc(2026),
            ),
          ], nonce: 'abcde123'),
          freshHistory: false,
          actor: _actor(),
          prompt: 'test',
        );
    expect(prepared.promptParts.turnContext, contains('wake-payload-unique'));
    expect(prepared.effectivePrompt, contains('<wake-data id="abcde123">'));
    expect(
      prepared.promptParts.standing,
      isNot(contains('wake-payload-unique')),
    );
  });

  test('a fresh run gets no conversation history; memory stays', () async {
    var conversationReads = 0;
    final prepared =
        await DispatchAgentUseCase(
          codeExecutions: null,
          goalTurnText: null,
          conversations: _FakeConversations(),
          memoryContextUseCase: _StubMemory(
            (w, c, t) async => '## Agent Memory\n\n- a fact',
          ),
          conversationContextUseCase: _StubConversation(
            onExecute: (w, s, h, b) async {
              conversationReads++;
              return '## Recent conversation\n\nan earlier turn';
            },
          ),
        ).execute(
          spaceMemory: null,
          wakeContext: const WakeContext.userMessage(),
          freshHistory: true,
          actor: _actor(),
          prompt: 'Continue the goal',
          spaceId: 'space-1',
        );
    expect(conversationReads, 0);
    expect(prepared.effectivePrompt, isNot(contains('an earlier turn')));
    expect(prepared.effectivePrompt, isNot(contains('Recent conversation')));
    expect(prepared.effectivePrompt, contains('a fact'));
    expect(prepared.effectivePrompt, contains('Continue the goal'));
  });

  test('a run with no space gets no conversation history', () async {
    final conversation = _StubConversation(
      onExecute: (w, s, h, b) async => '## Recent conversation\n\nelsewhere',
    );
    final prepared =
        await DispatchAgentUseCase(
          codeExecutions: null,
          goalTurnText: null,
          conversations: _FakeConversations(),
          conversationContextUseCase: conversation,
        ).execute(
          spaceMemory: null,
          wakeContext: const WakeContext.userMessage(),
          freshHistory: false,
          actor: _actor(),
          prompt: 'Do the thing',
        );
    expect(conversation.calls, isEmpty);
    expect(prepared.effectivePrompt, isNot(contains('elsewhere')));
  });

  test("a person's message that takes what their stop held reads it in "
      "its wake-data envelope, with the person's own text", () async {
    final held = Wake(
      id: 'wake-held',
      workspaceId: 'ws-1',
      spaceId: 'space-1',
      conversationId: 'conv-1',
      reason: WakeReason.childCompleted,
      payload: 'scout finished: the parser is in lib/parse.dart',
      dedupKey: 'run-scout',
      notBefore: DateTime.utc(2026, 12, 21),
      createdAt: DateTime.utc(2026, 12, 21),
    );
    final context = WakeContext.personMessageTaking([held], nonce: 'nonce9');
    final prepared =
        await DispatchAgentUseCase(
          codeExecutions: null,
          goalTurnText: const _NoGoal(),
          conversations: _FakeConversations(),
        ).execute(
          spaceMemory: null,
          wakeContext: context,
          freshHistory: false,
          actor: _actor(),
          prompt: 'Use the other branch',
        );
    expect(prepared.promptParts.userText, 'Use the other branch');
    final turn = prepared.promptParts.turnContext;
    expect(turn, contains('Why you were woken'));
    expect(turn, contains('scout finished: the parser is in lib/parse.dart'));
    expect(turn, contains('nonce9'));
    expect(prepared.rawUserText, 'Use the other branch');
  });

  group('the goal text of a wake-started run', () {
    Wake wake() => Wake(
      id: 'wake-1',
      workspaceId: 'ws-1',
      spaceId: 'space-1',
      conversationId: 'conv-1',
      reason: WakeReason.goalContinuation,
      payload: 'next segment',
      dedupKey: 'goal:g-1:2',
      notBefore: DateTime.utc(2026, 11, 19),
      createdAt: DateTime.utc(2026, 11, 19),
    );

    Future<(PreparedDispatch, _GoalTexts)> run({
      required WakeContext wakeContext,
      String adapterId = 'cc-harness',
      CodeExecutionPort? executions,
    }) async {
      final goals = _GoalTexts();
      final prepared =
          await DispatchAgentUseCase(
            codeExecutions: executions,
            goalTurnText: goals,
            conversations: _FakeConversations(),
          ).execute(
            spaceMemory: null,
            wakeContext: wakeContext,
            freshHistory: false,
            actor: _actor(adapterId: adapterId),
            prompt: 'Woke',
            spaceId: 'space-1',
          );
      return (prepared, goals);
    }

    test('rides the per-turn context, never the cached prefix; its items '
        'replace the wake lines', () async {
      final (prepared, goals) = await run(
        wakeContext: WakeContext.fromWakes([wake()], nonce: 'nonce1'),
      );
      expect(goals.calls, [
        (workspaceId: 'ws-1', role: RunRole.agent, conversationId: 'conv-1'),
      ]);
      expect(prepared.promptParts.turnContext, contains('## Your goal'));
      expect(prepared.promptParts.standing, isNot(contains('## Your goal')));
      expect(prepared.promptParts.turnContext, contains('[notice for wake-1]'));
    });

    test('a run has repl when scripts can run now, on any transport', () async {
      final ctx = WakeContext.fromWakes([wake()], nonce: 'nonce1');
      const on = _Executions(CodeRunnerAvailability.available());
      const off = _Executions(CodeRunnerAvailability.unavailable('no runner'));
      for (final (adapterId, executions, hasRepl) in [
        ('cc-harness', on, true),
        ('claude-code', on, true),
        ('cc-harness', off, false),
        ('claude-code', off, false),
        ('cc-harness', null, false),
      ]) {
        final (_, goals) = await run(
          wakeContext: ctx,
          adapterId: adapterId,
          executions: executions,
        );
        expect(goals.hasRepl, [hasRepl], reason: '$adapterId $executions');
      }
    });

    test('a person\'s message reads no goal text', () async {
      final (prepared, goals) = await run(
        wakeContext: const WakeContext.userMessage(),
      );
      expect(goals.calls, isEmpty);
      expect(prepared.effectivePrompt, isNot(contains('## Your goal')));
    });
  });
}

class _NoGoal implements GoalTurnTextPort {
  const _NoGoal();

  @override
  Future<GoalTurnText?> forRun({
    required String workspaceId,
    required RunRole role,
    required String conversationId,
    required WakeContext wakeContext,
    required bool hasRepl,
  }) async => null;
}

class _GoalTexts implements GoalTurnTextPort {
  final calls = <({String workspaceId, RunRole role, String conversationId})>[];
  final hasRepl = <bool>[];

  @override
  Future<GoalTurnText?> forRun({
    required String workspaceId,
    required RunRole role,
    required String conversationId,
    required WakeContext wakeContext,
    required bool hasRepl,
  }) async {
    calls.add((
      workspaceId: workspaceId,
      role: role,
      conversationId: conversationId,
    ));
    this.hasRepl.add(hasRepl);
    return GoalTurnText(
      section: '## Your goal\n\nShip the parser.',
      wakeItems: {
        for (final w in wakeContext.wakes) w.id: '[notice for ${w.id}]',
      },
    );
  }
}

class _Executions implements CodeExecutionPort {
  const _Executions(this.availability);

  @override
  final CodeRunnerAvailability availability;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  String toString() => '$availability';
}
