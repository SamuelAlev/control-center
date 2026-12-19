import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_fill.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_transform.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_commands.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:flutter/widgets.dart';

/// The bucket: a click pours the chosen colour into the shape under it.
/// It stays in hand, as a bucket does.
class CanvasFillTool extends CanvasTool {
  /// Creates a [CanvasFillTool].
  CanvasFillTool(super.board);

  @override
  MouseCursor get cursor => SystemMouseCursors.cell;

  @override
  void hover(CanvasPointer e) => board.hoverOver(
    board.readOnly ? null : canvasFillTargetAt(board.document, e.board),
  );

  @override
  void down(CanvasPointer e) {
    board
      ..hoverId = null
      ..fillAt(e.board);
  }
}

/// Draws the frame of an embedded page, then asks for its address.
class CanvasEmbedTool extends CanvasTool {
  /// Creates a [CanvasEmbedTool].
  CanvasEmbedTool(super.board);

  CanvasPoint? _origin;
  CanvasDocument? _start;
  String? _id;

  CanvasLinkNode _node(String id, CanvasRect rect) => CanvasLinkNode(
    id: id,
    rect: rect,
    // The start of an address, for the link bar to complete. Until it is
    // one, the node is a card and nothing is loaded.
    url: 'https://',
    embed: true,
    color: board.colorDefault,
  );

  @override
  void down(CanvasPointer e) {
    _origin = e.board;
    _start = board.document;
    _id = board.newId();
    board.begin();
  }

  @override
  void move(CanvasPointer e) {
    final origin = _origin;
    final start = _start;
    if (origin == null || start == null) {
      return;
    }
    final box = dragBox(origin, e.board, square: e.shift, fromCenter: e.alt);
    board.preview(start.putNode(_node(_id!, box)));
  }

  @override
  void up(CanvasPointer e) {
    final origin = _origin;
    final start = _start;
    final id = _id;
    _origin = null;
    _start = null;
    if (origin == null || start == null || id == null) {
      return;
    }
    final drawn = board.document.node(id);
    if (drawn == null ||
        drawn.rect.width * board.view.zoom < 80 ||
        drawn.rect.height * board.view.zoom < 60) {
      // A click, or too small a drag to hold a page: a usual size.
      board.preview(
        start.putNode(
          _node(id, CanvasRect(origin.x - 240, origin.y - 160, 480, 320)),
        ),
      );
    }
    // Always back to selecting: the address is typed next.
    board
      ..end()
      ..switchTool(CanvasToolKind.select)
      ..select({id})
      ..openLinkEditor();
  }

  @override
  void cancel() {
    _origin = null;
    _start = null;
    board.abort();
  }
}
