import 'dart:async';

import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/ports/agent_question_port.dart';
import 'package:cc_host/cc_host.dart';

/// Publishes [AgentAwaitingInput] whenever an agent stops to wait on a human,
/// and [AgentInputResolved] when that wait ends.
///
/// Three things park an agent on a person, and each keeps its own state: the
/// approvals registry (every gated action, including the sandbox exec grant
/// and Claude Code's tool hook), the credential-block registry (a run held on
/// a credential that cannot serve it) and the question service (`ask_user`).
/// The registries are watched for entries not seen before (and for entries
/// that left); the question service reports each question through
/// [questionAsked] and [questionClosed]. Either way, one wait is one event —
/// which the notification wire turns into one toast and one bell row — and its
/// end is one more, which marks that row resolved.
class AgentAwaitingInputPublisher {
  /// Creates a publisher onto the event bus.
  AgentAwaitingInputPublisher({
    required this._eventBus,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DomainEventBus _eventBus;
  final DateTime Function() _clock;

  final List<StreamSubscription<Object?>> _subs = [];

  /// Registry entries already announced, by entry id. A null value is an
  /// entry seen but not announced (no workspace to file it under), so its end
  /// is not announced either.
  final Map<String, _Wait?> _approvals = {};
  final Map<String, _Wait?> _credentialBlocks = {};

  /// Questions announced and not yet closed, by question message id.
  final Map<String, _Wait> _questions = {};

  /// Starts watching [confirmations] and, when the credential gate is on,
  /// [credentialBlocks].
  void watch({
    required PendingConfirmationRegistry confirmations,
    PendingCredentialBlockRegistry? credentialBlocks,
  }) {
    _subs.add(confirmations.pending.listen(_onApprovals));
    if (credentialBlocks != null) {
      _subs.add(credentialBlocks.blocked.listen(_onCredentialBlocks));
    }
  }

  /// Reports a question an agent just posted as [messageId].
  void questionAsked(AgentQuestionRequest request, String messageId) {
    _questions[messageId] = _publish(
      workspaceId: request.workspaceId,
      waitId: messageId,
      kind: AgentInputKind.question,
      summary: request.question,
      spaceId: request.spaceId,
      conversationId: request.conversationId,
      agentName: request.askedByName,
      runId: request.runId,
    );
  }

  /// Reports that the question posted as [messageId] closed: answered, timed
  /// out or abandoned by the agent that asked it.
  void questionClosed(String messageId) {
    final wait = _questions.remove(messageId);
    if (wait != null) {
      _resolve(wait);
    }
  }

  void _onApprovals(List<PendingConfirmation> pending) {
    final current = <String>{};
    for (final entry in pending) {
      current.add(entry.id);
      if (_approvals.containsKey(entry.id)) {
        continue;
      }
      final request = entry.request;
      final workspaceId = request.workspaceId;
      if (workspaceId == null || workspaceId.isEmpty) {
        // Single-user hosts without identity wiring: no workspace to file the
        // notification under, and the approval card is the only surface.
        _approvals[entry.id] = null;
        continue;
      }
      _approvals[entry.id] = _publish(
        workspaceId: workspaceId,
        waitId: entry.id,
        kind: AgentInputKind.approval,
        summary: request.title,
        spaceId: request.spaceId,
        // The run and its conversation, when the producer knows them: an
        // agent that asked this run for work hears it is waiting on a
        // person, and the notification opens the conversation that asked.
        conversationId: request.conversationId,
        runId: request.runId,
      );
    }
    _resolveGone(_approvals, current);
  }

  void _onCredentialBlocks(List<PendingCredentialBlock> blocked) {
    final current = <String>{};
    for (final entry in blocked) {
      current.add(entry.id);
      if (_credentialBlocks.containsKey(entry.id)) {
        continue;
      }
      final request = entry.request;
      final workspaceId = request.workspaceId;
      if (workspaceId == null || workspaceId.isEmpty) {
        _credentialBlocks[entry.id] = null;
        continue;
      }
      _credentialBlocks[entry.id] = _publish(
        workspaceId: workspaceId,
        waitId: entry.id,
        kind: AgentInputKind.credential,
        summary: request.detail,
        spaceId: request.spaceId,
        conversationId: request.conversationId,
        agentName: request.agentName,
      );
    }
    _resolveGone(_credentialBlocks, current);
  }

  /// Announces the end of every wait in [seen] that is no longer [current],
  /// and forgets it, so the map stays the size of what is pending.
  void _resolveGone(Map<String, _Wait?> seen, Set<String> current) {
    final gone = [
      for (final id in seen.keys)
        if (!current.contains(id)) id,
    ];
    for (final id in gone) {
      final wait = seen.remove(id);
      if (wait != null) {
        _resolve(wait);
      }
    }
  }

  void _resolve(_Wait wait) {
    final occurredAt = _clock().toUtc();
    // After the announcement itself: the end of a wait must never reach the
    // feed before its start.
    unawaited(
      wait.announced.then((_) {
        try {
          _eventBus.publish(
            AgentInputResolved(
              workspaceId: wait.workspaceId,
              waitId: wait.waitId,
              occurredAt: occurredAt,
            ),
          );
        } on StateError {
          // The bus closed first (server shutdown).
        }
      }),
    );
  }

  _Wait _publish({
    required String workspaceId,
    required String waitId,
    required AgentInputKind kind,
    required String summary,
    String? spaceId,
    String? conversationId,
    String? agentName,
    String? runId,
  }) {
    final occurredAt = _clock().toUtc();
    final announced = () async {
      try {
        _eventBus.publish(
          AgentAwaitingInput(
            workspaceId: workspaceId,
            waitId: waitId,
            kind: kind,
            summary: summary,
            spaceId: (spaceId == null || spaceId.isEmpty) ? null : spaceId,
            conversationId: conversationId,
            agentName: agentName,
            runId: runId,
            occurredAt: occurredAt,
          ),
        );
      } on StateError {
        // The bus closed (server shutdown).
      }
    }();
    return (
      workspaceId: workspaceId,
      waitId: waitId,
      announced: announced,
      runId: runId,
      conversationId: conversationId,
      spaceId: spaceId,
    );
  }

  /// Whether a wait announced and not yet ended holds the run [runId] of
  /// [conversationId] (in [spaceId]): what `agent_activity` reports as
  /// `waiting_on_person`.
  ///
  /// A wait that names its run (a question, an approval with a run) matches
  /// that run only. One that does not matches its conversation, or else its
  /// space, when it names one of those; a wait that names neither holds no
  /// run.
  bool holdsRun({
    required String workspaceId,
    required String runId,
    String? conversationId,
    String? spaceId,
  }) {
    bool holds(_Wait wait) {
      if (wait.workspaceId != workspaceId) {
        return false;
      }
      final waitRun = wait.runId;
      if (waitRun != null && waitRun.isNotEmpty) {
        return waitRun == runId;
      }
      final waitConversation = wait.conversationId;
      if (waitConversation != null && waitConversation.isNotEmpty) {
        return waitConversation == conversationId;
      }
      final waitSpace = wait.spaceId;
      if (waitSpace != null && waitSpace.isNotEmpty) {
        return waitSpace == spaceId;
      }
      return false;
    }

    return [
      ..._approvals.values.nonNulls,
      ..._credentialBlocks.values.nonNulls,
      ..._questions.values,
    ].any(holds);
  }

  /// Stops watching.
  Future<void> dispose() async {
    await Future.wait(_subs.map((s) => s.cancel()));
    _subs.clear();
  }
}

/// One announced wait: enough to announce its end, once its start is out,
/// and to say which run it holds ([AgentAwaitingInputPublisher.holdsRun]).
typedef _Wait = ({
  String workspaceId,
  String waitId,
  Future<void> announced,
  String? runId,
  String? conversationId,
  String? spaceId,
});
