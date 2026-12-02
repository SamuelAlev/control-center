import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_card_thumbnail.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart';
import 'package:control_center/features/documents/presentation/widgets/document_menu_button.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:flutter/widgets.dart';

/// One document in the Documents hub grid: a thumbnail of its content over
/// its icon, name, when it last changed, and a `…` menu of what can be done
/// with it.
class DocumentCard extends StatelessWidget {
  /// Creates a [DocumentCard].
  const DocumentCard({
    super.key,
    required this.summary,
    required this.workspaceId,
    required this.onOpen,
    required this.menuItems,
  });

  /// Height of the name and metadata strip under the thumbnail at text scale
  /// [textScale], hairline included: what a grid adds to the thumbnail's
  /// height to size a card.
  static double footerHeight(double textScale) =>
      1 + AppSpacing.sm * 2 + (18 + 2 + 16) * textScale;

  /// Document summary with caller capabilities and personal prefs.
  final DocumentSummary summary;

  /// The workspace the document belongs to.
  final String workspaceId;

  /// Opens the document. Null for a card that opens nothing (a deleted
  /// document, which its menu restores or removes).
  final VoidCallback? onOpen;

  /// Rows of the card's `…` menu.
  final List<CcMenuItem> menuItems;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final doc = summary.document;
    final prefs = summary.prefs;
    final meta = CcTypography.caption.copyWith(color: t.textTertiary);
    final shared = summary.isWorkspaceShared
        ? l10n.documentsWorkspaceSharedBadge
        : (summary.isShared ? l10n.documentsSharedBadge : null);

    return CcTappable(
      onPressed: onOpen,
      semanticButton: onOpen != null,
      semanticLabel: doc.title,
      builder: (context, states) {
        final hovered = states.contains(WidgetState.hovered);
        return DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            border: Border.all(
              color: hovered ? t.borderPrimary : t.borderSecondary,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: DocumentCardThumbnail(
                    summary: summary,
                    workspaceId: workspaceId,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: hovered
                        ? Color.alphaBlend(t.hover, t.canvas)
                        : t.canvas,
                    border: Border(top: BorderSide(color: t.borderSecondary)),
                  ),
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    AppSpacing.md,
                    AppSpacing.sm,
                    AppSpacing.xs,
                    AppSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      DocumentIconBadge(
                        icon: doc.icon,
                        kind: doc.kind,
                        size: 16,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    doc.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: CcTypography.bodySm.copyWith(
                                      color: t.textPrimary,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                if (prefs?.favorited ?? false) ...[
                                  const SizedBox(width: AppSpacing.xs),
                                  Icon(
                                    AppIcons.star,
                                    size: 12,
                                    color: t.accent,
                                    semanticLabel: l10n.documentFavorite,
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            // One line, in order of worth: what does not
                            // fit beside the time wraps out of sight instead
                            // of squeezing it.
                            SizedBox(
                              height: MediaQuery.textScalerOf(
                                context,
                              ).scale(16),
                              child: Wrap(
                                clipBehavior: Clip.hardEdge,
                                spacing: AppSpacing.sm,
                                children: [
                                  AppTimestamp.relative(
                                    doc.updatedAt,
                                    style: meta.copyWith(
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                                  for (final label in [
                                    ?shared,
                                    if (summary.childCount > 0)
                                      l10n.documentsChildCount(
                                        summary.childCount,
                                      ),
                                  ])
                                    Text(label, maxLines: 1, style: meta),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      DocumentMenuButton(items: menuItems),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
