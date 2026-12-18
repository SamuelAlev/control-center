import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_menu_git_actions.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_menu_items.dart';
import 'package:control_center/features/messaging/providers/worktree_file_ops_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/source_control/scm_commit_box.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The repository's "…" menu in the Source Control header: the git actions
/// beyond the commit box and the branch picker (pull, push and fetch on
/// their own, commit variants, merge and rebase, branch housekeeping,
/// stashes, tags, the changes as a patch).
///
/// The panel keeps the actions it already owns (commit, stage, discard, sync,
/// checkout) and hands them in; the rest run here, inside [run], which holds
/// the panel busy for their length and refreshes it after.
class ScmRepoMenu extends ConsumerStatefulWidget {
  /// Creates a [ScmRepoMenu].
  const ScmRepoMenu({
    super.key,
    required this.workspaceId,
    required this.spaceId,
    required this.repoId,
    required this.state,
    required this.run,
    required this.onCommit,
    required this.onStageAll,
    required this.onUnstageAll,
    required this.onDiscardAll,
    required this.onSync,
    required this.onPull,
    required this.onPush,
    required this.onCheckout,
    required this.onCommitUndone,
    required this.onRefresh,
  });

  /// Re-reads the repository's changes; null while a read is running. The
  /// button sits beside the menu and is always shown, not revealed on hover.
  final VoidCallback? onRefresh;

  /// The workspace.
  final String workspaceId;

  /// The space whose worktree the actions run in.
  final String spaceId;

  /// The repository.
  final String repoId;

  /// What the rows are enabled by.
  final ScmRepoMenuState state;

  /// Runs one action with the panel held busy, then refreshes the panel.
  final Future<void> Function(Future<void> Function() action) run;

  /// Commits through the panel's commit box.
  final void Function(ScmCommitAction action, ScmCommitScope scope) onCommit;

  /// Stages every change.
  final VoidCallback onStageAll;

  /// Unstages everything.
  final VoidCallback onUnstageAll;

  /// Discards every tracked change, after the panel's own confirmation.
  final VoidCallback onDiscardAll;

  /// The panel's Sync.
  final VoidCallback onSync;

  /// Pulls, by merge or by rebase.
  final void Function({required bool rebase}) onPull;

  /// Pushes the branch.
  final VoidCallback onPush;

  /// Creates a branch through the panel's checkout.
  final Future<void> Function(WorktreeCheckoutRequest request) onCheckout;

  /// Hands the message of an undone commit back to the commit box, which
  /// takes it unless something newer is being written there.
  final ValueChanged<String> onCommitUndone;

  @override
  ConsumerState<ScmRepoMenu> createState() => _ScmRepoMenuState();
}

class _ScmRepoMenuState extends ConsumerState<ScmRepoMenu> {
  final CcOverlayController _menu = CcOverlayController();

  late final ScmRepoMenuGitActions _git = ScmRepoMenuGitActions(this);

  @override
  void initState() {
    super.initState();
    _menu.addListener(_onMenu);
  }

  void _onMenu() => setState(() {});

  @override
  void dispose() {
    _menu
      ..removeListener(_onMenu)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final menu = CcMenu(
      controller: _menu,
      toggleOnTargetTap: false,
      followerAnchor: AlignmentDirectional.topEnd,
      targetAnchor: AlignmentDirectional.bottomEnd,
      items: _menu.isOpen
          ? buildScmRepoMenuItems(
              l10n,
              widget.state,
              ScmRepoMenuActions(
                pull: widget.onPull,
                push: widget.onPush,
                sync: widget.onSync,
                fetch: ({required prune}) =>
                    unawaited(_git.fetch(prune: prune)),
                commit: widget.onCommit,
                undoLastCommit: () => unawaited(_git.undoLastCommit()),
                stageAll: widget.onStageAll,
                unstageAll: widget.onUnstageAll,
                discardAll: widget.onDiscardAll,
                copyPatch: () => unawaited(_git.copyPatch()),
                integrate: ({required rebase}) =>
                    unawaited(_git.integrate(rebase: rebase)),
                createBranch: ({required pickStart}) =>
                    unawaited(_git.createBranch(pickStart: pickStart)),
                renameBranch: () => unawaited(_git.renameBranch()),
                deleteBranch: () => unawaited(_git.deleteBranch()),
                deleteRemoteBranch: () => unawaited(_git.deleteRemoteBranch()),
                stash: ({untracked = false, staged = false}) =>
                    unawaited(_git.stash(untracked: untracked, staged: staged)),
                applyStash: ({required pop, required latest}) =>
                    unawaited(_git.applyStash(pop: pop, latest: latest)),
                dropStash: ({required all}) =>
                    unawaited(_git.dropStash(all: all)),
                createTag: () => unawaited(_git.createTag()),
                deleteTag: ({required remote}) =>
                    unawaited(_git.deleteTag(remote: remote)),
              ),
            )
          : const [],
      target: CcIconButton(
        size: CcButtonSize.sm,
        onPressed: _menu.toggle,
        icon: AppIcons.moreHorizontal,
        tooltip: l10n.prMoreActions,
      ),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(width: 2),
        CcIconButton(
          size: CcButtonSize.sm,
          icon: AppIcons.refreshCw,
          tooltip: l10n.refresh,
          onPressed: widget.onRefresh,
        ),
        menu,
      ],
    );
  }
}
