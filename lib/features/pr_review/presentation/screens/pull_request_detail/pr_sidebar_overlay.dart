import 'dart:async';

import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_diff_scope_notifier.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_search_worktree_status.dart';
import 'package:control_center/features/pr_review/presentation/utils/diff_file_tree.dart';
import 'package:control_center/features/pr_review/presentation/utils/scoped_diff_files.dart';
import 'package:control_center/features/pr_review/presentation/utils/server_review_threads.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_file_tree.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/unified/diff_goto.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_worktree_search_panel.dart';
import 'package:control_center/features/pr_review/providers/pr_inline_comments_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_viewed_files_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Which surface the PR diff sidebar shows.
enum PrDiffSidebarMode {
  /// The changed-file directory tree (the default).
  tree,

  /// "Search in files" — a content search across the PR-head worktree.
  search,
}

/// The PR diff sidebar host: renders either the changed-file [PrDiffFileTree]
/// or the [PrWorktreeSearchPanel] "search in files" surface, switched by
/// [mode]. The host (`PrDiffTab`) owns the mode + focus token so ⌘F can reveal
/// and focus search from anywhere in the diff.
class TreeOverlay extends ConsumerWidget {
  /// Creates a [TreeOverlay].
  const TreeOverlay({
    super.key,
    required this.pr,
    required this.prRef,
    required this.diffKey,
    required this.mode,
    required this.searchFocusToken,
    required this.onOpenSearch,
    required this.onShowFileTree,
    this.onOpenFileInEditor,
  });

  /// PullRequest.
  final PullRequest pr;

  /// The PR\'s identity key (repo coords + number).
  final PrRef prRef;

  /// The diff view state key.
  final GlobalKey<PrDiffViewState> diffKey;

  /// Which surface to show.
  final PrDiffSidebarMode mode;

  /// Bumped by the host to (re)focus the search field on reveal.
  final int searchFocusToken;

  /// Switches to search mode (the tree's search button).
  final VoidCallback onOpenSearch;

  /// Switches back to the tree (search panel's toggle + Esc/`t`).
  final VoidCallback onShowFileTree;

  /// Opens a file at an optional 1-based line in the editor; null hides it.
  final void Function(String path, {int? line})? onOpenFileInEditor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (mode == PrDiffSidebarMode.search) {
      return _SearchHost(
        pr: pr,
        prRef: prRef,
        diffKey: diffKey,
        focusToken: searchFocusToken,
        onShowFileTree: onShowFileTree,
        onOpenFileInEditor: onOpenFileInEditor,
      );
    }

    // Same file set the diff body uses. The index is the whole pull request;
    // a commit selection replaces it with the union of those commits' files.
    // Building the tree from the index left every PR file in the sidebar
    // (and jump-to-file indices pointing at the wrong row) after a scope.
    final scope = ref.watch(prDiffScopeProvider);
    final index =
        ref.watch(prFileIndexProvider(prRef)).value ?? const <PrFile>[];
    final commitsAsync = ref.watch(prCommitsProvider(prRef));
    final scoped = watchScopedDiffFiles(
      ref,
      pr: prRef,
      scope: scope,
      commits: commitsAsync.value ?? const [],
      allFiles: index,
      isLoading: false,
    );
    final waitingForScope =
        scope.isScoped &&
        scoped.files.isEmpty &&
        (scoped.isLoading || !commitsAsync.hasValue);
    if (waitingForScope) {
      final tokens = context.designSystem ?? DesignSystemTokens.light();
      return ColoredBox(
        color: tokens.bgPrimary,
        child: const Center(child: CcSpinner()),
      );
    }
    if (scoped.files.isEmpty) {
      return const SizedBox.shrink();
    }

    final files = sortFilesByTreeOrder(scoped.files);
    final tree = buildDiffFileTree(files);
    // The forge's conversations plus this viewer's drafts, as the diff file
    // headers count them. A resolve shows here once the forge confirms it.
    final unresolvedByPath = unresolvedConversationsByPath(
      serverComments:
          ref.watch(prReviewCommentsProvider(prRef)).value ?? const [],
      localThreadsByPath: ref.watch(
        prInlineCommentsControllerProvider(
          prRef,
        ).select((s) => s.threadsByPath),
      ),
    );
    return PrDiffFileTree(
      roots: tree,
      unresolvedByPath: unresolvedByPath,
      // Viewed belongs to the pull request, so a commit scope reads it from
      // the whole-PR index too.
      viewedPaths: viewedPathsOf(
        index,
        ref.watch(prViewedOverridesProvider(prRef)),
      ),
      onSelectFile: (i) => diffKey.currentState?.jumpToFile(i),
      onOpenSearch: onOpenSearch,
      onOpenFileInEditor: onOpenFileInEditor,
    );
  }
}

/// Resolves the PR space/worktree ids (which provisions the PR-head worktree
/// on first open — acceptable here since the user explicitly opened search) and
/// hosts the [PrWorktreeSearchPanel]. A missing workspace/repo/space shows a
/// spinner rather than an error, mirroring the terminal/code-server tabs.
class _SearchHost extends ConsumerStatefulWidget {
  const _SearchHost({
    required this.pr,
    required this.prRef,
    required this.diffKey,
    required this.focusToken,
    required this.onShowFileTree,
    this.onOpenFileInEditor,
  });

  final PullRequest pr;

  /// The PR\'s identity key (repo coords + number).
  final PrRef prRef;
  final GlobalKey<PrDiffViewState> diffKey;
  final int focusToken;
  final VoidCallback onShowFileTree;
  final void Function(String path, {int? line})? onOpenFileInEditor;

  @override
  ConsumerState<_SearchHost> createState() => _SearchHostState();
}

class _SearchHostState extends ConsumerState<_SearchHost> {
  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final repoId = prRepoIdFor(ref, widget.pr);
    if (workspaceId == null || repoId == null) {
      return ColoredBox(
        color: tokens.bgPrimary,
        child: Center(
          child: Text(
            AppLocalizations.of(context).preparingWorkspace,
            style: TextStyle(fontSize: 12, color: tokens.textTertiary),
          ),
        ),
      );
    }
    // With their patches: the default scope searches the diff's own lines.
    final prFiles = ref.watch(prFilesProvider(widget.prRef)).value;
    final spaceAsync = ref.watch(prSpaceProvider(PrSpaceKey.of(widget.pr)));
    return spaceAsync.when(
      loading: () => ColoredBox(
        color: tokens.bgPrimary,
        child: const Center(child: CcSpinner()),
      ),
      error: (e, _) => ColoredBox(
        color: tokens.bgPrimary,
        child: Center(
          child: Text(
            '$e',
            style: TextStyle(fontSize: 12, color: tokens.textTertiary),
          ),
        ),
      ),
      data: (spaceId) {
        final worktreeStatus = prSearchWorktreeStatus(
          ref,
          workspaceId: workspaceId,
          spaceId: spaceId,
        );
        return PrWorktreeSearchPanel(
          workspaceId: workspaceId,
          spaceId: spaceId,
          repoId: repoId,
          focusToken: widget.focusToken,
          onShowFileTree: widget.onShowFileTree,
          onOpenResult: _openSearchResult,
          prFiles: prFiles,
          worktreeStatus: worktreeStatus,
        );
      },
    );
  }

  /// In-PR hits scroll the diff; everything else opens a code-server tab.
  void _openSearchResult(String path, {int? line, bool removed = false}) {
    final files = ref.read(prFileIndexProvider(widget.prRef)).value;
    if (_isPrTouchedPath(path, files)) {
      _jumpInDiff(path, line: line, removed: removed);
      return;
    }
    widget.onOpenFileInEditor?.call(path, line: line);
  }

  /// Retries across frames so a commit-range scope can widen before the jump.
  /// In-PR files never fall through to the editor.
  void _jumpInDiff(
    String path, {
    int? line,
    bool removed = false,
    int attempts = 30,
  }) {
    if (!mounted) {
      return;
    }
    final state = widget.diffKey.currentState;
    if (state != null && state.filesIndexOf(path) >= 0) {
      unawaited(state.jumpToPath(path, line: line, oldSide: removed));
      return;
    }
    if (ref.read(prDiffScopeProvider).isScoped) {
      ref.read(prDiffScopeProvider.notifier).updateSelection(const {});
    }
    if (attempts <= 0) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _jumpInDiff(path, line: line, removed: removed, attempts: attempts - 1);
    });
  }
}

bool _isPrTouchedPath(String path, List<PrFile>? files) {
  if (files == null) {
    return false;
  }
  for (final file in files) {
    if (diffFilePathsMatch(file.filename, path)) {
      return true;
    }
    final previous = file.previousFilename;
    if (previous != null && diffFilePathsMatch(previous, path)) {
      return true;
    }
  }
  return false;
}
