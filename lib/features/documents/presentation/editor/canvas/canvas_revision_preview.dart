import 'dart:math' as math;

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_theme.dart';
import 'package:control_center/shared/widgets/swipe_navigation_gesture.dart';
import 'package:flutter/gestures.dart' show PointerScrollEvent;
import 'package:flutter/widgets.dart' hide Element;
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// A read-only picture of a board's `.markdraw` [source], for looking at a
/// revision without opening it.
///
/// The whole drawing is fitted to the box. Dragging pans, the wheel and a
/// pinch zoom, and a double tap goes back to the whole drawing. A source the
/// board cannot read is shown as its text, so nothing is hidden.
class CanvasRevisionPreview extends StatefulWidget {
  /// Creates a [CanvasRevisionPreview].
  const CanvasRevisionPreview({
    super.key,
    required this.source,
    required this.semanticLabel,
  });

  /// The `.markdraw` source of the revision.
  final String source;

  /// What a screen reader calls the picture.
  final String semanticLabel;

  @override
  State<CanvasRevisionPreview> createState() => _CanvasRevisionPreviewState();
}

class _CanvasRevisionPreviewState extends State<CanvasRevisionPreview> {
  /// Screen pixels kept clear around the fitted drawing.
  static const double _padding = 16;

  late final MarkdrawController _controller;

  /// Whether [CanvasRevisionPreview.source] could be read as a board.
  bool _readable = true;

  /// Where the reader moved the view, or null while it shows the whole
  /// drawing.
  ViewportState? _view;

  ViewportState? _gestureStart;
  Offset _gestureFocal = Offset.zero;

  @override
  void initState() {
    super.initState();
    // Decoded pictures arrive after the first paint; the controller reports
    // them.
    _controller = MarkdrawController()..addListener(_repaint);
    _load();
  }

  @override
  void didUpdateWidget(CanvasRevisionPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source != widget.source) {
      _view = null;
      _load();
    }
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_repaint)
      ..dispose();
    super.dispose();
  }

  void _repaint() {
    if (mounted) {
      setState(() {});
    }
  }

  void _load() {
    _readable = true;
    if (widget.source.trim().isEmpty) {
      _controller.loadScene(Scene());
      return;
    }
    try {
      _controller.loadFromContent(widget.source, 'revision.markdraw');
    } on Object {
      _readable = false;
    }
  }

  /// The view that shows the whole drawing in [size], never enlarged past
  /// its drawn size.
  ViewportState _fit(Size size) {
    final bounds = ExportBounds.compute(_controller.editorState.scene);
    final fit = const ViewportState().fitToBounds(
      bounds,
      size,
      padding: _padding,
    );
    if (bounds == null || fit.zoom <= 1) {
      return fit;
    }
    final center = bounds.center;
    return ViewportState(
      offset: Offset(center.x - size.width / 2, center.y - size.height / 2),
    );
  }

  ViewportState _zoomed(ViewportState from, double factor, Offset focal) {
    final config = _controller.config;
    return from.zoomAt(
      factor,
      focal,
      // A drawing far larger than the box is fitted below the editor's own
      // lower bound, and zooming must not snap it back up.
      minZoom: math.min(config.minZoom, from.zoom),
      maxZoom: config.maxZoom,
    );
  }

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
    final dark = canvasIsDark(context);
    final scene = _controller.editorState.scene;
    return Semantics(
      label: widget.semanticLabel,
      image: true,
      child: ClipRect(
        child: ColoredBox(
          color: canvasBoardColor(
            parseColor(_controller.canvasBackgroundColor),
            dark: dark,
            themeCanvas: t.canvas,
          ),
          child: Directionality(
            // RTL carve-out: 2D whiteboard canvas coordinates are physical LTR.
            textDirection: TextDirection.ltr,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final view = _view ?? _fit(constraints.biggest);
                return MouseRegion(
                  cursor: _gestureStart == null
                      ? SystemMouseCursors.grab
                      : SystemMouseCursors.grabbing,
                  child: Listener(
                    onPointerSignal: (e) {
                      if (e is PointerScrollEvent) {
                        setState(
                          () => _view = _zoomed(
                            view,
                            e.scrollDelta.dy < 0 ? 1.1 : 0.9,
                            e.localPosition,
                          ),
                        );
                      }
                    },
                    child: SwipeNavigationExclusion(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onDoubleTap: () => setState(() => _view = null),
                        onScaleStart: (details) => setState(() {
                          _gestureStart = view;
                          _gestureFocal = details.localFocalPoint;
                        }),
                        onScaleUpdate: (details) {
                          final start = _gestureStart;
                          if (start == null) {
                            return;
                          }
                          setState(
                            () => _view = _zoomed(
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
                          painter: StaticCanvasPainter(
                            scene: dark ? CanvasDarkScene.of(scene) : scene,
                            adapter: _controller.adapter,
                            viewport: view,
                            resolvedImages: _controller.resolveImages(),
                          ),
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
