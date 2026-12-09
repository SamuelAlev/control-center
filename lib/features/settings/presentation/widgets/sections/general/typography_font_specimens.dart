import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/app_fonts.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_preview_pane.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/markdown/code_highlighter.dart';
import 'package:flutter/widgets.dart';

/// Digits in the app font, the row a reader checks for 1/l and 0/O.
const String kTypographySpecimenDigits = '0123456789';

/// Code in the code font, with the pairs a ligature font joins (`=>`, `!=`,
/// `>=`, `->`) so turning ligatures off visibly splits them.
const String kTypographyCodeSpecimen =
    'const ready = (pr) => pr.checks >= 3;\n'
    "if (pr.state != 'draft') ship(pr);\n"
    '// review -> merge -> deploy';

/// The chosen app font at the sizes the app uses it: a heading, a line of
/// body text, a caption and the digits.
class AppFontSpecimen extends StatelessWidget {
  /// Creates an [AppFontSpecimen].
  const AppFontSpecimen({super.key, required this.font});

  /// The app font to show.
  final FontSelection font;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    TextStyle style(TextStyle base) =>
        typographySpecimenStyle(font, base, code: false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.settingsPreviewSampleHeading,
          style: style(CcTypography.title.copyWith(color: t.textPrimary)),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.settingsPreviewSampleBody,
          style: style(CcTypography.body.copyWith(color: t.textPrimary)),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.settingsPreviewSampleCaption,
          style: style(CcTypography.caption.copyWith(color: t.textSecondary)),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          kTypographySpecimenDigits,
          style: style(
            CcTypography.body.copyWith(
              color: t.textSecondary,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

/// The chosen code font on a few lines of code, highlighted like a code
/// block, with programming ligatures on or off as the setting says.
class CodeFontSpecimen extends StatelessWidget {
  /// Creates a [CodeFontSpecimen].
  const CodeFontSpecimen({
    super.key,
    required this.font,
    required this.ligatures,
  });

  /// The code font to show.
  final FontSelection font;

  /// Whether programming ligatures are on.
  final bool ligatures;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final dark = context.ccTheme?.isDark ?? false;
    final base = typographySpecimenStyle(
      font,
      TextStyle(
        fontSize: 13,
        height: 1.6,
        color: t.textPrimary,
        // Replaces the helper's features, so it carries tabular figures too.
        fontFeatures: AppFonts.codeFontFeatures(ligatures: ligatures),
      ),
      code: true,
    );
    final lines = typographySpecimenLines(
      kTypographyCodeSpecimen,
      languageId: 'typescript',
      dark: dark,
    );
    // RTL carve-out: code stays left to right in every locale.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final spans in lines)
            Text.rich(
              TextSpan(style: base, children: spans),
              softWrap: false,
              overflow: TextOverflow.fade,
            ),
        ],
      ),
    );
  }
}

/// [code] split into highlighted lines through the shared highlighter, or
/// plain lines when the grammar is not ready on this isolate yet (the
/// specimen never waits on a tokenizer).
List<List<InlineSpan>> typographySpecimenLines(
  String code, {
  required String languageId,
  required bool dark,
}) {
  final lineCount = '\n'.allMatches(code).length + 1;
  return highlightCodeLines(
    code: code,
    languageId:
        shouldHighlightSynchronously(
          languageId: languageId,
          lineCount: lineCount,
        )
        ? languageId
        : null,
    dark: dark,
  );
}
