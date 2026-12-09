import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/app_fonts.dart';
import 'package:control_center/core/theme/terminal_theme.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_preview_pane.dart';
import 'package:flutter/widgets.dart';
import 'package:xterm/xterm.dart' show TerminalTheme;

/// The terminal's font size and line height.
const double _fontSize = 12;
const double _lineHeight = 1.25;

/// A prompt, a command and its output, set the way the terminal sets them:
/// the code font at the terminal's size, the terminal's ANSI palette on the
/// terminal's surface.
///
/// The terminal paints one cell at a time, so programming ligatures never
/// form there; the specimen turns them off to match rather than following
/// the ligatures setting.
class TerminalSpecimen extends StatelessWidget {
  /// Creates a [TerminalSpecimen].
  const TerminalSpecimen({super.key, required this.codeFontFamily});

  /// The code font family as stored in settings.
  final String codeFontFamily;

  @override
  Widget build(BuildContext context) {
    final theme = ccTerminalTheme(dark: context.ccTheme?.isDark ?? false);
    TextStyle cell(Color color, {bool bold = false}) =>
        AppFonts.codeStyleDynamic(
          codeFontFamily,
          fontSize: _fontSize,
          height: _lineHeight,
          color: color,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        ).copyWith(
          fontFeatures: AppFonts.codeFontFeatures(ligatures: false),
          // Pin the variable weight axis as the terminal does, so bold is the
          // real face rather than a synthesized one.
          fontVariations: [FontVariation('wght', bold ? 700 : 400)],
        );
    final fg = cell(theme.foreground);
    InlineSpan prompt() => TextSpan(
      children: [
        TextSpan(text: '~/control-center ', style: cell(theme.blue)),
        TextSpan(text: 'main ', style: cell(theme.magenta)),
        TextSpan(text: r'$ ', style: fg),
      ],
    );
    final lines = <InlineSpan>[
      TextSpan(
        children: [
          prompt(),
          TextSpan(text: 'git status --short', style: cell(theme.foreground)),
        ],
      ),
      TextSpan(
        children: [
          TextSpan(text: ' M', style: cell(theme.red)),
          TextSpan(text: ' lib/app.dart', style: fg),
        ],
      ),
      TextSpan(
        children: [
          TextSpan(text: 'A ', style: cell(theme.green)),
          TextSpan(text: ' lib/theme.dart', style: fg),
        ],
      ),
      TextSpan(
        children: [
          TextSpan(text: '??', style: cell(theme.red)),
          TextSpan(text: ' notes.md', style: fg),
        ],
      ),
      TextSpan(
        children: [
          prompt(),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: _Cursor(theme: theme),
          ),
        ],
      ),
    ];
    // RTL carve-out: a terminal is left to right in every locale.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final line in lines)
            Text.rich(line, softWrap: false, overflow: TextOverflow.clip),
        ],
      ),
    );
  }
}

class _Cursor extends StatelessWidget {
  const _Cursor({required this.theme});

  final TerminalTheme theme;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 7,
    height: _fontSize * _lineHeight,
    child: ColoredBox(color: theme.cursor),
  );
}

/// The terminal specimen on the terminal's own surface.
class TerminalSpecimenPane extends StatelessWidget {
  /// Creates a [TerminalSpecimenPane].
  const TerminalSpecimenPane({
    super.key,
    required this.label,
    required this.codeFontFamily,
  });

  /// The pane caption.
  final String label;

  /// The code font family as stored in settings.
  final String codeFontFamily;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return TypographyPreviewPane(
      label: label,
      // The terminal panel draws on this token, not on the palette's own
      // background (it paints that at zero opacity).
      background: t.bgPrimaryAlt,
      child: TerminalSpecimen(codeFontFamily: codeFontFamily),
    );
  }
}
