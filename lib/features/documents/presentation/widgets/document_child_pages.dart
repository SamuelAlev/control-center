import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart';
import 'package:flutter/widgets.dart';

/// The strip of a document's visible sub-pages under its title, each a chip
/// that opens that page.
class DocumentChildPages extends StatelessWidget {
  /// Creates a [DocumentChildPages].
  const DocumentChildPages({
    super.key,
    required this.pages,
    required this.onOpen,
  });

  /// The sub-pages, in the order shown.
  final List<DocumentSummary> pages;

  /// Opens the sub-page with this id.
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final page in pages)
          CcTappable(
            onPressed: () => onOpen(page.document.id),
            semanticLabel: page.document.title,
            builder: (context, states) => Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: states.contains(WidgetState.hovered)
                    ? t.hover
                    : t.surface,
                border: Border.all(color: t.borderSecondary),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DocumentIconBadge(
                    icon: page.document.icon,
                    kind: page.document.kind,
                    size: 13,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    page.document.title,
                    style: CcTypography.caption.copyWith(color: t.textPrimary),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
