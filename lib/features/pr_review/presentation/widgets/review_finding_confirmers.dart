import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The reviewers that confirmed a finding, one badge each. A confirmer is
/// stored as an agent principal id (`<conversationId>/<handle>`), which means
/// nothing to a reader, and every reviewer is its own review conversation's
/// `main`, so the badges number the confirming reviewers instead.
class ReviewFindingConfirmers extends StatelessWidget {
  /// Creates a [ReviewFindingConfirmers].
  const ReviewFindingConfirmers({super.key, required this.confirmedBy});

  /// Principal ids of the confirming reviewers.
  final List<String> confirmedBy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (var i = 0; i < confirmedBy.length; i++)
          CcBadge(
            key: ValueKey('confirmer-${confirmedBy[i]}'),
            label: l10n.reviewConfirmerLabel(i + 1),
            variant: CcBadgeVariant.brand,
          ),
      ],
    );
  }
}
