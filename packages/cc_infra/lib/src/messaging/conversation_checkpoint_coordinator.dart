import 'package:cc_domain/core/domain/ports/git_snapshot_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_infra/src/git/process_git_snapshot_adapter.dart';
import 'package:cc_infra/src/messaging/conversation_checkpoint_service.dart';

/// The working directory the turn of [messageId] in [spaceId] ran in (and
/// was snapshotted in): the overlay of the agent of the message's
/// conversation. Null when it has none on this host.
typedef RevertWorktreeOf =
    Future<String?> Function(
      String workspaceId,
      String spaceId,
      String messageId,
    );

/// Host-side glue that makes a conversation revert/unrevert (undo/redo)
/// self-contained: it resolves the reverted turn's worktree
/// ([RevertWorktreeOf]) and runs the
/// [ConversationCheckpointService] so the revert rolls back BOTH the transcript
/// and — when the host owns the checkout and the turn carries a git snapshot —
/// the worktree filesystem.
///
/// Lives here (not in the catalog) so every host that owns the messaging DB +
/// the agent checkouts (the spawned cc_server and the desktop's self-serve
/// in-process host) wires the SAME behaviour from one tested place. The worktree
/// path must be the one dispatch captures snapshots in, so restore targets the
/// same git object store the snapshot was written into.
class ConversationCheckpointCoordinator {
  /// Creates a [ConversationCheckpointCoordinator].
  ///
  /// [git] defaults to the process `git` adapter (the only snapshot backend);
  /// inject a fake in tests.
  ConversationCheckpointCoordinator({
    required MessagingRepository messaging,
    required this._worktreeOf,
    GitSnapshotPort git = const ProcessGitSnapshotAdapter(),
  }) : _service = ConversationCheckpointService(repo: messaging, git: git);

  final RevertWorktreeOf _worktreeOf;
  final ConversationCheckpointService _service;

  /// Reverts [spaceId] to [messageId] (undo) within [workspaceId]. Resolves
  /// the turn's worktree so the filesystem is rolled back too; a turn with no
  /// worktree on this host degrades to a transcript-only revert (the service
  /// swallows a failed git restore).
  Future<RevertOutcome> revertTo({
    required String workspaceId,
    required String spaceId,
    required String messageId,
    bool inclusive = false,
  }) async {
    final worktreePath = await _worktreeOf(workspaceId, spaceId, messageId);
    return _service.revertTo(
      workspaceId: workspaceId,
      spaceId: spaceId,
      messageId: messageId,
      worktreePath: worktreePath,
      inclusive: inclusive,
    );
  }

  /// Undoes the most-recent revert (redo) in [workspaceId] — conversation-only,
  /// the filesystem is not re-applied.
  Future<RevertOutcome> unrevert({
    required String workspaceId,
    required String spaceId,
  }) => _service.unrevert(workspaceId: workspaceId, spaceId: spaceId);
}
