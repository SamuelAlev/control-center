import 'dart:async';

import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/sources/pr_diff_source.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_diff_scope_notifier.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_files_tab.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_sidebar_overlay.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_worktree_head_follow.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_status_palette.dart';
import 'package:control_center/features/pr_review/presentation/utils/scoped_diff_files.dart';
import 'package:control_center/features/pr_review/presentation/utils/server_review_threads.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_code_owner_shield.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_tree_filter_bar.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/commit_range_selector.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/diff_settings_button.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/toolbar_chips.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_draft_actions.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_overlay.dart';
import 'package:control_center/features/pr_review/providers/pr_diff_view_prefs_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_tree_width_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/confined_directional_focus.dart';
import 'package:control_center/shared/widgets/ready_auto_scroll.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'pr_diff_tab_comment_reveal.dart';

/// The PR-detail Diff tab: one toolbar row (commit-range dropdown, diff
/// stats, view settings) over the diff surface — a resizable file-tree
/// beside the scrolling diff. The tree toggle lives in the view-settings
/// flyout and persists across sessions; the tree is also dropped on narrow
/// windows where there is no room for it.
class PrDiffTab extends ConsumerStatefulWidget {
  /// Creates a [PrDiffTab].
  const PrDiffTab({
    super.key,
    required this.pr,
    required this.prRef,
    this.pendingFileJump,
    this.pendingCommentAnchor,
    this.onCommentNotInDiff,
    this.isVisible = true,
    this.hasDiffUpdate = false,
    this.isRefreshingDiff = false,
    this.onRefreshDiff,
    this.onAutoRefreshDiff,
    this.onDiffLoaded,
    this.onOpenFileInEditor,
  });

  /// The pull request.
  final PullRequest pr;

  /// The PR's identity key (repo coords + number) for PR-keyed providers.
  final PrRef prRef;

  /// A cross-tab signal carrying a tree-order file index the Overview sidebar
  /// asked to open: this tab jumps to it, then clears it. Null when the Diff
  /// tab is used standalone (no Overview to drive it).
  final ValueNotifier<int?>? pendingFileJump;

  /// A comment (REST id) a permalink asked to reveal: this tab resolves it to
  /// a thread, selects its file, expands it, scrolls it into view, then clears
  /// the signal. Null when the Diff tab is used standalone.
  final ValueNotifier<int?>? pendingCommentAnchor;

  /// Called when a pending comment cannot be shown in the diff — it is
  /// outdated (its line is gone) or its file is outside the current scope.
  /// The host re-routes to the Overview timeline, where the conversation can
  /// still be read in full. Never a silent no-op: a permalink that does
  /// nothing looks like a broken notification.
  final void Function(int commentId)? onCommentNotInDiff;

  /// Whether this tab is currently the active visible pane.
  final bool isVisible;

  /// Whether there is a pending diff update banner to show.
  final bool hasDiffUpdate;

  /// Whether a diff refresh is currently in flight.
  final bool isRefreshingDiff;

  /// Refreshes the diff when the pending-update banner is tapped.
  final VoidCallback? onRefreshDiff;

  /// Automatically refreshes a stale diff when the user switches to this tab.
  final VoidCallback? onAutoRefreshDiff;

  /// Called when a fresh complete patch load arrives on [prFilesLoadProvider].
  final VoidCallback? onDiffLoaded;

  /// Opens a file (repo-relative path) at an optional 1-based line in an
  /// editable code-server tab — the host (PR detail screen) owns the editor
  /// layout. Drives the tree hover action, the diff file header and search
  /// results. Null on standalone use.
  final void Function(String path, {int? line})? onOpenFileInEditor;

  @override
  ConsumerState<PrDiffTab> createState() => _PrDiffTabState();
}

class _PrDiffTabState extends ConsumerState<PrDiffTab> {
  final ScrollController _scrollController = ScrollController();

  /// This tab's own diff view (per-tab, so split Diff panes never collide on a
  /// shared [GlobalKey]). Drives both the file-tree navigator and the
  /// Overview-driven file jump.
  final GlobalKey<PrDiffViewState> _diffKey = GlobalKey<PrDiffViewState>();

  double _treeWidth = kDefaultPrTreeWidth;

  /// Below this width the file tree is dropped (no room beside the diff).
  static const double _treeBreakpoint = 1024;

  /// Which sidebar surface is shown (tree vs "search in files").
  PrDiffSidebarMode _sidebarMode = PrDiffSidebarMode.tree;

  /// Bumped to (re)focus the search field when ⌘F / the search button reveals
  /// the search surface.
  int _searchFocusToken = 0;

  /// Whether the tree/search sidebar *fits* beside the diff at the current
  /// width (independent of the visibility toggle). Set from the layout pass and
  /// read by the ⌘F handler to decide sidebar-search vs the floating overlay.
  bool _treeFits = false;

  /// Reveals the sidebar in search mode + focuses the field. Returns false when
  /// there is no room for the sidebar (narrow window) so the caller (the diff's
  /// ⌘F handler) falls back to the floating in-diff search.
  bool _requestSidebarSearch() {
    if (!_treeFits) {
      return false;
    }
    ref.read(prTreeVisibleProvider.notifier).setVisible(visible: true);
    setState(() {
      _sidebarMode = PrDiffSidebarMode.search;
      _searchFocusToken++;
    });
    return true;
  }

  void _showFileTree() {
    if (_sidebarMode == PrDiffSidebarMode.tree) {
      return;
    }
    setState(() => _sidebarMode = PrDiffSidebarMode.tree);
  }

  /// The full-patch stream starts on the next frame so opening Diff paints
  /// from [prFileIndexProvider] inside the interaction budget.
  bool _listenForPatches = false;
  bool _autoRefreshScheduled = false;

  void _scheduleAutoRefreshIfStale() {
    if (_autoRefreshScheduled ||
        !widget.isVisible ||
        !widget.hasDiffUpdate ||
        widget.onAutoRefreshDiff == null) {
      return;
    }
    _autoRefreshScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Wait one microtask after the frame so any buffered stream event
      // flushed by `conflateWhilePaused` on TickerMode resume lands first
      // and clears `hasDiffUpdate` via `onDiffLoaded` without a redundant fetch.
      Future<void>.microtask(() {
        _autoRefreshScheduled = false;
        if (!mounted || !widget.isVisible) {
          return;
        }
        widget.onAutoRefreshDiff?.call();
      });
    });
  }

  @override
  void initState() {
    super.initState();
    _treeWidth = ref.read(prTreeWidthProvider);
    widget.pendingFileJump?.addListener(_maybeJumpToPendingFile);
    _maybeJumpToPendingFile();
    widget.pendingCommentAnchor?.addListener(_maybeRevealPendingComment);
    _maybeRevealPendingComment();
    _scheduleAutoRefreshIfStale();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _listenForPatches = true);
      }
    });
  }

  @override
  void didUpdateWidget(covariant PrDiffTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.isVisible && widget.isVisible) {
      _scheduleAutoRefreshIfStale();
      _maybeRevealPendingComment();
    }
  }

  /// Patched files once the heavy subscription is armed, otherwise the
  /// metadata index Overview already loaded.
  List<PrFile> _filesForChrome() {
    final indexAsync = ref.watch(prFileIndexProvider(widget.prRef));
    if (indexAsync.hasError) {
      return const [];
    }
    final index = indexAsync.value;
    if (!_listenForPatches) {
      return index ?? const [];
    }
    final patchesAsync = ref.watch(prFilesProvider(widget.prRef));
    if (patchesAsync.hasError) {
      return const [];
    }
    return preferPatchedFiles(patchesAsync.value, index);
  }

  @override
  void dispose() {
    widget.pendingFileJump?.removeListener(_maybeJumpToPendingFile);
    widget.pendingCommentAnchor?.removeListener(_maybeRevealPendingComment);
    _scrollController.dispose();
    super.dispose();
  }

  /// Consumes a pending Overview file-open: jump to the file once the diff
  /// mounts, then clear the signal.
  void _maybeJumpToPendingFile() {
    final index = widget.pendingFileJump?.value;
    if (index == null || !mounted) {
      return;
    }
    _scheduleJump(index, attempts: 30);
  }

  void _scheduleJump(int index, {required int attempts}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final state = _diffKey.currentState;
      if (state != null) {
        unawaited(state.jumpToFile(index));
        if (widget.pendingFileJump?.value == index) {
          widget.pendingFileJump!.value = null;
        }
      } else if (attempts > 0) {
        _scheduleJump(index, attempts: attempts - 1);
      } else if (widget.pendingFileJump?.value == index) {
        widget.pendingFileJump!.value = null;
      }
    });
  }

  /// Consumes a pending comment permalink: resolve the comment to its thread,
  /// open that thread's file and scroll the thread into view. Retries across
  /// frames because the comment list, diff patches, and diff state load async.
  void _maybeRevealPendingComment() {
    final commentId = widget.pendingCommentAnchor?.value;
    if (commentId == null || !mounted || !widget.isVisible) {
      return;
    }
    _scheduleReveal(
      commentId,
      attempts: 30,
      loadDeadline: DateTime.now().add(_revealLoadTimeout),
    );
  }

  /// How long a comment reveal waits for the comments and the patches before
  /// it gives up and sends the reader to the timeline.
  static const Duration _revealLoadTimeout = Duration(seconds: 20);

  @override
  Widget build(BuildContext context) {
    if (_listenForPatches) {
      ref.listen<AsyncValue<PrFilesLoad>>(prFilesLoadProvider(widget.prRef), (
        prev,
        next,
      ) {
        final load = next.value;
        if (prev != null &&
            prev.hasValue &&
            widget.hasDiffUpdate &&
            !next.isLoading &&
            !next.hasError &&
            load != null &&
            load.isComplete &&
            !identical(prev.value, load)) {
          widget.onDiffLoaded?.call();
        }
      });
    }
    final treeVisible = ref.watch(prTreeVisibleProvider);
    final splitView = ref.watch(prDiffSplitViewProvider);
    return PrWorktreeHeadFollow(
      pr: widget.pr,
      diffIsCurrent:
          widget.isVisible && !widget.hasDiffUpdate && !widget.isRefreshingDiff,
      child: Column(
        children: [
          // Toolbar, file tree and diff are separate panes for the keyboard:
          // arrow keys stay within the focused pane and Tab finishes one pane
          // before the next (see [ConfinedDirectionalFocus]).
          ConfinedDirectionalFocus(
            child: _buildToolbar(
              context,
              treeVisible: treeVisible,
              splitView: splitView,
            ),
          ),
          Expanded(
            child: PrCodeOwnershipHost(
              prRef: widget.prRef,
              child: _buildFiles(
                context,
                treeVisible: treeVisible,
                splitView: splitView,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// The merged toolbar: commit-range dropdown, scoped diff stats, the
  /// pending-update chip and the view-settings dropdown.
  Widget _buildToolbar(
    BuildContext context, {
    required bool treeVisible,
    required bool splitView,
  }) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final scope = ref.watch(prDiffScopeProvider);
    final commits =
        ref.watch(prCommitsProvider(widget.prRef)).value ?? const [];
    final indexAsync = ref.watch(prFileIndexProvider(widget.prRef));
    final filesAsync = _listenForPatches
        ? ref.watch(prFilesProvider(widget.prRef))
        : const AsyncLoading<List<PrFile>>();
    final filesError = filesAsync.hasError
        ? filesAsync.error
        : indexAsync.hasError
        ? indexAsync.error
        : null;
    final allFiles = filesError == null
        ? preferPatchedFiles(filesAsync.value, indexAsync.value)
        : const <PrFile>[];
    final scoped = watchScopedDiffFiles(
      ref,
      pr: widget.prRef,
      scope: scope,
      commits: commits,
      allFiles: allFiles,
      isLoading:
          filesError == null && filesAsync.isLoading && !indexAsync.hasValue,
      error: filesError,
    );

    // While the unscoped file list is still streaming in, the PR detail's
    // changed-files count is the better number to show.
    final changedFiles = ref.watch(
      prDetailProvider(widget.prRef).select((d) => d.value?.changedFiles ?? 0),
    );
    final fileCount = !scope.isScoped && changedFiles > scoped.files.length
        ? changedFiles
        : scoped.files.length;
    final additions = scoped.files.fold<int>(0, (s, f) => s + f.additions);
    final deletions = scoped.files.fold<int>(0, (s, f) => s + f.deletions);

    return Container(
      // Start edge matches the file-tree filter (`kPrDiffTreeFilterInset`) so
      // the commit selector sits on the same line as the list it scopes.
      // The end edge keeps the page margin for the review action.
      padding: const EdgeInsetsDirectional.fromSTEB(
        kPrDiffTreeFilterInset,
        8,
        24,
        8,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: t.borderSecondary)),
      ),
      child: Row(
        children: [
          if (commits.isNotEmpty) ...[
            CommitRangeSelector(
              commits: commits,
              selectedShas: scope.selectedShas,
              onSelectionChanged: ref
                  .read(prDiffScopeProvider.notifier)
                  .updateSelection,
              totalCommitsCount: widget.pr.commitsCount,
            ),
            const SizedBox(width: 16),
          ],
          // Read as one phrase with the counts in words; the glyph-prefixed
          // numbers alone read as "plus 12" / "minus 3" with no subject.
          Semantics(
            container: true,
            label: [
              l10n.diffFilesCount(fileCount),
              l10n.diffAdditionsCount(additions),
              l10n.diffDeletionsCount(deletions),
            ].join(', '),
            child: ExcludeSemantics(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(AppIcons.fileText, size: 14, color: t.textTertiary),
                  const SizedBox(width: 6),
                  Text(
                    l10n.diffFilesCount(fileCount),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: t.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '+$additions',
                    style: const TextStyle(
                      color: ReviewStatusColors.success,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '−$deletions',
                    style: const TextStyle(
                      color: ReviewStatusColors.failure,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          DiffSettingsButton(
            splitView: splitView,
            onSplitViewChanged: (v) =>
                ref.read(prDiffSplitViewProvider.notifier).setSplit(split: v),
            treeVisible: treeVisible,
            onTreeVisibleChanged: (visible) {
              if (visible) {
                // Reveal the file tree, not whatever mode a prior ⌘F left
                // the sidebar in.
                setState(() => _sidebarMode = PrDiffSidebarMode.tree);
              }
              ref
                  .read(prTreeVisibleProvider.notifier)
                  .setVisible(visible: visible);
            },
          ),
          if (widget.isRefreshingDiff) ...[
            const SizedBox(width: 12),
            const DiffRefreshingIndicator(),
          ] else if (widget.hasDiffUpdate && widget.onRefreshDiff != null) ...[
            const SizedBox(width: 16),
            DiffUpdateChip(onRefresh: widget.onRefreshDiff!),
          ],
          const Spacer(),
          // Review approve/request-changes flyout — mirrors the one in the
          // Overview tab's action cluster so a reviewer can submit without
          // leaving the diff. Only meaningful on an open PR the viewer didn't
          // author. Pushed to the right edge by the spacer above.
          ..._buildReviewButton(),
        ],
      ),
    );
  }

  /// The Review button + flyout, shown to the right of the diff-view settings.
  /// Empty when the PR is merged/closed or the viewer is its author (a review
  /// would be a self-review) — matching the Overview tab action cluster's gating.
  ///
  /// A draft the viewer can publish takes the same slot with a Ready-for-review
  /// button instead, again mirroring the Overview cluster: reading the diff is
  /// exactly when you decide a draft is finished.
  List<Widget> _buildReviewButton() {
    if (!widget.pr.isOpen) {
      return const [];
    }
    if (widget.pr.isDraft && canToggleDraft(ref, widget.pr, widget.prRef)) {
      return [MarkReadyForReviewButton(pr: widget.pr, prRef: widget.prRef)];
    }
    final currentLogin = ref.watch(currentUserLoginForPrProvider(widget.prRef));
    final isAuthor =
        currentLogin.isNotEmpty &&
        widget.pr.author?.login.toLowerCase() == currentLogin;
    if (isAuthor) {
      return const [];
    }
    final repo = ref.watch(prRepoRowProvider(widget.prRef));
    return [
      ReviewOverlayButton(
        pr: widget.pr,
        prRef: widget.prRef,
        owner: repo?.remoteOwner ?? '',
        repo: repo?.remoteName ?? '',
      ),
    ];
  }

  Widget _buildFiles(
    BuildContext context, {
    required bool treeVisible,
    required bool splitView,
  }) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final files = _filesForChrome();

    final diffScroll = ConfinedDirectionalFocus(
      child: ColoredBox(
        color: t.bgPrimary,
        child: PrimaryScrollController(
          controller: _scrollController,
          child: CcScrollbar(
            controller: _scrollController,
            thumbVisibility: true,
            child: ReadyAutoScroll(
              controller: _scrollController,
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [_buildFilesSliver(splitView: splitView)],
              ),
            ),
          ),
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // Whether the sidebar fits at this width (read by the ⌘F handler to
        // choose sidebar-search vs the floating overlay). Assigned without
        // setState — only the later key event reads it.
        _treeFits = constraints.maxWidth >= _treeBreakpoint && files.isNotEmpty;
        final showTree = treeVisible && _treeFits;
        if (!showTree) {
          return diffScroll;
        }
        final maxTree = (constraints.maxWidth * 0.5).floorToDouble();
        final treeExtent = _treeWidth.clamp(160.0, maxTree);
        return CcResizable(
          axis: Axis.horizontal,
          onResize: (extents) {
            final w = extents.first;
            if ((w - _treeWidth).abs() > 1) {
              Future.microtask(() {
                if (mounted) {
                  setState(() => _treeWidth = w);
                  ref.read(prTreeWidthProvider.notifier).setWidth(w);
                }
              });
            }
          },
          regions: [
            CcResizableRegion(
              initialExtent: treeExtent,
              minExtent: 160,
              maxExtent: maxTree,
              builder: (context) => ConfinedDirectionalFocus(
                child: ColoredBox(
                  color: t.bgPrimary,
                  child: TreeOverlay(
                    pr: widget.pr,
                    prRef: widget.prRef,
                    diffKey: _diffKey,
                    mode: _sidebarMode,
                    searchFocusToken: _searchFocusToken,
                    onOpenSearch: _requestSidebarSearch,
                    onShowFileTree: _showFileTree,
                    onOpenFileInEditor: widget.onOpenFileInEditor,
                  ),
                ),
              ),
            ),
            CcResizableRegion(
              initialExtent: constraints.maxWidth - treeExtent,
              minExtent: 320,
              builder: (context) => diffScroll,
            ),
          ],
        );
      },
    );
  }

  Widget _buildFilesSliver({required bool splitView}) {
    final indexAsync = ref.watch(prFileIndexProvider(widget.prRef));
    final filesAsync = _listenForPatches
        ? ref.watch(prFilesProvider(widget.prRef))
        : const AsyncLoading<List<PrFile>>();
    final commitsAsync = ref.watch(prCommitsProvider(widget.prRef));
    final reviewCommentsAsync = ref.watch(
      prReviewCommentsProvider(widget.prRef),
    );
    final filesError = filesAsync.hasError
        ? filesAsync.error
        : indexAsync.hasError
        ? indexAsync.error
        : null;
    return FilesTab(
      pr: widget.pr,
      prRef: widget.prRef,
      allFiles: filesError == null
          ? preferPatchedFiles(filesAsync.value, indexAsync.value)
          : const [],
      commits: commitsAsync.hasError
          ? const []
          : (commitsAsync.value ?? const []),
      comments: reviewCommentsAsync.hasError
          ? const []
          : (reviewCommentsAsync.value ?? const []),
      isLoading:
          filesError == null && filesAsync.isLoading && !indexAsync.hasValue,
      error: filesError,
      diffKey: _diffKey,
      splitView: splitView,
      onRequestSidebarSearch: _requestSidebarSearch,
      onShowFileTree: _showFileTree,
      onOpenFileInEditor: widget.onOpenFileInEditor,
    );
  }
}
