import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_transform.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:flutter/services.dart';

/// The tools of the board.
enum CanvasToolKind {
  /// Picks, moves and resizes.
  select,

  /// Pans the board.
  hand,

  /// Draws freehand.
  pen,

  /// Removes what it is swept across.
  eraser,

  /// Draws an edge that ends in an arrow.
  arrow,

  /// Places text.
  text,

  /// Draws a box.
  rectangle,

  /// Draws an ellipse.
  ellipse,

  /// Draws a diamond.
  diamond,

  /// Draws an edge with no arrow.
  line,

  /// Draws a group's frame.
  frame,

  /// Points at things without changing the board.
  laser,

  /// Pours a colour into the shape under the pointer.
  fill,

  /// Draws a frame a web page is shown in.
  embed,
}

/// One pointer event as a tool sees it.
class CanvasPointer {
  /// Creates a [CanvasPointer].
  const CanvasPointer({
    required this.screen,
    required this.board,
    this.touch = false,
  });

  /// Where the pointer is on the surface.
  final Offset screen;

  /// Where that is on the board.
  final CanvasPoint board;

  /// Whether a finger made it, which needs larger targets than a mouse.
  final bool touch;

  static HardwareKeyboard get _keys => HardwareKeyboard.instance;

  /// Whether Shift is held: constrain.
  bool get shift => _keys.isShiftPressed;

  /// Whether Alt is held: from the centre, or duplicate.
  bool get alt => _keys.isAltPressed;

  /// Whether Control or Command is held: no snapping, no attaching.
  bool get ctrl => _keys.isControlPressed || _keys.isMetaPressed;
}

/// Something that takes the pointer on the board.
abstract class CanvasTool {
  /// Creates a tool working on [board].
  CanvasTool(this.board);

  /// The board.
  final CanvasBoard board;

  /// The cursor to show over the board.
  MouseCursor get cursor => SystemMouseCursors.precise;

  /// The resize handle under or held by the pointer, which has a cursor of
  /// its own.
  CanvasHandle? get handle => null;

  /// The pointer moved with nothing pressed.
  void hover(CanvasPointer e) {}

  /// The pointer went down.
  void down(CanvasPointer e) {}

  /// The pointer moved while down.
  void move(CanvasPointer e) {}

  /// The pointer came up.
  void up(CanvasPointer e) {}

  /// The gesture was taken away: put things back.
  void cancel() {}

  /// The tool is no longer needed.
  void dispose() {}
}
