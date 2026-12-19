/// A JSON Canvas colour: one of the six presets, or a hex colour.
///
/// The format leaves the presets' exact colours to the application, so a
/// preset keeps its number and the board picks the colour when it paints.
class CanvasColor {
  const CanvasColor._(this.preset, this.hex);

  /// One of the presets `1` (red), `2` (orange), `3` (yellow), `4` (green),
  /// `5` (cyan) and `6` (purple).
  factory CanvasColor.preset(int number) {
    if (number < 1 || number > 6) {
      throw ArgumentError.value(number, 'number', 'Presets run from 1 to 6');
    }
    return CanvasColor._(number, null);
  }

  /// A colour by its hex form: `#rgb`, `#rrggbb` or `#rrggbbaa`.
  factory CanvasColor.hex(String value) {
    final parsed = tryParse(value);
    if (parsed == null || parsed.hex == null) {
      throw ArgumentError.value(value, 'value', 'Not a hex colour');
    }
    return parsed;
  }

  /// Reads a `canvasColor` value, or null when it is neither form.
  static CanvasColor? tryParse(Object? raw) {
    if (raw is! String) {
      return null;
    }
    final value = raw.trim();
    if (value.length == 1) {
      final number = int.tryParse(value);
      return number != null && number >= 1 && number <= 6
          ? CanvasColor._(number, null)
          : null;
    }
    if (!value.startsWith('#')) {
      return null;
    }
    var digits = value.substring(1).toLowerCase();
    if (digits.length == 3) {
      digits = [for (final c in digits.split('')) '$c$c'].join();
    }
    if ((digits.length != 6 && digits.length != 8) ||
        !_hexDigits.hasMatch(digits)) {
      return null;
    }
    return CanvasColor._(null, '#$digits');
  }

  static final _hexDigits = RegExp(r'^[0-9a-f]+$');

  /// The preset number, when this is a preset.
  final int? preset;

  /// The colour as `#rrggbb` or `#rrggbbaa` in lower case, when it is one.
  final String? hex;

  /// The value as the file stores it.
  String get value => hex ?? '$preset';

  /// The colour as 0xAARRGGBB, when it is a hex colour.
  int? get argb {
    final digits = hex?.substring(1);
    if (digits == null) {
      return null;
    }
    final rgb = int.parse(digits.substring(0, 6), radix: 16);
    final alpha = digits.length == 8
        ? int.parse(digits.substring(6), radix: 16)
        : 0xFF;
    return (alpha << 24) | rgb;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasColor && preset == other.preset && hex == other.hex;

  @override
  int get hashCode => Object.hash(preset, hex);

  @override
  String toString() => 'CanvasColor($value)';
}

/// The outline a text node is drawn with.
enum CanvasShape {
  /// A box: the JSON Canvas card.
  rectangle,

  /// An ellipse touching the middle of each side of the node's box.
  ellipse,

  /// A diamond with a corner at the middle of each side of the node's box.
  diamond,

  /// No outline and no fill: text placed straight on the board.
  none;

  /// Reads a stored name, or null when it is not one.
  static CanvasShape? tryParse(Object? raw) => _byName(values, raw);
}

/// How an outline or a line is stroked.
enum CanvasStrokeStyle {
  /// An unbroken line.
  solid,

  /// Dashes.
  dashed,

  /// Dots.
  dotted;

  /// Reads a stored name, or null when it is not one.
  static CanvasStrokeStyle? tryParse(Object? raw) => _byName(values, raw);
}

/// How a box's corners are drawn.
enum CanvasCorners {
  /// Rounded.
  round,

  /// Square.
  sharp;

  /// Reads a stored name, or null when it is not one.
  static CanvasCorners? tryParse(Object? raw) => _byName(values, raw);
}

/// Where a node's text sits across its box.
enum CanvasTextAlign {
  /// Against the left edge.
  left,

  /// In the middle.
  center,

  /// Against the right edge.
  right;

  /// Reads a stored name, or null when it is not one.
  static CanvasTextAlign? tryParse(Object? raw) => _byName(values, raw);
}

/// Where a node's text sits down its box.
enum CanvasVerticalAlign {
  /// Against the top edge.
  top,

  /// In the middle.
  middle,

  /// Against the bottom edge.
  bottom;

  /// Reads a stored name, or null when it is not one.
  static CanvasVerticalAlign? tryParse(Object? raw) => _byName(values, raw);
}

/// The typeface a node's text is set in.
enum CanvasFont {
  /// The application's reading typeface.
  normal,

  /// The application's monospaced typeface.
  code;

  /// Reads a stored name, or null when it is not one.
  static CanvasFont? tryParse(Object? raw) => _byName(values, raw);
}

/// The way an edge travels between its two ends.
enum CanvasEdgePathKind {
  /// One straight segment.
  straight,

  /// A curve leaving each end at a right angle to the side it starts from.
  curved,

  /// Horizontal and vertical segments with square turns.
  elbow;

  /// Reads a stored name, or null when it is not one.
  static CanvasEdgePathKind? tryParse(Object? raw) => _byName(values, raw);
}

/// What is drawn at one end of an edge.
enum CanvasArrowhead {
  /// Nothing: the line simply stops. JSON Canvas `none`.
  none,

  /// An open arrow. JSON Canvas `arrow`.
  arrow,

  /// A filled triangle.
  triangle,

  /// A filled dot.
  dot,

  /// A short bar across the line.
  bar,

  /// A filled diamond.
  diamond;

  /// Reads a stored name, or null when it is not one.
  static CanvasArrowhead? tryParse(Object? raw) => _byName(values, raw);

  /// What the JSON Canvas end attribute says for this head: every head but
  /// [none] reads as an arrow to an application that knows no other.
  String get specEnd => this == none ? 'none' : 'arrow';
}

/// A side of a node's box, where an edge can attach.
enum CanvasSide {
  /// The top edge.
  top,

  /// The right edge.
  right,

  /// The bottom edge.
  bottom,

  /// The left edge.
  left;

  /// Reads a stored name, or null when it is not one.
  static CanvasSide? tryParse(Object? raw) => _byName(values, raw);

  /// The side facing this one.
  CanvasSide get opposite => switch (this) {
    top => bottom,
    right => left,
    bottom => top,
    left => right,
  };

  /// Whether the side runs left to right (top and bottom do).
  bool get isHorizontal => this == top || this == bottom;
}

T? _byName<T extends Enum>(List<T> values, Object? raw) {
  if (raw is! String) {
    return null;
  }
  for (final value in values) {
    if (value.name == raw) {
      return value;
    }
  }
  return null;
}

/// How a node is drawn, beyond what JSON Canvas itself describes.
///
/// Every field has the value a plain JSON Canvas node is drawn with, so a
/// file written by another application looks as it should, and a node left
/// at these values is written without a `style` attribute at all.
class CanvasNodeStyle {
  /// Creates a [CanvasNodeStyle].
  const CanvasNodeStyle({
    this.shape = CanvasShape.rectangle,
    this.background,
    this.strokeWidth = 2,
    this.strokeStyle = CanvasStrokeStyle.solid,
    this.corners = CanvasCorners.round,
    this.opacity = 1,
    this.fontSize = 16,
    this.font = CanvasFont.normal,
    this.textAlign = CanvasTextAlign.left,
    this.verticalAlign = CanvasVerticalAlign.top,
  }) : assert(strokeWidth > 0, 'strokeWidth must be positive'),
       assert(opacity >= 0 && opacity <= 1, 'opacity runs from 0 to 1'),
       assert(fontSize > 0, 'fontSize must be positive');

  /// The style of a plain JSON Canvas node.
  static const CanvasNodeStyle plain = CanvasNodeStyle();

  /// Outline of a text node. Other node types are always boxes.
  final CanvasShape shape;

  /// Fill colour, or null for none: the board shows through.
  final CanvasColor? background;

  /// Width of the outline, or of a pen stroke, in board pixels.
  final double strokeWidth;

  /// How the outline is stroked.
  final CanvasStrokeStyle strokeStyle;

  /// How a box's corners are drawn.
  final CanvasCorners corners;

  /// From 0 (invisible) to 1 (opaque).
  final double opacity;

  /// Size of the node's body text, in board pixels.
  final double fontSize;

  /// Typeface of the node's text.
  final CanvasFont font;

  /// Where the text sits across the box.
  final CanvasTextAlign textAlign;

  /// Where the text sits down the box.
  final CanvasVerticalAlign verticalAlign;

  /// Whether the node has a fill that shows.
  bool get isFilled => background != null;

  /// A copy with the given fields replaced. [clearBackground] removes the
  /// fill.
  CanvasNodeStyle copyWith({
    CanvasShape? shape,
    CanvasColor? background,
    bool clearBackground = false,
    double? strokeWidth,
    CanvasStrokeStyle? strokeStyle,
    CanvasCorners? corners,
    double? opacity,
    double? fontSize,
    CanvasFont? font,
    CanvasTextAlign? textAlign,
    CanvasVerticalAlign? verticalAlign,
  }) => CanvasNodeStyle(
    shape: shape ?? this.shape,
    background: clearBackground ? null : (background ?? this.background),
    strokeWidth: strokeWidth ?? this.strokeWidth,
    strokeStyle: strokeStyle ?? this.strokeStyle,
    corners: corners ?? this.corners,
    opacity: opacity ?? this.opacity,
    fontSize: fontSize ?? this.fontSize,
    font: font ?? this.font,
    textAlign: textAlign ?? this.textAlign,
    verticalAlign: verticalAlign ?? this.verticalAlign,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasNodeStyle &&
          shape == other.shape &&
          background == other.background &&
          strokeWidth == other.strokeWidth &&
          strokeStyle == other.strokeStyle &&
          corners == other.corners &&
          opacity == other.opacity &&
          fontSize == other.fontSize &&
          font == other.font &&
          textAlign == other.textAlign &&
          verticalAlign == other.verticalAlign;

  @override
  int get hashCode => Object.hash(
    shape,
    background,
    strokeWidth,
    strokeStyle,
    corners,
    opacity,
    fontSize,
    font,
    textAlign,
    verticalAlign,
  );
}

/// How an edge is drawn, beyond what JSON Canvas itself describes.
class CanvasEdgeStyle {
  /// Creates a [CanvasEdgeStyle].
  const CanvasEdgeStyle({
    this.path = CanvasEdgePathKind.curved,
    this.strokeWidth = 2,
    this.strokeStyle = CanvasStrokeStyle.solid,
    this.opacity = 1,
    this.fontSize = 14,
  }) : assert(strokeWidth > 0, 'strokeWidth must be positive'),
       assert(opacity >= 0 && opacity <= 1, 'opacity runs from 0 to 1'),
       assert(fontSize > 0, 'fontSize must be positive');

  /// The style of a plain JSON Canvas edge.
  static const CanvasEdgeStyle plain = CanvasEdgeStyle();

  /// The way the edge travels between its ends.
  final CanvasEdgePathKind path;

  /// Width of the line, in board pixels.
  final double strokeWidth;

  /// How the line is stroked.
  final CanvasStrokeStyle strokeStyle;

  /// From 0 (invisible) to 1 (opaque).
  final double opacity;

  /// Size of the edge's label, in board pixels.
  final double fontSize;

  /// A copy with the given fields replaced.
  CanvasEdgeStyle copyWith({
    CanvasEdgePathKind? path,
    double? strokeWidth,
    CanvasStrokeStyle? strokeStyle,
    double? opacity,
    double? fontSize,
  }) => CanvasEdgeStyle(
    path: path ?? this.path,
    strokeWidth: strokeWidth ?? this.strokeWidth,
    strokeStyle: strokeStyle ?? this.strokeStyle,
    opacity: opacity ?? this.opacity,
    fontSize: fontSize ?? this.fontSize,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasEdgeStyle &&
          path == other.path &&
          strokeWidth == other.strokeWidth &&
          strokeStyle == other.strokeStyle &&
          opacity == other.opacity &&
          fontSize == other.fontSize;

  @override
  int get hashCode =>
      Object.hash(path, strokeWidth, strokeStyle, opacity, fontSize);
}
