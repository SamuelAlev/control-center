part of 'sub_agent_service.dart';

/// How child conversations end: a close (by their parent's agent or a
/// person), a person's stop of a tree's runs, the settlement of a child's
/// run with its report to its parent, and the boot recovery of what a
/// restart cut short.
extension _SubAgentEnds on SubAgentService {
  /// Closes [target] and every descendant of it: their waits end, their
  /// state becomes `stopped`, their pending wakes are cancelled and their
  /// live runs are stopped. Its own children go with it: they would report
  /// to a conversation that receives nothing.
  ///
  /// A spawn by a conversation being closed can land between the read of
  /// the tree and that conversation's close: the tree is read again until no
  /// descendant is left open (once a conversation is `stopped` the database
  /// takes no child of it).
  Future<Conversation> _closeTree(Conversation target) async {
    final ws = target.workspaceId!;
    final root = await _rootOf(target);
    final closed = <String>{};
    while (true) {
      final tree = await _conversations.treeOf(
        workspaceId: ws,
        rootConversationId: root,
      );
      final doomed = <Conversation>[target];
      for (var i = 0; i < doomed.length; i++) {
        for (final c in tree) {
          if (c.parentConversationId == doomed[i].id &&
              !doomed.any((d) => d.id == c.id)) {
            doomed.add(c);
          }
        }
      }
      final open = [
        for (final c in doomed)
          if (!closed.contains(c.id)) c,
      ];
      if (open.isEmpty) {
        break;
      }
      for (final child in open) {
        closed.add(child.id);
        await _close(child, reason: SubAgentService.closedReason);
      }
    }
    return target.copyWith(
      subAgentState: SubAgentState.stopped,
      updatedAt: _clock(),
    );
  }

  /// Closes the one child [child] (see [_closeTree]).
  Future<void> _close(Conversation child, {required String reason}) async {
    final ws = child.workspaceId!;
    _waits.endAgent(SubAgentService._key(ws, child.id));
    _slotsTaken.remove(SubAgentService._key(ws, child.id));
    final moved = await _conversations.setSubAgentState(
      workspaceId: ws,
      conversationId: child.id,
      from: const {
        SubAgentState.idle,
        SubAgentState.queued,
        SubAgentState.running,
      },
      to: SubAgentState.stopped,
    );
    if (moved) {
      _publishState(child, SubAgentState.stopped);
    }
    await _wakeQueue().cancelWhere(
      ws,
      conversationId: child.id,
      reason: reason,
    );
    final live = await _runLogs.activeRunFor(
      workspaceId: ws,
      conversationId: child.id,
    );
    if (live != null) {
      await _stopRun(ws, live.id);
    }
  }

  /// See [SubAgentService.setTreeArchived].
  ///
  /// Under the tree's lock, which a spawn takes too: no child is added
  /// half-way. The runs are stopped after the lock is released (a stop
  /// waits for its process), whatever became of the locked part: once the
  /// tree is archived its live runs stop even when the lock was lost
  /// half-way. A tree already archived keeps its marks, and its live runs
  /// stop all the same, so an archive repeated by any carrier converges. A
  /// run still being prepared finds the tree archived when it starts and is
  /// stopped there (`MessagingService.dispatchAgentRun`). Every conversation
  /// is tried even when one fails; the first failure is thrown at the end.
  Future<List<String>> _setTreeArchived(
    String ws,
    String conversationId, {
    required bool archived,
    required bool withSpace,
  }) async {
    final root = await _conversations.getById(
      workspaceId: ws,
      conversationId: conversationId,
    );
    if (root == null) {
      throw StateError('Conversation $conversationId is not in workspace $ws');
    }
    if (root.isChild) {
      throw const ChildConversationRefusedException(
        'A child conversation is archived and reopened with its root.',
        kind: ChildConversationRefusedException.childArchiveKind,
      );
    }
    if (!archived) {
      final ids = await _inTree(
        ws,
        root.id,
        () => _conversations.reopenTree(
          workspaceId: ws,
          rootConversationId: root.id,
        ),
      );
      // The schedules the archive left waiting arm again.
      await _treeReopened?.call(ws, ids);
      return ids;
    }
    final failures = <(Object, StackTrace)>[];
    Future<void> attempt(Future<void> Function() step) async {
      try {
        await step();
      } on Object catch (e, st) {
        failures.add((e, st));
      }
    }

    var ids = const <String>[];
    await attempt(() async {
      ids = await _inTree(ws, root.id, () async {
        // Archived first: a wake or report the steps below cause finds the
        // tree archived and starts nothing ([RunActorResolver.refusalFor]).
        // A space's archive marks what it took, which its restore reopens.
        final ids = withSpace
            ? await _spaceTrees.archiveTreeWithSpace(
                workspaceId: ws,
                rootConversationId: root.id,
              )
            : await _conversations.archiveTree(
                workspaceId: ws,
                rootConversationId: root.id,
              );
        for (final c in await _conversations.treeOf(
          workspaceId: ws,
          rootConversationId: root.id,
        )) {
          SubAgentService._stillLocked();
          _waits.endAgent(SubAgentService._key(ws, c.id));
          _slotsTaken.remove(SubAgentService._key(ws, c.id));
          await attempt(
            () => _wakeQueue().cancelWhere(
              ws,
              conversationId: c.id,
              reason: WakeStateReasons.conversationArchived,
            ),
          );
          // Running or queued: idle; a closed child stays closed.
          await attempt(() async {
            SubAgentService._stillLocked();
            if (c.isChild &&
                await _conversations.setSubAgentState(
                  workspaceId: ws,
                  conversationId: c.id,
                  from: const {SubAgentState.queued, SubAgentState.running},
                  to: SubAgentState.idle,
                )) {
              _publishState(c, SubAgentState.idle);
            }
          });
        }
        return ids;
      });
    });
    // Stopped as archived, not by a person: nothing is held afterwards, and
    // a reopened tree takes its wakes as before. Read again: the archive
    // above may have lost its lock half-way, after the tree was archived.
    final tree = await _conversations.treeOf(
      workspaceId: ws,
      rootConversationId: root.id,
    );
    final archivedNow = tree.any(
      (c) => c.id == root.id && c.status == ConversationStatus.archived,
    );
    for (final c in archivedNow ? tree : const <Conversation>[]) {
      for (final role in RunRole.values) {
        await attempt(() async {
          final live = await _runLogs.activeRunFor(
            workspaceId: ws,
            conversationId: c.id,
            role: role,
          );
          if (live != null) {
            await _stopRunArchived(ws, live.id);
          }
        });
      }
    }
    if (failures.isNotEmpty) {
      Error.throwWithStackTrace(failures.first.$1, failures.first.$2);
    }
    return ids;
  }

  /// A person stopped the run of [conversationId]: the runs of its open
  /// descendants stop too, running or queued, and their later wakes are
  /// held like its own. Every conversation stays as it is (a queued one
  /// idle), idle once its run settles, with its context. Only a close is
  /// final.
  Future<void> _stopDescendantRuns(String ws, String conversationId) async {
    final self = await _conversations.getById(
      workspaceId: ws,
      conversationId: conversationId,
    );
    if (self == null) {
      return;
    }
    final tree = await _conversations.treeOf(
      workspaceId: ws,
      rootConversationId: await _rootOf(self),
    );
    final below = <String>{self.id};
    var grew = true;
    while (grew) {
      grew = false;
      for (final c in tree) {
        if (c.parentConversationId != null &&
            below.contains(c.parentConversationId) &&
            below.add(c.id)) {
          grew = true;
        }
      }
    }
    for (final child in tree) {
      if (child.id == self.id ||
          !below.contains(child.id) ||
          child.subAgentState == SubAgentState.stopped) {
        continue;
      }
      _waits.endAgent(SubAgentService._key(ws, child.id));
      await _wakeQueue().hold(
        ws,
        conversationId: child.id,
        role: RunRole.agent,
        reason: WakeStateReasons.stopped,
      );
      if (await _conversations.setSubAgentState(
        workspaceId: ws,
        conversationId: child.id,
        from: const {SubAgentState.queued},
        to: SubAgentState.idle,
      )) {
        _slotsTaken.remove(SubAgentService._key(ws, child.id));
        _publishState(child, SubAgentState.idle);
      }
      final live = await _runLogs.activeRunFor(
        workspaceId: ws,
        conversationId: child.id,
      );
      if (live != null) {
        await _stopRun(ws, live.id);
      }
    }
  }

  /// A run settled (see [SubAgentService.onRunSettled]).
  ///
  /// [replay] is a boot recovery's replay of a settlement that was never
  /// handled: the report is written, but a person's stop does not cascade
  /// again (the descendants may have been started since).
  Future<AgentMessage?> _onRunSettled(
    AgentRunSettled event, {
    bool replay = false,
  }) async {
    // Whoever's run it was, its pending wait ends with it.
    _waits.endRun(event.runId);
    final conv = event.conversationId;
    if (conv == null || event.role != RunRole.agent) {
      return null;
    }
    final ws = event.workspaceId;
    if (event.endReason == RunEndReason.stoppedByUser && !replay) {
      await _stopDescendantRuns(ws, conv);
    }
    // The server stopped under the run: nothing ended, its wake is
    // delivered again.
    if (event.endReason == RunEndReason.serverStopped) {
      return null;
    }
    final child = await _conversations.getById(
      workspaceId: ws,
      conversationId: conv,
    );
    final parentId = child?.parentConversationId;
    if (child == null || parentId == null) {
      return null;
    }
    _slotsTaken.remove(SubAgentService._key(ws, conv));
    // Idle only from running or idle: a close that landed meanwhile stays.
    final stopped = !await _conversations.setSubAgentState(
      workspaceId: ws,
      conversationId: conv,
      from: const {SubAgentState.running, SubAgentState.idle},
      to: SubAgentState.idle,
    );
    if (!stopped && child.subAgentState != SubAgentState.idle) {
      _publishState(child, SubAgentState.idle);
    }
    final settledRow = child.copyWith(
      subAgentState: stopped ? SubAgentState.stopped : SubAgentState.idle,
      updatedAt: _clock(),
    );
    // A slot freed: a spawn waiting for it may start.
    unawaited(_safely(_wakeQueue().tick()));
    // A closed child's report wakes nobody: whoever closed it (its parent's
    // `agent_stop`, or a person) knows. A wait already open on it still
    // takes it; otherwise it stays unread for `agent_list` and the next wait.
    final wakesParent = !stopped;
    // A run a person started by writing in the child reports nothing: the
    // person read it there. A wait on the child still ends.
    if (!SubAgentService.busStartReasons.contains(event.wakeReason)) {
      _waits.handTo(
        SubAgentService._key(ws, parentId),
        AgentWaitResult(
          end: AgentWaitEnd.settled,
          messages: const [],
          settled: [settledRow],
        ),
        settled: conv,
        delivered: () async {},
        unread: () async {},
      );
      return null;
    }
    final reportId = SubAgentService.reportIdFor(event.runId);
    if (await _messages.getById(
          workspaceId: ws,
          conversationId: conv,
          id: reportId,
        ) !=
        null) {
      return null;
    }
    final turn = await _feed.getMessageById(ws, event.runId);
    final answer = turn == null ? '' : finalAnswerOf(turn);
    final error = _SubAgentEnds._errorOf(
      event,
      answer: answer,
      stopped: stopped,
    );
    final report = AgentMessage(
      id: reportId,
      workspaceId: ws,
      fromConversationId: conv,
      toConversationId: parentId,
      kind: AgentMessageKind.report,
      body: answer.isNotEmpty
          ? cutWithNote(
              answer,
              _limits.maxMessageChars,
              where: 'run ${event.runId}',
            )
          : '"${child.title}" ended without an answer ($error).',
      requestedByUserId: child.requestedByUserId,
      createdAt: _clock(),
    );
    await _messages.insert(report);
    await _postFeedRow(child.spaceId, report);
    Future<bool> notifyParent() => _notifyParent(
      child,
      report,
      runId: event.runId,
      answer: answer,
      error: error,
    );
    final handed = _waits.handTo(
      SubAgentService._key(ws, parentId),
      AgentWaitResult(
        end: AgentWaitEnd.settled,
        messages: [report],
        settled: [settledRow],
      ),
      settled: conv,
      delivered: () => _markDelivered(report),
      unread: () async {
        if (wakesParent) {
          await notifyParent();
        }
      },
    );
    if (!handed && wakesParent) {
      await notifyParent();
    }
    return report;
  }

  /// Wakes [child]'s parent with its [report] of run [runId] (a
  /// `childCompleted` wake, dedup key the run id) when the parent still
  /// receives anything, then marks the report delivered (a wake that went
  /// in held after a person's stop marks it once delivered). False when the
  /// parent receives nothing or the wake exists already (the report stays
  /// as it is).
  Future<bool> _notifyParent(
    Conversation child,
    AgentMessage report, {
    required String runId,
    required String answer,
    required String? error,
  }) async {
    final ws = child.workspaceId!;
    final parentId = child.parentConversationId!;
    if (!await _parentListens(ws, parentId)) {
      return false;
    }
    final written = await _wakeQueue().enqueueWake(
      childCompletedWake(
        id: _newId(),
        workspaceId: ws,
        spaceId: child.spaceId,
        parentConversationId: parentId,
        childConversationId: child.id,
        childTitle: child.title,
        childRunId: runId,
        status: switch (error) {
          null => 'completed',
          SubAgentRunErrors.stoppedByPerson => 'stopped',
          _ => 'failed',
        },
        answer: answer,
        now: _clock(),
        reportMessageId: report.id,
        requestedByUserId: child.requestedByUserId,
        error: error,
      ),
    );
    if (written == null) {
      return false;
    }
    // A wake a person's stop held hands the report over when it is
    // delivered (`onWakeSettled`), not now.
    if (written.state != WakeState.held) {
      await _markDelivered(report);
    }
    return true;
  }

  /// A child's first wake ended without a run ([settlement] expired,
  /// cancelled or skipped). Unless the child was closed (its closer knows)
  /// or has run since: it goes idle from queued or running, its slot
  /// frees, and its parent receives a report that it did not start (waking
  /// it when it still listens; an archived tree's parent reads it on
  /// reopen).
  Future<void> _firstWakeEnded(WakeSettlement settlement) async {
    final wake = settlement.wake;
    final ws = wake.workspaceId;
    if (_spawning.contains(SubAgentService._key(ws, wake.conversationId))) {
      return;
    }
    final child = await _conversations.getById(
      workspaceId: ws,
      conversationId: wake.conversationId,
    );
    final parentId = child?.parentConversationId;
    if (child == null ||
        parentId == null ||
        child.subAgentState == SubAgentState.stopped ||
        (await _runLogs.watchByConversation(ws, child.id).first).isNotEmpty) {
      return;
    }
    _slotsTaken.remove(SubAgentService._key(ws, child.id));
    if (await _conversations.setSubAgentState(
      workspaceId: ws,
      conversationId: child.id,
      from: const {SubAgentState.queued, SubAgentState.running},
      to: SubAgentState.idle,
    )) {
      _publishState(child, SubAgentState.idle);
    }
    unawaited(_safely(_wakeQueue().tick()));
    final reportId = SubAgentService.unstartedReportIdFor(wake.id);
    if (await _messages.getById(
          workspaceId: ws,
          conversationId: child.id,
          id: reportId,
        ) !=
        null) {
      return;
    }
    final why = settlement.reason ?? settlement.state.wire;
    await _reportUnstarted(
      ws,
      child,
      parentId,
      reportId,
      '"${child.title}" did not start: its first run ${settlement.state.wire} '
      'before it began ($why). It is idle with its task; send it a '
      'message to start it, or close it.',
    );
  }

  /// A parent's message [messageId] to a child whose wake ended without a
  /// run (cancelled, skipped, expired): the message stays unread, and the
  /// parent is told so, as a report its wait ends on, never a silent
  /// `settled`. A report about a report is never written: only a parent's
  /// message to its own child is followed.
  Future<void> _sendEnded(WakeSettlement settlement, String messageId) async {
    final wake = settlement.wake;
    final ws = wake.workspaceId;
    final message = await _messages.getById(
      workspaceId: ws,
      conversationId: wake.conversationId,
      id: messageId,
    );
    if (message == null ||
        message.isDelivered ||
        message.toConversationId != wake.conversationId) {
      return;
    }
    final child = await _conversations.getById(
      workspaceId: ws,
      conversationId: wake.conversationId,
    );
    final parentId = child?.parentConversationId;
    if (child == null ||
        parentId == null ||
        parentId != message.fromConversationId ||
        child.subAgentState == SubAgentState.stopped) {
      return;
    }
    final reportId = SubAgentService.unstartedReportIdFor(wake.id);
    if (await _messages.getById(
          workspaceId: ws,
          conversationId: child.id,
          id: reportId,
        ) !=
        null) {
      return;
    }
    final why = settlement.reason ?? settlement.state.wire;
    await _reportUnstarted(
      ws,
      child,
      parentId,
      reportId,
      '"${child.title}" did not read your message: the run it would have '
      'started ${settlement.state.wire} before it began ($why). The message '
      'stays unread; send again to retry.',
    );
  }

  /// Writes [body] as [child]'s report [reportId] to [parentId] and hands it
  /// to the parent's open wait, else wakes the parent when it listens.
  Future<void> _reportUnstarted(
    String ws,
    Conversation child,
    String parentId,
    String reportId,
    String body,
  ) async {
    final spaceId = child.spaceId;
    final report = AgentMessage(
      id: reportId,
      workspaceId: ws,
      fromConversationId: child.id,
      toConversationId: parentId,
      kind: AgentMessageKind.report,
      body: body,
      requestedByUserId: child.requestedByUserId,
      createdAt: _clock(),
    );
    await _messages.insert(report);
    await _postFeedRow(spaceId, report);
    final listens = await _parentListens(ws, parentId);
    Future<void> wakeParent() async {
      if (listens) {
        await _wakeFor(
          report,
          spaceId,
          sourceAddress: child.title,
          sourceRunId: null,
        );
      }
    }

    final handed = _waits.handTo(
      SubAgentService._key(ws, parentId),
      // Told as a message, never as a settle: the child did not run.
      AgentWaitResult(
        end: AgentWaitEnd.message,
        messages: [report],
        settled: const [],
      ),
      settled: child.id,
      delivered: () => _markDelivered(report),
      unread: wakeParent,
    );
    if (!handed) {
      // Not inside this settlement: the parent's wake goes through the
      // queue's own chain.
      unawaited(_safely(wakeParent()));
    }
  }

  /// See [SubAgentService.recoverAtBoot].
  Future<int> _recoverAtBoot(String workspaceId) async {
    var finished = 0;
    final children = await _conversations.listChildrenForWorkspace(
      workspaceId: workspaceId,
    );
    // Their runs, read once for every child and both questions below.
    final digests = await _runDigests(workspaceId, [
      for (final child in children) child.id,
    ]);
    for (final child in children) {
      final digest = digests[child.id];
      // Queued or running with no run and no wake that may start one (its
      // first wake ended while the server was down, or before this handler
      // ran): idle, as [_firstWakeEnded] leaves it. A child that never ran
      // (idle already when the boot settle idled it) gets its parent's
      // report too, once per spawn wake.
      if (child.subAgentState != SubAgentState.stopped &&
          !(digest?.openAgentRun ?? false) &&
          !await _wakeQueue().hasOpenFor(
            workspaceId,
            child.id,
            RunRole.agent,
          ) &&
          !await _wakeQueue().hasHeldFor(
            workspaceId,
            child.id,
            RunRole.agent,
          )) {
        final moved = await _conversations.setSubAgentState(
          workspaceId: workspaceId,
          conversationId: child.id,
          from: const {SubAgentState.queued, SubAgentState.running},
          to: SubAgentState.idle,
        );
        if (moved) {
          _publishState(child, SubAgentState.idle);
        }
        try {
          await _unstartedAtBoot(
            workspaceId,
            child,
            ranBefore: digest != null,
            wakeGone: moved,
          );
        } on Object catch (e) {
          CcInfraLog.warning(
            'child conversations: boot report of ${child.id} failed: $e',
          );
        }
      }
      final run = _SubAgentEnds._lastEndedRun(digest?.newestAgentRun);
      if (run == null ||
          !SubAgentService.busStartReasons.contains(run.wakeReason)) {
        continue;
      }
      try {
        final report = await _messages.getById(
          workspaceId: workspaceId,
          conversationId: child.id,
          id: SubAgentService.reportIdFor(run.id),
        );
        if (report == null) {
          if (await _onRunSettled(
                _SubAgentEnds._settledOf(run),
                replay: true,
              ) !=
              null) {
            finished++;
          }
        } else if (!report.isDelivered) {
          final turn = await _feed.getMessageById(workspaceId, run.id);
          final answer = turn == null ? '' : finalAnswerOf(turn);
          final woke = await _notifyParent(
            child,
            report,
            runId: run.id,
            answer: answer,
            error: _SubAgentEnds._errorOf(
              _SubAgentEnds._settledOf(run),
              answer: answer,
              stopped: child.subAgentState == SubAgentState.stopped,
            ),
          );
          if (woke) {
            finished++;
          }
        }
      } on Object catch (e) {
        CcInfraLog.warning(
          'child conversations: boot recovery of run ${run.id} failed: $e',
        );
      }
    }
    return finished;
  }

  /// A child [child] that boot recovery found with no run and no open or
  /// held wake: when it never ran ([ranBefore] false), its first wake ended
  /// unhandled, and its parent gets the report [_firstWakeEnded] writes (one
  /// per spawn wake, so a handler that did run writes no second one). A
  /// spawn wake that was delivered started a run (its rows were pruned
  /// since): no report. With its spawn wake's row gone, the report is
  /// written only when this boot found the child queued or running
  /// ([wakeGone]): an old child's row was purged after its report.
  Future<void> _unstartedAtBoot(
    String ws,
    Conversation child, {
    required bool ranBefore,
    required bool wakeGone,
  }) async {
    final parentId = child.parentConversationId;
    if (parentId == null || ranBefore) {
      return;
    }
    final key = SubAgentService.spawnKeyFor(child.id);
    final wake = await _wakeQueue().byDedupKey(ws, key);
    if (wake?.state == WakeState.delivered) {
      return;
    }
    if (wake != null) {
      await _firstWakeEnded(
        WakeSettlement(wake: wake, state: wake.state, reason: wake.stateReason),
      );
      return;
    }
    if (!wakeGone) {
      return;
    }
    final reportId = SubAgentService.unstartedReportIdFor(key);
    if (await _messages.getById(
          workspaceId: ws,
          conversationId: child.id,
          id: reportId,
        ) !=
        null) {
      return;
    }
    await _reportUnstarted(
      ws,
      child,
      parentId,
      reportId,
      '"${child.title}" did not start: its first run never began (the '
      'server restarted before it did). It is idle with its task; send it a '
      'message to start it, or close it.',
    );
  }

  /// A child's newest agent run [last] when it ended for a reason other
  /// than a server stop, or null.
  static AgentRunLog? _lastEndedRun(AgentRunLog? last) =>
      last == null ||
          last.completedAt == null ||
          last.endReason == RunEndReason.serverStopped
      ? null
      : last;

  /// The end of [run] as its [AgentRunSettled] said it.
  static AgentRunSettled _settledOf(AgentRunLog run) => AgentRunSettled(
    role: run.runRole,
    workspaceId: run.workspaceId!,
    spaceId: run.spaceId,
    conversationId: run.conversationId,
    runId: run.id,
    status: run.status,
    endReason: run.endReason ?? RunEndReason.completed,
    costMicros: run.cost.costMicros,
    limitResetsAt: null,
    wakeIds: run.wakeIds,
    requestedByUserId: run.requestedByUserId,
    wakeReason: run.wakeReason,
    occurredAt: run.completedAt ?? run.startedAt,
  );

  /// Whether the conversation [parentId] still receives anything: a root,
  /// or a child that is not closed.
  Future<bool> _parentListens(String workspaceId, String parentId) async {
    final parent = await _conversations.getById(
      workspaceId: workspaceId,
      conversationId: parentId,
    );
    return parent != null &&
        parent.status != ConversationStatus.archived &&
        (!parent.isChild || parent.subAgentState != SubAgentState.stopped);
  }

  static String? _errorOf(
    AgentRunSettled event, {
    required String answer,
    required bool stopped,
  }) {
    if (stopped) {
      return SubAgentRunErrors.stoppedByPerson;
    }
    return switch (event.endReason) {
      RunEndReason.stoppedByUser => SubAgentRunErrors.stoppedByPerson,
      RunEndReason.budget => SubAgentRunErrors.budget,
      RunEndReason.silence => SubAgentRunErrors.silence,
      RunEndReason.usageLimit => SubAgentRunErrors.usageLimit,
      RunEndReason.archived => SubAgentRunErrors.archived,
      RunEndReason.error => SubAgentRunErrors.runFailed,
      RunEndReason.completed || RunEndReason.serverStopped =>
        event.status != RunStatus.completed
            ? SubAgentRunErrors.runFailed
            : answer.isEmpty
            ? SubAgentRunErrors.noOutput
            : null,
    };
  }
}
