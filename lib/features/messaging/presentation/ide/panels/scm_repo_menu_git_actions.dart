// The State's own `mounted` guards every context use after an await here;
// the lint cannot see that through the `_context` getter.
// ignore_for_file: use_build_context_synchronously

import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcClient, RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/forge/presentation/repo_code_refusal.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_dialogs.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_menu.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_menu_items.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_stash_tag_dialogs.dart';
import 'package:control_center/features/messaging/providers/worktree_file_ops_provider.dart';
import 'package:control_center/features/messaging/providers/worktree_git_ops_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The git actions the repository menu runs itself: each asks what it needs
/// (a ref, a name, a confirmation), calls the server inside the menu's `run`
/// and says how it ended.
class ScmRepoMenuGitActions {
  /// Creates the actions for the menu whose state is [_state].
  ScmRepoMenuGitActions(this._state);

  final ConsumerState<ScmRepoMenu> _state;

  /// The menu the actions belong to.
  ScmRepoMenu get menu => _state.widget;
  BuildContext get _context => _state.context;
  RemoteRpcClient get _rpc => _state.ref.read(rpcClientProvider);

  void _toast(String text, {bool failed = false}) {
    if (!_state.mounted) {
      return;
    }
    CcToastScope.maybeOf(_context)?.show(
      text,
      variant: failed ? CcToastVariant.danger : CcToastVariant.success,
    );
  }

  /// Runs [action] under the panel's busy state and says how it ended:
  /// [done] on success, else the refusal in the app's words.
  Future<WorktreeGitResult?> _act(
    Future<WorktreeGitResult> Function() action, {
    String? done,
    bool Function(WorktreeGitResult result)? handled,
  }) async {
    final l10n = AppLocalizations.of(_context);
    WorktreeGitResult? result;
    await menu.run(() async {
      try {
        result = await action();
      } on RemoteRpcException catch (e) {
        _toast(repoRefusalOf(l10n, e) ?? l10n.scmActionFailed, failed: true);
      }
    });
    final res = result;
    if (res == null || (handled?.call(res) ?? false)) {
      return res;
    }
    if (res.ok) {
      if (done != null) {
        _toast(done);
      }
    } else {
      _toast(scmGitRefusalText(l10n, res), failed: true);
    }
    return res;
  }

  Future<WorktreeBranchList?> _refs() => listWorktreeBranches(
    _rpc,
    workspaceId: menu.workspaceId,
    spaceId: menu.spaceId,
    repoId: menu.repoId,
  );

  Future<WorktreeRefEntry?> _pick(
    String title,
    bool Function(WorktreeRefEntry ref) where,
  ) async {
    final list = await _refs();
    if (!_state.mounted) {
      return null;
    }
    return pickScmRef(_context, title, [
      for (final r in list?.refs ?? const <WorktreeRefEntry>[])
        if (where(r)) r,
    ]);
  }

  /// Fetch, with [prune] dropping remote branches that are gone.
  Future<void> fetch({required bool prune}) async {
    final l10n = AppLocalizations.of(_context);
    await _act(
      () => fetchWorktreeRemote(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
        prune: prune,
      ),
      done: l10n.scmFetched,
    );
  }

  /// Take the last commit back and return its message to the commit box.
  Future<void> undoLastCommit() async {
    final l10n = AppLocalizations.of(_context);
    final res = await _act(
      () => undoWorktreeLastCommit(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
      ),
      done: l10n.scmCommitUndone,
    );
    final message = res?.data['message'];
    if (res != null && res.ok && message is String && message.isNotEmpty) {
      menu.onCommitUndone(message);
    }
  }

  /// Merge a picked ref in, or with [rebase] rebase onto it.
  Future<void> integrate({required bool rebase}) async {
    final l10n = AppLocalizations.of(_context);
    final ref = await _pick(
      rebase ? l10n.scmPickRebaseBranch : l10n.scmPickMergeBranch,
      (r) => !r.current,
    );
    if (ref == null || !_state.mounted) {
      return;
    }
    await _act(
      () => (rebase ? rebaseWorktreeBranch : mergeWorktreeBranch)(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
        ref: ref.name,
      ),
      handled: (res) {
        if (!res.ok) {
          return false;
        }
        _toast(
          res.data['upToDate'] == true
              ? l10n.scmUpToDate
              : rebase
              ? l10n.scmRebased(ref.name)
              : l10n.scmMerged(ref.name),
        );
        return true;
      },
    );
  }

  /// Create a branch at HEAD, or with [pickStart] from a picked ref.
  Future<void> createBranch({required bool pickStart}) async {
    final l10n = AppLocalizations.of(_context);
    String? start;
    if (pickStart) {
      final ref = await _pick(l10n.scmPickStartPoint, (_) => true);
      if (ref == null || !_state.mounted) {
        return;
      }
      start = ref.name;
    }
    final name = await askScmName(_context, from: start);
    if (name == null || !_state.mounted) {
      return;
    }
    await menu.onCheckout((
      branch: name,
      startPoint: start,
      create: true,
      detach: false,
    ));
  }

  /// Rename the checked-out branch.
  Future<void> renameBranch() async {
    final l10n = AppLocalizations.of(_context);
    final from = menu.state.branch;
    final name = await askScmName(
      _context,
      title: l10n.scmRenameBranchTitle,
      initial: from,
      action: l10n.rename,
    );
    if (name == null || name == from || !_state.mounted) {
      return;
    }
    await _act(
      () => renameWorktreeBranch(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
        from: from,
        name: name,
      ),
      done: l10n.scmBranchRenamed(name),
    );
  }

  /// Delete a picked local branch, asking first when it is unmerged.
  Future<void> deleteBranch() async {
    final l10n = AppLocalizations.of(_context);
    final ref = await _pick(
      l10n.scmPickDeleteBranch,
      (r) => r.kind == 'branch' && !r.current,
    );
    if (ref == null || !_state.mounted) {
      return;
    }
    Future<WorktreeGitResult> delete({required bool force}) =>
        deleteWorktreeBranch(
          _rpc,
          workspaceId: menu.workspaceId,
          spaceId: menu.spaceId,
          repoId: menu.repoId,
          branch: ref.name,
          force: force,
        );
    final done = l10n.scmBranchDeleted(ref.name);
    final res = await _act(
      () => delete(force: false),
      done: done,
      // Unmerged: ask before losing its commits.
      handled: (res) => res.reason == WorktreeGitReason.notMerged,
    );
    if (res?.reason != WorktreeGitReason.notMerged || !_state.mounted) {
      return;
    }
    final confirmed = await confirmScmDestructive(
      _context,
      title: l10n.scmDeleteUnmergedTitle,
      body: l10n.scmDeleteUnmergedBody(ref.name),
      action: l10n.delete,
    );
    if (confirmed && _state.mounted) {
      await _act(() => delete(force: true), done: done);
    }
  }

  /// Delete a picked branch on the remote, after a confirmation.
  Future<void> deleteRemoteBranch() async {
    final l10n = AppLocalizations.of(_context);
    final ref = await _pick(
      l10n.scmPickDeleteRemoteBranch,
      (r) => r.kind == 'remote',
    );
    if (ref == null || !_state.mounted) {
      return;
    }
    final confirmed = await confirmScmDestructive(
      _context,
      title: l10n.scmDeleteRemoteBranchTitle,
      body: l10n.scmDeleteRemoteBranchBody(ref.localName),
      action: l10n.delete,
    );
    if (!confirmed || !_state.mounted) {
      return;
    }
    await _act(
      () => deleteWorktreeRemoteBranch(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
        name: ref.localName,
      ),
      done: l10n.scmRemoteBranchDeleted(ref.localName),
    );
  }

  /// Create a tag at HEAD.
  Future<void> createTag() async {
    final l10n = AppLocalizations.of(_context);
    final tag = await askScmTag(_context);
    if (tag == null || !_state.mounted) {
      return;
    }
    await _act(
      () => createWorktreeTag(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
        name: tag.name,
        message: tag.message.isEmpty ? null : tag.message,
      ),
      done: l10n.scmTagCreated(tag.name),
    );
  }

  /// Delete a picked tag, or with [remote] delete it on the remote.
  Future<void> deleteTag({required bool remote}) async {
    final l10n = AppLocalizations.of(_context);
    final ref = await _pick(
      remote ? l10n.scmPickDeleteRemoteTag : l10n.scmPickDeleteTag,
      (r) => r.kind == 'tag',
    );
    if (ref == null || !_state.mounted) {
      return;
    }
    if (remote) {
      final confirmed = await confirmScmDestructive(
        _context,
        title: l10n.scmDeleteRemoteTagTitle,
        body: l10n.scmDeleteRemoteTagBody(ref.name),
        action: l10n.delete,
      );
      if (!confirmed || !_state.mounted) {
        return;
      }
    }
    await _act(
      () => (remote ? deleteWorktreeRemoteTag : deleteWorktreeTag)(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
        name: ref.name,
      ),
      done: remote
          ? l10n.scmRemoteTagDeleted(ref.name)
          : l10n.scmTagDeleted(ref.name),
    );
  }

  /// Stash the changes.
  Future<void> stash({bool untracked = false, bool staged = false}) async {
    final l10n = AppLocalizations.of(_context);
    await _act(
      () => saveWorktreeStash(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
        includeUntracked: untracked,
        stagedOnly: staged,
      ),
      done: l10n.scmStashed,
    );
  }

  /// The stash an action is for: the latest, or one picked under [title].
  /// Null when there is none, the read was refused or the pick was dismissed.
  Future<WorktreeStashEntry?> _stashFor(String? title) async {
    final l10n = AppLocalizations.of(_context);
    final WorktreeGitResult result;
    final List<WorktreeStashEntry> stashes;
    try {
      (:result, :stashes) = await listWorktreeStashes(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
      );
    } on RemoteRpcException catch (e) {
      _toast(repoRefusalOf(l10n, e) ?? l10n.scmActionFailed, failed: true);
      return null;
    }
    if (!_state.mounted) {
      return null;
    }
    if (!result.ok) {
      _toast(scmGitRefusalText(l10n, result), failed: true);
      return null;
    }
    if (stashes.isEmpty) {
      _toast(l10n.scmNoStashes, failed: true);
      return null;
    }
    return title == null
        ? stashes.first
        : pickScmStash(_context, title, stashes);
  }

  /// Apply or [pop] the latest stash, or a picked one.
  Future<void> applyStash({required bool pop, required bool latest}) async {
    final l10n = AppLocalizations.of(_context);
    final stash = await _stashFor(
      latest
          ? null
          : pop
          ? l10n.scmPickStashPop
          : l10n.scmPickStashApply,
    );
    if (stash == null || !_state.mounted) {
      return;
    }
    await _act(
      () => applyWorktreeStash(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
        index: stash.index,
        pop: pop,
      ),
      done: l10n.scmStashApplied,
      handled: (res) {
        // Git applied it with conflict markers and kept the stash.
        if (res.reason != WorktreeGitReason.conflict) {
          return false;
        }
        _toast(l10n.scmStashConflict, failed: true);
        return true;
      },
    );
  }

  /// Drop a picked stash, or with [all] every stash, after a confirmation.
  Future<void> dropStash({required bool all}) async {
    final l10n = AppLocalizations.of(_context);
    final stash = await _stashFor(all ? null : l10n.scmPickStashDrop);
    if (stash == null || !_state.mounted) {
      return;
    }
    final confirmed = await confirmScmDestructive(
      _context,
      title: all ? l10n.scmDropAllStashesTitle : l10n.scmDropStashTitle,
      body: all ? l10n.scmDropAllStashesBody : l10n.scmDropStashBody,
      action: l10n.scmDrop,
    );
    if (!confirmed || !_state.mounted) {
      return;
    }
    await _act(
      () => dropWorktreeStash(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
        index: all ? null : stash.index,
      ),
      done: all ? l10n.scmStashesDropped : l10n.scmStashDropped,
    );
  }

  /// Copy the tracked changes as a patch.
  Future<void> copyPatch() async {
    final l10n = AppLocalizations.of(_context);
    final WorktreeGitResult res;
    try {
      res = await readWorktreeChangesPatch(
        _rpc,
        workspaceId: menu.workspaceId,
        spaceId: menu.spaceId,
        repoId: menu.repoId,
      );
    } on RemoteRpcException catch (e) {
      _toast(repoRefusalOf(l10n, e) ?? l10n.scmActionFailed, failed: true);
      return;
    }
    if (!res.ok) {
      _toast(scmGitRefusalText(l10n, res), failed: true);
      return;
    }
    final patch = res.data['patch'];
    if (patch is! String || patch.isEmpty) {
      _toast(l10n.scmNoPatch, failed: true);
      return;
    }
    await Clipboard.setData(ClipboardData(text: patch));
    _toast(l10n.copied);
  }
}
