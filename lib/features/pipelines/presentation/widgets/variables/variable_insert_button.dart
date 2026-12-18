import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// The `{}` button at the end of a variable field: types the opening braces
/// at the caret, which opens the list of what is available.
class VariableInsertButton extends StatelessWidget {
  /// Creates a [VariableInsertButton].
  const VariableInsertButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  /// The button's name, for its tooltip and for a screen reader.
  final String label;

  /// Called on press.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return CcTooltip(
      message: label,
      child: CcTappable(
        onPressed: onPressed,
        semanticLabel: label,
        // The field keeps the caret; the button only types for the author.
        canRequestFocus: false,
        builder: (context, states) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          // The braces are the syntax the button types, not an icon.
          child: Text(
            '{}',
            style: CcFonts.code(
              textStyle: CcTypography.caption.copyWith(
                color: states.contains(WidgetState.hovered)
                    ? t.textPrimary
                    : t.textTertiary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
