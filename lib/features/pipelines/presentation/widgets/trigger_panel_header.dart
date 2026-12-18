import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The top of the trigger inspector: the trigger's name, its event type when
/// that differs from the name, what it does, and the delete action.
class TriggerPanelHeader extends StatelessWidget {
  /// Creates a [TriggerPanelHeader].
  const TriggerPanelHeader({
    super.key,
    required this.title,
    required this.typeName,
    required this.help,
    this.onDelete,
  });

  /// The trigger's localized name.
  final String title;

  /// The raw event type, or null when [title] already is the event type.
  final String? typeName;

  /// One sentence on what the trigger does, or null when its fields say it.
  final String? help;

  /// Removes the trigger.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: CcTypography.body.copyWith(
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (typeName != null) ...[
                    const SizedBox(height: AppSpacing.xxs),
                    // RTL carve-out: a technical identifier.
                    Text(
                      typeName!,
                      textDirection: TextDirection.ltr,
                      style: CcFonts.code(
                        textStyle: CcTypography.caption.copyWith(
                          color: tokens.textTertiary,
                        ),
                      ),
                    ),
                  ],
                  if (help != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      help!,
                      style: CcTypography.caption.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (onDelete != null)
            CcIconButton(
              onPressed: onDelete,
              variant: CcButtonVariant.ghost,
              icon: AppIcons.trash2,
              tooltip: l10n.delete,
            ),
        ],
      ),
    );
  }
}
