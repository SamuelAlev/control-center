import 'dart:async';

import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/environments/providers/environment_pr_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_worktree_follow_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pulls the PR's worktree to the head the diff under [child] shows.
///
/// Rides the diff: it pulls when the diff opens and after each refresh (the
/// "new changes" chip, the automatic one on returning to the tab, a live
/// update), so "search in files" and the file tabs read the commit on screen.
/// While the diff is still behind a push ([diffIsCurrent] false) the tree
/// stays behind with it.
///
/// It only follows a worktree the PR already has
/// ([existingPrSpaceIdProvider]): reading a diff never provisions one. A tree
/// with uncommitted edits is left alone and says so once per head.
class PrWorktreeHeadFollow extends ConsumerStatefulWidget {
  /// Creates a [PrWorktreeHeadFollow].
  const PrWorktreeHeadFollow({
    super.key,
    required this.pr,
    required this.diffIsCurrent,
    required this.child,
  });

  /// The pull request whose worktree follows.
  final PullRequest pr;

  /// Whether the diff on screen is at [pr]'s head: visible, with no pending
  /// update and no refresh in flight.
  final bool diffIsCurrent;

  /// The diff surface.
  final Widget child;

  @override
  ConsumerState<PrWorktreeHeadFollow> createState() =>
      _PrWorktreeHeadFollowState();
}

class _PrWorktreeHeadFollowState extends ConsumerState<PrWorktreeHeadFollow> {
  /// The (worktree, head) pair a pull was last scheduled for, so a rebuild
  /// does not schedule it again.
  (PrWorktreeFollowKey, String)? _scheduled;

  void _follow(PrWorktreeFollowKey key, String headSha) {
    final request = (key, headSha);
    if (_scheduled == request) {
      return;
    }
    _scheduled = request;
    // After the frame: a notifier may not change during build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(
          ref.read(prWorktreeFollowProvider(key).notifier).follow(headSha),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final repoId = prRepoIdFor(ref, widget.pr);
    final spaceId = ref
        .watch(existingPrSpaceIdProvider(PrSpaceKey.of(widget.pr)))
        .value;
    if (workspaceId != null && repoId != null && spaceId != null) {
      final key = (workspaceId: workspaceId, spaceId: spaceId, repoId: repoId);
      // Also keeps the follower (and the heads it has pulled) alive.
      ref.listen(prWorktreeFollowProvider(key), (previous, next) {
        if (next.outcome == PrWorktreeFollowOutcome.dirty &&
            previous?.outcome != PrWorktreeFollowOutcome.dirty) {
          CcToastScope.maybeOf(context)?.show(
            AppLocalizations.of(context).syncPrHeadDirty,
            variant: CcToastVariant.warning,
          );
        }
      });
      if (widget.diffIsCurrent && widget.pr.headSha.isNotEmpty) {
        _follow(key, widget.pr.headSha);
      }
    }
    return widget.child;
  }
}
