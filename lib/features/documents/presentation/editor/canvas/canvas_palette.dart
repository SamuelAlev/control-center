import 'dart:ui' show Color;

import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';

// A board is stored in its light colours whatever theme drew it, so everyone
// who opens it sees it in their own theme and exports stay the same. The
// colours below are the light ones; `canvas_theme.dart` maps them for the
// dark theme on the way to the screen.

/// The colour of anything on a board that names none.
const Color canvasInk = Color(0xFF1E1E1E);

/// The board's own colour.
const Color canvasPaper = Color(0xFFFFFFFF);

/// What the six JSON Canvas presets look like here, `1` to `6`: red, orange,
/// yellow, green, cyan and purple. The format leaves the exact colours to
/// the application.
const List<Color> canvasPresetColors = [
  Color(0xFFE03131),
  Color(0xFFE8590C),
  Color(0xFFE6A700),
  Color(0xFF2F9E44),
  Color(0xFF1098AD),
  Color(0xFF7048E8),
];

/// The stored colour [color] as a light-theme colour, or [fallback] for
/// none.
Color canvasColorOf(CanvasColor? color, {Color fallback = canvasInk}) {
  if (color == null) {
    return fallback;
  }
  final preset = color.preset;
  return preset != null
      ? canvasPresetColors[preset - 1]
      : Color(color.argb ?? fallback.toARGB32());
}

/// The outline colours offered without opening the palette: the board's ink
/// (no colour stored) and four presets, which other JSON Canvas apps show in
/// their own shade of the same colour.
final List<CanvasColor?> canvasStrokeQuickPicks = [
  null,
  CanvasColor.preset(1),
  CanvasColor.preset(4),
  CanvasColor.preset(5),
  CanvasColor.preset(6),
];

/// The fills offered without opening the palette: none, then four pale
/// tints.
final List<CanvasColor?> canvasBackgroundQuickPicks = [
  null,
  CanvasColor.hex('#ffd8d8'),
  CanvasColor.hex('#c9f2d0'),
  CanvasColor.hex('#c5e4ff'),
  CanvasColor.hex('#ffeeaa'),
];

/// The full palette: one column per hue, pale to deep.
const List<List<String>> canvasPaletteHues = [
  ['#f1f3f5', '#ced4da', '#868e96', '#495057', '#1e1e1e'],
  ['#ffd8d8', '#ffa3a3', '#f26b6b', '#e03131', '#a61e1e'],
  ['#ffe2cc', '#ffbd8a', '#fb8c3c', '#e8590c', '#a8400a'],
  ['#ffeeaa', '#ffd95a', '#f5bd1f', '#e6a700', '#a87900'],
  ['#c9f2d0', '#8fe0a0', '#51c56b', '#2f9e44', '#1f6f30'],
  ['#c3f0f5', '#84dfea', '#3bc2d3', '#1098ad', '#0b6c7b'],
  ['#c5e4ff', '#8cc8ff', '#4aa5f5', '#1c7ed6', '#145a9c'],
  ['#ddd3ff', '#b8a3ff', '#9373f5', '#7048e8', '#4d2fb0'],
  ['#ffd3ec', '#ffa3d2', '#f56bb0', '#d6338a', '#9c2163'],
];
