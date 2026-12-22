import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/widgets/ai_brand_logo.dart';
import 'package:control_center/shared/widgets/run_settings/run_model_rows.dart';
import 'package:flutter/widgets.dart';

/// A compact toolbar chip naming the model and effort a run will use; tapping
/// it opens the run settings dialog.
///
/// With no [settings] it reads "Choose a model" behind a warning glyph, so the
/// missing choice is said in words and shape, not color alone. [isDefault]
/// marks settings that come from the workspace default (a tooltip says so).
/// A [blockedLabel] replaces both when no model can be chosen at all (no
/// provider is connected): the chip says what to do instead, behind the same
/// warning glyph.
class RunSettingsChip extends StatelessWidget {
  /// Creates a [RunSettingsChip].
  const RunSettingsChip({
    super.key,
    required this.settings,
    required this.options,
    required this.onPressed,
    this.isDefault = false,
    this.blockedLabel,
  });

  /// What the run will use, or null when nothing is set anywhere.
  final RunSettings? settings;

  /// The listed models, for display names; null while they load.
  final List<RunModelOption>? options;

  /// Opens the dialog.
  final VoidCallback onPressed;

  /// Whether [settings] is the workspace default rather than a choice of its
  /// own.
  final bool isDefault;

  /// What the chip reads when no model can be chosen, or null.
  final String? blockedLabel;

  static const double _height = 32;

  /// Padding, mark, gap and a few characters of label: below this the chip
  /// collapses to its mark.
  static const double _minLabelledWidth = 10 + 16 + 6 + 32 + 4 + 16 + 10;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    final blocked = blockedLabel;
    final settings = blocked == null ? this.settings : null;
    final labels = settings == null
        ? null
        : runSettingsLabels(settings, options);
    final text = labels == null
        ? blocked ?? l10n.runSettingsChoose
        : labels.effort == null
        ? labels.model
        : '${labels.model} · ${labels.effort}';
    final semantics = labels == null
        ? blocked ?? l10n.runSettingsChoose
        : labels.effort == null
        ? l10n.runSettingsChipSemantics(labels.model)
        : l10n.runSettingsChipSemanticsEffort(labels.model, labels.effort!);
    final fg = t.fgSecondary;
    final mark = settings == null
        ? Icon(AppIcons.triangleAlert, size: 16, color: t.fgWarningPrimary)
        : AiBrandLogo(
            brand: runModelBrand(
              adapterId: settings.adapterId,
              modelId: settings.modelId,
              name: labels?.model,
            ),
            color: fg,
            size: 16,
          );
    final chip = CcTappable(
      onPressed: onPressed,
      borderRadius: AppRadii.brLg,
      semanticLabel: semantics,
      builder: (context, states) => LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < _minLabelledWidth;
          return Container(
            height: _height,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: compact ? (_height - 16) / 2 : 10,
            ),
            decoration: BoxDecoration(
              color: states.contains(WidgetState.hovered)
                  ? t.bgSecondaryHover
                  : t.bgTertiary,
              borderRadius: AppRadii.brLg,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                mark,
                if (!compact) ...[
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      softWrap: false,
                      style: CcTypography.caption.copyWith(
                        fontWeight: CcTypography.semiboldWeight,
                        color: fg,
                      ),
                    ),
                  ),
                  // It opens Settings rather than a menu when blocked.
                  if (blocked == null) ...[
                    const SizedBox(width: 4),
                    Icon(AppIcons.chevronDown, size: 16, color: fg),
                  ] else
                    const SizedBox(width: 4),
                ],
              ],
            ),
          );
        },
      ),
    );
    return CcTooltip(
      message: isDefault && blocked == null
          ? l10n.runSettingsDefaultTooltip(text)
          : text,
      child: chip,
    );
  }
}
