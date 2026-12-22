import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/ports/confirmation_port.dart';
import 'package:cc_domain/core/domain/ports/sandbox_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_backend.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_event.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_handle.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_spec.dart';
import 'package:cc_domain/core/domain/value_objects/script_call_origin.dart';
import 'package:cc_domain/features/code_mode/domain/entities/code_execution.dart';
import 'package:cc_domain/features/code_mode/domain/ports/code_execution_port.dart';
import 'package:cc_domain/features/code_mode/domain/services/script_result_formatter.dart';
import 'package:cc_domain/features/code_mode/domain/value_objects/code_execution_status.dart';
import 'package:cc_domain/features/code_mode/domain/value_objects/code_mode.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_backend.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/agent_commit_identity.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/sandboxing/domain/host_execution_posture.dart';
import 'package:cc_harness/cancellation.dart';
import 'package:cc_harness/loop.dart';
import 'package:cc_harness/messages.dart';
import 'package:cc_harness/provider.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_infra/src/dispatch/backends/harness_backend.dart';
import 'package:cc_infra/src/dispatch/dispatch_session.dart';
import 'package:cc_infra/src/dispatch/host_execution_gate.dart';
import 'package:test/test.dart';

import '../helpers/test_run_actor.dart';
import '../helpers/windows_safe_delete.dart';

class _NoopSandbox implements SandboxPort {
  @override
  SandboxBackend get backend => SandboxBackend.none;

  @override
  Stream<SandboxEvent> events(SandboxHandle handle) =>
      const Stream<SandboxEvent>.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Keeps the run-log rows written and the composition snapshot.
class _RunLogs implements AgentRunLogRepository {
  final snapshots = <String>[];
  final rows = <AgentRunLog>[];

  @override
  Future<void> upsert(AgentRunLog log) async => rows.add(log);

  @override
  Future<AgentRunLog?> getById(String workspaceId, String id) async => null;

  @override
  Future<bool> completeIfActive(
    AgentRunLog completed, {
    bool writeCost = true,
  }) async => false;

  @override
  Future<bool> updateRuntime(
    String workspaceId,
    String runId, {
    int? pid,
    bool markRunning = false,
    String? logPath,
    String? contextSnapshotJson,
    DateTime? lastOutputAt,
    RunLiveness? liveness,
    RunErrorFamily? errorFamily,
    String? summary,
    String? modelId,
    String? effort,
    String? taskFamily,
  }) async {
    if (contextSnapshotJson != null) {
      snapshots.add(contextSnapshotJson);
    }
    return false;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _KeylessStore implements ProviderCredentialStore {
  @override
  Future<ProviderCredential?> activeCredential(String providerId) async =>
      ProviderCredential(
        providerId: providerId,
        method: HarnessAuthMethod.none,
        baseUrl: 'http://127.0.0.1:1',
      );

  @override
  Future<List<ProviderCredential>> credentialsFor(String providerId) async => [
    (await activeCredential(providerId))!,
  ];

  @override
  Future<void> save(ProviderCredential credential) async {}

  @override
  Future<void> remove(
    String providerId, {
    String? accountLabel,
    String? credentialId,
  }) async {}
}

/// Answers every approval with yes and keeps the cards.
class _Approver implements ConfirmationPort {
  final cards = <ConfirmationRequest>[];

  @override
  Future<bool> requestApproval(ConfirmationRequest request) async {
    cards.add(request);
    return true;
  }
}

/// The execution service, faked. The script makes two gated `write`s and
/// ends. Its execution is named `<derived id>#2`, as the real service names
/// one after a repeated tool call id, so a card that fell back to the
/// derived id would show it.
class _Scripts implements CodeExecutionPort {
  final requests = <CodeExecutionRequest>[];
  final executions = <CodeExecution>[];
  final outcomes = <NestedCallStatus>[];

  /// The id the service chose for [request]'s execution.
  static String idOf(CodeExecutionRequest request) =>
      '${CodeExecution.idFor(runId: request.runId, toolCallId: request.parentToolCallId)}#2';

  @override
  CodeRunnerAvailability get availability =>
      const CodeRunnerAvailability.available();

  @override
  Future<CodeExecutionResult> execute(
    CodeExecutionRequest request, {
    required ScriptNestedCall callNested,
    CancellationToken cancel = CancellationToken.none,
  }) async {
    requests.add(request);
    final id = idOf(request);
    for (final n in [1, 2]) {
      final outcome = await callNested(
        NestedCallRequest(
          sequence: n,
          toolCallId: '${request.parentToolCallId}/$n',
          name: 'write',
          arguments: {'path': 'out-$n.txt', 'content': 'x'},
          origin: ScriptCallOrigin(
            parentToolCallId: request.parentToolCallId,
            executionId: id,
          ),
          deadline: const Duration(seconds: 30),
          site: null,
          cancel: cancel,
        ),
      );
      outcomes.add(outcome.status);
    }
    final execution = CodeExecution(
      id: id,
      runId: request.runId,
      toolCallId: request.parentToolCallId,
      surface: request.surface,
      startedAt: DateTime.utc(2026),
      durationMs: 1,
      status: CodeExecutionStatus.completed,
      sourceHash: '0' * 64,
      sourceBytes: request.code.length,
      limits: request.limits,
    );
    executions.add(execution);
    return CodeExecutionResult(
      result: const ScriptResult(
        text: 'Script completed in 0.0 s · 2 tool calls',
        isError: false,
        truncated: false,
        outputChars: 0,
      ),
      execution: execution,
      calls: const [],
    );
  }
}

/// Calls `repl` once under [callId], then answers in text.
class _ReplProvider extends LlmProviderPort {
  _ReplProvider(this.callId);

  final String callId;
  int _calls = 0;

  @override
  String get displayName => 'repl scenario';
  @override
  String get defaultModel => 'test-model';
  @override
  Future<List<ProviderModel>> listModels() async => const [];

  @override
  Stream<LlmEvent> complete({
    required List<HarnessMessage> messages,
    List<LlmToolSchema> tools = const [],
    LlmCompleteConfig config = const LlmCompleteConfig(),
  }) async* {
    if (_calls++ == 0) {
      yield LlmToolUseDelta(
        id: callId,
        name: 'repl',
        argumentsJson: jsonEncode({'code': 'return 1;', 'description': 'try'}),
      );
      yield const LlmDone(stopReason: LlmStopReason.toolUse);
    } else {
      yield const LlmTextDelta('Done.');
      yield const LlmDone(stopReason: LlmStopReason.endTurn);
    }
  }
}

/// The run's loop calls `repl` under a tool call id a local model reuses
/// ([callId], `call_0`).
class _Loop implements AgentLoop {
  static const callId = 'call_0';

  /// What each loop yielded, in the order the loops started.
  final yielded = <List<AgentLoopEvent>>[];

  /// Each loop's configuration, in the same order.
  final configs = <AgentLoopConfig>[];

  @override
  Stream<AgentLoopEvent> run({
    required List<HarnessMessage> history,
    required String userMessage,
    required List<HarnessTool> tools,
    List<HarnessTool> deferredTools = const [],
    List<HarnessTool> scriptTools = const [],
    required LlmProviderPort provider,
    HarnessToolContext? context,
    AgentLoopConfig config = const AgentLoopConfig(),
    CancellationToken? cancel,
    List<HarnessImageBlock> userImages = const [],
  }) async* {
    final events = <AgentLoopEvent>[];
    yielded.add(events);
    configs.add(config);
    await for (final event in const AgentLoopRunner().run(
      history: history,
      userMessage: userMessage,
      tools: tools,
      deferredTools: deferredTools,
      scriptTools: scriptTools,
      provider: _ReplProvider(callId),
      context: context,
      config: config,
      cancel: cancel,
    )) {
      events.add(event);
      yield event;
    }
  }
}

typedef _Session = ({DispatchSession session, _RunLogs runLogs});

_Session _build({
  required _Loop loop,
  required CodeExecutionPort executions,
  required ConfirmationPort approver,
  RunRole role = RunRole.agent,
}) {
  final dir = Directory.systemTemp.createTempSync('cc_repl_origins_');
  addTearDown(() => deleteDirBestEffort(dir));
  final runLogs = _RunLogs();
  final deps = SandboxDispatchDeps(
    hostExecution: const HostExecutionGate(
      posture: HostExecutionPosture.offByOwner,
    ),
    sandbox: _NoopSandbox(),
    runLogRepo: runLogs,
    eventBus: null,
    resolveCommitIdentity: (_, {workspaceId, runLogId, forge}) async =>
        AgentCommitIdentity.person((
          name: 'Test User',
          email: 'test@example.test',
        )),
    backendRegistry: BackendRegistry({'cc-harness': const HarnessBackend()}),
    harnessCredentialStore: _KeylessStore(),
    agentLoop: loop,
    confirmationPort: approver,
    codeExecutions: executions,
  );
  final session = DispatchSession(
    actor: testRunActor(
      workspaceId: 'ws-1',
      conversationId: 'conv-1',
      role: role,
      modelId: 'openai/test-model',
    ),
    freshHistory: false,
    deps: deps,
    onResolveHandle:
        ({
          required String sessionId,
          required SandboxSpec spec,
          required void Function(AgentProcessEvent) emit,
        }) async => SandboxHandle(
          sessionId: sessionId,
          backend: SandboxBackend.none,
          state: SandboxState.warm,
        ),
    onScheduleCooldown: (_) {},
    dispatchId: 'dispatch-1',
    cliName: 'cc-harness',
    prompt: 'go',
    agentDirHostPath: dir.path,
    callerEnv: const {},
    spaceId: 'space-1',
    runLogId: 'run-1',
    mode: Mode.chat,
  );
  return (session: session, runLogs: runLogs);
}

Future<void> _drain(DispatchSession session) async {
  final sub = session.controller.stream.listen((_) {});
  await session.run();
  await Future<void>.delayed(const Duration(milliseconds: 10));
  await sub.cancel();
}

void main() {
  test("a run's script under a reused tool call id names its own execution "
      'on every card, and its registration ends with it', () async {
    final approver = _Approver();
    final service = _Scripts();
    final loop = _Loop();
    final h = _build(loop: loop, executions: service, approver: approver);

    await _drain(h.session).timeout(const Duration(seconds: 20));

    final request = service.requests.single;
    expect(request.runId, 'run-1');
    expect(request.parentToolCallId, 'call_0');
    expect(request.storeEnabled, isTrue);
    expect(service.outcomes, [
      NestedCallStatus.completed,
      NestedCallStatus.completed,
    ]);
    final id = _Scripts.idOf(request);
    final cards = [for (final c in approver.cards) c.origin];
    expect(cards, hasLength(2));
    for (final origin in cards) {
      expect(origin?.parentToolCallId, 'call_0');
      expect(origin?.executionId, id);
    }
    expect({for (final e in service.executions) e.id: e.runId}, {id: 'run-1'});
    expect(h.session.scriptOrigins.originOf('call_0').executionId, isNull);
    // The nested calls came out of the loop, under its `repl` call: what the
    // loop yields is what the run's transcript records.
    final nested = loop.yielded.single.whereType<LoopToolCallStart>().where(
      (e) => e.parentToolUseId != null,
    );
    expect(nested.map((e) => (e.toolName, e.parentToolUseId)), [
      ('write', 'call_0'),
      ('write', 'call_0'),
    ]);
  });

  test("a checker's scripts do not use the conversation's store", () async {
    final service = _Scripts();
    final h = _build(
      loop: _Loop(),
      executions: service,
      approver: _Approver(),
      role: RunRole.checker,
    );

    await _drain(h.session).timeout(const Duration(seconds: 20));

    expect(service.requests.single.storeEnabled, isFalse);
  });

  test("the loop refuses a script's call too long to audit whole before its "
      'hook or a card', () async {
    final loop = _Loop();
    final h = _build(loop: loop, executions: _Scripts(), approver: _Approver());
    await _drain(h.session).timeout(const Duration(seconds: 20));

    const bound = ActionGuardService.maxScriptActionSummaryBytes;
    final at = {'command': 'x' * (bound - 'runs: '.length)};
    final over = {'command': 'x' * (bound - 'runs: '.length + 1)};
    final refuse = loop.configs.single.tools.nestedCallRefusal;
    expect(refuse, isNotNull);
    expect(refuse!(_Runs(), at), isNull);
    expect(refuse(_Runs(), over), contains('16,385 bytes'));
  });
}

/// A tool that runs the command it is handed.
class _Runs extends HarnessTool {
  @override
  String get name => 'runs';
  @override
  String get description => 'Runs a command.';
  @override
  Map<String, dynamic> get inputSchema => const {'type': 'object'};
  @override
  ToolApprovalTier get approvalTier => ToolApprovalTier.exec;
  @override
  String? executedContent(Map<String, dynamic> args) => '${args['command']}';

  @override
  Future<HarnessToolResult> execute(
    Map<String, dynamic> args,
    HarnessToolContext context,
  ) async => HarnessToolResult.success('ran');
}
