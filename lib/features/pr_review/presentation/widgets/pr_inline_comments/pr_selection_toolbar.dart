import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Floating action pill shown when text is selected in the unified diff view.
class PrSelectionToolbar extends StatelessWidget {
  /// Creates a [PrSelectionToolbar].
  const PrSelectionToolbar({
    super.key,
    required this.onComment,
    required this.onSuggest,
    required this.onReact,
  });

  /// Called when the user taps the comment action.
  final VoidCallback onComment;

  /// Called when the user taps the suggest action.
  final VoidCallback onSuggest;

  /// Called when the user taps the react action.
  final VoidCallback onReact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: const BoxDecoration(
        color: DesignSystemPalette.gray900,
        borderRadius: BorderRadius.all(Radius.circular(999)),
        boxShadow: AppShadows.golden,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ToolbarIcon(
            icon: AppIcons.messageSquare,
            tooltip: AppLocalizations.of(context).addAComment,
            onPressed: onComment,
          ),
          _ToolbarIcon(
            icon: AppIcons.diff,
            tooltip: AppLocalizations.of(context).addASuggestion,
            onPressed: onSuggest,
          ),
          _ToolbarIcon(
            icon: AppIcons.smile,
            tooltip: AppLocalizations.of(context).addAReaction,
            onPressed: onReact,
          ),
        ],
      ),
    );
  }
}

class _ToolbarIcon extends StatelessWidget {
  const _ToolbarIcon({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CcIconButton(
      icon: icon,
      size: CcButtonSize.sm,
      color: const Color(0xFFFFFFFF),
      tooltip: tooltip,
      onPressed: onPressed,
    );
  }
}
