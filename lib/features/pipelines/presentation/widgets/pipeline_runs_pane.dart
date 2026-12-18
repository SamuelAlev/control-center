import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_filter_rail.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_runs_table.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// How many runs the queue paints before the next page. Newest first; the
/// window grows by this many as the reader nears the end of what is shown.
const int kPipelineRunsPageSize = 50;

/// Distance from the trailing edge, in logical pixels, at which the next page
/// is revealed. Matches the message feed's load-more threshold so a fling
/// does not run out of rows before the next page is in the tree.
const double _kPipelineRunsRevealDistance = 400;

/// The scrolling runs table plus its keyboard scope: ↑/↓ (and j/k) walk the
/// rows, Enter opens the focused one. The table shows a prefix of [visible]
/// and grows it when the reader nears the end, or when the keyboard cursor
/// walks past what is painted. Past the end of [visible] it asks for the next
/// older page ([onLoadMore]) while there is one ([hasMore]).
class PipelineRunsPane extends StatefulWidget {
  /// Creates a [PipelineRunsPane].
  const PipelineRunsPane({
    super.key,
    required this.filter,
    required this.visible,
    this.hasMore = false,
    this.onLoadMore,
    required this.queuePositions,
    required this.focusedRunId,
    required this.pipelineNames,
    required this.onMoveFocus,
    required this.onOpenFocused,
    required this.onOpen,
  });

  /// The active status filter. Changing it returns the window to the first
  /// page and the scroll offset to the top: a filter is a new list.
  final PipelineRunFilter filter;

  /// The filtered runs, newest first. Longer than the painted prefix while
  /// older pages are still hidden.
  final List<PipelineRun> visible;

  /// Whether the history holds runs older than [visible] that are not
  /// loaded yet.
  final bool hasMore;

  /// Asked for the next older page when the reader reaches the end of
  /// [visible] while [hasMore]. Safe to call again while one is loading.
  final VoidCallback? onLoadMore;

  /// Each queued run's place in its pipeline's queue.
  final Map<String, int> queuePositions;

  /// The run under the keyboard cursor.
  final String? focusedRunId;

  /// Pipeline id → display name, for the rows' titles.
  final Map<String, String> pipelineNames;

  /// Moves the keyboard cursor by the given number of rows.
  final ValueChanged<int> onMoveFocus;

  /// Opens the run under the keyboard cursor.
  final VoidCallback onOpenFocused;

  /// Opens a run.
  final ValueChanged<PipelineRun> onOpen;

  @override
  State<PipelineRunsPane> createState() => _PipelineRunsPaneState();
}

class _PipelineRunsPaneState extends State<PipelineRunsPane> {
  final ScrollController _scroll = ScrollController();
  final GlobalKey _focusedKey = GlobalKey();
  final FocusNode _pane = FocusNode(debugLabel: 'pipeline runs');

  int _shown = kPipelineRunsPageSize;

  /// Set while a filter change resets the offset, so the clamp that lands the
  /// old offset on the new list's end is not read as "the reader reached the
  /// end" and the window does not immediately grow back.
  bool _suspendReveal = false;

  bool _revealQueued = false;

  /// Set once the next older page was asked for with every loaded row
  /// already painted: its rows are revealed as they arrive, since a reader
  /// resting at the end produces no scroll event to reveal them on.
  bool _awaitingOlder = false;

  /// A window size no larger than the list.
  int _clamped(int rows) =>
      rows > widget.visible.length ? widget.visible.length : rows;

  @override
  void initState() {
    super.initState();
    _checkEndAfterLayout();
  }

  /// Looks at where the list ends once this frame is laid out. A scroll
  /// event is not enough to go on: a list that is empty or shorter than the
  /// viewport never scrolls, and neither does a reader resting at the end
  /// while the next page arrives.
  void _checkEndAfterLayout() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scroll.hasClients) {
        _considerReveal(_scroll.position);
      }
    });
  }

  @override
  void didUpdateWidget(PipelineRunsPane oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.filter != widget.filter) {
      _shown = kPipelineRunsPageSize;
      _awaitingOlder = false;
      _suspendReveal = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        if (_scroll.hasClients) {
          _scroll.jumpTo(0);
        }
        _suspendReveal = false;
      });
    } else {
      final index = widget.focusedRunId == null
          ? -1
          : widget.visible.indexWhere((run) => run.id == widget.focusedRunId);
      if (index >= _shown) {
        _shown = _clamped(
          ((index ~/ kPipelineRunsPageSize) + 1) * kPipelineRunsPageSize,
        );
      }
      if (_awaitingOlder && widget.visible.length > _shown) {
        _awaitingOlder = false;
        _shown = _clamped(_shown + kPipelineRunsPageSize);
      }
    }
    _checkEndAfterLayout();
    if (oldWidget.focusedRunId != widget.focusedRunId &&
        widget.focusedRunId != null &&
        oldWidget.filter == widget.filter) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _revealFocused());
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _pane.dispose();
    super.dispose();
  }

  bool _onScrollNotification(Notification notification) {
    final (metrics, depth) = switch (notification) {
      ScrollUpdateNotification n => (n.metrics, n.depth),
      ScrollMetricsNotification n => (n.metrics, n.depth),
      _ => (null, 0),
    };
    if (metrics != null && depth == 0 && metrics.axis == Axis.vertical) {
      _considerReveal(metrics);
    }
    return false;
  }

  void _considerReveal(ScrollMetrics metrics) {
    final allShown = _shown >= widget.visible.length;
    if (_suspendReveal || _revealQueued || (allShown && !widget.hasMore)) {
      return;
    }
    // A scrollable that has not been laid out yet reports a zero viewport.
    // Revealing off that would grow the window before the first page's real
    // extent is known.
    if (metrics.viewportDimension <= 0) {
      return;
    }
    final remaining = metrics.maxScrollExtent - metrics.pixels;
    // A list that does not fill the viewport never produces a trailing edge
    // to approach, so it keeps revealing until it scrolls or runs out.
    final short = metrics.maxScrollExtent <= _kPipelineRunsRevealDistance;
    if (!short && remaining > _kPipelineRunsRevealDistance) {
      return;
    }
    _revealQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _revealQueued = false;
      if (!mounted) {
        return;
      }
      if (_shown >= widget.visible.length) {
        // Everything loaded is painted: the next rows are on the server.
        if (widget.hasMore) {
          _awaitingOlder = true;
          widget.onLoadMore?.call();
        }
        return;
      }
      setState(() => _shown = _clamped(_shown + kPipelineRunsPageSize));
    });
  }

  void _revealFocused() {
    final target = _focusedKey.currentContext;
    if (target == null || !target.mounted) {
      return;
    }
    Scrollable.ensureVisible(
      target,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
    Scrollable.ensureVisible(
      target,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
    );
  }

  @override
  Widget build(BuildContext context) {
    final page = widget.visible.take(_shown).toList(growable: false);
    // The shortcuts sit ABOVE the pane's node, so they answer both when the
    // pane itself holds focus and when a row inside it does. The node is no
    // Tab stop (the rows are); it only gives the keys a home on arrival and
    // after a click on the pane's background.
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
            widget.onMoveFocus(1),
        const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
            widget.onMoveFocus(-1),
        const SingleActivator(LogicalKeyboardKey.keyJ): () =>
            widget.onMoveFocus(1),
        const SingleActivator(LogicalKeyboardKey.keyK): () =>
            widget.onMoveFocus(-1),
        const SingleActivator(LogicalKeyboardKey.enter): widget.onOpenFocused,
      },
      // Same scroll geometry as the PR queue and the inbox. The bottom
      // spacing sits OUTSIDE the scroll view (as margin, not padding) so
      // the viewport — and with it the scrollbar track — ends at the
      // table's box instead of stretching to the window edge; the right
      // inset sits INSIDE it so the table clears the overlaying scrollbar
      // and the thumb rides in the gutter beside the card rather than on
      // its border.
      //
      // The scroll hint fades the TRAILING edge only: the table's column
      // header is a PINNED sliver, so a leading fade would dim a header
      // that is not scrolling — the same false "there is more above"
      // signal the hint exists to avoid. Content sliding under the pinned
      // header already reads as scrolled.
      child: Focus(
        focusNode: _pane,
        autofocus: true,
        skipTraversal: true,
        child: Listener(
          onPointerDown: (_) {
            if (!_pane.hasFocus) {
              _pane.requestFocus();
            }
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
            child: CcScrollArea(
              fadeStart: false,
              child: NotificationListener<Notification>(
                onNotification: _onScrollNotification,
                child: CustomScrollView(
                  key: const PageStorageKey('pipeline-runs-table'),
                  controller: _scroll,
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsetsDirectional.only(
                        end: AppSpacing.md,
                      ),
                      sliver: PipelineRunsTable(
                        runs: page,
                        queuePositions: widget.queuePositions,
                        now: DateTime.now(),
                        titleFor: (run) => widget.pipelineNames[run.pipelineId],
                        focusedRunId: widget.focusedRunId,
                        focusedRowKey: _focusedKey,
                        onOpen: widget.onOpen,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
