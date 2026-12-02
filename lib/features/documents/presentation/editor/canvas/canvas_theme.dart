import 'dart:ui' show Color, ColorFilter;

import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart' show BuildContext;
import 'package:markdraw/markdraw.dart'
    show Element, ElementId, ImageElement, ImageFile, Scene, TextElement;

// A board is stored in its light colours whatever theme drew it, so everyone
// who opens it sees it in their own theme and exports stay the same. Under
// the dark theme the colours are mapped on the way to the screen with
// Excalidraw's dark filter, `invert(93%) hue-rotate(180deg)`: lightness
// flips, hue stays. Rows are red, green and blue: three weights, then the
// offset.
const _dark = <List<double>>[
  [0.49364, -1.2298, -0.12384, 0.93],
  [-0.36636, -0.3698, -0.12384, 0.93],
  [-0.36636, -1.2298, 0.73616, 0.93],
];

/// The dark mapping as a filter, for board content that paints a stored
/// colour itself.
final ColorFilter canvasDarkFilter = ColorFilter.matrix([
  for (final row in _dark) ...[row[0], row[1], row[2], 0, row[3] * 255],
  0, 0, 0, 1, 0, //
]);

/// Whether the board shows under the dark theme.
bool canvasIsDark(BuildContext context) =>
    context.ccTheme?.brightness == CcBrightness.dark;

/// [color] as the dark theme shows it.
Color canvasDarkColor(Color color) {
  double channel(List<double> row) =>
      (row[0] * color.r + row[1] * color.g + row[2] * color.b + row[3]).clamp(
        0.0,
        1.0,
      );
  return Color.from(
    alpha: color.a,
    red: channel(_dark[0]),
    green: channel(_dark[1]),
    blue: channel(_dark[2]),
  );
}

/// A stored colour (`#rgb`, `#rrggbb` or `#aarrggbb`) as the dark theme shows
/// it. Anything else, `transparent` included, is returned as it is.
String canvasDarkHex(String stored) {
  if (!stored.startsWith('#')) {
    return stored;
  }
  var hex = stored.substring(1);
  if (hex.length == 3) {
    hex = [for (final c in hex.split('')) '$c$c'].join();
  }
  final alpha = hex.length == 8 ? hex.substring(0, 2) : '';
  final rgb = int.tryParse(hex.substring(alpha.length), radix: 16);
  if (rgb == null || hex.length - alpha.length != 6) {
    return stored;
  }
  final mapped = canvasDarkColor(Color(0xFF000000 | rgb)).toARGB32();
  final out = (mapped & 0xFFFFFF).toRadixString(16).padLeft(6, '0');
  return '#$alpha$out';
}

/// The colour a palette swatch shows for a stored colour: what picking it
/// will draw in the current theme.
Color canvasSwatchColor(BuildContext context, Color stored) =>
    canvasIsDark(context) ? canvasDarkColor(stored) : stored;

/// The board's background. A board left on the default white takes the
/// theme's own canvas colour when dark, so it sits flush with the page.
Color canvasBoardColor(
  Color stored, {
  required bool dark,
  required Color themeCanvas,
}) {
  if (!dark) {
    return stored;
  }
  return stored.toARGB32() == 0xFFFFFFFF
      ? themeCanvas
      : canvasDarkColor(stored);
}

/// [element] in its dark theme colours. An image keeps its pixels. The same
/// element always gives the same copy, so painters comparing by identity
/// repaint only when the board changes.
Element canvasDarkElement(Element element) {
  if (element is ImageElement) {
    return element;
  }
  return _darkElements[element] ??= element.copyWith(
    strokeColor: canvasDarkHex(element.strokeColor),
    backgroundColor: canvasDarkHex(element.backgroundColor),
  );
}

/// [elements] in their dark theme colours, the same list for the same list.
List<Element> canvasDarkElements(List<Element> elements) =>
    _darkLists[elements] ??= [
      for (final element in elements) canvasDarkElement(element),
    ];

final _darkElements = Expando<Element>();
final _darkLists = Expando<List<Element>>();
final _darkScenes = Expando<CanvasDarkScene>();

/// A scene as the dark theme paints it: the same elements, recoloured.
///
/// Only for handing to a painter. It answers the lookups painting needs and
/// is never edited, saved or exported.
class CanvasDarkScene extends Scene {
  CanvasDarkScene._(this._source);

  /// The dark view of [source], the same one for the same scene.
  factory CanvasDarkScene.of(Scene source) =>
      _darkScenes[source] ??= CanvasDarkScene._(source);

  final Scene _source;

  @override
  Map<String, ImageFile> get files => _source.files;

  @override
  List<Element> get elements => [
    for (final element in _source.elements) canvasDarkElement(element),
  ];

  @override
  List<Element> get activeElements => [
    for (final element in _source.activeElements) canvasDarkElement(element),
  ];

  @override
  List<Element> get orderedElements => [
    for (final element in _source.orderedElements) canvasDarkElement(element),
  ];

  @override
  Element? getElementById(ElementId id) {
    final element = _source.getElementById(id);
    return element == null ? null : canvasDarkElement(element);
  }

  @override
  TextElement? findBoundText(ElementId parentId) {
    final text = _source.findBoundText(parentId);
    return text == null ? null : canvasDarkElement(text) as TextElement;
  }
}
