import 'dart:ui' show ClipOp;

import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_shape_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_edge_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_hover_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_select_tool.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tools.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:flutter/widgets.dart';

/// Paints the board itself: what is stored, as the reader's theme shows it.
class CanvasBoardPainter extends CustomPainter {
  /// Creates a [CanvasBoardPainter].
  CanvasBoardPainter(this.board) : super(repaint: board);

  /// The board.
  final CanvasBoard board;

  @override
  void paint(Canvas canvas, Size size) {
    final view = board.view;
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..scale(view.zoom)
      ..translate(-view.origin.x, -view.origin.y);
    paintCanvasScene(
      canvas,
      CanvasScene(
        document: board.document,
        theme: board.theme,
        layouts: board.layouts,
        pathOf: board.pathOf,
        images: board.images,
        editingId: board.editing?.id,
        faded: board.doomed,
      ),
      visible: view.visible(size),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(CanvasBoardPainter oldDelegate) => true;
}

/// Paints what is drawn over the board and is no part of it: the selection
/// and its handles, the selection box being dragged, guides, the node an
/// edge end would attach to, and the laser's trail.
class CanvasOverlayPainter extends CustomPainter {
  /// Creates a [CanvasOverlayPainter].
  CanvasOverlayPainter(
    this.board, {
    required this.accent,
    required this.muted,
    required this.paper,
  }) : super(repaint: board);

  /// The board.
  final CanvasBoard board;

  /// The colour of the selection.
  final Color accent;

  /// The colour of a locked selection.
  final Color muted;

  /// The fill of a handle.
  final Color paper;

  @override
  void paint(Canvas canvas, Size size) {
    final view = board.view;
    final line = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25;
    final lockedLine = Paint()
      ..color = muted
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25;

    // In board pixels, so outlines follow curves exactly.
    canvas
      ..save()
      ..scale(view.zoom)
      ..translate(-view.origin.x, -view.origin.y);
    final hair = 1.5 / view.zoom;
    paintCanvasHover(canvas, board, accent);
    for (final edge in board.selectedEdges) {
      final path = board.pathOf(edge);
      if (path != null) {
        // The highlight runs along the line and stops at its label, which
        // stays readable.
        final label = edgeLabelRect(edge, path, measure: board.measure);
        canvas.save();
        if (label != null) {
          canvas.clipRect(label.rect, clipOp: ClipOp.difference);
        }
        canvas
          ..drawPath(
            canvasEdgeLine(path),
            Paint()
              ..color = edge.locked ? muted : accent
              ..style = PaintingStyle.stroke
              ..strokeWidth = hair,
          )
          ..restore();
      }
    }
    final targetId = board.bindTargetId;
    final target = targetId == null ? null : board.document.node(targetId);
    if (target != null) {
      final grown = target.rect.inflate(4 / view.zoom);
      canvas.drawPath(
        canvasShapePath(
          outlineShapeOf(target),
          target is CanvasTextNode ? target.style.corners : CanvasCorners.round,
          grown.rect,
        ),
        Paint()
          ..color = accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2 / view.zoom,
      );
    }
    canvas.restore();

    if (target != null) {
      // The four places an end can be pinned to a side.
      for (final side in CanvasSide.values) {
        final at = view.toScreen(sideMidpoint(target.rect, side));
        canvas
          ..drawCircle(at, 4, Paint()..color = paper)
          ..drawCircle(at, 4, line);
      }
    }

    // The node in use has its own frame and nothing painted over it: an
    // outline around a page would take the pointer from all of it.
    final using = board.liveNodeId;
    final nodes = board.selectedNodes;
    final typing = board.editing != null;
    for (final node in nodes) {
      if (node.id != using && (!typing || nodes.length > 1)) {
        canvas.drawRect(
          view.rectToScreen(node.rect),
          node.locked ? lockedLine : line,
        );
      }
    }
    final box = using != null && board.selection.contains(using)
        ? null
        : board.handleBox;
    if (box != null) {
      final onScreen = view.rectToScreen(box);
      if (board.selection.length > 1) {
        canvas.drawRect(onScreen, line);
      }
      for (final handle in board.handlesOf(box)) {
        final at = Rect.fromCenter(
          center: view.toScreen(handle.on(box)),
          width: 8,
          height: 8,
        );
        canvas
          ..drawRect(at, Paint()..color = paper)
          ..drawRect(at, line);
      }
    }
    final ends = board.endsEdge;
    final endsPath = ends == null ? null : board.pathOf(ends);
    if (endsPath != null) {
      for (final point in [endsPath.start, endsPath.end]) {
        final at = view.toScreen(point);
        canvas
          ..drawCircle(at, 5, Paint()..color = paper)
          ..drawCircle(at, 5, line);
      }
    }

    final marquee = board.marquee;
    if (marquee != null) {
      final rect = view.rectToScreen(marquee);
      canvas
        ..drawRect(rect, Paint()..color = accent.withValues(alpha: 0.08))
        ..drawRect(rect, line);
    }
    for (final guide in board.guides) {
      canvas.drawLine(
        view.toScreen(guide.from),
        view.toScreen(guide.to),
        Paint()
          ..color = accent
          ..strokeWidth = 1,
      );
    }

    final laser = board.laser;
    if (laser.length > 1) {
      final newest = laser.last.$2;
      const life = CanvasLaserTool.life;
      for (var i = 1; i < laser.length; i++) {
        final age = (newest - laser[i].$2).inMicroseconds / life.inMicroseconds;
        final strength = (1 - age).clamp(0.0, 1.0);
        canvas.drawLine(
          view.toScreen(laser[i - 1].$1),
          view.toScreen(laser[i].$1),
          Paint()
            ..color = const Color(0xFFE5383B).withValues(alpha: strength)
            ..strokeWidth = 1 + 4 * strength
            ..strokeCap = StrokeCap.round,
        );
      }
    }
  }

  @override
  bool shouldRepaint(CanvasOverlayPainter oldDelegate) => true;
}

/// The ring that stands in for the pointer while the eraser is in hand.
class CanvasEraserRingPainter extends CustomPainter {
  /// Creates a [CanvasEraserRingPainter].
  const CanvasEraserRingPainter({required this.color, required this.paper});

  /// The ring.
  final Color color;

  /// Its inside.
  final Color paper;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 1;
    canvas
      ..drawCircle(
        centre,
        radius,
        Paint()..color = paper.withValues(alpha: 0.6),
      )
      ..drawCircle(
        centre,
        radius,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
  }

  @override
  bool shouldRepaint(CanvasEraserRingPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.paper != paper;
}
