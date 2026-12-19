import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_codec.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_blob_images.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_overlay_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_theme.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:control_center/shared/widgets/swipe_navigation_gesture.dart';
import 'package:flutter/gestures.dart' show PointerScrollEvent;
import 'package:flutter/widgets.dart';

/// A read-only picture of a board's JSON Canvas [source], for looking at a
/// revision without opening it.
///
/// The whole drawing is fitted to the box. Dragging pans, the wheel and a
/// pinch zoom, and a double tap goes back to the whole drawing. A source the
/// board cannot read is shown as its text, so nothing is hidden.
class CanvasRevisionPreview extends StatefulWidget {
  /// Creates a [CanvasRevisionPreview].
  const CanvasRevisionPreview({
    super.key,
    required this.workspaceId,
    required this.source,
    required this.semanticLabel,
  });

  /// The workspace whose blobs the board's pictures are.
  final String workspaceId;

  /// The JSON Canvas source of the revision.
  final String source;

  /// What a screen reader calls the picture.
  final String semanticLabel;

  @override
  State<CanvasRevisionPreview> createState() => _CanvasRevisionPreviewState();
}

class _CanvasRevisionPreviewState extends State<CanvasRevisionPreview> {
  /// Screen pixels kept clear around the fitted drawing.
  static const double _padding = 16;

  // Pictures arrive after the first paint; the board reports them, and its
  // painter repaints.
  final CanvasBoard _board = CanvasBoard()..readOnly = true;

  /// Whether [CanvasRevisionPreview.source] could be read as a board.
  bool _readable = true;

  /// Whether the reader moved the view, or it still shows the whole drawing.
  bool _moved = false;

  CanvasView? _gestureStart;
  Offset _gestureFocal = Offset.zero;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _board.images.urlOf = canvasBlobUrls(context, widget.workspaceId);
  }

  @override
  void didUpdateWidget(CanvasRevisionPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.workspaceId != widget.workspaceId) {
      _board.images.urlOf = canvasBlobUrls(context, widget.workspaceId);
    }
    if (oldWidget.source != widget.source) {
      _moved = false;
      _load();
    }
  }

  @override
  void dispose() {
    _board.dispose();
    super.dispose();
  }

  void _load() {
    final parsed = CanvasCodec.parse(widget.source);
    // An empty body is an empty board; anything else that is not a board is
    // shown as what it is.
    _readable = parsed.isCanvas || widget.source.trim().isEmpty;
    _board.load(parsed.document);
  }

  /// The view that shows the whole drawing in [size], never enlarged past
  /// its drawn size.
  CanvasView _fit(Size size) {
    final bounds = _board.document.bounds;
    if (bounds == null) {
      return const CanvasView();
    }
    return CanvasView.fit(
      bounds,
      size,
      padding: _padding,
      least: 0.0001,
    ).centredOn(bounds.center, size);
  }

  CanvasView _zoomed(CanvasView from, double factor, Offset focal) =>
      from.zoomBy(
        factor,
        focal,
        // A drawing far larger than the box is fitted below the editor's own
        // lower bound, and zooming must not snap it back up.
        min: math.min(CanvasView.minZoom, from.zoom),
      );

  void _move(CanvasView view) => setState(() {
    _moved = true;
    _board.view = view;
  });

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    if (!_readable) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Text(
          widget.source,
          style: CcFonts.code(
            textStyle: CcTypography.caption.copyWith(color: t.textSecondary),
          ),
        ),
      );
    }
    final theme = CanvasSceneTheme.of(context);
    _board.theme = theme;
    return Semantics(
      label: widget.semanticLabel,
      image: true,
      child: ClipRect(
        child: ColoredBox(
          color: theme.board,
          child: Directionality(
            // RTL carve-out: 2D whiteboard canvas coordinates are physical LTR.
            textDirection: TextDirection.ltr,
            child: LayoutBuilder(
              builder: (context, constraints) {
                _board.size = constraints.biggest;
                if (!_moved) {
                  _board.view = _fit(constraints.biggest);
                }
                return MouseRegion(
                  cursor: _gestureStart == null
                      ? SystemMouseCursors.grab
                      : SystemMouseCursors.grabbing,
                  child: Listener(
                    onPointerSignal: (e) {
                      if (e is PointerScrollEvent) {
                        _move(
                          _zoomed(
                            _board.view,
                            e.scrollDelta.dy < 0 ? 1.1 : 0.9,
                            e.localPosition,
                          ),
                        );
                      }
                    },
                    child: SwipeNavigationExclusion(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onDoubleTap: () => setState(() => _moved = false),
                        onScaleStart: (details) => setState(() {
                          _gestureStart = _board.view;
                          _gestureFocal = details.localFocalPoint;
                        }),
                        onScaleUpdate: (details) {
                          final start = _gestureStart;
                          if (start == null) {
                            return;
                          }
                          _move(
                            _zoomed(
                              start,
                              details.scale,
                              _gestureFocal,
                            ).pan(details.localFocalPoint - _gestureFocal),
                          );
                        },
                        onScaleEnd: (_) => setState(() => _gestureStart = null),
                        child: CustomPaint(
                          // The board's own painter, so the picture is the
                          // drawing itself.
                          painter: CanvasBoardPainter(_board),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
