import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_stroke.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_edge_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_palette.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_theme.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_text_layout.dart';
import 'package:flutter/widgets.dart';

/// The largest side of an exported picture, in pixels.
const double _maxSide = 4096;

/// The part of the board an export shows: everything drawn, labels
/// included, with a margin. Null for an empty board.
CanvasRect? canvasExportBounds(CanvasBoard board, CanvasSceneTheme theme) {
  final measure = canvasLabelMeasure(theme, board.layouts);
  final document = board.document;
  final boxes = <CanvasRect>[];
  for (final node in document.nodes) {
    boxes.add(node.rect.inflate(node.style.strokeWidth));
    if (node is CanvasGroupNode && node.label != null) {
      boxes.add(groupLabelRect(node, measure: measure));
    }
  }
  for (final edge in document.edges) {
    final path = board.pathOf(edge);
    if (path != null) {
      boxes.add(path.bounds.inflate(12 + edge.style.strokeWidth * 2));
      final label = edgeLabelRect(edge, path, measure: measure);
      if (label != null) {
        boxes.add(label);
      }
    }
  }
  return CanvasRect.unionAll(boxes)?.inflate(16);
}

/// The board as a PNG in its stored light colours, and the scale it was
/// drawn at (lower than [scale] for a very large board). Null for an empty
/// board.
Future<({Uint8List bytes, double scale})?> canvasToPng(
  CanvasBoard board, {
  double scale = 2,
}) async {
  final theme = CanvasSceneTheme.export(fontFamily: board.theme.fontFamily);
  final bounds = canvasExportBounds(board, theme);
  if (bounds == null) {
    return null;
  }
  final drawn = math.min(
    scale,
    math.min(_maxSide / bounds.width, _maxSide / bounds.height),
  );
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)
    ..drawColor(canvasPaper, BlendMode.src)
    ..scale(drawn)
    ..translate(-bounds.left, -bounds.top);
  paintCanvasScene(
    canvas,
    CanvasScene(
      document: board.document,
      theme: theme,
      layouts: board.layouts,
      pathOf: board.pathOf,
      images: board.images,
    ),
  );
  final picture = recorder.endRecording();
  try {
    final image = await picture.toImage(
      math.max((bounds.width * drawn).ceil(), 1),
      math.max((bounds.height * drawn).ceil(), 1),
    );
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data == null
          ? null
          : (bytes: data.buffer.asUint8List(), scale: drawn);
    } finally {
      image.dispose();
    }
  } finally {
    picture.dispose();
  }
}

String _hex(Color color) =>
    '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

String _n(double value) {
  final text = value.toStringAsFixed(2);
  return text.contains('.') ? text.replaceFirst(RegExp(r'\.?0+$'), '') : text;
}

const _escape = HtmlEscape(HtmlEscapeMode.attribute);

String _dash(CanvasStrokeStyle style, double width) => switch (style) {
  CanvasStrokeStyle.solid => '',
  CanvasStrokeStyle.dashed =>
    ' stroke-dasharray="${_n(width * 4)} ${_n(width * 3)}"',
  CanvasStrokeStyle.dotted =>
    ' stroke-dasharray="0.01 ${_n(width * 2.2)}" stroke-linecap="round"',
};

String _fontFamily(CanvasFont font) => switch (font) {
  CanvasFont.normal => 'system-ui, sans-serif',
  CanvasFont.code => 'ui-monospace, monospace',
};

/// The board as an SVG picture in its stored light colours. Text is set
/// line by line as it wraps on the board; its Markdown styling is not
/// carried over. Empty for an empty board.
Future<String> canvasToSvg(CanvasBoard board) async {
  final theme = CanvasSceneTheme.export(fontFamily: board.theme.fontFamily);
  final bounds = canvasExportBounds(board, theme);
  if (bounds == null) {
    return '';
  }
  final measure = canvasLabelMeasure(theme, board.layouts);
  final out = StringBuffer()
    ..write(
      '<svg xmlns="http://www.w3.org/2000/svg" '
      'viewBox="${_n(bounds.left)} ${_n(bounds.top)} '
      '${_n(bounds.width)} ${_n(bounds.height)}" '
      'width="${_n(bounds.width)}" height="${_n(bounds.height)}">\n',
    )
    ..write(
      '<rect x="${_n(bounds.left)}" y="${_n(bounds.top)}" '
      'width="${_n(bounds.width)}" height="${_n(bounds.height)}" '
      'fill="#ffffff"/>\n',
    );

  void text(
    String value,
    double x,
    double y,
    double size,
    Color color, {
    CanvasFont font = CanvasFont.normal,
    String anchor = 'start',
    int weight = 400,
  }) {
    out.write(
      '<text x="${_n(x)}" y="${_n(y)}" font-family="${_fontFamily(font)}" '
      'font-size="${_n(size)}" font-weight="$weight" text-anchor="$anchor" '
      'fill="${_hex(color)}" xml:space="preserve">'
      '${_escape.convert(value)}</text>\n',
    );
  }

  void lines(
    TextPainter painter,
    Offset at,
    double size,
    Color color,
    CanvasFont font,
  ) {
    final plain = painter.text?.toPlainText() ?? '';
    for (final line in painter.computeLineMetrics()) {
      final range = painter.getLineBoundary(
        painter.getPositionForOffset(
          Offset(line.left + 1, line.baseline - line.ascent / 2),
        ),
      );
      final value = plain.substring(range.start, range.end).trimRight();
      if (value.isNotEmpty) {
        text(
          value,
          at.dx + line.left,
          at.dy + line.baseline,
          size,
          color,
          font: font,
        );
      }
    }
  }

  for (final node in board.document.nodes) {
    if (node is! CanvasGroupNode) {
      continue;
    }
    final r = node.rect;
    final line = node.color == null ? theme.groupLine : theme.color(node.color);
    out.write(
      '<rect x="${_n(r.x)}" y="${_n(r.y)}" width="${_n(r.width)}" '
      'height="${_n(r.height)}" '
      '${node.style.background == null ? 'fill="${_hex(line)}" fill-opacity="0.06"' : 'fill="${_hex(theme.color(node.style.background))}"'} '
      'stroke="${_hex(line)}" stroke-width="1.5"/>\n',
    );
    final label = node.label;
    if (label != null && label.isNotEmpty) {
      final box = groupLabelRect(node, measure: measure);
      text(
        label,
        box.left + 2,
        box.bottom - 6,
        canvasGroupLabelFontSize,
        node.color == null ? theme.muted : line,
        weight: 500,
      );
    }
  }

  for (final edge in board.document.edges) {
    final path = board.pathOf(edge);
    if (path == null) {
      continue;
    }
    final color = _hex(theme.color(edge.color));
    final width = edge.style.strokeWidth;
    final points = path.points;
    final d = StringBuffer('M${_n(points.first.x)} ${_n(points.first.y)}');
    if (path.kind == CanvasEdgePathKind.curved) {
      d.write(
        ' C${_n(points[1].x)} ${_n(points[1].y)} ${_n(points[2].x)} '
        '${_n(points[2].y)} ${_n(points[3].x)} ${_n(points[3].y)}',
      );
    } else {
      for (final p in points.skip(1)) {
        d.write(' L${_n(p.x)} ${_n(p.y)}');
      }
    }
    out.write(
      '<path d="$d" fill="none" stroke="$color" stroke-width="${_n(width)}" '
      'stroke-linecap="round" stroke-linejoin="round" '
      'opacity="${_n(edge.style.opacity)}"'
      '${_dash(edge.style.strokeStyle, width)}/>\n',
    );
    for (final (head, tip, direction) in [
      (edge.fromHead, path.start, path.startDirection),
      (edge.toHead, path.end, path.endDirection),
    ]) {
      if (head == CanvasArrowhead.none) {
        continue;
      }
      final size = 8 + width * 2;
      final across = CanvasPoint(-direction.y, direction.x);
      final a = tip - direction * size + across * (size * 0.5);
      final b = tip - direction * size - across * (size * 0.5);
      final filled =
          head != CanvasArrowhead.arrow && head != CanvasArrowhead.bar;
      out.write(
        '<path d="M${_n(a.x)} ${_n(a.y)} L${_n(tip.x)} ${_n(tip.y)} '
        'L${_n(b.x)} ${_n(b.y)}${filled ? ' Z' : ''}" '
        'fill="${filled ? color : 'none'}" stroke="$color" '
        'stroke-width="${_n(width)}" stroke-linecap="round" '
        'stroke-linejoin="round"/>\n',
      );
    }
    final box = edgeLabelRect(edge, path, measure: measure);
    if (box != null) {
      out.write(
        '<rect x="${_n(box.x)}" y="${_n(box.y)}" width="${_n(box.width)}" '
        'height="${_n(box.height)}" fill="#ffffff"/>\n',
      );
      text(
        edge.label!,
        box.center.x,
        box.center.y + edge.style.fontSize * 0.35,
        edge.style.fontSize,
        theme.color(edge.color),
        anchor: 'middle',
        weight: 500,
      );
    }
  }

  for (final node in board.document.nodes) {
    final r = node.rect;
    final style = node.style;
    final color = theme.color(node.color);
    final stroke =
        'stroke="${_hex(color)}" stroke-width="${_n(style.strokeWidth)}" '
        'opacity="${_n(style.opacity)}"'
        '${_dash(style.strokeStyle, style.strokeWidth)}';
    final box =
        'x="${_n(r.x)}" y="${_n(r.y)}" width="${_n(r.width)}" '
        'height="${_n(r.height)}"';
    switch (node) {
      case CanvasGroupNode():
        break;
      case CanvasTextNode():
        final fill = style.background == null
            ? 'none'
            : _hex(theme.color(style.background));
        switch (style.shape) {
          case CanvasShape.none:
            break;
          case CanvasShape.rectangle:
            final rx = style.corners == CanvasCorners.sharp
                ? 0.0
                : math.min(12.0, math.min(r.width, r.height) * 0.2);
            out.write('<rect $box rx="${_n(rx)}" fill="$fill" $stroke/>\n');
          case CanvasShape.ellipse:
            out.write(
              '<ellipse cx="${_n(r.center.x)}" cy="${_n(r.center.y)}" '
              'rx="${_n(r.width / 2)}" ry="${_n(r.height / 2)}" '
              'fill="$fill" $stroke/>\n',
            );
          case CanvasShape.diamond:
            out.write(
              '<polygon points="${_n(r.center.x)},${_n(r.top)} '
              '${_n(r.right)},${_n(r.center.y)} ${_n(r.center.x)},'
              '${_n(r.bottom)} ${_n(r.left)},${_n(r.center.y)}" '
              'fill="$fill" stroke-linejoin="round" $stroke/>\n',
            );
        }
        if (node.text.isNotEmpty) {
          final inner = canvasTextBox(style.shape, r);
          final painter = board.layouts.layout(
            node.text,
            theme.textStyle(style.font, style.fontSize, color),
            minWidth: inner.width,
            maxWidth: inner.width,
            align: canvasTextAlign(style.textAlign),
          );
          final spare = inner.height - painter.height;
          lines(
            painter,
            Offset(inner.left, switch (style.verticalAlign) {
              CanvasVerticalAlign.top => inner.top,
              CanvasVerticalAlign.middle => inner.top + spare / 2,
              CanvasVerticalAlign.bottom => inner.top + spare,
            }),
            style.fontSize,
            color,
            style.font,
          );
        }
      case CanvasStrokeNode():
        final smooth = smoothStroke(node.absolutePoints);
        final d = StringBuffer('M${_n(smooth.start.x)} ${_n(smooth.start.y)}');
        for (final curve in smooth.curves) {
          d.write(
            ' Q${_n(curve.control.x)} ${_n(curve.control.y)} '
            '${_n(curve.end.x)} ${_n(curve.end.y)}',
          );
        }
        final poured = style.background;
        if (poured != null) {
          out.write('<path d="$d Z" fill="${_hex(theme.color(poured))}"/>\n');
        }
        out.write(
          '<path d="$d" fill="none" stroke-linecap="round" '
          'stroke-linejoin="round" $stroke/>\n',
        );
      case CanvasFileNode():
        final image = node.isBlob && node.kind == CanvasMediaKind.image
            ? board.images.of(node.file)
            : null;
        final data = await image?.toByteData(format: ui.ImageByteFormat.png);
        if (data != null) {
          out.write(
            '<image $box preserveAspectRatio="none" '
            'opacity="${_n(style.opacity)}" href="data:image/png;base64,'
            '${base64Encode(data.buffer.asUint8List())}"/>\n',
          );
        } else {
          out.write('<rect $box fill="${_hex(theme.card)}" $stroke/>\n');
          final inner = canvasTextBox(CanvasShape.rectangle, r);
          text(
            node.displayName,
            inner.left,
            inner.top + style.fontSize,
            style.fontSize * 0.8,
            theme.muted,
            font: CanvasFont.code,
          );
        }
      case CanvasLinkNode():
        out.write('<rect $box fill="${_hex(theme.card)}" $stroke/>\n');
        final inner = canvasTextBox(CanvasShape.rectangle, r);
        text(
          node.url,
          inner.left,
          inner.top + style.fontSize,
          style.fontSize * 0.8,
          theme.muted,
          font: CanvasFont.code,
        );
    }
  }
  out.write('</svg>\n');
  return out.toString();
}
