import 'dart:ui' show Color;

import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_palette.dart';
import 'package:control_center/features/documents/presentation/editor/canvas_dark_mapping.dart';
import 'package:flutter/widgets.dart' show BuildContext;

// A board is stored in its light colours whatever theme drew it, so everyone
// who opens it sees it in their own theme and exports stay the same. Under
// the dark theme the colours are mapped on the way to the screen with
// `canvasDarkMatrix`.
const _dark = canvasDarkMatrix;

/// Whether the board at [context] is shown in the dark theme.
bool canvasIsDark(BuildContext context) =>
    context.ccTheme?.brightness == CcBrightness.dark;

/// The stored colour [color] as the dark theme shows it.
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

/// The stored colour [stored] as a swatch in the chrome shows it: mapped
/// like the board is, so a swatch matches what it paints.
Color canvasSwatchColor(BuildContext context, CanvasColor? stored) {
  final light = canvasColorOf(stored);
  return canvasIsDark(context) ? canvasDarkColor(light) : light;
}

/// The colour of the board itself: its stored colour, or under the dark
/// theme the app's own canvas colour for a board stored white.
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
