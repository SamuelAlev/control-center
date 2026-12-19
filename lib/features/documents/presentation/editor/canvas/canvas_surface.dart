import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_cursor.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_live_layer.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_overlay_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_own_pointer.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_theme.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_text_editor.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:control_center/shared/widgets/swipe_navigation_gesture.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The board itself: what is drawn, the selection over it, and the pointer.
///
/// A press goes to the tool in hand. The middle button, the wheel, two
/// fingers and the trackpad move and zoom the view whatever the tool.
class CanvasSurface extends StatefulWidget {
  /// Creates a [CanvasSurface].
  const CanvasSurface({super.key, required this.board});

  /// The board.
  final CanvasBoard board;

  @override
  State<CanvasSurface> createState() => _CanvasSurfaceState();
}

class _CanvasSurfaceState extends State<CanvasSurface> {
  /// The pointer the tool has, if any.
  int? _toolPointer;

  /// The pointer panning with the middle button, if any.
  int? _panPointer;

  /// How many fingers are down: a second one takes the board from the tool.
  final _touches = <int>{};

  bool _hovering = false;

  CanvasBoard get _board => widget.board;

  CanvasPointer _pointer(PointerEvent e) => CanvasPointer(
    screen: e.localPosition,
    board: _board.view.toBoard(e.localPosition),
    touch: e.kind == PointerDeviceKind.touch,
  );

  // A pointer that went down on the board keeps delivering its moves and its
  // release here after the board is gone (the document closed or was replaced
  // mid-drag), when the board is already disposed. Those are dropped.

  void _onDown(PointerDownEvent e) {
    if (!mounted) {
      return;
    }
    if (e.kind == PointerDeviceKind.touch) {
      _touches.add(e.pointer);
      if (_touches.length > 1) {
        // Two fingers move the view; whatever one finger had begun is off.
        if (_toolPointer != null) {
          _toolPointer = null;
          _board.activeTool.cancel();
        }
        return;
      }
    }
    _board.closeLive();
    if (_toolPointer != null || _panPointer != null) {
      return;
    }
    if (e.buttons == kMiddleMouseButton) {
      setState(() => _panPointer = e.pointer);
      return;
    }
    if (e.buttons == kSecondaryMouseButton) {
      return;
    }
    if (_board.editing != null) {
      // A press outside the field ends typing; the press itself is spent.
      _board.commitPending();
      return;
    }
    // A click on the board takes the keyboard back from a field or slider
    // in the chrome.
    _board
      ..keyboardFocusNode.requestFocus()
      ..pointerScreen = e.localPosition;
    _toolPointer = e.pointer;
    _board.activeTool.down(_pointer(e));
  }

  void _onMove(PointerMoveEvent e) {
    if (!mounted) {
      return;
    }
    if (e.pointer == _panPointer) {
      _board.view = _board.view.pan(e.delta);
    } else if (e.pointer == _toolPointer) {
      _board.pointerScreen = e.localPosition;
      _board.activeTool.move(_pointer(e));
    }
  }

  void _onUp(PointerEvent e, {required bool cancelled}) {
    _touches.remove(e.pointer);
    if (!mounted) {
      return;
    }
    if (e.pointer == _panPointer) {
      setState(() => _panPointer = null);
    } else if (e.pointer == _toolPointer) {
      _toolPointer = null;
      if (cancelled) {
        _board.activeTool.cancel();
      } else {
        _board.activeTool.up(_pointer(e));
      }
    }
  }

  void _onHover(PointerHoverEvent e) {
    _board.pointerScreen = e.localPosition;
    _board.activeTool.hover(_pointer(e));
  }

  void _onSignal(PointerSignalEvent e) {
    if (e is PointerScaleEvent) {
      _board.view = _board.view.zoomBy(e.scale, e.localPosition);
      return;
    }
    if (e is! PointerScrollEvent) {
      return;
    }
    final keys = HardwareKeyboard.instance;
    if (keys.isControlPressed || keys.isMetaPressed) {
      // The wheel with Control or Command zooms about the pointer.
      final factor = (1 - e.scrollDelta.dy / 400).clamp(0.5, 2.0);
      _board.view = _board.view.zoomBy(factor, e.localPosition);
    } else {
      final delta = keys.isShiftPressed && e.scrollDelta.dx == 0
          ? Offset(e.scrollDelta.dy, 0)
          : e.scrollDelta;
      _board.view = _board.view.pan(-delta);
    }
  }

  MouseCursor get _cursor {
    if (_panPointer != null) {
      return SystemMouseCursors.grabbing;
    }
    final tool = _board.activeTool;
    final handle = tool.handle;
    return handle == null ? tool.cursor : canvasHandleCursor(handle);
  }

  @override
  Widget build(BuildContext context) {
    final board = _board;
    // The board is stored in its light colours and recoloured here when the
    // app is dark.
    final theme = CanvasSceneTheme.of(context);
    board.theme = theme;

    return ColoredBox(
      color: theme.board,
      child: MouseRegion(
        cursor: _cursor,
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() {
          _hovering = false;
          board.hoverId = null;
        }),
        child: Stack(
          children: [
            _PanZoomGestures(
              board: board,
              child: Listener(
                behavior: HitTestBehavior.opaque,
                onPointerHover: _onHover,
                onPointerDown: _onDown,
                onPointerMove: _onMove,
                onPointerUp: (e) => _onUp(e, cancelled: false),
                onPointerCancel: (e) => _onUp(e, cancelled: true),
                onPointerSignal: _onSignal,
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: CanvasBoardPainter(board),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
            CanvasLiveLayer(board: board),
            if (_hovering && _panPointer == null)
              CanvasOwnPointer(board: board),
            if (board.editing case final editing?)
              CanvasTextEditor(
                key: ValueKey((editing.id, editing.kind)),
                board: board,
              ),
          ],
        ),
      ),
    );
  }
}

/// Two fingers on a touch screen, or on a trackpad, move and zoom the view.
class _PanZoomGestures extends StatefulWidget {
  const _PanZoomGestures({required this.board, required this.child});

  final CanvasBoard board;
  final Widget child;

  @override
  State<_PanZoomGestures> createState() => _PanZoomGesturesState();
}

class _PanZoomGesturesState extends State<_PanZoomGestures> {
  CanvasView? _start;
  Offset _startFocal = Offset.zero;

  @override
  Widget build(BuildContext context) {
    final board = widget.board;
    return SwipeNavigationExclusion(
      child: GestureDetector(
        onScaleStart: (details) {
          _start = board.view;
          _startFocal = details.localFocalPoint;
        },
        onScaleUpdate: (details) {
          final start = _start;
          if (start == null || details.pointerCount < 2) {
            return;
          }
          // Zoom about where the fingers landed, then carry that point along
          // with them.
          board.view = start
              .zoomBy(details.scale, _startFocal)
              .pan(details.localFocalPoint - _startFocal);
        },
        onScaleEnd: (_) => _start = null,
        child: widget.child,
      ),
    );
  }
}
