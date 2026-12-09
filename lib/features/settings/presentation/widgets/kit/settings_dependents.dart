import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// Rows that only mean something while the row above them is on.
///
/// They hang under their parent, behind a hairline that drops from its icon
/// and starting where its title starts, so the page
/// shows which setting they belong to without a sentence saying so. Put the
/// parent first and this straight after it, in the same card.
///
/// The rows stay visible while the parent is off. They take a null handler
/// (or a `disabledReason`) there instead of disappearing, so the reader can
/// see what turning the parent on would give them.
class SettingsDependents extends StatelessWidget {
  /// Creates a [SettingsDependents].
  const SettingsDependents({
    super.key,
    required this.children,
    this.gap = AppSpacing.md,
  });

  /// The dependent rows, in display order.
  final List<Widget> children;

  /// Gap between the rows.
  final double gap;

  /// The widest leading icon of a settings row, which the parent's title sits
  /// [AppSpacing.md] after.
  static const double _iconSize = 18;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      // The hairline drops from the middle of the parent's icon.
      padding: const EdgeInsetsDirectional.only(start: _iconSize / 2 - 1),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: BorderDirectional(
            start: BorderSide(color: tokens.borderSecondary),
          ),
        ),
        child: Padding(
          // The rows start where the parent's title does, so a dependent
          // never sits further out than the row it hangs from.
          padding: const EdgeInsetsDirectional.only(
            start: _iconSize / 2 + AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) SizedBox(height: gap),
                children[i],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
