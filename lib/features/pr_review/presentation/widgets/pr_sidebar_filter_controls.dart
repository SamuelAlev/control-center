import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The small disclosure row shown under a sidebar text field that toggles an
/// auxiliary filter surface (the content search's include/exclude globs, the
/// file tree's status chips). One shared design so both sidebar modes read
/// identically.
class PrSidebarFilterToggle extends StatelessWidget {
  /// Creates a [PrSidebarFilterToggle].
  const PrSidebarFilterToggle({
    super.key,
    required this.label,
    required this.active,
    required this.onToggle,
  });

  /// The row's label (e.g. "Search filters").
  final String label;

  /// Highlights the row — the surface is expanded, or a hidden filter is
  /// still applied.
  final bool active;

  /// Toggles the filter surface.
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 5),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: CcTappable(
          onPressed: onToggle,
          builder: (context, _) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                AppIcons.slidersHorizontal,
                size: 13,
                color: active ? tokens.fg : tokens.textTertiary,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: active ? tokens.fg : tokens.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A clear (×) for a sidebar text field's suffix. Renders nothing while the
/// field is empty; clearing empties the controller and notifies [onCleared]
/// so the host can reset its debounced query.
///
/// Same compact icon button as the case/regex/word toggles beside it.
/// [CcIconButton] is the 32px control that sits *outside* the field; dropping
/// one in this suffix stretches the toolbar and dwarfs those toggles.
class PrFieldClearButton extends StatelessWidget {
  /// Creates a [PrFieldClearButton].
  const PrFieldClearButton({
    super.key,
    required this.controller,
    required this.onCleared,
  });

  /// The field's controller — listened to so the button tracks emptiness.
  final TextEditingController controller;

  /// Invoked after the controller is cleared.
  final VoidCallback onCleared;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        if (value.text.isEmpty) {
          return const SizedBox.shrink();
        }
        return PrSuffixIconButton(
          icon: AppIcons.x,
          tooltip: l10n.clear,
          onPressed: () {
            controller.clear();
            onCleared();
          },
        );
      },
    );
  }
}

/// Compact icon button for a sidebar field suffix: a 20px target with the
/// same hover and press wash as the content-search option toggles.
class PrSuffixIconButton extends StatelessWidget {
  /// Creates a [PrSuffixIconButton].
  const PrSuffixIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.active = false,
    this.badged = false,
  });

  /// Key of the dot drawn while [badged].
  static const badgeKey = ValueKey<String>('pr-suffix-icon-button-badge');

  /// Glyph, drawn at 13px.
  final IconData icon;

  /// Tooltip and accessible name.
  final String tooltip;

  /// Tap handler.
  final VoidCallback onPressed;

  /// Pressed/selected fill, for toggles that stay on.
  final bool active;

  /// Draws a dot on the top end corner: something set behind this button is
  /// in effect while what it opens is closed.
  final bool badged;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return CcTooltip(
      message: tooltip,
      showDelay: const Duration(milliseconds: 400),
      child: CcTappable(
        onPressed: onPressed,
        semanticLabel: tooltip,
        borderRadius: BorderRadius.circular(3),
        builder: (context, states) {
          final hovered = states.contains(WidgetState.hovered);
          final pressed = states.contains(WidgetState.pressed);
          final lit = active || hovered;
          final button = Container(
            width: 20,
            height: 20,
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: pressed
                  ? tokens.hoverStrong
                  : (lit ? tokens.hover : const Color(0x00000000)),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Icon(
              icon,
              size: 13,
              color: active
                  ? tokens.fg
                  : (hovered ? tokens.textSecondary : tokens.textTertiary),
            ),
          );
          if (!badged) {
            return button;
          }
          return Stack(
            children: [
              button,
              PositionedDirectional(
                top: 2,
                end: 2,
                child: Container(
                  key: badgeKey,
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: tokens.accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
