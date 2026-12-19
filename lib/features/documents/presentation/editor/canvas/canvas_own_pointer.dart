import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_cursor.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_overlay_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_resize_cursor.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:flutter/widgets.dart';

/// The pointer the board draws itself: the eraser's ring, and the arrows of
/// a resize handle where the system has no cursor for them.
///
/// It follows [CanvasBoard.pointer] alone. A move of the mouse, pressed or
/// not, moves this and rebuilds nothing else: not the board, not its bars.
class CanvasOwnPointer extends StatelessWidget {
  /// Creates a [CanvasOwnPointer] for [board].
  const CanvasOwnPointer({super.key, required this.board});

  /// The board.
  final CanvasBoard board;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final handle = board.activeTool.handle;
    final erasing = board.tool == CanvasToolKind.eraser && !board.readOnly;
    final resizing = handle != null && canvasPaintsResizeCursor;
    if (!erasing && !resizing) {
      return const SizedBox.shrink();
    }
    final extent = erasing ? 20.0 : CanvasResizeCursorPainter.extent;
    final mark = IgnorePointer(
      child: CustomPaint(
        size: Size.square(extent),
        painter: erasing
            ? CanvasEraserRingPainter(color: t.fg, paper: t.panel)
            : CanvasResizeCursorPainter(axis: canvasHandleAxis(handle!)),
      ),
    );
    return ValueListenableBuilder(
      valueListenable: board.pointer,
      child: mark,
      builder: (context, at, mark) => at == null
          ? const SizedBox.shrink()
          // RTL carve-out: where the pointer is, in the board's own
          // left-to-right coordinates.
          : Positioned(
              left: at.dx - extent / 2,
              top: at.dy - extent / 2,
              child: mark!,
            ),
    );
  }
}
