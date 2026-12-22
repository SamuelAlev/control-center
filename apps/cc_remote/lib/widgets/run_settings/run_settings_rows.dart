import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_remote/app_icons.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// One choosable row of the sheet: a title, an optional detail line and a
/// check when selected.
class RunSettingsRow extends StatelessWidget {
  const RunSettingsRow({
    super.key,
    required this.title,
    required this.selected,
    required this.onPressed,
    this.detail,
    this.ltrDetail = false,
  });

  final String title;
  final String? detail;

  /// Whether [detail] is an identifier that reads left to right.
  final bool ltrDetail;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final detail = this.detail;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Semantics(
        selected: selected,
        child: CcButton(
          size: CcButtonSize.lg,
          fullWidth: true,
          variant: selected ? CcButtonVariant.line : CcButtonVariant.secondary,
          onPressed: onPressed,
          trailing: selected
              ? Icon(AppIcons.check, size: 18, color: t.accent)
              : null,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
              if (detail != null)
                Text(
                  detail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  // RTL carve-out: a model id is an identifier.
                  textDirection: ltrDetail ? TextDirection.ltr : null,
                  style: CcTypography.caption.copyWith(color: t.textTertiary),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The effort levels of the chosen model, lowest first, plus the model's
/// own default.
class RunSettingsEffortChoice extends StatelessWidget {
  const RunSettingsEffortChoice({
    super.key,
    required this.option,
    required this.effort,
    required this.onChanged,
  });

  final RunModelOption option;
  final String? effort;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    // No effort of its own runs on the lane's default level.
    final current = effort ?? option.defaultEffort;
    Widget level(String label, String? id) => Semantics(
      selected: current == id,
      child: CcButton(
        size: CcButtonSize.lg,
        variant: current == id
            ? CcButtonVariant.line
            : CcButtonVariant.secondary,
        onPressed: () => onChanged(id),
        child: Text(label),
      ),
    );
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.runSettingsEffort,
              style: CcTypography.label.copyWith(color: t.textSecondary),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              if (option.defaultEffort == null)
                level(l10n.runSettingsEffortDefault, null),
              for (final l in option.effortLevels) level(l.label, l.id),
            ],
          ),
        ],
      ),
    );
  }
}
