import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The viewer's quick Approve on their own reviewer row: the shared ghost
/// success button at the dense rail size. Plain at rest and green under the
/// pointer, like the row's remove action, so it reads as an offered verdict
/// without outweighing the reviewer's name.
class PrQuickApproveButton extends StatelessWidget {
  /// Creates a [PrQuickApproveButton].
  const PrQuickApproveButton({super.key, required this.onPressed});

  /// Submits the approving review.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return CcTooltip(
      message: l10n.quickApprovePullRequest,
      child: CcButton(
        variant: CcButtonVariant.ghostSuccess,
        size: CcButtonSize.xs,
        icon: AppIcons.check,
        semanticLabel: l10n.quickApprovePullRequest,
        onPressed: onPressed,
        // The label replaces the visible word: CcButton adds a semantic label
        // to its child's rather than overriding it, which read "Approve this
        // pull request, Approve".
        child: ExcludeSemantics(child: Text(l10n.approve)),
      ),
    );
  }
}
