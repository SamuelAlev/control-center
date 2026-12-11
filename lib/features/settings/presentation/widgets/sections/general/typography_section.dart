import 'package:cc_domain/features/pr_review/domain/value_objects/diff_overflow_mode.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/tab_size_provider.dart';
import 'package:control_center/core/theme/app_fonts.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/pr_review/providers/diff_view_settings_provider.dart';
import 'package:control_center/features/settings/presentation/widgets/font_picker.dart';
import 'package:control_center/features/settings/presentation/widgets/font_preview_card.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_diff_specimen.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_font_specimens.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_preview_pane.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_terminal_specimen.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;

/// Settings section for the app and code fonts, ligatures and how diffs lay
/// out long lines, each with a live preview beside the rows that drive it.
///
/// The previews read the same providers as the controls, so a change shows
/// the moment it is made: the fonts under the font rows, the diff and the
/// terminal under the line display row.
class TypographySection extends ConsumerWidget {
  /// Creates a [TypographySection].
  const TypographySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final fonts = ref.watch(fontSettingsProvider);
    final notifier = ref.read(fontSettingsProvider.notifier);
    final overflowMode = ref.watch(diffOverflowModeProvider);
    final codeFont = fonts.codeFontSelection;
    final t = context.designSystem ?? DesignSystemTokens.light();

    return SectionCard(
      label: l10n.typography,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _FontField(
            label: l10n.appFont,
            selection: fonts.appFontSelection,
            onTap: () async {
              final result = await showFontPicker(
                context: context,
                currentSelection: fonts.appFontSelection,
                contextType: FontContext.app,
              );
              if (result != null) {
                await notifier.setAppFont(result);
              }
            },
          ),
          const SizedBox(height: AppSpacing.md),
          _FontField(
            label: l10n.codeFont,
            selection: codeFont,
            onTap: () async {
              final result = await showFontPicker(
                context: context,
                currentSelection: codeFont,
                contextType: FontContext.code,
              );
              if (result != null) {
                await notifier.setCodeFont(result);
              }
            },
          ),
          const SizedBox(height: AppSpacing.xs),
          SettingsToggle(
            title: l10n.codeFontLigatures,
            description: l10n.codeFontLigaturesDescription,
            value: fonts.codeFontLigatures,
            onChanged: (v) => notifier.setCodeFontLigatures(enabled: v),
          ),
          const SizedBox(height: AppSpacing.sm),
          TypographyPreviewPair(
            start: TypographyPreviewPane(
              label: AppFonts.displayName(fonts.appFontSelection.family),
              child: AppFontSpecimen(font: fonts.appFontSelection),
            ),
            end: TypographyPreviewPane(
              label: AppFonts.displayName(codeFont.family),
              child: CodeFontSpecimen(
                font: codeFont,
                ligatures: fonts.codeFontLigatures,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          SettingsField(
            label: l10n.diffLineDisplay,
            description: l10n.diffLineDisplayDescription,
            trailingControl: true,
            controlWidth: 200,
            child: CcSelect<DiffOverflowMode>(
              semanticLabel: l10n.diffLineDisplay,
              options: [
                CcSelectOption(
                  value: DiffOverflowMode.wrap,
                  label: l10n.diffLineWrap,
                ),
                CcSelectOption(
                  value: DiffOverflowMode.scroll,
                  label: l10n.diffLineScroll,
                ),
              ],
              value: overflowMode,
              onChanged: (v) =>
                  ref.read(diffOverflowModeProvider.notifier).setMode(v),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          TypographyPreviewPair(
            startFlex: 3,
            endFlex: 2,
            start: TypographyPreviewPane(
              label: l10n.diff,
              trailing: Text(
                kDiffSpecimenPath,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.ltr,
                style: typographySpecimenStyle(
                  codeFont,
                  CcTypography.caption.copyWith(color: t.textTertiary),
                  code: true,
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
              child: DiffSpecimen(
                font: codeFont,
                ligatures: fonts.codeFontLigatures,
                mode: overflowMode,
              ),
            ),
            end: TerminalSpecimenPane(
              label: l10n.terminal,
              codeFontFamily: codeFont.family,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          SettingsField(
            label: l10n.markdownTabSize,
            description: l10n.markdownTabSizeDescription,
            trailingControl: true,
            controlWidth: 200,
            child: CcSelect<int>(
              semanticLabel: l10n.markdownTabSize,
              options: [
                for (final size in kTabSizes)
                  CcSelectOption(
                    value: size,
                    label: NumberFormat.decimalPattern(
                      l10n.localeName,
                    ).format(size),
                  ),
              ],
              value: ref.watch(tabSizeProvider),
              onChanged: (v) => ref.read(tabSizeProvider.notifier).setSize(v),
            ),
          ),
        ],
      ),
    );
  }
}

/// A font row: the family's name and the button that opens the picker.
class _FontField extends StatelessWidget {
  const _FontField({
    required this.label,
    required this.selection,
    required this.onTap,
  });

  final String label;
  final FontSelection selection;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SettingsField(
      label: label,
      description: AppFonts.displayName(selection.family),
      trailingControl: true,
      controlWidth: 160,
      child: CcButton(
        onPressed: onTap,
        variant: CcButtonVariant.secondary,
        size: CcButtonSize.sm,
        child: Text(l10n.change),
      ),
    );
  }
}
