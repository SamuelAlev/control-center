import 'dart:async';

import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/messaging_events.dart';
import 'package:cc_domain/core/domain/events/pr_events.dart';
import 'package:cc_domain/core/domain/events/ticketing_events.dart';
import 'package:cc_domain/core/domain/ports/pr_worktree_port.dart';
import 'package:cc_domain/core/domain/ports/repo_workspace_provisioner_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';

/// Garbage-collects isolated repo worktrees when a unit ends.
///
/// Triggers:
/// - ticket marked done ([TicketCompleted]) or won't-do ([TicketCancelled])
///   → tear down the ticket's worktrees + branches;
/// - a conversation is deleted ([SpaceDeleted]) → tear down its
///   worktrees;
/// - a child conversation closed for good → its overlays, once no run of
///   it is live;
/// - a PR is merged, closed or approved by the local user
///   ([PullRequestStatusChanged]) → tear down the ephemeral "open in editor"
///   worktree materialized for that PR.
///
/// A merged PR's own space is not closed here (nothing on the server
/// publishes `PrMerged`); a person archives it.
///
/// Follows the long-lived listener shape of `TicketDispatcher`.
class WorktreeGcListener {
  /// Creates a [WorktreeGcListener].
  WorktreeGcListener({
    required this._eventBus,
    required this._provisioner,
    required this._prWorktrees,
    this._conversations,
    this._runLogs,
  });

  final DomainEventBus _eventBus;
  final RepoWorkspaceProvisionerPort _provisioner;
  final PrWorktreePort _prWorktrees;

  /// Optional: a closed child's overlays go once no run of it is live.
  final ConversationRepository? _conversations;

  /// Optional, with [_conversations]: whether a closed child still runs.
  final AgentRunLogRepository? _runLogs;

  final List<StreamSubscription<dynamic>> _subs = [];

  /// Subscribes to the lifecycle events.
  void start() {
    _subs.add(
      _eventBus.on<TicketCompleted>().listen(
        (e) => _guard(() => _provisioner.releaseTicket(ticketId: e.ticketId)),
      ),
    );
    _subs.add(
      _eventBus.on<TicketCancelled>().listen(
        (e) => _guard(() => _provisioner.releaseTicket(ticketId: e.ticketId)),
      ),
    );
    _subs.add(
      _eventBus.on<SpaceDeleted>().listen((e) {
        // `SpaceDeleted.workspaceId` is required and non-null now, so the
        // cross-workspace fallback this used to take when it was absent
        // (`releaseSpaceAnyWorkspace`, a scan of every workspace file)
        // is unreachable from here. An EMPTY id is still possible from a
        // malformed wire payload, and teardown across every workspace is not
        // the right answer to that either — it is louder than the bug.
        final workspaceId = e.workspaceId;
        if (workspaceId.isEmpty) {
          CcInfraLog.warning(
            'worktree gc: SpaceDeleted for ${e.spaceId} carries an empty '
            'workspace; not tearing down (nothing can be located safely)',
          );
          return;
        }
        _guard(
          () => _provisioner.releaseSpace(
            workspaceId: workspaceId,
            spaceId: e.spaceId,
          ),
        );
      }),
    );
    _subs.add(
      _eventBus.on<AgentRunSettled>().listen((e) {
        final conversationId = e.conversationId;
        if (conversationId != null) {
          _guard(() => _dropClosedOverlays(e.workspaceId, conversationId));
        }
      }),
    );
    // A child closed for good leaves its overlays behind; they go once no
    // run of it is live (its last run's settle, or the close itself).
    _subs.add(
      _eventBus.on<ChildConversationStateChanged>().listen((e) {
        if (e.state == SubAgentState.stopped) {
          _guard(() => _dropClosedOverlays(e.workspaceId, e.conversationId));
        }
      }),
    );
    // Ephemeral "open in editor" PR worktrees: drop them when the PR reaches a
    // terminal state or the local user approves it (the review is done). This
    // is the only path for it: the cleanup pipeline no longer runs on PR
    // events. Carries `repoFullName` + `prNumber` (not the node id).
    _subs.add(
      _eventBus.on<PullRequestStatusChanged>().listen((e) {
        final repoFullName = e.repoFullName;
        final prNumber = e.prNumber;
        if ((e.status == 'merged' ||
                e.status == 'closed' ||
                e.status == 'approved') &&
            repoFullName != null &&
            repoFullName.isNotEmpty &&
            prNumber != null) {
          _guard(
            () => _prWorktrees.release(
              repoFullName: repoFullName,
              prNumber: prNumber,
            ),
          );
        }
      }),
    );
  }

  /// Cancels all subscriptions.
  void dispose() {
    for (final sub in _subs) {
      sub.cancel();
    }
    _subs.clear();
  }

  /// Removes [conversationId]'s overlays when it is a child closed for good
  /// with no run live. Needs [_conversations] and [_runLogs].
  Future<void> _dropClosedOverlays(String ws, String conversationId) async {
    final conversations = _conversations;
    final runLogs = _runLogs;
    if (conversations == null || runLogs == null) {
      return;
    }
    final child = await conversations.getById(
      workspaceId: ws,
      conversationId: conversationId,
    );
    if (child == null ||
        !child.isChild ||
        child.subAgentState != SubAgentState.stopped ||
        (await runLogs.activeByConversation(ws, conversationId)).isNotEmpty) {
      return;
    }
    await _provisioner.removeConversationOverlays(
      workspaceId: ws,
      spaceId: child.spaceId,
      conversationId: conversationId,
    );
  }

  void _guard(Future<void> Function() action) {
    unawaited(
      action().catchError((Object e, StackTrace st) {
        CcInfraLog.warning('worktree GC failed: $e');
      }),
    );
  }
}
