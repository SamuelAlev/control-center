import 'dart:convert';

import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';

/// What reading a `.canvas` body gave.
class CanvasParseResult {
  /// Creates a [CanvasParseResult].
  const CanvasParseResult({
    required this.document,
    required this.isCanvas,
    this.issues = const [],
  });

  /// The board that could be read: empty when [isCanvas] is false.
  final CanvasDocument document;

  /// Whether the body was a JSON object at all. False for anything else,
  /// an empty body included.
  final bool isCanvas;

  /// What was left out and why, one line each, for whoever wrote the body.
  final List<String> issues;
}

/// Reads and writes boards as JSON Canvas 1.0 (`.canvas`, jsoncanvas.org).
///
/// Every file written here is valid JSON Canvas: only the four node types,
/// and a node at both ends of every edge. What the format has no word for
/// rides in extra attributes, which other applications ignore:
///
/// - `style` on a node or an edge: how it is drawn ([CanvasNodeStyle],
///   [CanvasEdgeStyle], and an edge's arrowheads beyond `none`/`arrow`).
/// - `locked` on a node or an edge.
/// - `points` on a `group` node: a pen stroke, as `[x, y]` pairs measured
///   from the node's corner. Another application shows an empty frame.
/// - `anchor` on a zero-size `group` node: the loose end of an edge that is
///   attached to nothing. Another application still draws the edge.
///
/// Reading never throws. A body from an agent or another application is
/// untrusted: numbers must be finite and within [maxCoordinate], counts are
/// capped, duplicate ids and edges to nodes that do not exist are dropped,
/// and each thing left out is named in [CanvasParseResult.issues].
// ignore: avoid_classes_with_only_static_members
abstract final class CanvasCodec {
  /// Most nodes a board is read with.
  static const int maxNodes = 5000;

  /// Most edges a board is read with.
  static const int maxEdges = 10000;

  /// Most points one pen stroke is read with.
  static const int maxStrokePoints = 20000;

  /// Farthest a coordinate may be from the origin, and the largest a size
  /// may be.
  static const double maxCoordinate = 10000000;

  /// The body of a board with nothing on it.
  static const String emptyBody = '{\n\t"nodes":[],\n\t"edges":[]\n}';

  /// Whether [body] is a board at all: a JSON object. What a canvas document
  /// is held to when it is saved; [parse] then reads what it can of it.
  static bool isCanvasBody(String body) {
    try {
      return jsonDecode(body) is Map;
    } on FormatException {
      return false;
    }
  }

  /// Reads [body]. See the class comment for what is tolerated.
  static CanvasParseResult parse(String body) {
    Object? decoded;
    try {
      decoded = jsonDecode(body);
    } on FormatException {
      decoded = null;
    }
    if (decoded is! Map) {
      return CanvasParseResult(
        document: CanvasDocument.empty,
        isCanvas: false,
        issues: const ['The body is not a JSON object.'],
      );
    }
    return _Reader().read(decoded);
  }

  /// Writes [document]: one node or edge per line, keys in a fixed order,
  /// positions and sizes as whole pixels. Reading the result and writing it
  /// again gives the same text.
  static String encode(CanvasDocument document) => _Writer().write(document);
}

const _nodeKeys = {
  'id', 'type', 'x', 'y', 'width', 'height', 'color', 'style', 'locked', //
  'text', 'file', 'subpath', 'url', 'label', 'points', 'anchor', //
  'name', 'mime', 'embed',
};

const _edgeKeys = {
  'id', 'fromNode', 'fromSide', 'fromEnd', 'toNode', 'toSide', 'toEnd', //
  'color', 'label', 'style', 'locked',
};

const _nodeStyleKeys = {
  'shape', 'background', 'strokeWidth', 'strokeStyle', 'corners', //
  'opacity', 'fontSize', 'font', 'textAlign', 'verticalAlign',
};

const _edgeStyleKeys = {
  'path', 'strokeWidth', 'strokeStyle', 'opacity', 'fontSize', //
  'fromHead', 'toHead',
};

class _Reader {
  final issues = <String>[];
  final nodes = <CanvasNode>[];
  final nodeIds = <String>{};
  final anchors = <String, CanvasPoint>{};

  CanvasParseResult read(Map<Object?, Object?> root) {
    final rawNodes = root['nodes'];
    if (rawNodes is List) {
      for (final raw in rawNodes) {
        if (nodes.length >= CanvasCodec.maxNodes) {
          issues.add('Only the first ${CanvasCodec.maxNodes} nodes are kept.');
          break;
        }
        _node(raw);
      }
    } else if (rawNodes != null) {
      issues.add('"nodes" is not an array.');
    }

    final edges = <CanvasEdge>[];
    final edgeIds = <String>{};
    final rawEdges = root['edges'];
    if (rawEdges is List) {
      for (final raw in rawEdges) {
        if (edges.length >= CanvasCodec.maxEdges) {
          issues.add('Only the first ${CanvasCodec.maxEdges} edges are kept.');
          break;
        }
        final edge = _edge(raw);
        if (edge == null) {
          continue;
        }
        if (nodeIds.contains(edge.id) || !edgeIds.add(edge.id)) {
          issues.add('Edge "${edge.id}": the id is already used.');
          continue;
        }
        edges.add(edge);
      }
    } else if (rawEdges != null) {
      issues.add('"edges" is not an array.');
    }

    return CanvasParseResult(
      document: CanvasDocument(
        nodes: nodes,
        edges: edges,
        extra: _extra(root, const {'nodes', 'edges'}),
      ),
      isCanvas: true,
      issues: List.unmodifiable(issues),
    );
  }

  void _node(Object? raw) {
    if (raw is! Map) {
      issues.add('A node is not an object.');
      return;
    }
    final id = raw['id'];
    if (id is! String || id.isEmpty) {
      issues.add('A node has no "id".');
      return;
    }
    final x = _number(raw['x']);
    final y = _number(raw['y']);
    final width = _number(raw['width']);
    final height = _number(raw['height']);
    if (x == null || y == null || width == null || height == null) {
      issues.add('Node "$id": x, y, width and height must be numbers.');
      return;
    }
    if (nodeIds.contains(id) || anchors.containsKey(id)) {
      issues.add('Node "$id": the id is already used.');
      return;
    }
    final rect = CanvasRect(x, y, width.abs(), height.abs());
    final type = raw['type'];

    if (type == 'group' && raw['anchor'] == true) {
      anchors[id] = rect.topLeft;
      return;
    }

    final color = CanvasColor.tryParse(raw['color']);
    final rawStyle = raw['style'];
    final style = _nodeStyle(rawStyle);
    final locked = raw['locked'] == true;
    final extra = _extra(raw, _nodeKeys);
    if (rawStyle is Map) {
      final unknown = _extra(rawStyle, _nodeStyleKeys);
      if (unknown.isNotEmpty) {
        extra['style'] = unknown;
      }
    }

    final CanvasNode node;
    switch (type) {
      case 'text':
        final text = raw['text'];
        node = CanvasTextNode(
          id: id,
          rect: rect,
          text: text is String ? text : '',
          color: color,
          style: style,
          locked: locked,
          extra: extra,
        );
      case 'file':
        final file = raw['file'];
        if (file is! String || file.isEmpty) {
          issues.add('Node "$id": a file node needs "file".');
          return;
        }
        final subpath = raw['subpath'];
        final name = raw['name'];
        final mime = raw['mime'];
        node = CanvasFileNode(
          id: id,
          rect: rect,
          file: file,
          subpath: subpath is String && subpath.isNotEmpty ? subpath : null,
          name: name is String && name.isNotEmpty ? name : null,
          mime: mime is String && mime.isNotEmpty ? mime : null,
          color: color,
          style: style,
          locked: locked,
          extra: extra,
        );
      case 'link':
        final url = raw['url'];
        if (url is! String || url.isEmpty) {
          issues.add('Node "$id": a link node needs "url".');
          return;
        }
        node = CanvasLinkNode(
          id: id,
          rect: rect,
          url: url,
          embed: raw['embed'] == true,
          color: color,
          style: style,
          locked: locked,
          extra: extra,
        );
      case 'group':
        final points = _points(id, raw['points']);
        if (points != null) {
          node = CanvasStrokeNode(
            id: id,
            rect: rect,
            points: points,
            color: color,
            style: style,
            locked: locked,
            extra: extra,
          );
        } else {
          final label = raw['label'];
          node = CanvasGroupNode(
            id: id,
            rect: rect,
            label: label is String && label.trim().isNotEmpty ? label : null,
            color: color,
            style: style,
            locked: locked,
            extra: extra,
          );
        }
      default:
        issues.add(
          'Node "$id": type must be text, file, link or group, not '
          '"${type ?? ''}".',
        );
        return;
    }
    nodeIds.add(id);
    nodes.add(node);
  }

  List<CanvasPoint>? _points(String id, Object? raw) {
    if (raw is! List) {
      return null;
    }
    final points = <CanvasPoint>[];
    for (final pair in raw) {
      if (points.length >= CanvasCodec.maxStrokePoints) {
        issues.add(
          'Node "$id": only the first ${CanvasCodec.maxStrokePoints} points '
          'of the stroke are kept.',
        );
        break;
      }
      if (pair is List && pair.length >= 2) {
        final x = _number(pair[0]);
        final y = _number(pair[1]);
        if (x != null && y != null) {
          points.add(CanvasPoint(x, y));
        }
      }
    }
    return points.isEmpty ? null : points;
  }

  CanvasEdge? _edge(Object? raw) {
    if (raw is! Map) {
      issues.add('An edge is not an object.');
      return null;
    }
    final id = raw['id'];
    if (id is! String || id.isEmpty) {
      issues.add('An edge has no "id".');
      return null;
    }
    final from = _end(id, raw['fromNode'], raw['fromSide'], 'fromNode');
    final to = _end(id, raw['toNode'], raw['toSide'], 'toNode');
    if (from == null || to == null) {
      return null;
    }
    if (from is CanvasAttachedEnd &&
        to is CanvasAttachedEnd &&
        from.nodeId == to.nodeId) {
      issues.add('Edge "$id": both ends are on the same node.');
      return null;
    }
    final rawStyle = raw['style'];
    final styleMap = rawStyle is Map ? rawStyle : const <Object?, Object?>{};
    final extra = _extra(raw, _edgeKeys);
    final unknown = _extra(styleMap, _edgeStyleKeys);
    if (unknown.isNotEmpty) {
      extra['style'] = unknown;
    }
    final label = raw['label'];
    return CanvasEdge(
      id: id,
      from: from,
      to: to,
      fromHead: _head(raw['fromEnd'], styleMap['fromHead'], whenAbsent: false),
      toHead: _head(raw['toEnd'], styleMap['toHead'], whenAbsent: true),
      color: CanvasColor.tryParse(raw['color']),
      label: label is String && label.trim().isNotEmpty ? label : null,
      style: CanvasEdgeStyle(
        path:
            CanvasEdgePathKind.tryParse(styleMap['path']) ??
            CanvasEdgeStyle.plain.path,
        strokeWidth: _within(styleMap['strokeWidth'], 0.25, 64) ?? 2,
        strokeStyle:
            CanvasStrokeStyle.tryParse(styleMap['strokeStyle']) ??
            CanvasStrokeStyle.solid,
        opacity: _within(styleMap['opacity'], 0, 1) ?? 1,
        fontSize: _within(styleMap['fontSize'], 4, 400) ?? 14,
      ),
      locked: raw['locked'] == true,
      extra: extra,
    );
  }

  /// The arrowhead at one end: the JSON Canvas attribute says whether there
  /// is one, and the style may say which.
  CanvasArrowhead _head(
    Object? specEnd,
    Object? styled, {
    required bool whenAbsent,
  }) {
    final hasHead = switch (specEnd) {
      'none' => false,
      'arrow' => true,
      _ => whenAbsent,
    };
    if (!hasHead) {
      return CanvasArrowhead.none;
    }
    final head = CanvasArrowhead.tryParse(styled);
    return head == null || head == CanvasArrowhead.none
        ? CanvasArrowhead.arrow
        : head;
  }

  CanvasEdgeEnd? _end(String id, Object? node, Object? side, String key) {
    if (node is! String || node.isEmpty) {
      issues.add('Edge "$id": "$key" is missing.');
      return null;
    }
    final anchor = anchors[node];
    if (anchor != null) {
      return CanvasFreeEnd(anchor);
    }
    if (!nodeIds.contains(node)) {
      issues.add('Edge "$id": "$key" names "$node", which is not a node.');
      return null;
    }
    return CanvasAttachedEnd(node, side: CanvasSide.tryParse(side));
  }

  CanvasNodeStyle _nodeStyle(Object? raw) {
    if (raw is! Map) {
      return CanvasNodeStyle.plain;
    }
    const plain = CanvasNodeStyle.plain;
    return CanvasNodeStyle(
      shape: CanvasShape.tryParse(raw['shape']) ?? plain.shape,
      background: CanvasColor.tryParse(raw['background']),
      strokeWidth: _within(raw['strokeWidth'], 0.25, 64) ?? plain.strokeWidth,
      strokeStyle:
          CanvasStrokeStyle.tryParse(raw['strokeStyle']) ?? plain.strokeStyle,
      corners: CanvasCorners.tryParse(raw['corners']) ?? plain.corners,
      opacity: _within(raw['opacity'], 0, 1) ?? plain.opacity,
      fontSize: _within(raw['fontSize'], 4, 400) ?? plain.fontSize,
      font: CanvasFont.tryParse(raw['font']) ?? plain.font,
      textAlign: CanvasTextAlign.tryParse(raw['textAlign']) ?? plain.textAlign,
      verticalAlign:
          CanvasVerticalAlign.tryParse(raw['verticalAlign']) ??
          plain.verticalAlign,
    );
  }

  /// A finite number no farther out than the board reaches, or null.
  double? _number(Object? raw) {
    if (raw is! num || !raw.isFinite) {
      return null;
    }
    final value = raw.toDouble();
    return value.abs() > CanvasCodec.maxCoordinate ? null : value;
  }

  /// A number held between [low] and [high], or null when it is not one.
  double? _within(Object? raw, double low, double high) {
    if (raw is! num || !raw.isFinite) {
      return null;
    }
    return raw.toDouble().clamp(low, high);
  }

  /// The attributes of [raw] outside [known], as plain JSON values.
  Map<String, Object?> _extra(Map<Object?, Object?> raw, Set<String> known) => {
    for (final entry in raw.entries)
      if (entry.key case final String key when !known.contains(key))
        key: entry.value,
  };
}

class _Writer {
  final _out = StringBuffer();

  String write(CanvasDocument document) {
    final taken = {
      for (final n in document.nodes) n.id,
      for (final e in document.edges) e.id,
    };
    final anchorLines = <String>[];
    final edgeLines = <String>[];
    for (final edge in document.edges) {
      String endId(CanvasEdgeEnd end, String suffix) {
        switch (end) {
          case CanvasAttachedEnd(:final nodeId):
            return nodeId;
          case CanvasFreeEnd(:final point):
            var id = '${edge.id}:$suffix';
            while (!taken.add(id)) {
              id = '$id+';
            }
            anchorLines.add(
              _object({
                'id': id,
                'type': 'group',
                'x': _whole(point.x),
                'y': _whole(point.y),
                'width': 0,
                'height': 0,
                'anchor': true,
              }),
            );
            return id;
        }
      }

      final from = endId(edge.from, 'from');
      final to = endId(edge.to, 'to');
      edgeLines.add(_object(_edge(edge, from, to)));
    }
    final nodeLines = [
      for (final node in document.nodes) _object(_node(node)),
      ...anchorLines,
    ];

    _out.write('{\n');
    _array('nodes', nodeLines);
    _out.write(',\n');
    _array('edges', edgeLines);
    final extraKeys = document.extra.keys.toList()..sort();
    for (final key in extraKeys) {
      _out
        ..write(',\n\t')
        ..write(jsonEncode(key))
        ..write(':')
        ..write(jsonEncode(document.extra[key]));
    }
    _out.write('\n}');
    return _out.toString();
  }

  void _array(String key, List<String> lines) {
    _out.write('\t"$key":[');
    if (lines.isNotEmpty) {
      _out
        ..write('\n\t\t')
        ..write(lines.join(',\n\t\t'))
        ..write('\n\t');
    }
    _out.write(']');
  }

  String _object(Map<String, Object?> map) => jsonEncode(map);

  Map<String, Object?> _node(CanvasNode node) {
    final rect = node.rect.rounded;
    final extra = Map<String, Object?>.of(node.extra);
    final unknownStyle = extra.remove('style');
    final style = <String, Object?>{
      if (unknownStyle is Map)
        for (final entry in unknownStyle.entries) '${entry.key}': entry.value,
      ..._nodeStyle(node.style),
    };
    final extraKeys = extra.keys.toList()..sort();
    return {
      'id': node.id,
      'type': node.type,
      ...switch (node) {
        CanvasTextNode(:final text) => {'text': text},
        CanvasFileNode(:final file, :final subpath, :final name, :final mime) =>
          {'file': file, 'subpath': ?subpath, 'name': ?name, 'mime': ?mime},
        CanvasLinkNode(:final url, :final embed) => {
          'url': url,
          if (embed) 'embed': true,
        },
        CanvasGroupNode(:final label) => {'label': ?label},
        CanvasStrokeNode(:final points) => {
          'points': [
            for (final p in points) [_tenth(p.x), _tenth(p.y)],
          ],
        },
      },
      'x': rect.x.toInt(),
      'y': rect.y.toInt(),
      'width': rect.width.toInt(),
      'height': rect.height.toInt(),
      if (node.color != null) 'color': node.color!.value,
      if (style.isNotEmpty) 'style': style,
      if (node.locked) 'locked': true,
      for (final key in extraKeys) key: extra[key],
    };
  }

  Map<String, Object?> _nodeStyle(CanvasNodeStyle style) {
    const plain = CanvasNodeStyle.plain;
    return {
      if (style.shape != plain.shape) 'shape': style.shape.name,
      if (style.background != null) 'background': style.background!.value,
      if (style.strokeWidth != plain.strokeWidth)
        'strokeWidth': _trim(style.strokeWidth),
      if (style.strokeStyle != plain.strokeStyle)
        'strokeStyle': style.strokeStyle.name,
      if (style.corners != plain.corners) 'corners': style.corners.name,
      if (style.opacity != plain.opacity) 'opacity': _trim(style.opacity),
      if (style.fontSize != plain.fontSize) 'fontSize': _trim(style.fontSize),
      if (style.font != plain.font) 'font': style.font.name,
      if (style.textAlign != plain.textAlign) 'textAlign': style.textAlign.name,
      if (style.verticalAlign != plain.verticalAlign)
        'verticalAlign': style.verticalAlign.name,
    };
  }

  Map<String, Object?> _edge(CanvasEdge edge, String from, String to) {
    const plain = CanvasEdgeStyle.plain;
    final extra = Map<String, Object?>.of(edge.extra);
    final unknownStyle = extra.remove('style');
    final s = edge.style;
    bool named(CanvasArrowhead head) =>
        head != CanvasArrowhead.none && head != CanvasArrowhead.arrow;
    final style = <String, Object?>{
      if (unknownStyle is Map)
        for (final entry in unknownStyle.entries) '${entry.key}': entry.value,
      if (s.path != plain.path) 'path': s.path.name,
      if (s.strokeWidth != plain.strokeWidth)
        'strokeWidth': _trim(s.strokeWidth),
      if (s.strokeStyle != plain.strokeStyle) 'strokeStyle': s.strokeStyle.name,
      if (s.opacity != plain.opacity) 'opacity': _trim(s.opacity),
      if (s.fontSize != plain.fontSize) 'fontSize': _trim(s.fontSize),
      if (named(edge.fromHead)) 'fromHead': edge.fromHead.name,
      if (named(edge.toHead)) 'toHead': edge.toHead.name,
    };
    final extraKeys = extra.keys.toList()..sort();
    final fromSide = switch (edge.from) {
      CanvasAttachedEnd(:final side) => side,
      CanvasFreeEnd() => null,
    };
    final toSide = switch (edge.to) {
      CanvasAttachedEnd(:final side) => side,
      CanvasFreeEnd() => null,
    };
    return {
      'id': edge.id,
      'fromNode': from,
      if (fromSide != null) 'fromSide': fromSide.name,
      // Written only when they differ from the format's own defaults.
      if (edge.fromHead != CanvasArrowhead.none)
        'fromEnd': edge.fromHead.specEnd,
      'toNode': to,
      if (toSide != null) 'toSide': toSide.name,
      if (edge.toHead == CanvasArrowhead.none) 'toEnd': 'none',
      if (edge.color != null) 'color': edge.color!.value,
      if (edge.label != null) 'label': edge.label,
      if (style.isNotEmpty) 'style': style,
      if (edge.locked) 'locked': true,
      for (final key in extraKeys) key: extra[key],
    };
  }

  int _whole(double value) => value.round();

  /// A point coordinate to a tenth of a pixel, whole when it is whole.
  num _tenth(double value) => _trim((value * 10).roundToDouble() / 10);

  /// 2 rather than 2.0.
  num _trim(double value) =>
      value == value.roundToDouble() ? value.toInt() : value;
}
