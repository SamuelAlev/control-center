import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart'
    show documentIconLabel, kDocumentIconCatalog;
import 'package:control_center/features/messaging/presentation/widgets/space_folder_glyph.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The hue row of the folder dialog: one square per [SpaceFolderColor], the
/// chosen one ringed and checked. Each names its hue to assistive tech and on
/// hover, so colour is never the only signal.
class SpaceFolderColorRow extends StatelessWidget {
  /// Creates a [SpaceFolderColorRow].
  const SpaceFolderColorRow({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// The chosen hue.
  final SpaceFolderColor value;

  /// Called with the hue the person picks.
  final ValueChanged<SpaceFolderColor> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Semantics(
      container: true,
      label: l10n.spaceFolderColor,
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final color in SpaceFolderColor.presets)
            CcTooltip(
              message: spaceFolderColorLabel(l10n, color),
              child: CcTappable(
                onPressed: () => onChanged(color),
                semanticLabel: spaceFolderColorLabel(l10n, color),
                semanticSelected: color == value,
                builder: (context, states) => Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: spaceFolderColorValue(t, color),
                    border: Border.all(
                      color: color == value
                          ? t.textPrimary
                          : states.contains(WidgetState.hovered)
                          ? t.borderPrimary
                          : t.borderSecondary,
                      width: color == value ? 2 : 1,
                    ),
                  ),
                  child: color == value
                      ? Icon(AppIcons.check, size: 12, color: t.bgPrimary)
                      : null,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The searchable grid of drawn icons a folder can carry.
class SpaceFolderGlyphGrid extends StatefulWidget {
  /// Creates a [SpaceFolderGlyphGrid].
  const SpaceFolderGlyphGrid({
    super.key,
    required this.value,
    required this.color,
    required this.onChanged,
  });

  /// The chosen glyph key, or null.
  final String? value;

  /// Hue the glyphs are previewed in.
  final SpaceFolderColor color;

  /// Called with the glyph key the person picks.
  final ValueChanged<String> onChanged;

  @override
  State<SpaceFolderGlyphGrid> createState() => _SpaceFolderGlyphGridState();
}

class _SpaceFolderGlyphGridState extends State<SpaceFolderGlyphGrid> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final query = _search.trim().toLowerCase();
    final keys = [
      for (final key in SpaceFolderGlyphs.keys)
        if (kDocumentIconCatalog.containsKey(key) &&
            (query.isEmpty ||
                documentIconLabel(l10n, key).toLowerCase().contains(query) ||
                key.toLowerCase().contains(query)))
          key,
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CcTextField(
          size: CcTextFieldSize.sm,
          hintText: l10n.documentSearchIcons,
          onChanged: (value) => setState(() => _search = value),
        ),
        const SizedBox(height: AppSpacing.sm),
        // A fixed height: the dialog must not jump as the search narrows.
        SizedBox(
          height: 118,
          child: keys.isEmpty
              ? Align(
                  alignment: AlignmentDirectional.topStart,
                  child: Text(
                    l10n.spaceFolderNoIconsMatch,
                    style: CcTypography.bodySm.copyWith(color: t.textSecondary),
                  ),
                )
              : SingleChildScrollView(
                  child: Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final key in keys)
                        SpaceFolderPickerCell(
                          label: documentIconLabel(l10n, key),
                          selected: key == widget.value,
                          onPressed: () => widget.onChanged(key),
                          child: Icon(
                            kDocumentIconCatalog[key],
                            size: 18,
                            color: spaceFolderColorValue(t, widget.color),
                          ),
                        ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

/// One square of a folder picker grid.
class SpaceFolderPickerCell extends StatelessWidget {
  /// Creates a [SpaceFolderPickerCell].
  const SpaceFolderPickerCell({
    super.key,
    required this.label,
    required this.selected,
    required this.onPressed,
    required this.child,
  });

  /// Tooltip and accessible name.
  final String label;

  /// Whether this is the chosen cell.
  final bool selected;

  /// Called when the person picks it.
  final VoidCallback onPressed;

  /// The glyph or emoji.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return CcTooltip(
      message: label,
      child: CcTappable(
        onPressed: onPressed,
        semanticLabel: label,
        semanticSelected: selected,
        builder: (context, states) => Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: selected || states.contains(WidgetState.hovered)
                ? t.hoverStrong
                : t.surface,
            border: Border.all(color: selected ? t.accent : t.borderSecondary),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}
