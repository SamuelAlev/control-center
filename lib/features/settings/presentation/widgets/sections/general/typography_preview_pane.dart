import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/app_fonts.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:flutter/widgets.dart';

/// [base] set in [font]: a downloadable family through the font registry
/// (bundled Manrope / Fira Code resolve by name, never over the network), a
/// system family by the name it was loaded under.
TextStyle typographySpecimenStyle(
  FontSelection font,
  TextStyle base, {
  required bool code,
}) {
  if (font.source == FontSource.system) {
    return base.copyWith(fontFamily: font.family);
  }
  return code
      ? AppFonts.codeDynamic(font.family, textStyle: base)
      : AppFonts.uiDynamic(font.family, textStyle: base);
}

/// One preview on the Appearance page: a square, hairline-framed surface with
/// a quiet caption strip naming what it shows, and the specimen below it.
class TypographyPreviewPane extends StatelessWidget {
  /// Creates a [TypographyPreviewPane].
  const TypographyPreviewPane({
    super.key,
    required this.label,
    required this.child,
    this.trailing,
    this.background,
    this.padding = const EdgeInsets.all(AppSpacing.md),
  });

  /// What the pane shows, in the caption strip.
  final String label;

  /// Optional detail at the strip's end (a file path, a font name).
  final Widget? trailing;

  /// The specimen.
  final Widget child;

  /// The specimen's surface; the panel token when null.
  final Color? background;

  /// Inset around [child].
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background ?? t.bgPrimary,
        border: Border.all(color: t.borderSecondary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: t.bgSecondary,
              border: Border(bottom: BorderSide(color: t.borderSecondary)),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs + AppSpacing.xxs,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CcTypography.label.copyWith(
                        color: t.textSecondary,
                      ),
                    ),
                  ),
                  if (trailing != null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    // Hugs the strip's end; the cap keeps a long detail from
                    // pushing the label out.
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 220),
                      child: trailing,
                    ),
                  ],
                ],
              ),
            ),
          ),
          Padding(padding: padding, child: child),
        ],
      ),
    );
  }
}

/// Two previews side by side at equal height, stacked when the card is too
/// narrow for both to read.
class TypographyPreviewPair extends StatelessWidget {
  /// Creates a [TypographyPreviewPair].
  const TypographyPreviewPair({
    super.key,
    required this.start,
    required this.end,
    this.startFlex = 1,
    this.endFlex = 1,
  });

  /// The pane on the reading-start side.
  final Widget start;

  /// The pane on the reading-end side.
  final Widget end;

  /// Share of the width [start] takes.
  final int startFlex;

  /// Share of the width [end] takes.
  final int endFlex;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < kTypographyPreviewPairBreakpoint) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              start,
              const SizedBox(height: AppSpacing.md),
              end,
            ],
          );
        }
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: startFlex, child: start),
              const SizedBox(width: AppSpacing.md),
              Expanded(flex: endFlex, child: end),
            ],
          ),
        );
      },
    );
  }
}

/// Below this width a [TypographyPreviewPair] stacks its panes.
const double kTypographyPreviewPairBreakpoint = 560;
