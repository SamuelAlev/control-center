import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_code_owner_shield.dart';
import 'package:flutter/widgets.dart';

/// A changed-file tree row's name: ellipsized, faded once viewed,
/// and preceded by the code-owner shield on a file the viewer owns.
class DiffTreeRowName extends StatelessWidget {
  /// Creates the row name.
  const DiffTreeRowName({
    super.key,
    required this.name,
    required this.selected,
    required this.viewed,
    required this.owned,
  });

  /// File or folder name.
  final String name;

  /// Whether the row is the selected file.
  final bool selected;

  /// Whether the file is marked viewed.
  final bool viewed;

  /// Whether the viewer is a code owner of the file.
  final bool owned;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Row(
      children: [
        if (owned) ...[
          const PrCodeOwnerShield(size: 12),
          const SizedBox(width: 4),
        ],
        Flexible(
          child: Text(
            name,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            // Caption's 16/12 line box: a shorter one clips Manrope's
            // descenders (g/p/y) on an ellipsized name.
            style: CcTypography.caption.copyWith(
              color: viewed ? tokens.textTertiary : tokens.textPrimary,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
