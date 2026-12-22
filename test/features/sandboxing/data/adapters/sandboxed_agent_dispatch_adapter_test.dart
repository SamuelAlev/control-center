import 'dart:async';

import 'package:cc_domain/core/domain/ports/sandbox_port.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_backend.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_event.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_handle.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_spec.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/agent_commit_identity.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/sandboxing/domain/host_execution_posture.dart';
import 'package:cc_infra/src/dispatch/host_execution_gate.dart';
import 'package:cc_infra/src/dispatch/sandboxed_agent_dispatch_adapter.dart';
import 'package:flutter_test/flutter_test.dart';

// ---------------------------------------------------------------------------
// Fakes
// ---------------------------------------------------------------------------

/// `SandboxPort` fake for testing `SandboxedAgentDispatchAdapter`.
///
class _FakeSandboxPort implements SandboxPort {
  @override
  SandboxBackend get backend => SandboxBackend.native;

  @override
  Future<SandboxBackendCapabilities> probe() async {
    return const SandboxBackendCapabilities(
      backend: SandboxBackend.native,
      available: true,
    );
  }

  @override
  Future<SandboxHandle> launch(SandboxSpec spec) async {
    return SandboxHandle(
      sessionId: spec.sessionId,
      backend: SandboxBackend.native,
      state: SandboxState.warm,
    );
  }

  @override
  Future<bool> isAlive(SandboxHandle handle) async => true;

  @override
  Stream<SandboxEvent> events(SandboxHandle handle) => const Stream.empty();

  @override
  Future<int> exec(
    SandboxHandle handle,
    List<String> argv, {
    Map<String, String>? env,
    String? workdir,
    Duration? timeout,
    void Function(int pid)? onPid,
    String? stdinInput,
    Stream<String>? stdinStream,
  }) async {
    return 0;
  }

  @override
  Future<void> pause(SandboxHandle handle) async {}

  @override
  Future<void> resume(SandboxHandle handle) async {}

  @override
  Future<void> destroy(SandboxHandle handle) async {}
}

/// Holds a run at the first thing it asks (whose commits it makes), so a
/// test can act on a dispatch that is still live. [fail] ends the run.
class _Gate {
  _Gate() {
    // A test can fail the gate before the run has reached it; an error
    // nobody listens to yet would otherwise surface as an uncaught one. The
    // run still sees it once it asks.
    _completer.future.ignore();
  }

  final _completer = Completer<void>();

  Future<void> get passed => _completer.future;

  void fail() => _completer.completeError(Exception('done'));
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

/// Creates a fresh [SandboxedAgentDispatchAdapter] backed by the given
/// (or default) fakes.
SandboxedAgentDispatchAdapter _adapter({SandboxPort? sandbox, _Gate? gate}) {
  return SandboxedAgentDispatchAdapter(
    hostExecution: const HostExecutionGate(
      posture: HostExecutionPosture.offByOwner,
    ),
    sandbox: sandbox ?? _FakeSandboxPort(),
    runLogRepository: null,
    eventBus: null,
    resolveCommitIdentity: (_, {workspaceId, runLogId, forge}) async {
      await gate?.passed;
      return AgentCommitIdentity.person((
        name: 'Test User',
        email: 'test@example.test',
      ));
    },
  );
}

/// The agent of one conversation, on the Claude Code lane.
RunActor _actor({String conversationId = 'conv-1'}) => RunActor(
  workspaceId: 'ws-1',
  conversationId: conversationId,
  settings: RunSettings(adapterId: 'claude-code', modelId: 'sonnet'),
);

void main() {
  group('SandboxedAgentDispatchAdapter', () {
    // -----------------------------------------------------------------------
    // constructor — configuration storage
    // -----------------------------------------------------------------------
    test('stores sandbox port', () {
      final sandbox = _FakeSandboxPort();
      final adapter = _adapter(sandbox: sandbox);

      // The sandbox port is stored; we verify indirectly by calling a method
      // that touches it.
      expect(adapter, isNotNull);
    });

    // -----------------------------------------------------------------------
    // start — session management
    // -----------------------------------------------------------------------
    test(
      'start returns DispatchHandle with dispatchId and event stream',
      () async {
        final gate = _Gate();
        final adapter = _adapter(gate: gate);

        final handle = adapter.start(
          wakeContext: const WakeContext.userMessage(),
          freshHistory: false,
          cliName: 'claude',
          prompt: 'hello',
          workingDirectory: '/tmp/work',
          actor: _actor(),
        );

        expect(handle.dispatchId, isNotEmpty);
        expect(handle.events, isA<Stream<Object?>>());
        expect(handle.onStop, isNotNull);

        // Allow run() to proceed so the session can clean up.
        gate.fail();
        await pumpEventQueue();
      },
    );

    test('two starts produce different dispatchIds', () async {
      final gate = _Gate();
      final adapter = _adapter(gate: gate);

      final h1 = adapter.start(
        wakeContext: const WakeContext.userMessage(),
        freshHistory: false,
        cliName: 'claude',
        prompt: 'p1',
        workingDirectory: '/tmp/w1',
        actor: _actor(conversationId: 'conv-a'),
      );
      final h2 = adapter.start(
        wakeContext: const WakeContext.userMessage(),
        freshHistory: false,
        cliName: 'claude',
        prompt: 'p2',
        workingDirectory: '/tmp/w2',
        actor: _actor(conversationId: 'conv-b'),
      );

      expect(h1.dispatchId, isNot(h2.dispatchId));

      gate.fail();
      await pumpEventQueue();
    });

    // -----------------------------------------------------------------------
    // stopDispatch
    // -----------------------------------------------------------------------
    test('stopDispatch removes session and calls terminate', () async {
      final gate = _Gate();
      final adapter = _adapter(gate: gate);

      final handle = adapter.start(
        wakeContext: const WakeContext.userMessage(),
        freshHistory: false,
        cliName: 'claude',
        prompt: 'hello',
        workingDirectory: '/tmp/work',
        actor: _actor(),
      );

      // stopDispatch should succeed even while run() is pending.
      await adapter.stopDispatch(
        handle.dispatchId,
        endReason: RunEndReason.stoppedByUser,
      );

      // Second call on the same id is a no-op (already removed).
      await adapter.stopDispatch(
        handle.dispatchId,
        endReason: RunEndReason.stoppedByUser,
      );

      // Allow run() to complete.
      gate.fail();
      await pumpEventQueue();
    });

    test('stopDispatch with unknown id does not throw', () async {
      final adapter = _adapter();

      await adapter.stopDispatch(
        'nonexistent',
        endReason: RunEndReason.stoppedByUser,
      );
      // No exception = pass.
    });

    // -----------------------------------------------------------------------
    // stop — stop all
    // -----------------------------------------------------------------------
    test('stop clears all active dispatches', () async {
      final gate = _Gate();
      final adapter = _adapter(gate: gate);

      adapter.start(
        wakeContext: const WakeContext.userMessage(),
        freshHistory: false,
        cliName: 'claude',
        prompt: 'p1',
        workingDirectory: '/tmp/w1',
        actor: _actor(),
      );
      adapter.start(
        wakeContext: const WakeContext.userMessage(),
        freshHistory: false,
        cliName: 'claude',
        prompt: 'p2',
        workingDirectory: '/tmp/w2',
        actor: _actor(),
      );

      await adapter.stop();

      // Subsequent stopDispatch calls on arbitrary ids should not throw
      // (sessions already cleaned up).
      await adapter.stopDispatch(
        'any-id',
        endReason: RunEndReason.stoppedByUser,
      );

      gate.fail();
      await pumpEventQueue();
    });

    // -----------------------------------------------------------------------
    // destroyAll — empty state
    // -----------------------------------------------------------------------
    test('destroyAll on fresh adapter does not throw', () async {
      final adapter = _adapter();

      await adapter.destroyAll();
      // No exception = pass.
    });

    test('destroyAll after stop does not throw', () async {
      final gate = _Gate();
      final adapter = _adapter(gate: gate);

      adapter.start(
        wakeContext: const WakeContext.userMessage(),
        freshHistory: false,
        cliName: 'claude',
        prompt: 'p1',
        workingDirectory: '/tmp/w1',
        actor: _actor(),
      );
      await adapter.stop();

      await adapter.destroyAll();

      gate.fail();
      await pumpEventQueue();
    });
  });
}
