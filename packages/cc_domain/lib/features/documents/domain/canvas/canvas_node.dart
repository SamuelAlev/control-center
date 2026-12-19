import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:collection/collection.dart';

const _deep = DeepCollectionEquality();

/// One thing placed on a board: a JSON Canvas node.
///
/// The four JSON Canvas types are [CanvasTextNode], [CanvasFileNode],
/// [CanvasLinkNode] and [CanvasGroupNode]. [CanvasStrokeNode] is a pen
/// stroke, which the format has no type for; see `canvas_codec.dart` for how
/// it is written.
sealed class CanvasNode {
  CanvasNode({
    required this.id,
    required this.rect,
    this.color,
    this.style = CanvasNodeStyle.plain,
    this.locked = false,
    Map<String, Object?> extra = const {},
  }) : extra = Map.unmodifiable(extra) {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
    if (!rect.isFinite) {
      throw ArgumentError.value(rect, 'rect', 'Must be finite');
    }
  }

  /// Unique within the board.
  final String id;

  /// Where the node is and how large.
  final CanvasRect rect;

  /// The node's colour (its outline and text), or null for the board's
  /// default ink.
  final CanvasColor? color;

  /// How the node is drawn beyond its type.
  final CanvasNodeStyle style;

  /// Whether the node refuses to be selected, moved or erased.
  final bool locked;

  /// Attributes this application does not know, kept so a file written by
  /// another one loses nothing by being opened here.
  final Map<String, Object?> extra;

  /// The JSON Canvas `type` this node is written as.
  String get type;

  /// A copy with the shared fields replaced. [clearColor] removes the colour.
  CanvasNode withBase({
    String? id,
    CanvasRect? rect,
    CanvasColor? color,
    bool clearColor = false,
    CanvasNodeStyle? style,
    bool? locked,
  });

  /// A copy moved by ([dx], [dy]).
  CanvasNode translate(double dx, double dy) =>
      withBase(rect: rect.translate(dx, dy));

  /// A copy fitted to [next]. What the node holds is scaled with it where
  /// that means something (a pen stroke's points).
  CanvasNode resizeTo(CanvasRect next) => withBase(rect: next);

  /// The fields every node type compares and hashes.
  bool _baseEquals(CanvasNode other) =>
      id == other.id &&
      rect == other.rect &&
      color == other.color &&
      style == other.style &&
      locked == other.locked &&
      _deep.equals(extra, other.extra);

  int get _baseHash =>
      Object.hash(id, rect, color, style, locked, _deep.hash(extra));
}

/// A card of Markdown text, drawn as a box, an ellipse, a diamond or bare
/// text according to its style.
final class CanvasTextNode extends CanvasNode {
  /// Creates a [CanvasTextNode].
  CanvasTextNode({
    required super.id,
    required super.rect,
    this.text = '',
    super.color,
    super.style,
    super.locked,
    super.extra,
  });

  /// The node's Markdown.
  final String text;

  @override
  String get type => 'text';

  /// A copy with [text] replaced.
  CanvasTextNode withText(String text) => CanvasTextNode(
    id: id,
    rect: rect,
    text: text,
    color: color,
    style: style,
    locked: locked,
    extra: extra,
  );

  @override
  CanvasTextNode withBase({
    String? id,
    CanvasRect? rect,
    CanvasColor? color,
    bool clearColor = false,
    CanvasNodeStyle? style,
    bool? locked,
  }) => CanvasTextNode(
    id: id ?? this.id,
    rect: rect ?? this.rect,
    text: text,
    color: clearColor ? null : (color ?? this.color),
    style: style ?? this.style,
    locked: locked ?? this.locked,
    extra: extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasTextNode && _baseEquals(other) && text == other.text;

  @override
  int get hashCode => Object.hash(_baseHash, text);
}

/// What a [CanvasFileNode] holds, which decides how the board shows it.
enum CanvasMediaKind {
  /// A picture, drawn on the board.
  image,

  /// A video, shown as a card and played where it sits when asked.
  video,

  /// A PDF, shown as a card and opened where it sits when asked.
  pdf,

  /// Anything else: a card naming the file.
  other,
}

const _imageEndings = {'png', 'jpg', 'jpeg', 'gif', 'webp', 'bmp'};
const _videoEndings = {'mp4', 'm4v', 'mov', 'webm', 'mkv'};

/// What the ending of [name] (a file name or the path of an address) says
/// it is: a picture, a video or a PDF. Null for anything else.
CanvasMediaKind? canvasMediaKindOfName(String name) {
  final lower = name.toLowerCase();
  final dot = lower.lastIndexOf('.');
  final ending = dot < 0 ? '' : lower.substring(dot + 1);
  return _imageEndings.contains(ending)
      ? CanvasMediaKind.image
      : _videoEndings.contains(ending)
      ? CanvasMediaKind.video
      : ending == 'pdf'
      ? CanvasMediaKind.pdf
      : null;
}

/// A file shown on the board: a picture, a video or a PDF shown as itself,
/// or a card naming another file.
final class CanvasFileNode extends CanvasNode {
  /// Creates a [CanvasFileNode].
  CanvasFileNode({
    required super.id,
    required super.rect,
    required this.file,
    this.subpath,
    this.name,
    this.mime,
    super.color,
    super.style,
    super.locked,
    super.extra,
  });

  /// What the node points at. Here that is a workspace blob reference
  /// (`blob:sha256:…`) for a picture placed on the board; a file written by
  /// another application holds a path, which is shown by name only.
  final String file;

  /// A heading or block inside the file, starting with `#`.
  final String? subpath;

  /// What the file was called when it was put on the board. A blob
  /// reference says nothing about that.
  final String? name;

  /// The file's media type, as given when it was put on the board.
  final String? mime;

  /// Whether [file] is a workspace blob reference, the only kind the board
  /// ever fetches.
  bool get isBlob => file.startsWith('blob:');

  /// The name to show: [name], or the last part of a path.
  String get displayName =>
      name ?? (isBlob ? '' : file.split('/').last.split(r'\').last);

  /// What the file is: by [mime] when it has one, else by the ending of its
  /// name. A blob that says neither is a picture, the one thing a board
  /// held before media types were recorded.
  CanvasMediaKind get kind {
    final type = mime?.toLowerCase();
    if (type != null) {
      return type.startsWith('image/')
          ? CanvasMediaKind.image
          : type.startsWith('video/')
          ? CanvasMediaKind.video
          : type == 'application/pdf'
          ? CanvasMediaKind.pdf
          : CanvasMediaKind.other;
    }
    final named = canvasMediaKindOfName(displayName);
    return named ??
        (isBlob && !displayName.contains('.')
            ? CanvasMediaKind.image
            : CanvasMediaKind.other);
  }

  @override
  String get type => 'file';

  @override
  CanvasFileNode withBase({
    String? id,
    CanvasRect? rect,
    CanvasColor? color,
    bool clearColor = false,
    CanvasNodeStyle? style,
    bool? locked,
  }) => CanvasFileNode(
    id: id ?? this.id,
    rect: rect ?? this.rect,
    file: file,
    subpath: subpath,
    name: name,
    mime: mime,
    color: clearColor ? null : (color ?? this.color),
    style: style ?? this.style,
    locked: locked ?? this.locked,
    extra: extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasFileNode &&
          _baseEquals(other) &&
          file == other.file &&
          subpath == other.subpath &&
          name == other.name &&
          mime == other.mime;

  @override
  int get hashCode => Object.hash(_baseHash, file, subpath, name, mime);
}

/// A web address on the board: a card naming it, or (with [embed]) a frame
/// the page itself is shown in once the reader asks for it.
final class CanvasLinkNode extends CanvasNode {
  /// Creates a [CanvasLinkNode].
  CanvasLinkNode({
    required super.id,
    required super.rect,
    required this.url,
    this.embed = false,
    super.color,
    super.style,
    super.locked,
    super.extra,
  });

  /// The address.
  final String url;

  /// Whether the page is to be shown in the node, not only named. The page
  /// is never loaded until the reader asks: see [webUri].
  final bool embed;

  /// The address as one a browser may be sent to: http or https with a
  /// host. Null for anything else, which is shown as text and never opened.
  Uri? get webUri {
    final uri = Uri.tryParse(url.trim());
    return uri != null &&
            (uri.isScheme('http') || uri.isScheme('https')) &&
            uri.host.isNotEmpty
        ? uri
        : null;
  }

  /// What an embedded address points straight at, when its path ends like
  /// a picture, a video or a PDF. Such a file is shown through the server's
  /// media proxy, never fetched from its site by this device. Null for a
  /// page.
  CanvasMediaKind? get mediaKind {
    final uri = webUri;
    return uri == null ? null : canvasMediaKindOfName(uri.path);
  }

  @override
  String get type => 'link';

  /// A copy with [url] replaced.
  CanvasLinkNode withUrl(String url) => _copy(url: url);

  /// A copy shown as a page ([embed]) or as a card.
  CanvasLinkNode withEmbed({required bool embed}) => _copy(embed: embed);

  CanvasLinkNode _copy({String? url, bool? embed}) => CanvasLinkNode(
    id: id,
    rect: rect,
    url: url ?? this.url,
    embed: embed ?? this.embed,
    color: color,
    style: style,
    locked: locked,
    extra: extra,
  );

  @override
  CanvasLinkNode withBase({
    String? id,
    CanvasRect? rect,
    CanvasColor? color,
    bool clearColor = false,
    CanvasNodeStyle? style,
    bool? locked,
  }) => CanvasLinkNode(
    id: id ?? this.id,
    rect: rect ?? this.rect,
    url: url,
    embed: embed,
    color: clearColor ? null : (color ?? this.color),
    style: style ?? this.style,
    locked: locked ?? this.locked,
    extra: extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasLinkNode &&
          _baseEquals(other) &&
          url == other.url &&
          embed == other.embed;

  @override
  int get hashCode => Object.hash(_baseHash, url, embed);
}

/// A labelled frame. Whatever lies wholly inside it belongs to it: JSON
/// Canvas stores no membership, only the boxes.
final class CanvasGroupNode extends CanvasNode {
  /// Creates a [CanvasGroupNode].
  CanvasGroupNode({
    required super.id,
    required super.rect,
    this.label,
    super.color,
    super.style,
    super.locked,
    super.extra,
  });

  /// The name shown above the frame.
  final String? label;

  @override
  String get type => 'group';

  /// A copy with [label] replaced; null or blank removes it.
  CanvasGroupNode withLabel(String? label) => CanvasGroupNode(
    id: id,
    rect: rect,
    label: (label == null || label.trim().isEmpty) ? null : label,
    color: color,
    style: style,
    locked: locked,
    extra: extra,
  );

  @override
  CanvasGroupNode withBase({
    String? id,
    CanvasRect? rect,
    CanvasColor? color,
    bool clearColor = false,
    CanvasNodeStyle? style,
    bool? locked,
  }) => CanvasGroupNode(
    id: id ?? this.id,
    rect: rect ?? this.rect,
    label: label,
    color: clearColor ? null : (color ?? this.color),
    style: style ?? this.style,
    locked: locked ?? this.locked,
    extra: extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasGroupNode && _baseEquals(other) && label == other.label;

  @override
  int get hashCode => Object.hash(_baseHash, label);
}

/// A pen stroke: a freehand path inside the node's box.
final class CanvasStrokeNode extends CanvasNode {
  /// Creates a [CanvasStrokeNode]. [points] are measured from the box's
  /// top-left corner.
  CanvasStrokeNode({
    required super.id,
    required super.rect,
    required List<CanvasPoint> points,
    super.color,
    super.style,
    super.locked,
    super.extra,
  }) : points = List.unmodifiable(points);

  /// A stroke through [absolute] board points, boxed to fit them.
  factory CanvasStrokeNode.through({
    required String id,
    required List<CanvasPoint> absolute,
    CanvasColor? color,
    CanvasNodeStyle style = CanvasNodeStyle.plain,
  }) {
    final box = CanvasRect.enclosing(absolute) ?? const CanvasRect(0, 0, 0, 0);
    return CanvasStrokeNode(
      id: id,
      rect: box,
      points: [for (final p in absolute) p - box.topLeft],
      color: color,
      style: style,
    );
  }

  /// The path, measured from the box's top-left corner.
  final List<CanvasPoint> points;

  /// The path in board coordinates.
  List<CanvasPoint> get absolutePoints => [
    for (final p in points) p + rect.topLeft,
  ];

  // Written as a group so the file stays valid JSON Canvas: the format has
  // no type for a stroke.
  @override
  String get type => 'group';

  @override
  CanvasStrokeNode resizeTo(CanvasRect next) {
    final sx = rect.width < 1e-9 ? 1.0 : next.width / rect.width;
    final sy = rect.height < 1e-9 ? 1.0 : next.height / rect.height;
    return CanvasStrokeNode(
      id: id,
      rect: next,
      points: [for (final p in points) CanvasPoint(p.x * sx, p.y * sy)],
      color: color,
      style: style,
      locked: locked,
      extra: extra,
    );
  }

  @override
  CanvasStrokeNode withBase({
    String? id,
    CanvasRect? rect,
    CanvasColor? color,
    bool clearColor = false,
    CanvasNodeStyle? style,
    bool? locked,
  }) => CanvasStrokeNode(
    id: id ?? this.id,
    rect: rect ?? this.rect,
    points: points,
    color: clearColor ? null : (color ?? this.color),
    style: style ?? this.style,
    locked: locked ?? this.locked,
    extra: extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasStrokeNode &&
          _baseEquals(other) &&
          const ListEquality<CanvasPoint>().equals(points, other.points);

  @override
  int get hashCode =>
      Object.hash(_baseHash, const ListEquality<CanvasPoint>().hash(points));
}
