import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_shape_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_edge_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:flutter/widgets.dart';

/// Outlines what is under the pointer ([CanvasBoard.hoverId]) in [accent],
/// along its own outline: an ellipse as an ellipse, a pen stroke and an
/// edge along their line. A box round it would also take in whatever else
/// sits inside that box, which is what this is here to tell apart.
///
/// [canvas] is already in board pixels. The outline is lighter than a
/// selection and has no handles: it says what a click would pick, not what
/// is picked.
void paintCanvasHover(Canvas canvas, CanvasBoard board, Color accent) {
  final id = board.hoverId;
  if (id == null || board.selection.contains(id)) {
    return;
  }
  final zoom = board.view.zoom;
  final glow = Paint()
    ..color = accent.withValues(alpha: 0.35)
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  final edge = board.document.edge(id);
  if (edge != null) {
    final path = board.pathOf(edge);
    if (path != null) {
      canvas.drawPath(
        canvasEdgeLine(path),
        glow..strokeWidth = edge.style.strokeWidth + 6 / zoom,
      );
    }
    return;
  }
  final node = board.document.node(id);
  if (node == null) {
    return;
  }
  if (node is CanvasStrokeNode && node.absolutePoints.length > 1) {
    canvas.drawPath(
      canvasStrokeLine(node.absolutePoints),
      glow..strokeWidth = node.style.strokeWidth + 6 / zoom,
    );
    return;
  }
  // Just outside the node's own line, so both are seen.
  final outline = canvasShapePath(
    outlineShapeOf(node),
    node is CanvasTextNode ? node.style.corners : CanvasCorners.sharp,
    node.rect.inflate(3 / zoom).rect,
  );
  canvas
    ..drawPath(outline, Paint()..color = accent.withValues(alpha: 0.06))
    ..drawPath(
      outline,
      Paint()
        ..color = accent.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5 / zoom,
    );
}
