part of 'wake_queue_service.dart';

/// The last step of a delivery: what happens to the wakes every check
/// admitted.
extension _WakeQueueDelivery on WakeQueueService {
  /// The wakes every check admitted ([passed]): into a live run's lane,
  /// deferred behind it or a rate cap, or a run of their own.
  Future<void> _deliverAdmitted(
    String ws,
    String conversationId,
    RunRole role,
    List<Wake> passed, {
    required bool afterRun,
    required DateTime now,
  }) async {
    // A run live only for its background tasks yields, and the wakes the
    // guards let through wait for its settlement ([agentBusy]: it is not
    // busy for a `when_busy: skip` rule).
    final held = heldRunToYield(
      _ports.liveSessions(conversationId),
      ws: ws,
      role: role,
      wakes: passed,
      afterRun: afterRun,
      pushable: WakeQueueService.pushable,
    );
    if (held != null) {
      held.yieldBackgroundHold();
      final until = now.add(const Duration(minutes: 5));
      await _defer(ws, passed, WakeStateReasons.liveRunNoInput, now, until);
      return;
    }

    // A live run of the agent here: its lane for the wakes that run the way
    // it runs and act for whom it acts; the rest wait for it to end.
    final sessions = [
      for (final s in _ports.liveSessions(conversationId))
        if (s.workspaceId == ws &&
            s.runRole == role &&
            s.runLogId != null &&
            !(afterRun && yieldedHeldRun(s)))
          s,
    ];
    final accepting = sessions.where((s) => s.acceptsSteering).firstOrNull;
    if (accepting != null) {
      final push = <Wake>[];
      final otherOptions = <Wake>[];
      final otherPerson = <Wake>[];
      for (final wake in passed) {
        if (!WakeQueueService.pushable(wake.runOptions) ||
            accepting.readOnly ||
            accepting.freshHistory) {
          otherOptions.add(wake);
        } else if (wake.requestedByUserId != accepting.requestedByUserId) {
          otherPerson.add(wake);
        } else {
          push.add(wake);
        }
      }
      final waitUntil = now.add(const Duration(minutes: 5));
      if (otherOptions.isNotEmpty) {
        await _defer(
          ws,
          otherOptions,
          WakeStateReasons.liveRunOtherOptions,
          now,
          waitUntil,
        );
      }
      if (otherPerson.isNotEmpty) {
        await _defer(
          ws,
          otherPerson,
          WakeStateReasons.liveRunOtherPerson,
          now,
          waitUntil,
        );
      }
      if (push.isNotEmpty) {
        await _push(ws, conversationId, accepting, push, now);
      }
      return;
    }
    if (sessions.isNotEmpty ||
        await _ports.hasLiveRun(ws, conversationId, role)) {
      await _defer(
        ws,
        passed,
        WakeStateReasons.liveRunNoInput,
        now,
        now.add(const Duration(minutes: 5)),
      );
      return;
    }

    // Rate caps on wake-started runs.
    final hourAgo = now.subtract(const Duration(hours: 1));
    if (await _wakes.countDeliveredRunsSince(
          ws,
          since: hourAgo,
          conversationId: conversationId,
        ) >=
        WakeQueueService.maxRunsPerConversationHour) {
      await _defer(
        ws,
        passed,
        WakeStateReasons.rateCapConversation,
        now,
        now.add(const Duration(minutes: 10)),
      );
      return;
    }
    if (await _wakes.countDeliveredRunsSince(ws, since: hourAgo) >=
        WakeQueueService.maxRunsPerWorkspaceHour) {
      await _defer(
        ws,
        passed,
        WakeStateReasons.rateCapWorkspace,
        now,
        now.add(const Duration(minutes: 10)),
      );
      return;
    }

    await _start(ws, role, WakeQueueService.takeBatch(passed));
  }
}
