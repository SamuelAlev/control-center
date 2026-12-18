import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// A labelled form field in the node config panel: the label, the control, and
/// an optional description under it.
///
/// Shared by the panel and the fields split out of it, so a control that moved
/// into its own file still reads as native beside the ones that did not.
class NodeFieldLabel extends StatelessWidget {
  /// Creates a [NodeFieldLabel].
  const NodeFieldLabel({
    super.key,
    required this.label,
    required this.child,
    this.description,
  });

  /// The field's name, shown above the control.
  final String label;

  /// The control itself.
  final Widget child;

  /// Optional explanation shown under the control.
  final String? description;

  @override
  Widget build(BuildContext context) {
    final ds = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // One step quieter than the section header above it, so the panel
        // reads header → label → control instead of three equal lines.
        Text(
          label,
          style: CcTypography.label.copyWith(color: ds.textSecondary),
        ),
        const SizedBox(height: AppSpacing.xs + AppSpacing.xxs),
        child,
        if (description != null) ...[
          const SizedBox(height: AppSpacing.xs + AppSpacing.xxs),
          Text(
            description!,
            style: CcTypography.caption.copyWith(color: ds.textTertiary),
          ),
        ],
      ],
    );
  }
}
