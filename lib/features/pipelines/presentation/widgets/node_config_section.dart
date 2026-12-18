import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// One accordion section of a node or trigger settings panel.
///
/// The header is the whole control: a full-width row under a hairline, with
/// the section's name and a chevron. Sections are flat siblings, never nested,
/// so the panel reads as one list of headers that each open in place. A
/// collapsed section that holds a value says so through [summary], because a
/// closed header must not hide that something inside was set.
class NodeConfigSection extends StatelessWidget {
  /// Creates a [NodeConfigSection].
  const NodeConfigSection({
    super.key,
    required this.id,
    required this.title,
    required this.expanded,
    required this.onToggle,
    required this.children,
    this.summary,
  });

  /// Stable id, used for the header's key (`node-section-<id>`).
  final String id;

  /// The section's name. Sentence case.
  final String title;

  /// Whether the fields are shown.
  final bool expanded;

  /// Called when the header is pressed.
  final VoidCallback onToggle;

  /// The fields, laid out top to bottom with one control gap between them.
  final List<Widget> children;

  /// A few words about what is set inside, shown beside the title.
  final String? summary;

  /// Key of the header for section [id].
  static Key headerKey(String id) => ValueKey('node-section-$id');

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tokens.borderSecondary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          CcTappable(
            key: headerKey(id),
            onPressed: onToggle,
            semanticLabel: title,
            semanticExpanded: expanded,
            semanticValue: summary,
            focusRingOffset: -2,
            builder: (context, states) {
              final hovered = states.contains(WidgetState.hovered);
              return AnimatedContainer(
                duration: CcMotion.fast,
                color: hovered ? tokens.hover : const Color(0x00000000),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.md,
                ),
                child: Row(
                  children: [
                    // A twist on the leading edge, as every disclosure in the
                    // app has it; a trailing chevron reads as a row that
                    // navigates. It rotates rather than swapping glyphs, and
                    // closed it points along the reading direction.
                    AnimatedRotation(
                      turns: expanded
                          ? 0
                          : (Directionality.of(context) == TextDirection.rtl
                                ? 0.25
                                : -0.25),
                      duration: CcMotion.resolveToggle(context, CcMotion.fast),
                      curve: CcMotion.standard,
                      child: Icon(
                        AppIcons.chevronDown,
                        size: 16,
                        color: tokens.fgTertiary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CcTypography.bodySm.copyWith(
                          fontWeight: FontWeight.w600,
                          color: tokens.textPrimary,
                        ),
                      ),
                    ),
                    if (summary != null) ...[
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        summary!,
                        style: CcTypography.caption.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
          CcCollapsible(
            expanded: expanded,
            // Fields keep their own state (a half-typed budget, an invalid
            // contract) while the section is closed.
            maintainState: true,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                AppSpacing.xs,
                AppSpacing.lg,
                AppSpacing.xl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < children.length; i++) ...[
                    if (i > 0) const SizedBox(height: AppSpacing.md),
                    children[i],
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A checkbox with its sentence beside it, and optional help under it.
class NodeCheckRow extends StatelessWidget {
  /// Creates a [NodeCheckRow].
  const NodeCheckRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.description,
  });

  /// What ticking the box does.
  final String label;

  /// Whether the box is ticked.
  final bool value;

  /// Called with the new value.
  final ValueChanged<bool> onChanged;

  /// Optional explanation under the row.
  final String? description;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            CcCheckbox(value: value, onChanged: onChanged),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                label,
                style: CcTypography.bodySm.copyWith(color: tokens.textPrimary),
              ),
            ),
          ],
        ),
        if (description != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            description!,
            style: CcTypography.caption.copyWith(color: tokens.textTertiary),
          ),
        ],
      ],
    );
  }
}
