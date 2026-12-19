import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// A small toggle icon-button for a content-search option (case/regex/word).
/// Shows a pressed/selected visual when [active].
class ExplorerOptionToggle extends StatelessWidget {
  /// Creates an [ExplorerOptionToggle].
  const ExplorerOptionToggle({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.active,
    required this.onChanged,
  });

  /// The option's glyph.
  final IconData icon;

  /// Names the option, on hover and to assistive technology.
  final String tooltip;

  /// Whether the option is on.
  final bool active;

  /// Called with the flipped value.
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return CcTooltip(
      message: tooltip,
      showDelay: const Duration(milliseconds: 400),
      child: CcTappable(
        onPressed: () => onChanged(!active),
        semanticLabel: tooltip,
        borderRadius: BorderRadius.circular(3),
        builder: (context, states) => Container(
          width: 20,
          height: 20,
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: (active || states.contains(WidgetState.hovered))
                ? t.hover
                : const Color(0x00000000),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Icon(
            icon,
            size: 13,
            color: active
                ? t.fg
                : (states.contains(WidgetState.hovered)
                      ? t.textSecondary
                      : t.textTertiary),
          ),
        ),
      ),
    );
  }
}

/// A compact button that expands/collapses the include/exclude glob fields.
class ExplorerFiltersButton extends StatelessWidget {
  /// Creates an [ExplorerFiltersButton].
  const ExplorerFiltersButton({
    super.key,
    required this.expanded,
    required this.onPressed,
  });

  /// Whether the glob fields are showing.
  final bool expanded;

  /// Toggles the glob fields.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return CcTappable(
      onPressed: onPressed,
      semanticExpanded: expanded,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              AppIcons.slidersHorizontal,
              size: 13,
              color: expanded ? t.fg : t.textTertiary,
            ),
            const SizedBox(width: 4),
            Text(
              l10n.ideSearchFilters,
              style: TextStyle(
                fontSize: 11,
                color: expanded ? t.fg : t.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
