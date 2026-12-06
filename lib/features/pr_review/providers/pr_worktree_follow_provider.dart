import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/messaging/providers/worktree_file_ops_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_worktree_search_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Which PR worktree a [PrWorktreeFollower] keeps at the PR head.
typedef PrWorktreeFollowKey = ({
  String workspaceId,
  String spaceId,
  String repoId,
});

/// How the last pull of a PR worktree to its head ended.
enum PrWorktreeFollowOutcome {
  /// The tree is at the head: it moved there, or already was.
  current,

  /// Uncommitted edits kept the tree where it was.
  dirty,

  /// The pull did not happen (no worktree yet, no sign-in, a refusal).
  failed,
}

/// Where a PR worktree stands against the head the diff shows.
class PrWorktreeFollowState {
  /// Creates a [PrWorktreeFollowState].
  const PrWorktreeFollowState({
    this.headSha,
    this.syncing = false,
    this.outcome,
  });

  /// The head last asked for, or null before the first pull.
  final String? headSha;

  /// Whether a pull is in flight.
  final bool syncing;

  /// How the pull for [headSha] ended; null while it runs.
  final PrWorktreeFollowOutcome? outcome;
}

/// Keeps a PR space's worktree at the head its diff shows.
///
/// The worktree is checked out when the space is provisioned and the server
/// never moves it on its own, while the diff follows every push: "search in
/// files" then looked for the new commits' files in the old tree and found
/// nothing. [follow] pulls the tree whenever the diff has moved to a head it
/// has not pulled yet, so the two stay on the same commit.
///
/// The pull is the same `worktree.syncToPrHead` the Source control button
/// makes: it leaves a tree with uncommitted edits alone, and one already at
/// the head untouched.
class PrWorktreeFollower extends Notifier<PrWorktreeFollowState> {
  /// Creates a [PrWorktreeFollower] for [key].
  PrWorktreeFollower(this.key);

  /// The worktree this follower pulls.
  final PrWorktreeFollowKey key;

  @override
  PrWorktreeFollowState build() => const PrWorktreeFollowState();

  /// Pulls the worktree to the PR head, once per [headSha].
  ///
  /// Never throws: a pull that could not run ends as
  /// [PrWorktreeFollowOutcome.failed] and waits for the next head.
  Future<void> follow(String headSha) async {
    if (headSha.isEmpty || state.headSha == headSha) {
      return;
    }
    state = PrWorktreeFollowState(headSha: headSha, syncing: true);
    PrWorktreeFollowOutcome outcome;
    var moved = false;
    try {
      final res = await syncWorktreeToPrHead(
        ref.read(rpcClientProvider),
        workspaceId: key.workspaceId,
        spaceId: key.spaceId,
        repoId: key.repoId,
      );
      if (res == null) {
        outcome = PrWorktreeFollowOutcome.failed;
      } else if (res.dirty) {
        outcome = PrWorktreeFollowOutcome.dirty;
      } else if (res.synced || res.upToDate) {
        outcome = PrWorktreeFollowOutcome.current;
        moved = res.synced;
      } else {
        outcome = PrWorktreeFollowOutcome.failed;
      }
    } on Object {
      // Nobody asked for this pull, so a missing sign-in or a refusal is not
      // theirs to answer here; the Source control button says why.
      outcome = PrWorktreeFollowOutcome.failed;
    }
    if (!ref.mounted) {
      return;
    }
    if (moved) {
      // Results of the old tree: every open query runs again on the new one.
      ref.invalidate(prWorktreeSearchProvider);
    }
    if (state.headSha == headSha) {
      // Otherwise a newer head took over while this one was in flight.
      state = PrWorktreeFollowState(headSha: headSha, outcome: outcome);
    }
  }
}

/// Per-worktree [PrWorktreeFollower]; lives while the PR's diff is open.
final prWorktreeFollowProvider = NotifierProvider.family
    .autoDispose<
      PrWorktreeFollower,
      PrWorktreeFollowState,
      PrWorktreeFollowKey
    >(PrWorktreeFollower.new);
