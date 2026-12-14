import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_cursor.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_frame_label_editor.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_resize_cursor.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_theme.dart';
import 'package:control_center/features/documents/presentation/editor/canvas_dark_mapping.dart';
import 'package:control_center/shared/widgets/swipe_navigation_gesture.dart';
import 'package:flutter/gestures.dart' show kMiddleMouseButton;
import 'package:flutter/widgets.dart' hide Element, SelectionOverlay;
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// The board itself: painting, pointer and gesture handling, and the inline
/// editors for text and frame labels.
///
/// Composed from markdraw's painters and controller rather than its
/// `EditorCanvas`, which mounts Material controls of its own.
class CanvasSurface extends StatefulWidget {
  /// Creates a [CanvasSurface].
  const CanvasSurface({super.key, required this.controller});

  /// The board's controller. The parent rebuilds this widget when it changes.
  final MarkdrawController controller;

  @override
  State<CanvasSurface> createState() => _CanvasSurfaceState();
}

class _CanvasSurfaceState extends State<CanvasSurface> {
  /// The pointer holding the middle button, which drags the view whatever
  /// the tool. Its events never reach the tool.
  int? _panPointer;

  /// Whether a pointer is down on the board.
  bool _pressed = false;

  /// The selection handle the press landed on, kept for the whole drag: the
  /// pointer can run ahead of the handle it is pulling.
  HandleType? _heldHandle;

  /// Whether the pointer is over the board rather than the chrome above it.
  bool _hovering = false;

  MarkdrawController get controller => widget.controller;

  MouseCursor get _cursor => canvasCursor(
    controller,
    panning: _panPointer != null,
    pressed: _pressed,
    heldHandle: _heldHandle,
  );

  /// The axis of the resize arrow painted at the pointer, when the board
  /// paints one. A drag keeps it while the pointer is off the board.
  double? get _resizeAxis => _hovering || _pressed
      ? canvasPaintedResizeAxis(
          controller,
          panning: _panPointer != null,
          pressed: _pressed,
          heldHandle: _heldHandle,
        )
      : null;

  // A pointer that went down on the board keeps delivering its moves and its
  // release here after the board is gone (the document closed or was replaced
  // mid-drag), when the controller is already disposed. Those are dropped.

  void _onPointerDown(PointerDownEvent e) {
    if (!mounted || _panPointer != null) {
      return;
    }
    if (e.buttons == kMiddleMouseButton) {
      setState(() => _panPointer = e.pointer);
      return;
    }
    // A click on the board takes the keyboard back from a field or slider
    // in the chrome.
    if (controller.editingTextElementId == null &&
        controller.editingFrameLabelId == null) {
      controller.keyboardFocusNode.requestFocus();
    }
    controller.mousePosition = e.localPosition;
    setState(() {
      _heldHandle = canvasHandleUnderPointer(controller);
      _pressed = true;
    });
    controller.onPointerDown(e.localPosition);
  }

  void _onPointerMove(PointerMoveEvent e) {
    if (!mounted) {
      return;
    }
    if (_panPointer == null) {
      controller.onPointerMove(e.localPosition, e.delta);
    } else if (e.pointer == _panPointer) {
      controller.applyResult(
        UpdateViewportResult(controller.editorState.viewport.pan(e.delta)),
      );
    }
  }

  /// Ends the middle-button drag, or the press when there is none. True
  /// when the event belonged to the tool.
  bool _release(PointerEvent e) {
    if (!mounted) {
      return false;
    }
    if (_panPointer == null) {
      setState(() {
        _pressed = false;
        _heldHandle = null;
      });
      return true;
    }
    if (e.pointer == _panPointer) {
      setState(() => _panPointer = null);
    }
    return false;
  }

  List<LinkIconInfo>? _linkIcons() {
    final selectedIds = controller.editorState.selectedIds;
    final icons = <LinkIconInfo>[
      for (final element in controller.editorState.scene.activeElements)
        // A selected element shows the link bar instead of the icon.
        if ((element.link?.isNotEmpty ?? false) &&
            !selectedIds.contains(element.id))
          LinkIconInfo(
            x: element.x,
            y: element.y,
            width: element.width,
            height: element.height,
          ),
    ];
    return icons.isEmpty ? null : icons;
  }

  @override
  Widget build(BuildContext context) {
    final tool = controller.activeTool;
    final overlay = tool.overlay;
    final marquee = overlay?.marqueeRect;
    // The board is stored in its light colours and recoloured here when the
    // app is dark.
    final dark = canvasIsDark(context);
    final background = canvasBoardColor(
      parseColor(controller.canvasBackgroundColor),
      dark: dark,
      themeCanvas: context.ds.canvas,
    );
    final scene = controller.editorState.scene;
    final preview = controller.buildPreviewElement(overlay);
    final pending = controller.flowchartCreator.isCreating
        ? controller.flowchartCreator.pendingElements
        : null;
    final draggingPoint = controller.isDraggingPointHandle();
    final mouse = controller.mousePosition;
    final resizeAxis = _resizeAxis;

    return ColoredBox(
      color: background,
      child: MouseRegion(
        cursor: _cursor,
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: Stack(
          children: [
            _PanZoomGestures(
              controller: controller,
              child: Listener(
                onPointerHover: (e) =>
                    controller.onPointerHover(e.localPosition),
                onPointerDown: _onPointerDown,
                onPointerMove: _onPointerMove,
                onPointerUp: (e) {
                  if (_release(e)) {
                    controller.onPointerUp(e.localPosition);
                  }
                },
                onPointerCancel: _release,
                onPointerSignal: controller.onPointerSignal,
                child: CustomPaint(
                  painter: StaticCanvasPainter(
                    scene: dark ? CanvasDarkScene.of(scene) : scene,
                    adapter: controller.adapter,
                    viewport: controller.editorState.viewport,
                    previewElement: dark && preview != null
                        ? canvasDarkElement(preview)
                        : preview,
                    editingElementId: controller.editingTextElementId,
                    resolvedImages: controller.resolveImages(),
                    pendingElements: dark && pending != null
                        ? canvasDarkElements(pending)
                        : pending,
                    gridSize: controller.gridSize,
                    isDarkBackground: background.computeLuminance() < 0.5,
                  ),
                  foregroundPainter: InteractiveCanvasPainter(
                    viewport: controller.editorState.viewport,
                    interactionMode: controller.interactionMode,
                    selection: draggingPoint
                        ? null
                        : controller.buildSelectionOverlay(),
                    marqueeRect: marquee == null
                        ? null
                        : Rect.fromLTWH(
                            marquee.left,
                            marquee.top,
                            marquee.size.width,
                            marquee.size.height,
                          ),
                    snapLines: overlay?.snapLines ?? const [],
                    bindTargetBounds: overlay?.bindTargetBounds,
                    bindTargetAngle: overlay?.bindTargetAngle ?? 0.0,
                    closeIndicatorCenter: overlay?.closeIndicatorCenter,
                    pointHandles: controller.buildPointHandles(),
                    midpointHandles: controller.buildMidpointHandles(),
                    segmentMidpoints: draggingPoint
                        ? null
                        : controller.buildSegmentMidpoints(),
                    creationPoints: overlay?.creationPoints,
                    creationBounds: overlay?.creationBounds,
                    laserTrail: tool is LaserTool ? tool.activeTrail : null,
                    linkIcons: _linkIcons(),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
            if (controller.editorState.activeToolType == ToolType.eraser &&
                mouse != null)
              Positioned(
                left: mouse.dx - 10,
                top: mouse.dy - 10,
                child: IgnorePointer(
                  child: CustomPaint(
                    size: const Size(20, 20),
                    painter: EraserCursorPainter(),
                  ),
                ),
              ),
            if (resizeAxis != null && mouse != null)
              Positioned(
                left: mouse.dx - CanvasResizeCursorPainter.extent / 2,
                top: mouse.dy - CanvasResizeCursorPainter.extent / 2,
                child: IgnorePointer(
                  child: CustomPaint(
                    size: const Size.square(CanvasResizeCursorPainter.extent),
                    painter: CanvasResizeCursorPainter(axis: resizeAxis),
                  ),
                ),
              ),
            if (controller.editingTextElementId != null)
              if (dark)
                // The field paints the text's stored colour itself.
                Positioned.fill(
                  child: ColorFiltered(
                    colorFilter: canvasDarkFilter,
                    child: Stack(
                      children: [TextEditingOverlay(controller: controller)],
                    ),
                  ),
                )
              else
                TextEditingOverlay(controller: controller),
            if (controller.editingFrameLabelId != null)
              CanvasFrameLabelEditor(
                key: ValueKey(controller.editingFrameLabelId),
                controller: controller,
              ),
          ],
        ),
      ),
    );
  }
}

/// Two-finger pan and pinch zoom, on a trackpad or a touch screen.
///
/// The controller's own scale handler restarts from the gesture's first
/// viewport on every update and adds only the last frame's movement, so a
/// two-finger scroll snaps back to where it began. This one measures from
/// the first focal point instead.
class _PanZoomGestures extends StatefulWidget {
  const _PanZoomGestures({required this.controller, required this.child});

  final MarkdrawController controller;
  final Widget child;

  @override
  State<_PanZoomGestures> createState() => _PanZoomGesturesState();
}

class _PanZoomGesturesState extends State<_PanZoomGestures> {
  ViewportState? _start;
  Offset _startFocal = Offset.zero;

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    return SwipeNavigationExclusion(
      child: GestureDetector(
        onScaleStart: (details) {
          _start = controller.editorState.viewport;
          _startFocal = details.localFocalPoint;
        },
        onScaleUpdate: (details) {
          final start = _start;
          if (start == null || details.pointerCount < 2) {
            return;
          }
          // Zoom about where the fingers landed, then carry that point along
          // with them.
          final config = controller.config;
          controller.applyResult(
            UpdateViewportResult(
              start
                  .zoomAt(
                    details.scale,
                    _startFocal,
                    minZoom: config.minZoom,
                    maxZoom: config.maxZoom,
                  )
                  .pan(details.localFocalPoint - _startFocal),
            ),
          );
        },
        onScaleEnd: (_) => _start = null,
        child: widget.child,
      ),
    );
  }
}
