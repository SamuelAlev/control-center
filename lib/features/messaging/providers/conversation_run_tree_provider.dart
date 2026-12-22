import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/agents/domain/value_objects/agent_live_state.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/active_runs_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A node in a conversation's live run tree: one run plus the lane subagent
/// runs it started (linked via [AgentRunLog.parentRunId]).
///
/// The roots are the conversation's current run per [RunRole] (its agent,
/// then a checker while one works); the children are the lane's own
/// subagents of that run, at any depth. Terminal children remain in the raw
/// run-log stream for history but leave this tree immediately. A child
/// conversation's runs are never here: they are in that conversation.
class RunTreeNode {
  /// Creates a [RunTreeNode].
  const RunTreeNode({
    required this.runId,
    required this.runRole,
    required this.label,
    required this.status,
    required this.turnCount,
    required this.children,
    this.retryAttempt = 0,
    this.startedAt,
  });

  /// The run-log id.
  final String runId;

  /// Whether the run is the conversation's agent or its checker.
  final RunRole runRole;

  /// Display label: the run's summary, or EMPTY when it has produced none
  /// yet (always empty for a root, which the panel labels itself).
  ///
  /// Empty rather than a placeholder because the placeholder is localized and a
  /// provider has no `BuildContext`; the panel composes it from [retryAttempt]
  /// and [startedAt].
  final String label;

  /// Attempt number from the run's own retry metadata, 0 when it is not a
  /// tracked retry. Note a chat-driven "try again" is a fresh dispatch and
  /// leaves this at 0; only an in-place retry (the heartbeat recovery service
  /// bumping an existing row) sets it.
  final int retryAttempt;

  /// When the run started. Feeds the fallback label's time; null for rows that
  /// do not stand for a single run.
  final DateTime? startedAt;

  /// Derived live status.
  final AgentLiveState status;

  /// A rough activity count shown as `+N` (currently the child count; a proxy
  /// for how much work the run has done).
  final int turnCount;

  /// Subagent runs spawned by this run.
  final List<RunTreeNode> children;
}

/// Derives a single run's live status from its log row.
///
/// Public so a run-scoped surface (an activity tab's header) reports the same
/// state the run tree's dot does. Deliberately not `deriveAgentLiveState`, which
/// answers "what is this AGENT doing" for the roster and collapses a finished run
/// into a neutral `idle`. Here each state is the run's own outcome, so the dot can
/// read accent while working, grey while queued, green when it succeeded and red
/// when it failed.
AgentLiveState runLiveState(AgentRunLog run) => _statusOf(run);

AgentLiveState _statusOf(AgentRunLog run) {
  // Blocked outranks the raw status: "waiting on a gate" is what the operator
  // needs to see, whether the row still says pending or running.
  if (run.liveness == RunLiveness.blocked &&
      (run.status == RunStatus.running || run.status == RunStatus.pending)) {
    return AgentLiveState.blocked;
  }
  switch (run.status) {
    case RunStatus.pending:
      return AgentLiveState.queued;
    case RunStatus.running:
      return AgentLiveState.running;
    case RunStatus.error:
      return AgentLiveState.failed;
    case RunStatus.completed:
      return AgentLiveState.succeeded;
  }
}

/// The run's summary-derived row label, or empty when it has none yet.
///
/// Returns empty rather than a placeholder: the panel composes the fallback
/// from the run's start time and retry attempt.
String _labelFor(AgentRunLog run) {
  final summary = run.summary?.trim();
  if (summary == null || summary.isEmpty) {
    return '';
  }
  // Keep it short for the tree row.
  return summary.length <= 60 ? summary : '${summary.substring(0, 59)}…';
}

/// Whether [candidate] is a later dispatch of the same role than [best] —
/// the "current run" rule behind a role's single row.
///
/// A real top-level run always outranks a promoted orphan (a subagent whose
/// parent row is missing from this conversation): the orphan is a fallback row,
/// not a dispatch and letting a newer orphan win would blank the live main run's
/// entire subtree.
///
/// Among rows of the same kind the later [AgentRunLog.startedAt] wins and a TIE
/// goes to the later arrival: `startedAt` persists at second resolution, so two
/// dispatches inside one second compare equal and the conversation stream is
/// ordered ascending — which makes the later arrival the later dispatch.
bool _supersedes(AgentRunLog candidate, AgentRunLog best) {
  final candidateIsTopLevel = candidate.parentRunId == null;
  if (candidateIsTopLevel != (best.parentRunId == null)) {
    return candidateIsTopLevel;
  }
  return !candidate.startedAt.isBefore(best.startedAt);
}

bool _isTerminal(AgentRunLog run) =>
    run.status == RunStatus.completed || run.status == RunStatus.error;

List<RunTreeNode> _buildTree(List<AgentRunLog> logs) {
  final byParent = <String?, List<AgentRunLog>>{};
  for (final l in logs) {
    byParent.putIfAbsent(l.parentRunId, () => []).add(l);
  }

  // Finished children leave the panel, not history. If a nested background
  // child is still active, keep it under the nearest visible ancestor.
  void addSub(AgentRunLog run, List<RunTreeNode> nodes) {
    if (_isTerminal(run)) {
      for (final child in byParent[run.id] ?? const <AgentRunLog>[]) {
        addSub(child, nodes);
      }
      return;
    }
    final children = <RunTreeNode>[];
    for (final child in byParent[run.id] ?? const <AgentRunLog>[]) {
      addSub(child, children);
    }
    nodes.add(
      RunTreeNode(
        runId: run.id,
        runRole: run.runRole,
        label: _labelFor(run),
        status: _statusOf(run),
        retryAttempt: run.retry.attempt,
        startedAt: run.startedAt,
        turnCount: children.length,
        children: children,
      ),
    );
  }

  final byId = {for (final l in logs) l.id: l};

  // Roots = runs whose parent is not in this set (top-level runs with a null
  // parent, orphaned children). Computed over the FULL log set on purpose:
  // superseded runs are dropped from the roots below, never from `logs`, so
  // their own subagents read as "parent present, just not rendered" instead
  // of being promoted.
  final roots = [
    for (final l in logs)
      if (l.parentRunId == null || byId[l.parentRunId] == null) l,
  ];

  final currentByRole = <RunRole, AgentRunLog>{};
  for (final run in roots) {
    final best = currentByRole[run.runRole];
    if (best == null || _supersedes(run, best)) {
      currentByRole[run.runRole] = run;
    }
  }

  // The agent's row first, then the checker's while it works: a finished
  // check is history, not someone working here.
  return [
    for (final role in RunRole.values)
      if (currentByRole[role] case final run?
          when role == RunRole.agent || !_isTerminal(run))
        () {
          final children = <RunTreeNode>[];
          for (final child in byParent[run.id] ?? const <AgentRunLog>[]) {
            addSub(child, children);
          }
          return RunTreeNode(
            runId: run.id,
            runRole: role,
            label: '',
            status: _statusOf(run),
            startedAt: run.startedAt,
            turnCount: children.length,
            children: children,
          );
        }(),
  ];
}

/// The conversation's raw run-log stream — the single subscription the
/// Agents panel and the conversation's run history derive from.
final conversationRunLogsProvider = StreamProvider.autoDispose
    .family<List<AgentRunLog>, ConversationRunsKey>((ref, key) {
      return ref
          .watch(agentRunLogRepositoryProvider)
          .watchByConversation(key.workspaceId, key.conversationId);
    });

/// The SPACE's raw run-log stream — every conversation in it, threads
/// included. A run-scoped surface that knows its space but not its
/// conversation (a run's activity tab) reads its row from here.
final spaceRunLogsProvider = StreamProvider.autoDispose
    .family<List<AgentRunLog>, SpaceRunsKey>((ref, key) {
      return ref
          .watch(agentRunLogRepositoryProvider)
          .watchBySpace(key.workspaceId, key.spaceId);
    });

/// The live run tree of a conversation: its agent's current run (and a
/// working checker's) with the lane's own subagent runs nested under it, for
/// the Agents panel.
final conversationRunTreeProvider = Provider.autoDispose
    .family<AsyncValue<List<RunTreeNode>>, ConversationRunsKey>((ref, key) {
      return ref.watch(conversationRunLogsProvider(key)).whenData(_buildTree);
    });
