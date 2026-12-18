import 'dart:async';

import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/ide/search_line_preview.dart';
import 'package:control_center/features/messaging/providers/repo_content_search_provider.dart';
import 'package:control_center/features/pr_review/presentation/utils/pr_diff_search.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sidebar_filter_controls.dart';
import 'package:control_center/features/pr_review/providers/pr_worktree_follow_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_worktree_search_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The PR diff sidebar's "search in files" mode, grouped per file, with
/// case/regex/whole-word toggles and include/exclude folder filters. Filename
/// filtering lives in the file tree's filter field. Sits behind ⌘F / the
/// tree's search toggle; the trailing "show file list" button (and Esc)
/// return to the tree.
///
/// Default scope is the diff itself: the added, removed and context lines of
/// [prFiles], searched here from their patches (`searchPrDiff`). That needs
/// no worktree, so it answers as soon as the diff has loaded. A footer expands
/// the same query to the whole PR-head branch tree, a `git grep` (tracked +
/// untracked) on the PR's isolated CoW worktree, server-side (never the
/// operator's original checkout). [onOpenResult] is how a hit is opened — the
/// host jumps in-diff when the file is in the PR, otherwise a code-server tab.
class PrWorktreeSearchPanel extends ConsumerStatefulWidget {
  /// Creates a [PrWorktreeSearchPanel].
  const PrWorktreeSearchPanel({
    super.key,
    required this.workspaceId,
    required this.spaceId,
    required this.repoId,
    required this.focusToken,
    required this.onShowFileTree,
    required this.onOpenResult,
    this.prFiles,
    this.worktreeStatus,
  });

  /// Workspace owning the space/worktree (isolation enforced server-side).
  final String workspaceId;

  /// The PR space whose worktree is searched.
  final String spaceId;

  /// The repo whose worktree is searched.
  final String repoId;

  /// The PR's files with their patches: what the default scope searches.
  /// `null` while the diff is still loading — the panel waits rather than
  /// report no results. Empty is a PR with no files.
  final List<PrFile>? prFiles;

  /// What to show while the worktree cannot be searched yet (still being
  /// checked out, or its checkout failed); null once it is ready.
  ///
  /// Only the whole-repo scope reads the worktree. No query is sent there
  /// while this is set: the server answers a worktree it does not have with
  /// no hits, which would read as "No results found". The query typed
  /// meanwhile runs the moment this turns null.
  final Widget? worktreeStatus;

  /// Bumped by the host (⌘F, the tree's search button) to (re)focus + select
  /// the query field when the panel is revealed.
  final int focusToken;

  /// Returns to the file-tree mode (the trailing button + Esc).
  final VoidCallback onShowFileTree;

  /// Opens a result. A content match carries its 1-based `line`, counted in
  /// the old file when `removed` (a line the PR deletes); a file-header hit
  /// omits the line (scroll to the file). The host decides diff vs editor.
  final void Function(String path, {int? line, bool removed}) onOpenResult;

  @override
  ConsumerState<PrWorktreeSearchPanel> createState() =>
      _PrWorktreeSearchPanelState();
}

class _PrWorktreeSearchPanelState extends ConsumerState<PrWorktreeSearchPanel> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  /// Debounced query actually sent to the server.
  String _query = '';
  Timer? _debounce;

  /// Content-search options (case/regex/whole-word + include/exclude globs).
  ContentSearchOptions _options = const ContentSearchOptions();

  /// Whether the include/exclude glob row is shown (content mode).
  bool _showFilters = false;

  /// Controllers for the include/exclude glob fields (kept across toggles so a
  /// user's typed globs survive a collapse/expand).
  final _includeController = TextEditingController();
  final _excludeController = TextEditingController();
  Timer? _filtersDebounce;

  /// Content-result paths the user has collapsed (defaults open).
  final _collapsed = <String>{};

  /// Last non-empty result set, kept on screen while the next query loads so
  /// results don't flicker to a spinner on each keystroke.
  List<PrDiffSearchFile> _lastContent = const [];

  /// The diff-scope answer for [_diffKey], so a rebuild (a hover, a collapse)
  /// does not parse every patch again.
  (List<PrFile>, String, ContentSearchOptions)? _diffKey;
  List<PrDiffSearchFile> _diffResults = const [];

  /// When true, grep the whole PR-head worktree rather than only PR files.
  bool _wholeRepo = false;

  /// Retained across the per-keystroke result swap + collapse toggles so the
  /// list keeps a stable offset instead of the implicit controller re-anchoring
  /// (a source of the scroll "jumping"). `primary: false` keeps it off the
  /// ambient PrimaryScrollController.
  final _resultsController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Restore this space's last query/options: the panel unmounts on every
    // tree↔search toggle, so its ephemeral state lives in a per-space
    // provider (see [prWorktreeSearchUiStateProvider]) and is written through
    // on every change.
    final saved = ref.read(prWorktreeSearchUiStateProvider(widget.spaceId));
    _controller.text = saved.text;
    _query = saved.text.trim();
    _options = saved.options;
    _showFilters = saved.showFilters;
    _wholeRepo = saved.wholeRepo;
    _includeController.text = saved.options.include;
    _excludeController.text = saved.options.exclude;
    // Autofocus on first reveal.
    WidgetsBinding.instance.addPostFrameCallback((_) => _focusAndSelect());
  }

  /// Write-through of the panel's UI state so it survives the next unmount.
  void _persist() {
    ref.read(prWorktreeSearchUiStateProvider(widget.spaceId).notifier).state = (
      text: _controller.text,
      options: _options,
      showFilters: _showFilters,
      wholeRepo: _wholeRepo,
    );
  }

  @override
  void didUpdateWidget(PrWorktreeSearchPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusToken != widget.focusToken) {
      _focusAndSelect();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _filtersDebounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    _includeController.dispose();
    _excludeController.dispose();
    _resultsController.dispose();
    super.dispose();
  }

  /// Snaps the results list back to the top — a fresh query returns an entirely
  /// different set, so inheriting the previous offset would land mid-list (and
  /// read as a "jump"). Deferred past the frame that swaps the content.
  void _resetScroll() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_resultsController.hasClients) {
        _resultsController.jumpTo(0);
      }
    });
  }

  void _focusAndSelect() {
    if (!mounted) {
      return;
    }
    _focusNode.requestFocus();
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _controller.text.length,
    );
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    // Persist immediately (not after the debounce) so a toggle away within the
    // debounce window still keeps what was typed.
    _persist();
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      setState(() => _query = '');
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 200), () {
      if (mounted && trimmed != _query) {
        setState(() => _query = trimmed);
        _resetScroll();
      }
    });
  }

  /// The field's clear (×) button: drops the query immediately and returns
  /// focus to the field so a new search can be typed right away.
  void _clearQuery() {
    _debounce?.cancel();
    setState(() {
      _query = '';
      _lastContent = const [];
    });
    _persist();
    _focusNode.requestFocus();
  }

  /// Applies discrete option toggles (case/regex/word) immediately.
  void _setOptions(ContentSearchOptions options) {
    setState(() => _options = options);
    _persist();
  }

  /// Expands the same query to the whole PR-head tree, or returns it to
  /// PR-touched files. Survives the tree ↔ search unmount via [_persist].
  void _setWholeRepo(bool value) {
    if (_wholeRepo == value) {
      return;
    }
    setState(() => _wholeRepo = value);
    _persist();
    _resetScroll();
  }

  /// Debounces the include/exclude glob fields into [_options].
  void _syncFilters(String _) {
    _filtersDebounce?.cancel();
    _filtersDebounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) {
        return;
      }
      setState(() {
        _options = _options.copyWith(
          include: _includeController.text,
          exclude: _excludeController.text,
        );
      });
      _persist();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);

    final (loading, body) = _contentView(l10n);

    // The disclosure reads "active" while expanded, or when a collapsed glob
    // filter is still applied.
    final filtersActive =
        _showFilters ||
        _options.include.trim().isNotEmpty ||
        _options.exclude.trim().isNotEmpty;

    return ColoredBox(
      color: tokens.bgPrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SearchBar(
            controller: _controller,
            focusNode: _focusNode,
            options: _options,
            loading: loading,
            onChanged: _onChanged,
            onClear: _clearQuery,
            onOptionsChanged: _setOptions,
            onClose: widget.onShowFileTree,
          ),
          PrSidebarFilterToggle(
            label: l10n.ideSearchFilters,
            active: filtersActive,
            onToggle: () {
              setState(() => _showFilters = !_showFilters);
              _persist();
            },
          ),
          CcCollapsible(
            expanded: _showFilters,
            child: _FilterFields(
              includeController: _includeController,
              excludeController: _excludeController,
              onChanged: _syncFilters,
            ),
          ),
          Container(height: 1, color: tokens.borderSecondary),
          Expanded(child: body),
        ],
      ),
    );
  }

  /// The diff's matching lines for the current query, from the patches.
  List<PrDiffSearchFile> _searchDiff(List<PrFile> files) {
    final key = (files, _query, _options);
    final cached = _diffKey;
    if (cached == null ||
        !identical(cached.$1, files) ||
        cached.$2 != _query ||
        cached.$3 != _options) {
      _diffKey = key;
      _diffResults = searchPrDiff(files, _query, _options);
    }
    return _diffResults;
  }

  /// The server's hits in the panel's own row shape.
  static List<PrDiffSearchFile> _fromServer(List<FileContentMatch> hits) => [
    for (final hit in hits)
      (
        path: hit.relativePath,
        lines: [
          for (final line in hit.lines)
            (line: line.line, text: line.text, removed: false),
        ],
      ),
  ];

  /// The whole-repo scope: grouped `git grep` matches from the PR's worktree,
  /// with no-flicker retention. Returns `(results, waiting, loading, failed)`.
  (List<PrDiffSearchFile>, bool, bool, bool) _searchWorktree() {
    // The tree is being pulled to the head the diff shows: a query now would
    // answer from the commits before it, and run again once it lands.
    final pulling = ref.watch(
      prWorktreeFollowProvider((
        workspaceId: widget.workspaceId,
        spaceId: widget.spaceId,
        repoId: widget.repoId,
      )).select((follow) => follow.syncing),
    );
    if (pulling) {
      return (const [], true, true, false);
    }
    final async = ref.watch(
      prWorktreeSearchProvider((
        workspaceId: widget.workspaceId,
        spaceId: widget.spaceId,
        repoId: widget.repoId,
        query: _query,
        options: _options,
      )),
    );
    final results = async.maybeWhen(
      data: (hits) => _lastContent = _touchedFirst(_fromServer(hits)),
      orElse: () => _lastContent,
    );
    return (results, false, async.isLoading, async.hasError);
  }

  /// Returns `(loading, body)`.
  (bool, Widget) _contentView(AppLocalizations l10n) {
    final files = widget.prFiles;
    final worktreeStatus = _wholeRepo ? widget.worktreeStatus : null;
    var results = const <PrDiffSearchFile>[];
    var waitingForFiles = false;
    var loading = false;
    var failed = false;
    if (_query.isEmpty || worktreeStatus != null) {
      // Nothing to ask yet.
    } else if (_wholeRepo) {
      (results, waitingForFiles, loading, failed) = _searchWorktree();
    } else if (files == null) {
      waitingForFiles = true;
      loading = true;
    } else {
      results = _searchDiff(files);
    }

    final Widget body;
    if (worktreeStatus != null) {
      // The status says why nothing is listed and carries its own progress.
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: worktreeStatus,
          ),
          const Spacer(),
          _ScopeFooter(
            wholeRepo: _wholeRepo,
            onSearchWholeRepo: () => _setWholeRepo(true),
            onSearchPullRequest: () => _setWholeRepo(false),
          ),
        ],
      );
    } else if (_query.isEmpty) {
      body = _Hint(message: l10n.searchInFilesHint);
    } else if (waitingForFiles || (loading && results.isEmpty)) {
      body = const Center(child: CcSpinner());
    } else if (failed && !loading) {
      // A search that did not run is not a search that found nothing.
      body = _Hint(message: l10n.ideContentSearchFailed);
    } else if (results.isEmpty && !loading) {
      body = Column(
        children: [
          Expanded(child: _Hint(message: l10n.searchNoResults)),
          _ScopeFooter(
            wholeRepo: _wholeRepo,
            onSearchWholeRepo: () => _setWholeRepo(true),
            onSearchPullRequest: () => _setWholeRepo(false),
          ),
        ],
      );
    } else {
      // Flatten (file header + its visible match lines) into a single uniform
      // row stream. Nesting each file's matches inside one variable-height list
      // item wrecked ListView's off-screen extent estimate (a 1-match file next
      // to a 50-match file), so scrolling jumped as estimates were corrected.
      // One item per row keeps heights uniform → smooth, stable scrolling.
      final rows = <_SearchRow>[];
      for (final group in results) {
        rows.add(_SearchRow.header(group));
        if (!_collapsed.contains(group.path)) {
          for (final match in group.lines) {
            rows.add(_SearchRow.match(group, match));
          }
        }
      }
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ResultsHeader(
            matchCount: results.fold<int>(0, (s, f) => s + f.lines.length),
            fileCount: results.length,
          ),
          Expanded(
            child: ListView.builder(
              controller: _resultsController,
              primary: false,
              padding: EdgeInsets.zero,
              itemCount: rows.length + 1,
              itemBuilder: (context, i) {
                if (i == rows.length) {
                  return _ScopeFooter(
                    wholeRepo: _wholeRepo,
                    onSearchWholeRepo: () => _setWholeRepo(true),
                    onSearchPullRequest: () => _setWholeRepo(false),
                  );
                }
                final row = rows[i];
                final group = row.group;
                final match = row.match;
                if (match == null) {
                  final collapsed = _collapsed.contains(group.path);
                  return _ResultHeader(
                    key: ValueKey('h:${group.path}'),
                    group: group,
                    collapsed: collapsed,
                    onToggle: () => setState(() {
                      if (collapsed) {
                        _collapsed.remove(group.path);
                      } else {
                        _collapsed.add(group.path);
                      }
                    }),
                    onOpen: () => widget.onOpenResult(group.path),
                  );
                }
                return _MatchRow(
                  key: ValueKey(
                    'm:${group.path}:${match.removed ? '-' : ''}${match.line}',
                  ),
                  match: match,
                  query: _query,
                  options: _options,
                  onTap: () => widget.onOpenResult(
                    group.path,
                    line: match.line,
                    removed: match.removed,
                  ),
                );
              },
            ),
          ),
        ],
      );
    }
    return (loading, body);
  }

  /// Stable partition: files the PR touches first (preserving server order
  /// within each partition), then the rest. Used in whole-repo mode so the
  /// diff's own files still surface ahead of incidental tree matches.
  List<PrDiffSearchFile> _touchedFirst(List<PrDiffSearchFile> results) {
    final files = widget.prFiles;
    if (files == null || files.isEmpty || results.isEmpty) {
      return results;
    }
    final touched = {for (final file in files) file.filename};
    final inPr = <PrDiffSearchFile>[];
    final rest = <PrDiffSearchFile>[];
    for (final r in results) {
      (touched.contains(r.path) ? inPr : rest).add(r);
    }
    if (inPr.isEmpty) {
      return results;
    }
    return [...inPr, ...rest];
  }
}

/// One flattened search-results row: a file header (`match == null`) or a single
/// content match line under it. Flattening keeps list-item heights uniform so
/// scrolling doesn't jump (see `_contentView`).
class _SearchRow {
  const _SearchRow.header(this.group) : match = null;
  const _SearchRow.match(this.group, this.match);

  final PrDiffSearchFile group;
  final PrDiffSearchLine? match;
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.focusNode,
    required this.options,
    required this.loading,
    required this.onChanged,
    required this.onClear,
    required this.onOptionsChanged,
    required this.onClose,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ContentSearchOptions options;
  final bool loading;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final ValueChanged<ContentSearchOptions> onOptionsChanged;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 6, 6, 5),
      child: Row(
        children: [
          Expanded(
            child: CallbackShortcuts(
              bindings: {
                const SingleActivator(LogicalKeyboardKey.escape): onClose,
              },
              child: CcTextField(
                controller: controller,
                focusNode: focusNode,
                size: CcTextFieldSize.sm,
                hintText: l10n.searchInFilesHintField,
                onChanged: onChanged,
                prefix: Icon(
                  AppIcons.search,
                  size: 13,
                  color: tokens.textTertiary,
                ),
                // Clear (×) + the regex/word/case toggles; loading lives in
                // the field so results don't flicker away.
                suffix: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PrFieldClearButton(
                      controller: controller,
                      onCleared: onClear,
                    ),
                    _OptionToggle(
                      icon: AppIcons.caseSensitive,
                      tooltip: l10n.ideSearchMatchCase,
                      active: options.caseSensitive,
                      onChanged: (v) =>
                          onOptionsChanged(options.copyWith(caseSensitive: v)),
                    ),
                    _OptionToggle(
                      icon: AppIcons.regex,
                      tooltip: l10n.ideSearchRegex,
                      active: options.regex,
                      onChanged: (v) =>
                          onOptionsChanged(options.copyWith(regex: v)),
                    ),
                    _OptionToggle(
                      icon: AppIcons.quote,
                      tooltip: l10n.ideSearchWholeWord,
                      active: options.wholeWord,
                      onChanged: (v) =>
                          onOptionsChanged(options.copyWith(wholeWord: v)),
                    ),
                    if (loading)
                      const Padding(
                        padding: EdgeInsets.all(5),
                        child: CcSpinner(size: 13, strokeWidth: 2),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          CcIconButton(
            size: CcButtonSize.sm,
            icon: AppIcons.list,
            tooltip: l10n.showFileList,
            onPressed: onClose,
          ),
        ],
      ),
    );
  }
}

/// The include/exclude glob fields (content mode), shown when the filters
/// disclosure is expanded.
class _FilterFields extends StatelessWidget {
  const _FilterFields({
    required this.includeController,
    required this.excludeController,
    required this.onChanged,
  });

  final TextEditingController includeController;
  final TextEditingController excludeController;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 0, 6, 6),
      child: Column(
        children: [
          CcTextField(
            controller: includeController,
            hintText: l10n.ideSearchFilesToInclude,
            size: CcTextFieldSize.sm,
            prefix: Icon(
              AppIcons.listFilter,
              size: 13,
              color: tokens.textTertiary,
            ),
            onChanged: onChanged,
          ),
          const SizedBox(height: 5),
          CcTextField(
            controller: excludeController,
            hintText: l10n.ideSearchFilesToExclude,
            size: CcTextFieldSize.sm,
            prefix: Icon(
              AppIcons.filterX,
              size: 13,
              color: tokens.textTertiary,
            ),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

/// Footer that expands the query to the whole PR-head tree, or returns it to
/// the pull request's files. Always the last row of the results list (and
/// under the empty-results hint) so it is reachable after the last hit.
class _ScopeFooter extends StatelessWidget {
  const _ScopeFooter({
    required this.wholeRepo,
    required this.onSearchWholeRepo,
    required this.onSearchPullRequest,
  });

  final bool wholeRepo;
  final VoidCallback onSearchWholeRepo;
  final VoidCallback onSearchPullRequest;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
      child: CcButton(
        variant: CcButtonVariant.ghost,
        size: CcButtonSize.sm,
        fullWidth: true,
        onPressed: wholeRepo ? onSearchPullRequest : onSearchWholeRepo,
        child: Text(
          wholeRepo ? l10n.searchInThisPullRequest : l10n.searchInWholeRepo,
        ),
      ),
    );
  }
}

/// A centered, muted empty/hint message filling the results area.
class _Hint extends StatelessWidget {
  const _Hint({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: tokens.textTertiary),
        ),
      ),
    );
  }
}

class _ResultsHeader extends StatelessWidget {
  const _ResultsHeader({required this.matchCount, required this.fileCount});

  final int matchCount;
  final int fileCount;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
      child: Text(
        l10n.searchResultsCount(matchCount, fileCount),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: tokens.textSecondary,
        ),
      ),
    );
  }
}

/// File-header leading geometry. Match rows start at the file icon, which
/// sits just in front of the filename.
const _kHeaderStartPad = 2.0;
const _kChevronIconSize = 12.0;
const _kChevronButtonPad = 4.0;
const _kChevronExtent = _kChevronButtonPad * 2 + _kChevronIconSize;
const _kFileIconStartPad = 2.0;
const _kMatchRowStartPad =
    _kHeaderStartPad + _kChevronExtent + _kFileIconStartPad;

/// A single collapsible file-header row in the flattened results list. Its match
/// lines are separate list items (see the flatten in `_contentView`), so this
/// renders only the header (chevron, file name, dir, match count).
class _ResultHeader extends StatelessWidget {
  const _ResultHeader({
    super.key,
    required this.group,
    required this.collapsed,
    required this.onToggle,
    required this.onOpen,
  });

  final PrDiffSearchFile group;
  final bool collapsed;
  final VoidCallback onToggle;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final slash = group.path.lastIndexOf('/');
    final name = slash >= 0 ? group.path.substring(slash + 1) : group.path;
    final dir = slash >= 0 ? group.path.substring(0, slash) : '';
    return ColoredBox(
      color: const Color(0x00000000),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          _kHeaderStartPad,
          4,
          8,
          4,
        ),
        child: Row(
          children: [
            CcTappable(
              onPressed: onToggle,
              semanticLabel: group.path,
              semanticExpanded: !collapsed,
              borderRadius: BorderRadius.circular(3),
              builder: (context, states) => Padding(
                padding: const EdgeInsets.all(_kChevronButtonPad),
                child: Icon(
                  collapsed ? AppIcons.chevronRight : AppIcons.chevronDown,
                  size: _kChevronIconSize,
                  color: tokens.textTertiary,
                ),
              ),
            ),
            Expanded(
              child: CcTappable(
                onPressed: onOpen,
                borderRadius: BorderRadius.circular(3),
                builder: (context, states) {
                  final hovered = states.contains(WidgetState.hovered);
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      color: hovered ? tokens.hover : const Color(0x00000000),
                    ),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        _kFileIconStartPad,
                        0,
                        0,
                        0,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            AppIcons.fileCode,
                            size: 13,
                            color: tokens.textTertiary,
                          ),
                          const SizedBox(width: 6),
                          // Hug name+dir in one slot so leftover flex cannot
                          // land after the trailing count (LTR right / RTL left).
                          Expanded(
                            child: Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    name,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: tokens.textPrimary,
                                    ),
                                  ),
                                ),
                                if (dir.isNotEmpty) ...[
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      dir,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: tokens.textTertiary,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          _CountBadge(count: group.lines.length),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// RTL carve-out: a grep match renders code with a line-number gutter; stays LTR.
class _MatchRow extends StatelessWidget {
  const _MatchRow({
    super.key,
    required this.match,
    required this.query,
    required this.options,
    required this.onTap,
  });

  final PrDiffSearchLine match;
  final String query;
  final ContentSearchOptions options;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final base = CcFonts.code(
      textStyle: TextStyle(fontSize: 12, color: tokens.textSecondary),
    );
    return CcTappable(
      onPressed: onTap,
      borderRadius: BorderRadius.zero,
      builder: (context, states) {
        final hovered = states.contains(WidgetState.hovered);
        return DecoratedBox(
          decoration: BoxDecoration(
            color: hovered ? tokens.hover : const Color(0x00000000),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(_kMatchRowStartPad, 2, 8, 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 28,
                  child: Text(
                    '${match.line}',
                    textAlign: TextAlign.right,
                    // A line the PR removes is counted in the old file.
                    style: TextStyle(
                      fontSize: 11,
                      color: match.removed
                          ? tokens.danger
                          : tokens.textTertiary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SearchMatchPreview(
                    line: match.text,
                    query: query,
                    options: options,
                    style: base,
                    highlight: TextStyle(
                      backgroundColor: tokens.bgWarningSecondary,
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: AppRadii.brSm,
        border: Border.all(color: tokens.borderSecondary),
      ),
      child: Text(
        '$count',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: tokens.textSecondary,
        ),
      ),
    );
  }
}

/// A small toggle icon-button for a content-search option (case/regex/word).
/// Shows a pressed/selected visual when [active].
class _OptionToggle extends StatelessWidget {
  const _OptionToggle({
    required this.icon,
    required this.tooltip,
    required this.active,
    required this.onChanged,
  });

  final IconData icon;
  final String tooltip;
  final bool active;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return PrSuffixIconButton(
      icon: icon,
      tooltip: tooltip,
      active: active,
      onPressed: () => onChanged(!active),
    );
  }
}
