part of 'wake_queue_service.dart';

/// What the queue does with wakes it does not deliver now: held after a
/// person's stop, retried or skipped after a refused dispatch, deferred, and
/// skipped with the row that says so.
extension _WakeQueueSkips on WakeQueueService {
  /// [wake] for a conversation's agent held with [WakeStateReasons.stopped]
  /// when that conversation's newest agent run was stopped by a person
  /// ([stoppedByPerson]), in a root or a child; a goal's wakes are the
  /// goal's, as in [hold]. A closed child's wakes are refused at admission
  /// instead.
  Future<Wake> _heldAfterStop(Wake wake) async {
    final stopped = stoppedByPerson;
    if (stopped == null ||
        wake.state != WakeState.pending ||
        wake.runRole != RunRole.agent ||
        wake.detail.goalId != null ||
        !await stopped(wake.workspaceId, wake.conversationId, wake.runRole)) {
      return wake;
    }
    return wake.copyWith(
      state: WakeState.held,
      stateReason: WakeStateReasons.stopped,
    );
  }

  Future<void> _retryOrSkip(String ws, List<Wake> wakes, DateTime now) async {
    final spent = [
      for (final w in wakes)
        if (w.attempt >= WakeQueueService.maxAttempts) w,
    ];
    final retry = [
      for (final w in wakes)
        if (w.attempt < WakeQueueService.maxAttempts) w.id,
    ];
    if (retry.isNotEmpty) {
      await _wakes.defer(
        ws,
        ids: retry,
        until: WakeQueueService._minute(now),
        reason: WakeStateReasons.dispatchRefused,
      );
    }
    await _skip(ws, spent, WakeStateReasons.attempts, now);
  }

  Future<void> _defer(
    String ws,
    List<Wake> wakes,
    String reason,
    DateTime now,
    DateTime until,
  ) async {
    await _wakes.defer(
      ws,
      ids: [for (final w in wakes) w.id],
      until: until,
      reason: reason,
    );
    unawaited(_arm());
  }

  /// Defers [wakes] on a refusal that clears by itself ([waitingRefusals]),
  /// looked at again in a minute, each bounded by its own `expiresAt` or
  /// [WakeQueueService.maxWaitOnRefusal] after its `notBefore`.
  Future<void> _waitOut(
    String ws,
    List<Wake> wakes,
    String reason,
    DateTime now,
  ) async {
    for (final wake in wakes) {
      final from = wake.notBefore.isBefore(wake.createdAt)
          ? wake.createdAt
          : wake.notBefore;
      await _wakes.deferWaiting(
        ws,
        id: wake.id,
        until: WakeQueueService._minute(now),
        reason: reason,
        expiresAt:
            wake.expiresAt ?? from.add(WakeQueueService.maxWaitOnRefusal),
      );
    }
    unawaited(_arm());
  }

  /// Skips [wakes] for [kind]: one system row per wake that moved.
  Future<void> _skip(
    String ws,
    List<Wake> wakes,
    String kind,
    DateTime now,
  ) async {
    for (final wake in wakes) {
      final moved = await _wakes.markSkipped(
        ws,
        ids: [wake.id],
        reason: kind,
        now: now,
      );
      if (moved == 0) {
        continue;
      }
      await _postRow(ws, wake, kind);
      await _settled(wake, WakeState.skipped, reason: kind);
    }
  }

  /// The "A wake was not delivered (`kind`)" row; for
  /// `run_settings_missing`, `run_settings_unavailable` and
  /// `conversation_archived`, once per conversation until a run there
  /// settles ([_saidOnce]).
  Future<void> _postRow(String ws, Wake wake, String kind) async {
    if (_saidOnceKinds.contains(kind) && await _saidOnce(ws, wake, kind)) {
      return;
    }
    try {
      await _ports.postSystemRow(
        workspaceId: ws,
        spaceId: wake.spaceId,
        conversationId: wake.conversationId,
        content: skippedRowText(wake, kind),
        metadata: skippedRowMetadata(wake, kind),
      );
    } on Object catch (e) {
      CcInfraLog.warning('WakeQueueService: skip row failed: $e');
    }
  }

  /// The skip kinds said once per conversation until a run there settles.
  static const Set<String> _saidOnceKinds = {
    RunSettingsMissingException.kind,
    RunSettingsUnavailableException.kind,
    WakeStateReasons.conversationArchived,
  };

  /// Whether the conversation of [wake] was told already that a wake was
  /// skipped for [kind]: another wake there was skipped for it after the
  /// conversation's last run ended. The skipped wakes are the record, so a
  /// restart does not say it again.
  Future<bool> _saidOnce(String ws, Wake wake, String kind) async {
    final since = await _ledger.lastRunEndedIn(ws, wake.conversationId);
    for (final other in await _wakes.listForConversation(
      ws,
      wake.conversationId,
      states: const {WakeState.skipped},
    )) {
      final at = other.settledAt;
      if (other.id != wake.id &&
          other.stateReason == kind &&
          at != null &&
          (since == null || at.isAfter(since))) {
        return true;
      }
    }
    return false;
  }
}
