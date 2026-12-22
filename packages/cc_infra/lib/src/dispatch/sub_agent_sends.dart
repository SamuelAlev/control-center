part of 'sub_agent_service.dart';

/// The messages between the agents of a tree: a send, its delivery, an
/// `agent_wait` and the caller's list of children.
extension _SubAgentSends on SubAgentService {
  Future<AgentSendReceipt> _send(
    AgentCaller caller, {
    required String to,
    required String body,
    required AgentMessageKind kind,
    required String? replyTo,
  }) async {
    final ws = caller.workspaceId;
    final self = await _callerConversation(caller);
    final recipients = await _recipients(self, to.trim());
    final root = await _rootOf(self);
    // Checked and recorded alone in the tree, so overlapping sends cannot
    // all pass one limit.
    final since = kind == AgentMessageKind.answer
        ? null
        : await _turnStart(ws, root);
    final rows = await _inTree(ws, root, () async {
      final now = _clock();
      final tree = await _conversations.treeOf(
        workspaceId: ws,
        rootConversationId: root,
      );
      final recent = await _messages.listForConversations(
        workspaceId: ws,
        conversationIds: [for (final c in tree) c.id],
        since: now.toUtc().subtract(_limits.pairWindow),
      );
      final question = replyTo == null
          ? null
          : await _messages.getById(
              workspaceId: ws,
              conversationId: self.id,
              id: replyTo,
            );
      final messages = [
        ...recent,
        if (question != null && !recent.any((m) => m.id == question.id))
          question,
      ];
      for (final (conversation, label) in recipients) {
        // The state as it is now, not as it was before the lock.
        final current =
            tree.where((c) => c.id == conversation.id).firstOrNull ??
            conversation;
        final refusal = _limits.checkMessage(
          from: self,
          to: current,
          toLabel: label,
          kind: kind,
          body: body,
          replyTo: replyTo,
          messages: messages,
          now: now,
        );
        if (refusal != null) {
          throw AgentBusRefusedException(refusal.message, kind: refusal.kind);
        }
      }
      // A broadcast counts once per recipient; an answer is never refused
      // (its asker waits on it).
      if (kind != AgentMessageKind.answer) {
        await _refuseOverCeiling(
          ws,
          root,
          since: since,
          adding: recipients.length,
        );
      }
      // One row per recipient: each has its own delivery.
      final rows = [
        for (final (conversation, _) in recipients)
          AgentMessage(
            id: _newId(),
            workspaceId: ws,
            fromConversationId: self.id,
            toConversationId: conversation.id,
            kind: kind,
            body: body,
            replyTo: replyTo,
            requestedByUserId: caller.requestedByUserId,
            createdAt: now,
          ),
      ];
      // A question takes one answer, closed on its row with the answer's
      // insert: the ceiling exemption above rests on it.
      for (final row in rows) {
        SubAgentService._stillLocked();
        if (row.kind != AgentMessageKind.answer) {
          await _messages.insert(row);
        } else if (!await _messages.insertAnswer(row)) {
          throw const AgentBusRefusedException(
            'That question already has its answer: a question takes one.',
            kind: AgentBusRefusal.answeredKind,
          );
        }
      }
      return rows;
    });
    final deliveries = <String, AgentDelivery>{};
    final waitingFor = <String, String>{};
    for (final (index, row) in rows.indexed) {
      final (recipient, label) = recipients[index];
      await _postFeedRow(recipient.spaceId, row);
      final delivery = await _deliver(
        row,
        recipient.spaceId,
        // How the recipient addresses the sender: a parent by the child's
        // title, a child its parent as `parent`.
        sourceAddress: row.toConversationId == self.parentConversationId
            ? self.title
            : SubAgentService.parentAddress,
        sourceRunId: caller.runId,
      );
      // By the name the sender addressed it by: a model is never handed a
      // conversation id.
      if (delivery != null) {
        deliveries[label] = delivery.$1;
        if (delivery.$2 case final kind?) {
          waitingFor[label] = kind;
        }
      }
    }
    return AgentSendReceipt(
      messages: rows,
      deliveries: deliveries,
      waitingFor: waitingFor,
    );
  }

  /// The conversations [to] names for [self], each with the label the
  /// sender used: its parent (`parent`), every open child (`all`) or one
  /// child by title. A conversation reaches its parent and its own children
  /// only.
  Future<List<(Conversation, String)>> _recipients(
    Conversation self,
    String to,
  ) async {
    final ws = self.workspaceId!;
    final address = AgentBusLimits.titleKey(to);
    if (address == SubAgentService.parentAddress) {
      final parentId = self.parentConversationId;
      final parent = parentId == null
          ? null
          : await _conversations.getById(
              workspaceId: ws,
              conversationId: parentId,
            );
      if (parent == null) {
        throw const AgentBusRefusedException(
          'This conversation has no parent: it is a root. Address one of '
          'your child conversations by its title.',
          kind: AgentBusRefusal.unknownTitleKind,
        );
      }
      return [(parent, SubAgentService.parentAddress)];
    }
    if (address == SubAgentService.allAddress) {
      final open = [
        for (final child in await _conversations.childrenOf(
          workspaceId: ws,
          parentConversationId: self.id,
        ))
          if (child.subAgentState != SubAgentState.stopped)
            (child, child.title),
      ];
      if (open.isEmpty) {
        throw const AgentBusRefusedException(
          'Nobody would receive it: this conversation has no child '
          'conversations that are not closed.',
          kind: AgentBusRefusal.unknownTitleKind,
        );
      }
      return open;
    }
    final child = await _childTitled(self, to);
    if (child == null) {
      throw _unknownTitle(to);
    }
    return [(child, child.title)];
  }

  /// Delivers [message] to its recipient (see the class doc), with the
  /// waiting kind of an [AgentDelivery.waiting]. Null for a progress note no
  /// wait took, or a message whose wake was skipped: it stays unread until a
  /// wait reads it.
  Future<(AgentDelivery, String?)?> _deliver(
    AgentMessage message,
    String spaceId, {
    required String sourceAddress,
    required String? sourceRunId,
  }) async {
    Future<(AgentDelivery, String?)?> wake() => _wakeFor(
      message,
      spaceId,
      sourceAddress: sourceAddress,
      sourceRunId: sourceRunId,
    );
    final handed = _waits.handTo(
      SubAgentService._key(message.workspaceId, message.toConversationId),
      AgentWaitResult(
        end: AgentWaitEnd.message,
        messages: [message],
        settled: const [],
      ),
      delivered: () => _markDelivered(message),
      unread: () async {
        await wake();
      },
    );
    if (handed) {
      return (AgentDelivery.consumed, null);
    }
    return wake();
  }

  /// Wakes the recipient of [message] with it (not a progress note, which
  /// never starts a run). Null when no wake carries it.
  ///
  /// The message is marked delivered only when a run takes its wake
  /// ([SubAgentService.onWakeSettled]): a wake that waits, is held or later
  /// expires leaves it unread, for a wait or the list's count.
  Future<(AgentDelivery, String?)?> _wakeFor(
    AgentMessage message,
    String spaceId, {
    required String sourceAddress,
    required String? sourceRunId,
  }) async {
    if (message.kind == AgentMessageKind.progress) {
      return null;
    }
    final receipt = await _wakeQueue().enqueueAndDeliver(
      agentMessageWake(
        id: _newId(),
        message: message,
        sourceAddress: sourceAddress,
        spaceId: spaceId,
        now: _clock(),
        sourceRunId: sourceRunId,
      ),
    );
    return switch (receipt) {
      // No run will read it (the recipient cannot be started), or its wake
      // exists already.
      WakeSkipped() || WakeDuplicate() => null,
      WakePushed() => (AgentDelivery.injected, null),
      WakeStarted() => (AgentDelivery.woken, null),
      // Its parent runs its maximum of children: the wake waits for a slot.
      WakeWaiting(kind: SubAgentService.spawnQueuedReason) => (
        AgentDelivery.queued,
        null,
      ),
      // Held after a person's stop: nothing runs until a person resumes the
      // recipient.
      WakeWaiting(kind: SubAgentService.heldKind) => (AgentDelivery.held, null),
      WakeWaiting(:final kind)
          when SubAgentService.startingKinds.contains(kind) =>
        (AgentDelivery.woken, null),
      // Budget, take-over, a rate cap, a guard: it waits, and may expire.
      WakeWaiting(:final kind) => (AgentDelivery.waiting, kind),
    };
  }

  Future<AgentWaitResult> _wait(
    AgentCaller caller, {
    required List<String>? titles,
    required Duration timeout,
  }) async {
    final ws = caller.workspaceId;
    final self = await _callerConversation(caller);
    final children = await _conversations.childrenOf(
      workspaceId: ws,
      parentConversationId: self.id,
    );
    // `parent` is no child: naming it waits for its message.
    final awaited = <String>{};
    if (titles == null) {
      awaited.addAll([for (final c in children) c.id]);
    } else {
      for (final title in titles) {
        if (AgentBusLimits.titleKey(title) == SubAgentService.parentAddress) {
          continue;
        }
        final child = children
            .where((c) => AgentBusLimits.titled(c, title))
            .firstOrNull;
        if (child == null) {
          throw _unknownTitle(title);
        }
        awaited.add(child.id);
      }
    }
    final pending = await _messages.undeliveredFor(
      workspaceId: ws,
      toConversationId: self.id,
    );
    if (pending.isNotEmpty) {
      await _messages.markDelivered(
        workspaceId: ws,
        ids: [for (final m in pending) m.id],
        at: _clock(),
      );
      // A held wake that would carry one of them again goes.
      for (final m in pending) {
        await _wakeQueue().cancelWhere(
          ws,
          agentMessageId: m.id,
          conversationId: self.id,
          reason: SubAgentService.readByWaitReason,
        );
      }
      return AgentWaitResult(
        end: AgentWaitEnd.message,
        messages: pending,
        settled: const [],
      );
    }
    final unsettled = await _unsettled(ws, children, awaited);
    final held = await _held(ws, children, awaited, unsettled);
    final settled = [
      for (final c in children)
        if (awaited.contains(c.id) &&
            !unsettled.contains(c.id) &&
            !held.any((h) => h.id == c.id))
          c,
    ];
    // With no child to wait for, only a message ends the wait. A child a
    // person's stop holds is no answer: it is reported apart, and the wait
    // does not block on it (nothing of it runs until a person resumes it).
    if (settled.isNotEmpty && titles != null ||
        awaited.isNotEmpty && unsettled.isEmpty) {
      return AgentWaitResult(
        end: settled.isEmpty && held.isNotEmpty
            ? AgentWaitEnd.held
            : AgentWaitEnd.settled,
        messages: const [],
        settled: settled,
        held: held,
      );
    }
    final bounded = timeout <= Duration.zero
        ? Duration.zero
        : (timeout > maxWait ? maxWait : timeout);
    final key = SubAgentService._key(ws, self.id);
    final waiter = _waits.open(key, caller.runId, awaited);
    final timer = Timer(bounded, () => _waits.expire(key, waiter));
    try {
      // A child that settled between the reads above and the wait's opening
      // found no wait: its end woke the caller instead, and the wait ends on
      // the children as they read now.
      final now = await _conversations.childrenOf(
        workspaceId: ws,
        parentConversationId: self.id,
      );
      final stillUnsettled = await _unsettled(ws, now, awaited);
      final heldSince = await _held(ws, now, awaited, stillUnsettled);
      final settledSince = [
        for (final c in now)
          if (unsettled.contains(c.id) &&
              !stillUnsettled.contains(c.id) &&
              !heldSince.any((h) => h.id == c.id))
            c,
      ];
      if (settledSince.isNotEmpty &&
          (titles != null || stillUnsettled.isEmpty)) {
        _waits.release(key, waiter);
        waiter.finish(
          AgentWaitResult(
            end: AgentWaitEnd.settled,
            messages: const [],
            settled: settledSince,
          ),
        );
      }
      final result = await waiter.result;
      await waiter.settle(
        runLive:
            !_waits.hasEnded(caller.runId) &&
            (_runLive?.call(caller.conversationId, caller.runId) ?? true),
      );
      return result;
    } finally {
      timer.cancel();
      _waits.release(key, waiter);
    }
  }

  /// The ids among [awaited] of [children] that have not settled: running,
  /// queued, or idle with a wake that may still start a run (a message sent
  /// to it that no run has taken yet, waiting or due). A held wake is not
  /// one ([_held]).
  Future<Set<String>> _unsettled(
    String workspaceId,
    List<Conversation> children,
    Set<String> awaited,
  ) async => {
    for (final c in children)
      if (awaited.contains(c.id) &&
          (c.subAgentState == SubAgentState.running ||
              c.subAgentState == SubAgentState.queued ||
              c.subAgentState == SubAgentState.idle &&
                  await _wakeQueue().hasOpenFor(
                    workspaceId,
                    c.id,
                    RunRole.agent,
                  )))
        c.id,
  };

  /// The children among [awaited] of [children], not in [unsettled], whose
  /// agent wakes a person's stop holds: they neither run nor settled.
  Future<List<Conversation>> _held(
    String workspaceId,
    List<Conversation> children,
    Set<String> awaited,
    Set<String> unsettled,
  ) async => [
    for (final c in children)
      if (awaited.contains(c.id) &&
          !unsettled.contains(c.id) &&
          c.subAgentState != SubAgentState.stopped &&
          await _wakeQueue().hasHeldFor(workspaceId, c.id, RunRole.agent))
        c,
  ];

  Future<List<AgentRosterEntry>> _list({
    required String workspaceId,
    required String conversationId,
  }) async {
    final ws = workspaceId;
    final self = await _conversations.getById(
      workspaceId: ws,
      conversationId: conversationId,
    );
    if (self == null) {
      return const [];
    }
    final root = await _rootOf(self);
    final tree = await _conversations.treeOf(
      workspaceId: ws,
      rootConversationId: root,
    );
    final unread = await _messages.undeliveredFor(
      workspaceId: ws,
      toConversationId: self.id,
    );
    final own = <String, int>{};
    final last = <String, AgentRunLog>{};
    for (final c in tree) {
      if (c.id == self.id || !c.isChild) {
        continue;
      }
      for (final run in await _runLogs.watchByConversation(ws, c.id).first) {
        own[c.id] = (own[c.id] ?? 0) + run.cost.costMicros;
        final seen = last[c.id];
        if (run.runRole == RunRole.agent &&
            (seen == null || run.startedAt.isAfter(seen.startedAt))) {
          last[c.id] = run;
        }
      }
    }
    int costOf(String id, Set<String> visiting) {
      if (!visiting.add(id)) {
        return 0;
      }
      var total = own[id] ?? 0;
      for (final c in tree) {
        if (c.parentConversationId == id) {
          total += costOf(c.id, visiting);
        }
      }
      return total;
    }

    return [
      for (final child in tree)
        if (child.parentConversationId == self.id)
          AgentRosterEntry(
            child: child,
            unread: unread
                .where((m) => m.fromConversationId == child.id)
                .length,
            costMicros: costOf(child.id, {}),
            lastRunId: last[child.id]?.id,
          ),
    ];
  }
}
