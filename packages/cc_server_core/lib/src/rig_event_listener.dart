import 'dart:async';

import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/rig_events.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/rigs/domain/entities/rig.dart';
import 'package:cc_domain/features/rigs/domain/repositories/rig_repository.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_status.dart';
import 'package:cc_host/cc_host.dart';

/// Notifies the driving agent when its rig changes (control, park, close).
///
/// Observation stays allowed during human take-over; mutating acts are refused elsewhere.
class RigEventListener {
  /// Creates the listener. Call [start].
  RigEventListener({
    required this._eventBus,
    required this._rigs,
    required this._runLogs,
    required this._steerRun,
  });

  final DomainEventBus _eventBus;
  final RigRepository _rigs;
  final AgentRunLogRepository _runLogs;
  final Future<bool> Function(
    String runLogId,
    String message, {
    required String? source,
  })
  _steerRun;

  final List<StreamSubscription<Object?>> _subs = [];

  /// Begins listening. Idempotent per instance lifetime.
  void start() {
    if (_subs.isNotEmpty) {
      return;
    }
    _subs
      ..add(
        _eventBus.on<RigControlChanged>().listen(
          (e) => unawaited(_guard(() => onControlChanged(e))),
        ),
      )
      ..add(
        _eventBus.on<RigReaped>().listen(
          (e) => unawaited(_guard(() => onReaped(e))),
        ),
      )
      ..add(
        _eventBus.on<RigClosedEvent>().listen(
          (e) => unawaited(_guard(() => onClosed(e))),
        ),
      );
  }

  /// A human took the wheel, or gave it back.
  ///
  /// Visible for testing; [start] is what wires it to the bus.
  Future<void> onControlChanged(RigControlChanged event) async {
    final rig = await _rigs.getById(event.workspaceId, event.rigId);
    final agent = _drivingAgent(rig);
    if (agent == null) {
      return;
    }
    final controller = event.controller;
    // An agent taking (or holding) its own rig's lock is not news to itself.
    if (controller != null && controller.isAgent && controller.id == agent.id) {
      return;
    }
    final where = _describe(rig, event.rigId);
    final message = controller == null
        ? 'Control of $where was released. You may drive it again; the '
              'machine may have been changed while a person held it, so '
              'take a screenshot before acting on a stale plan.'
        : 'A human took control of $where. Mutating rig actions will be '
              'refused until control is released — observation '
              '(screenshots, extraction) still works, so keep narrating '
              'what you see rather than retrying the action.';
    await _steer(event.workspaceId, agent, event.rigId, message);
  }

  /// The system reclaimed the machine (idle, TTL or memory-pressure eviction).
  ///
  /// Visible for testing.
  Future<void> onReaped(RigReaped event) async {
    final rig = await _rigs.getById(event.workspaceId, event.rigId);
    final agent = _drivingAgent(rig);
    if (agent == null) {
      return;
    }
    await _steer(
      event.workspaceId,
      agent,
      event.rigId,
      'The rig was closed: ${_reasonPhrase(event.reason)}. '
      '${_describe(rig, event.rigId)} no longer exists and every action '
      'against it will fail. Re-open it via rig.open if you still need it — '
      'anything you did not commit or read out of the guest is gone.',
    );
  }

  /// A rig closed. Only [RigCloseReason.backendFailure] steers.
  ///
  /// The idle/TTL closes are always published ALONGSIDE a [RigReaped] carrying
  /// the same reason, so acting on both would inject
  /// the same notice twice; `requested` and `serverShutdown` are not news, and
  /// `conversationEnded`/`workspaceGone` mean the work the agent was doing is
  /// over anyway.
  ///
  /// Visible for testing.
  Future<void> onClosed(RigClosedEvent event) async {
    if (event.reason != RigCloseReason.backendFailure) {
      return;
    }
    final rig = await _rigs.getById(event.workspaceId, event.rigId);
    final agent = _drivingAgent(rig);
    if (agent == null) {
      return;
    }
    await _steer(
      event.workspaceId,
      agent,
      event.rigId,
      'The rig was closed: ${_reasonPhrase(event.reason)}. '
      '${_describe(rig, event.rigId)} is gone. Re-open it via rig.open if '
      'you still need it, and expect the guest to start from the base image.',
    );
  }

  /// Cancels every subscription.
  Future<void> dispose() async {
    await Future.wait(_subs.map((s) => s.cancel()));
    _subs.clear();
  }

  /// Resolves the agent's live run and pushes [message] onto its steering lane.
  ///
  /// No active run means there is nothing to interrupt — the agent will read
  /// the rig's state when it next asks for it. The message is the rig's
  /// (`rig:<id>`), never the person's: a compaction drops it.
  Future<void> _steer(
    String workspaceId,
    AgentPrincipal agent,
    String rigId,
    String message,
  ) async {
    final run = await _runLogs.activeRunFor(
      workspaceId: workspaceId,
      conversationId: agent.conversationId,
    );
    if (run == null) {
      return;
    }
    await _steerRun(run.id, message, source: 'rig:$rigId');
  }

  /// The agent that opened [rig] (its creator, when an agent opened it): the
  /// one whose live run hears about the rig.
  static AgentPrincipal? _drivingAgent(Rig? rig) {
    final creator = rig?.createdBy;
    return creator is AgentPrincipal ? creator : null;
  }

  /// A rig lookup or a steer failing must never take the event bus down with
  /// it: every other subscriber to the same event still has work to do.
  Future<void> _guard(Future<void> Function() body) async {
    try {
      await body();
    } on Object catch (e) {
      CcHostLog.warning('RigEventListener: $e');
    }
  }

  static String _describe(Rig? rig, String rigId) =>
      rig == null ? 'rig $rigId' : 'the ${rig.surface.wire} rig $rigId';

  static String _reasonPhrase(RigCloseReason reason) => switch (reason) {
    RigCloseReason.requested => 'somebody closed it',
    RigCloseReason.idleTimeout => 'it was reclaimed after sitting idle',
    RigCloseReason.memoryPressure =>
      'it was the least recently used machine when another one needed its '
          'memory',
    RigCloseReason.ttlExpired => 'it reached its hard time limit',
    RigCloseReason.conversationEnded => 'the space that owned it was deleted',
    RigCloseReason.workspaceGone => 'the workspace went away',
    RigCloseReason.serverShutdown => 'the server is shutting down',
    RigCloseReason.backendFailure => 'the hypervisor failed underneath it',
  };
}
