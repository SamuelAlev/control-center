import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_stroke.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_card_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_edge_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_images.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_theme.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_text_layout.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:flutter/widgets.dart';

/// Everything one painting of a board needs. The same scene paints the
/// screen, the minimap, a revision and an exported picture.
class CanvasScene {
  /// Creates a [CanvasScene].
  const CanvasScene({
    required this.document,
    required this.theme,
    required this.layouts,
    required this.pathOf,
    this.images,
    this.editingId,
    this.faded = const {},
    this.only,
  });

  /// The board.
  final CanvasDocument document;

  /// How its colours and fonts come out.
  final CanvasSceneTheme theme;

  /// Its laid-out text.
  final CanvasTextLayouts layouts;

  /// The line each edge takes.
  final CanvasEdgePath? Function(CanvasEdge edge) pathOf;

  /// Its pictures, or null to show every picture as its card.
  final CanvasImages? images;

  /// The node or edge whose text is being typed in a field over the board,
  /// and is left out of the painting.
  final String? editingId;

  /// Nodes and edges shown faint: what the eraser has passed over.
  final Set<String> faded;

  /// When set, the only nodes and edges painted (and no group): a layer of
  /// the board drawn again above something laid over it.
  final Set<String>? only;
}

/// Paints [scene] in board pixels: the caller has already moved and scaled
/// [canvas]. Only what touches [visible] is painted, when it is given.
///
/// Groups go down first, then edges, then everything else, each in the
/// order the board lists it.
void paintCanvasScene(Canvas canvas, CanvasScene scene, {CanvasRect? visible}) {
  bool shown(CanvasRect box) =>
      visible == null || box.inflate(40).overlaps(visible);
  double fade(String id) => scene.faded.contains(id) ? 0.25 : 1;
  final only = scene.only;

  for (final node in scene.document.nodes) {
    if (only == null && node is CanvasGroupNode && shown(node.rect)) {
      _paintGroup(canvas, node, scene, fade(node.id));
    }
  }
  for (final edge in scene.document.edges) {
    if (only != null && !only.contains(edge.id)) {
      continue;
    }
    final path = scene.pathOf(edge);
    if (path != null && shown(path.bounds)) {
      paintCanvasEdge(
        canvas,
        edge,
        path,
        scene.theme,
        scene.layouts,
        fade: fade(edge.id),
        hideLabel: scene.editingId == edge.id,
      );
    }
  }
  for (final node in scene.document.nodes) {
    if (node is CanvasGroupNode ||
        !shown(node.rect) ||
        (only != null && !only.contains(node.id))) {
      continue;
    }
    final alpha = node.style.opacity * fade(node.id);
    switch (node) {
      case CanvasTextNode():
        _paintText(canvas, node, scene, alpha);
      case CanvasStrokeNode():
        _paintStroke(canvas, node, scene.theme, alpha);
      case CanvasFileNode():
        paintCanvasFile(canvas, node, scene, alpha);
      case CanvasLinkNode():
        paintCanvasLink(canvas, node, scene, alpha);
      case CanvasGroupNode():
        break;
    }
  }
}

/// The outline of a node shaped [shape] filling [rect].
Path canvasShapePath(CanvasShape shape, CanvasCorners corners, Rect rect) {
  switch (shape) {
    case CanvasShape.none:
      return Path();
    case CanvasShape.rectangle:
      if (corners == CanvasCorners.sharp) {
        return Path()..addRect(rect);
      }
      final radius = math.min(12.0, rect.shortestSide * 0.2);
      return Path()
        ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
    case CanvasShape.ellipse:
      return Path()..addOval(rect);
    case CanvasShape.diamond:
      return Path()..addPolygon([
        rect.topCenter,
        rect.centerRight,
        rect.bottomCenter,
        rect.centerLeft,
      ], true);
  }
}

void _paintText(
  Canvas canvas,
  CanvasTextNode node,
  CanvasScene scene,
  double alpha,
) {
  final theme = scene.theme;
  final style = node.style;
  final color = theme.color(node.color).withValues(alpha: alpha);
  if (style.shape != CanvasShape.none) {
    final outline = canvasShapePath(style.shape, style.corners, node.rect.rect);
    final background = style.background;
    if (background != null) {
      final fill = theme.color(background);
      canvas.drawPath(
        outline,
        Paint()..color = fill.withValues(alpha: fill.a * alpha),
      );
    }
    canvas.drawPath(
      canvasStrokePattern(outline, style.strokeStyle, style.strokeWidth),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = style.strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }
  if (node.text.isEmpty || scene.editingId == node.id) {
    return;
  }
  final box = canvasTextBox(style.shape, node.rect);
  final painter = scene.layouts.layout(
    node.text,
    theme.textStyle(style.font, style.fontSize, color),
    minWidth: box.width,
    maxWidth: box.width,
    align: canvasTextAlign(style.textAlign),
  );
  final spare = box.height - painter.height;
  final top = switch (style.verticalAlign) {
    CanvasVerticalAlign.top => box.top,
    CanvasVerticalAlign.middle => box.top + spare / 2,
    CanvasVerticalAlign.bottom => box.top + spare,
  };
  if (spare >= -0.5) {
    painter.paint(canvas, Offset(box.left, top));
    return;
  }
  // More text than the card holds: it is cut at the card's edge.
  canvas
    ..save()
    ..clipRect(node.rect.rect);
  painter.paint(canvas, Offset(box.left, math.max(top, box.top)));
  canvas.restore();
}

void _paintGroup(
  Canvas canvas,
  CanvasGroupNode node,
  CanvasScene scene,
  double fade,
) {
  final theme = scene.theme;
  final line = (node.color == null ? theme.groupLine : theme.color(node.color))
      .withValues(alpha: node.style.opacity * fade);
  final frame = node.rect.rect;
  final poured = node.style.background;
  final wash = poured == null
      ? line.withValues(alpha: line.a * 0.06)
      : theme.color(poured).withValues(alpha: node.style.opacity * fade);
  canvas
    ..drawRect(frame, Paint()..color = wash)
    ..drawRect(
      frame,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  final label = node.label;
  if (label == null || label.isEmpty || scene.editingId == node.id) {
    return;
  }
  final box = groupLabelRect(
    node,
    measure: canvasLabelMeasure(theme, scene.layouts),
  );
  scene.layouts
      .layout(
        label,
        canvasLabelStyle(
          theme,
          canvasGroupLabelFontSize,
          (node.color == null ? theme.muted : theme.color(node.color))
              .withValues(alpha: fade),
        ),
        markdown: false,
      )
      .paint(canvas, Offset(box.left + 2, box.top + 2));
}

/// The smoothed line a pen stroke through [points] is drawn along.
Path canvasStrokeLine(List<CanvasPoint> points) {
  final smooth = smoothStroke(points);
  final line = Path()..moveTo(smooth.start.x, smooth.start.y);
  for (final curve in smooth.curves) {
    line.quadraticBezierTo(
      curve.control.x,
      curve.control.y,
      curve.end.x,
      curve.end.y,
    );
  }
  return line;
}

void _paintStroke(
  Canvas canvas,
  CanvasStrokeNode node,
  CanvasSceneTheme theme,
  double alpha,
) {
  final color = theme.color(node.color).withValues(alpha: alpha);
  final width = node.style.strokeWidth;
  final points = node.absolutePoints;
  if (points.isEmpty) {
    return;
  }
  if (node.rect.width < 0.5 && node.rect.height < 0.5) {
    // A tap of the pen.
    canvas.drawCircle(points.first.offset, width * 0.6, Paint()..color = color);
    return;
  }
  final line = canvasStrokeLine(points);
  final poured = node.style.background;
  if (poured != null) {
    // The loop is closed straight across its ends to hold the fill.
    final fill = theme.color(poured);
    canvas.drawPath(
      Path.from(line)..close(),
      Paint()..color = fill.withValues(alpha: fill.a * alpha),
    );
  }
  canvas.drawPath(
    canvasStrokePattern(line, node.style.strokeStyle, width),
    Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round,
  );
}
