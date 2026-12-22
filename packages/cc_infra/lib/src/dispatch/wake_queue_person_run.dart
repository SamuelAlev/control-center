part of 'wake_queue_service.dart';

/// What a person's next message takes from the queue ([PersonRunHeldWakes]):
/// the wakes their stop held in the conversation they write in (a root or a
/// child). Each step runs in that conversation's agent delivery chain, so no
/// delivery of that key sees the wakes between their release and their
/// claim.
extension _WakeQueuePersonRun on WakeQueueService {
  Future<T> _inAgentChain<T>(
    String ws,
    String conversationId,
    Future<T> Function() body,
  ) {
    final key = '$ws\u0000$conversationId\u0000${RunRole.agent.wire}';
    final done = Completer<T>();
    final previous = _chains[key] ?? Future<void>.value();
    final step = previous.then((_) async {
      try {
        done.complete(await body());
      } on Object catch (e, st) {
        done.completeError(e, st);
      }
    });
    _chains[key] = step;
    unawaited(
      step.whenComplete(
        () => _chains.removeWhere(
          (k, chain) => k == key && identical(chain, step),
        ),
      ),
    );
    return done.future;
  }

  Future<WakeContext?> _takeForPersonRun(
    String ws,
    String conversationId,
    String userId,
  ) => _inAgentChain(ws, conversationId, () async {
    final now = _clock();
    final held = [
      for (final w in await _wakes.listForConversation(
        ws,
        conversationId,
        states: const {WakeState.held},
      ))
        if (w.stateReason == WakeStateReasons.stopped &&
            WakeQueueService.mayAct(w, userId) &&
            (w.expiresAt == null || now.isBefore(w.expiresAt!)))
          w,
    ]..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    // A schedule's fire goes back to the queue, a run of its own (its
    // count, spend and chain stay the schedule's). A checker's wakes are
    // not the agent's to take.
    final fires = [
      for (final w in held)
        if (w.runRole == RunRole.agent && w.detail.ruleId != null) w,
    ];
    if (fires.isNotEmpty) {
      await _wakes.release(ws, ids: [for (final w in fires) w.id]);
      _workspaces.add(ws);
      unawaited(_arm());
    }
    final mine = [
      for (final w in held)
        if (w.runRole == RunRole.agent && w.detail.ruleId == null) w,
    ];
    if (mine.isEmpty) {
      return null;
    }
    final ids = [for (final w in mine) w.id];
    final inFlight = _dispatching.putIfAbsent(ws, () => {})..addAll(ids);
    await _wakes.release(ws, ids: ids);
    final claimed = await _wakes.claim(ws, ids: ids, now: now);
    inFlight.removeAll([
      for (final id in ids)
        if (!claimed.contains(id)) id,
    ]);
    final taken = [
      for (final w in mine)
        if (claimed.contains(w.id)) w.copyWith(attempt: w.attempt + 1),
    ];
    return taken.isEmpty
        ? null
        : WakeContext.personMessageTaking(taken, nonce: _nonce());
  });

  Future<void> _takenBy(String ws, WakeContext taken, String runId) async {
    final ids = taken.wakeIds;
    _nonceByRun[runId] = taken.nonce!;
    final at = _clock();
    final delivered = <Wake>[];
    try {
      for (final wake in taken.wakes) {
        if (await _wakes.markDelivered(
              ws,
              ids: [wake.id],
              runId: runId,
              now: at,
            ) ==
            1) {
          delivered.add(wake);
        }
      }
    } finally {
      _dispatching[ws]?.removeAll(ids);
    }
    if (delivered.isEmpty) {
      return;
    }
    if (wantsDeliveredRow(delivered)) {
      final first = delivered.first;
      await _ports.postSystemRow(
        workspaceId: ws,
        spaceId: first.spaceId,
        conversationId: first.conversationId,
        content: deliveredRowText(delivered, agentName: 'the agent'),
        metadata: deliveredRowMetadata(delivered, runId: runId),
      );
    }
    for (final wake in delivered) {
      await _settled(wake, WakeState.delivered, runId: runId);
    }
  }

  Future<void> _notTaken(String ws, WakeContext taken) {
    final ids = taken.wakeIds;
    return _inAgentChain(ws, taken.wakes.first.conversationId, () async {
      try {
        await _wakes.releaseClaim(ws, ids: ids);
        await _wakes.hold(ws, ids: ids, reason: WakeStateReasons.stopped);
      } finally {
        _dispatching[ws]?.removeAll(ids);
      }
    });
  }
}
