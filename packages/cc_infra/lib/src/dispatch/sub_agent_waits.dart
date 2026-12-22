import 'dart:async';
import 'dart:collection';

import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';

/// The pending `agent_wait` calls of `SubAgentService`, one per
/// conversation (`ws\0conversation`), and the runs that ended.
///
/// A wait belongs to the run that called it and ends with that run: a run's
/// end ([endRun]) or its conversation's close ([endAgent]) ends the wait at once,
/// and a wait opened by a run that already ended ends as it opens. A lane
/// does not cancel a pending tool call when it stops a run (the harness
/// gate stops waiting and cancels a token `agent_wait` does not watch; an
/// MCP call outlives the CLI that made it), so without this the wait would
/// stay until its timeout and take what nobody reads.
///
/// What a wait takes ([handTo]) is marked delivered only once the wait
/// returned it to a run that is still live ([Waiter.settle]); otherwise the
/// giver's own path (a wake) carries it.
final class SubAgentWaits {
  final Map<String, Waiter> _waiters = {};
  final LinkedHashSet<String> _endedRuns = LinkedHashSet();

  /// How many ended runs are remembered; a wait outlives its run by at most
  /// a tool call, so the newest few thousand are enough.
  static const int _endedKept = 4096;

  static const AgentWaitResult _nothing = AgentWaitResult(
    end: AgentWaitEnd.timeout,
    messages: [],
    settled: [],
  );

  /// Opens the wait of run [runId] under [key] for [awaited], ending an
  /// earlier wait under that key at its timeout.
  Waiter open(String key, String runId, Set<String> awaited) {
    _waiters.remove(key)?.finish(_nothing);
    final waiter = Waiter._(runId, awaited);
    if (hasEnded(runId)) {
      waiter.finish(_nothing);
      return waiter;
    }
    _waiters[key] = waiter;
    return waiter;
  }

  /// Takes [waiter] out of the map when it is still the one under [key].
  void release(String key, Waiter waiter) {
    if (identical(_waiters[key], waiter)) {
      _waiters.remove(key);
    }
  }

  /// Ends [waiter] at its timeout, out of the map first: a delivery after
  /// this point takes the wake path.
  void expire(String key, Waiter waiter) {
    release(key, waiter);
    waiter.finish(_nothing);
  }

  /// Hands [result] to the pending wait under [key] when there is one that
  /// has not ended (and, with [settled], that waits for that child conversation). The
  /// wait is taken out of the map and finished with no await in between, so
  /// two deliveries never both count on one wait. [delivered] runs once the
  /// wait returned it to a live run, [unread] when that run ended first.
  /// True when the wait took it.
  bool handTo(
    String key,
    AgentWaitResult result, {
    String? settled,
    required Future<void> Function() delivered,
    required Future<void> Function() unread,
  }) {
    final waiter = _waiters[key];
    if (waiter == null ||
        waiter.isDone ||
        (settled != null && !waiter._awaited.contains(settled))) {
      return false;
    }
    _waiters.remove(key);
    waiter
      .._delivered = delivered
      .._unread = unread;
    return waiter.finish(result);
  }

  /// Run [runId] ended (or was stopped): its wait ends with nothing, and a
  /// wait it opens from now on ends as it opens.
  void endRun(String runId) {
    _endedRuns.add(runId);
    while (_endedRuns.length > _endedKept) {
      _endedRuns.remove(_endedRuns.first);
    }
    for (final entry in _waiters.entries.toList()) {
      if (entry.value.runId == runId) {
        expire(entry.key, entry.value);
      }
    }
  }

  /// The conversation under [key] was closed or stopped: its wait ends
  /// with nothing.
  void endAgent(String key) {
    final waiter = _waiters[key];
    if (waiter != null) {
      expire(key, waiter);
    }
  }

  /// Whether run [runId] ended.
  bool hasEnded(String runId) => _endedRuns.contains(runId);

  /// Ends every pending wait at its timeout.
  void endAll() {
    for (final waiter in _waiters.values.toList()) {
      waiter.finish(_nothing);
    }
    _waiters.clear();
  }
}

/// One pending `agent_wait`.
final class Waiter {
  Waiter._(this.runId, this._awaited);

  /// The run that waits.
  final String runId;
  final Set<String> _awaited;
  final Completer<AgentWaitResult> _done = Completer();
  Future<void> Function()? _delivered;
  Future<void> Function()? _unread;

  /// What the wait returns.
  Future<AgentWaitResult> get result => _done.future;

  /// Whether the wait already ended.
  bool get isDone => _done.isCompleted;

  /// Whether a delivery was handed to this wait.
  bool get tookDelivery => _delivered != null;

  /// Ends the wait with [result]; false when it had already ended.
  bool finish(AgentWaitResult result) {
    if (_done.isCompleted) {
      return false;
    }
    _done.complete(result);
    return true;
  }

  /// Settles what was handed to this wait: delivered when [runLive], else
  /// left to the giver's own path.
  Future<void> settle({required bool runLive}) async {
    final then = runLive ? _delivered : _unread;
    _delivered = null;
    _unread = null;
    await then?.call();
  }
}
