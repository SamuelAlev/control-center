import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/ai_brand_logo.dart';
import 'package:flutter/widgets.dart';

/// Height of one selectable row of the run settings list.
const double kRunModelRowExtent = 44;

/// Height of a lane header of the run settings list.
const double kRunModelHeaderExtent = 30;

/// The brand mark of a run model: who made the model, else the lane.
AiBrand? runModelBrand({
  required String adapterId,
  required String modelId,
  String? name,
}) =>
    AiBrand.forModel(modelId, name: name) ?? AiBrand.forProvider(adapterId);

/// A lane's name above its models.
class RunModelLaneHeader extends StatelessWidget {
  /// Creates a [RunModelLaneHeader].
  const RunModelLaneHeader({super.key, required this.name});

  /// The lane's display name.
  final String name;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    return SizedBox(
      height: kRunModelHeaderExtent,
      child: Align(
        alignment: AlignmentDirectional.bottomStart,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 10, 6),
          child: Semantics(
            header: true,
            child: Text(
              name,
              style: CcTypography.label.copyWith(color: t.textSecondary),
            ),
          ),
        ),
      ),
    );
  }
}

/// One selectable line of the run settings list: the shared frame of the
/// default row and the model rows.
class RunModelSelectableRow extends StatelessWidget {
  /// Creates a [RunModelSelectableRow].
  const RunModelSelectableRow({
    super.key,
    required this.highlighted,
    required this.selected,
    required this.semanticLabel,
    required this.onPressed,
    required this.leading,
    required this.title,
    this.subtitle,
  });

  /// Whether the keyboard highlight is on this row.
  final bool highlighted;

  /// Whether this row is the staged choice.
  final bool selected;

  /// What a screen reader announces.
  final String semanticLabel;

  /// Selects the row.
  final VoidCallback onPressed;

  /// The mark before the text.
  final Widget leading;

  /// The main line.
  final String title;

  /// The secondary line, when there is one.
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    return CcTappable(
        onPressed: onPressed,
        borderRadius: AppRadii.brSm,
        semanticLabel: semanticLabel,
        semanticSelected: selected,
        // The list is driven from the search field; rows are not tab stops.
        canRequestFocus: false,
        builder: (context, states) => Container(
          height: kRunModelRowExtent,
          padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 10, 0),
          decoration: BoxDecoration(
            color: highlighted || states.contains(WidgetState.hovered)
                ? t.bgSecondaryHover
                : null,
            borderRadius: AppRadii.brSm,
          ),
          child: Row(
            children: [
              leading,
              AppSpacing.hGapMd,
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CcTruncatedText(
                      title,
                      style: CcTypography.bodySm.copyWith(
                        color: t.textPrimary,
                        fontWeight: selected
                            ? FontWeight.w600
                            : CcTypography.regularWeight,
                      ),
                    ),
                    if (subtitle case final line?)
                      CcTruncatedText(
                        line,
                        style: CcTypography.caption.copyWith(
                          color: t.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              if (selected) ...[
                AppSpacing.hGapSm,
                Icon(AppIcons.check, size: 14, color: t.textPrimary),
              ],
            ],
          ),
        ),
    );
  }
}

/// A model row: brand mark, name, and the id when it differs.
class RunModelRow extends StatelessWidget {
  /// Creates a [RunModelRow].
  const RunModelRow({
    super.key,
    required this.option,
    required this.highlighted,
    required this.selected,
    required this.onPressed,
  });

  /// The model.
  final RunModelOption option;

  /// Whether the keyboard highlight is on this row.
  final bool highlighted;

  /// Whether this model is the staged choice.
  final bool selected;

  /// Selects the model.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    return RunModelSelectableRow(
      highlighted: highlighted,
      selected: selected,
      semanticLabel: l10n.runSettingsModelRowSemantics(
        option.name,
        option.adapterName,
      ),
      onPressed: onPressed,
      leading: AiBrandLogo(
        brand: runModelBrand(
          adapterId: option.adapterId,
          modelId: option.modelId,
          name: option.name,
        ),
        color: t.fgSecondary,
        size: 16,
      ),
      title: option.name,
      subtitle: option.modelId == option.name ? null : option.modelId,
    );
  }
}
