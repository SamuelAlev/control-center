/// Geometry helpers shared by the layout passes: node sizing per shape, point
/// de-duplication and axis swapping.
library;

import 'dart:ui' show Offset, Size;

import 'package:cc_markdown/src/mermaid/model.dart';

/// Whether [shape] needs extra room because its outline cuts into the label box
/// (diamonds, circles, hexagons, trapezoids).
({double widthFactor, double heightFactor, double minWidth}) shapeInflation(
  CcMermaidNodeShape shape,
) {
  return switch (shape) {
    CcMermaidNodeShape.diamond => (
      widthFactor: 1.45,
      heightFactor: 1.7,
      minWidth: 56,
    ),
    CcMermaidNodeShape.hexagon => (
      widthFactor: 1.3,
      heightFactor: 1.1,
      minWidth: 56,
    ),
    CcMermaidNodeShape.circle => (
      widthFactor: 1.35,
      heightFactor: 1.55,
      minWidth: 48,
    ),
    CcMermaidNodeShape.doubleCircle => (
      widthFactor: 1.5,
      heightFactor: 1.7,
      minWidth: 56,
    ),
    CcMermaidNodeShape.trapezoid || CcMermaidNodeShape.trapezoidAlt => (
      widthFactor: 1.45,
      heightFactor: 1,
      minWidth: 64,
    ),
    CcMermaidNodeShape.parallelogram || CcMermaidNodeShape.parallelogramAlt => (
      widthFactor: 1.3,
      heightFactor: 1,
      minWidth: 64,
    ),
    CcMermaidNodeShape.cylinder => (
      widthFactor: 1.05,
      heightFactor: 1.35,
      minWidth: 56,
    ),
    CcMermaidNodeShape.subroutine => (
      widthFactor: 1.15,
      heightFactor: 1,
      minWidth: 56,
    ),
    CcMermaidNodeShape.asymmetric => (
      widthFactor: 1.2,
      heightFactor: 1,
      minWidth: 56,
    ),
    CcMermaidNodeShape.stadium => (
      widthFactor: 1.12,
      heightFactor: 1,
      minWidth: 56,
    ),
    _ => (widthFactor: 1, heightFactor: 1, minWidth: 40),
  };
}

/// Drops points that repeat the previous one (a zero-length segment has no
/// direction, so an arrowhead built from it would point nowhere).
List<Offset> dedupePoints(List<Offset> points) {
  final out = <Offset>[];
  for (final point in points) {
    if (out.isEmpty || (point - out.last).distance > 0.01) {
      out.add(point);
    }
  }
  if (out.length == 1 && points.length > 1) {
    out.add(points.last);
  }
  return out;
}

/// A [Size] with its axes swapped — the trick that lets one top-down layout
/// serve `LR`/`RL` graphs (swap in, swap the coordinates back out).
Size swapAxes(Size size) => Size(size.height, size.width);
