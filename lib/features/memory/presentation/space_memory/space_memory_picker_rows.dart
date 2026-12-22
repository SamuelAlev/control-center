import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// One section of the attachment picker: a heading, then its rows, a
/// spinner while they load, or a line saying nothing matches.
class SpaceMemoryPickerSection extends StatelessWidget {
  /// Creates a [SpaceMemoryPickerSection].
  const SpaceMemoryPickerSection({
    super.key,
    required this.title,
    required this.loading,
    required this.rows,
  });

  /// The section's heading.
  final String title;

  /// Whether its rows are still loading.
  final bool loading;

  /// The rows.
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: Text(
            title,
            style: CcTypography.label.copyWith(color: t.textSecondary),
          ),
        ),
        if (rows.isNotEmpty)
          ...rows
        else
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            child: loading
                ? const Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: CcSpinner(size: 14),
                  )
                : Text(
                    l10n.spaceMemoryPickerNoMatches,
                    style: CcTypography.caption.copyWith(
                      color: t.textSecondary,
                    ),
                  ),
          ),
      ],
    );
  }
}

/// One ticket or document in the attachment picker; one already attached is
/// marked and cannot be picked.
class SpaceMemoryPickerRow extends StatelessWidget {
  /// Creates a [SpaceMemoryPickerRow].
  const SpaceMemoryPickerRow({
    super.key,
    required this.icon,
    required this.title,
    required this.detail,
    required this.attached,
    required this.onPick,
  });

  /// The kind's glyph.
  final IconData icon;

  /// The ticket's or document's title.
  final String title;

  /// A second line (a ticket's key and status, a document's opening words).
  final String? detail;

  /// Whether the memory holds it already.
  final bool attached;

  /// Picks it.
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final ink = attached ? t.textDisabled : t.textPrimary;
    return CcTappable(
      onPressed: attached ? null : onPick,
      semanticLabel: attached
          ? '$title, ${l10n.spaceMemoryPickerAttached}'
          : title,
      builder: (context, states) => Container(
        color: states.contains(WidgetState.hovered) ? t.hover : null,
        constraints: const BoxConstraints(minHeight: 40),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          children: [
            Icon(icon, size: 14, color: ink),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CcTypography.bodySm.copyWith(color: ink),
                  ),
                  if (detail != null)
                    Text(
                      detail!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CcTypography.caption.copyWith(
                        color: t.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            if (attached) ...[
              const SizedBox(width: AppSpacing.sm),
              Text(
                l10n.spaceMemoryPickerAttached,
                style: CcTypography.caption.copyWith(color: t.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
