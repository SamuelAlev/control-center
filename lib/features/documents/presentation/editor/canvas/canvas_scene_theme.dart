import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_palette.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_theme.dart';
import 'package:flutter/widgets.dart';

/// How a board's stored colours and fonts come out on one surface: the
/// screen in the reader's theme, or an export, which is always light.
@immutable
class CanvasSceneTheme {
  /// Creates a [CanvasSceneTheme].
  const CanvasSceneTheme({
    required this.dark,
    required this.board,
    this.fontFamily,
  });

  /// The theme of the screen [context] is on.
  factory CanvasSceneTheme.of(BuildContext context) {
    final dark = canvasIsDark(context);
    return CanvasSceneTheme(
      dark: dark,
      board: canvasBoardColor(
        canvasPaper,
        dark: dark,
        themeCanvas: context.ds.canvas,
      ),
      fontFamily: context.ccTheme?.fontFamily,
    );
  }

  /// The theme a board is exported in: its stored light colours on white.
  const CanvasSceneTheme.export({this.fontFamily})
    : dark = false,
      board = canvasPaper;

  /// Whether stored colours are mapped for a dark surface.
  final bool dark;

  /// The colour of the board itself.
  final Color board;

  /// The app's interface font, or null for the bundled one.
  final String? fontFamily;

  /// The stored colour [stored] as this surface shows it.
  Color shown(Color stored) => dark ? canvasDarkColor(stored) : stored;

  /// The stored colour [color] as this surface shows it, or the shown form
  /// of [fallback] for none.
  Color color(CanvasColor? color, {Color fallback = canvasInk}) =>
      shown(canvasColorOf(color, fallback: fallback));

  /// The colour of anything that names none.
  Color get ink => shown(canvasInk);

  /// Secondary text: a link's address, a file's name.
  Color get muted => shown(const Color(0xFF6B737B));

  /// The fill of a link or file card.
  Color get card => shown(const Color(0xFFF3F4F6));

  /// The frame of a group that names no colour.
  Color get groupLine => shown(const Color(0xFFA7AFB7));

  /// The style of board text in [font] at [size] board pixels.
  TextStyle textStyle(CanvasFont font, double size, Color color) {
    final base = TextStyle(
      fontSize: size,
      height: 1.3,
      color: color,
      decoration: TextDecoration.none,
    );
    return switch (font) {
      CanvasFont.normal => CcFonts.ui(family: fontFamily, textStyle: base),
      CanvasFont.code => CcFonts.code(textStyle: base),
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasSceneTheme &&
          dark == other.dark &&
          board == other.board &&
          fontFamily == other.fontFamily;

  @override
  int get hashCode => Object.hash(dark, board, fontFamily);
}
