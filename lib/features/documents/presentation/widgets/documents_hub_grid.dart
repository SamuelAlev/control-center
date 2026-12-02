import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_card.dart';
import 'package:control_center/features/documents/presentation/widgets/document_detail_actions.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// The Documents hub's grid of [DocumentCard]s: pinned documents first under
/// their own heading, then the rest. Each card's `…` menu acts on its
/// document in place; a deleted one (`isTrash`) is restored or removed there.
class DocumentsHubGrid extends ConsumerWidget {
  /// Creates a [DocumentsHubGrid].
  const DocumentsHubGrid({
    super.key,
    required this.workspaceId,
    required this.items,
    required this.isTrash,
  });

  /// The workspace the documents belong to.
  final String workspaceId;

  /// The documents, in the order the list gave them.
  final List<DocumentSummary> items;

  /// True when showing Recently Deleted.
  final bool isTrash;

  static const double _thumbnailHeight = 148;
  static const double _maxCardWidth = 248;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final pinned = isTrash
        ? const <DocumentSummary>[]
        : [
            for (final s in items)
              if (s.prefs?.pinned == true) s,
          ];
    final rest = isTrash
        ? items
        : [
            for (final s in items)
              if (s.prefs?.pinned != true) s,
          ];
    final textScale = MediaQuery.textScalerOf(context).scale(13) / 13;
    final delegate = SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: _maxCardWidth,
      mainAxisSpacing: AppSpacing.lg,
      crossAxisSpacing: AppSpacing.lg,
      // The card's own 1px border on both edges, then thumbnail and footer.
      mainAxisExtent:
          2 + _thumbnailHeight + DocumentCard.footerHeight(textScale),
    );

    Widget grid(List<DocumentSummary> docs, {required double top}) =>
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(
            AppSpacing.lg,
            top,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          sliver: SliverGrid.builder(
            gridDelegate: delegate,
            itemCount: docs.length,
            itemBuilder: (context, i) => DocumentCard(
              key: ValueKey(docs[i].document.id),
              summary: docs[i],
              workspaceId: workspaceId,
              onOpen: isTrash
                  ? null
                  : () => context.go(
                      documentDetailRoute(workspaceId, docs[i].document.id),
                    ),
              menuItems: _menu(context, ref, l10n, docs[i]),
            ),
          ),
        );

    return CustomScrollView(
      slivers: [
        if (pinned.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Text(
                l10n.documentsPinned,
                style: CcTypography.caption.copyWith(
                  color: t.textTertiary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          grid(pinned, top: 0),
        ],
        if (rest.isNotEmpty)
          grid(rest, top: pinned.isEmpty ? AppSpacing.lg : 0),
      ],
    );
  }

  List<CcMenuItem> _menu(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    DocumentSummary summary,
  ) {
    final helper = DocumentDetailActions(ref: ref, workspaceId: workspaceId);
    final id = summary.document.id;
    DocumentActions actions() => ref.read(documentActionsProvider(workspaceId));
    void run(Future<void> Function() action) => helper.run(context, action);

    if (isTrash) {
      return [
        CcMenuItem(
          label: l10n.documentRestore,
          icon: AppIcons.rotateCcw,
          onSelected: () => run(() => actions().restore(id)),
        ),
        CcMenuItem(
          label: l10n.documentDeletePermanently,
          icon: AppIcons.trash2,
          destructive: true,
          onSelected: () => _deletePermanently(context, ref, summary),
        ),
      ];
    }
    final pinned = summary.prefs?.pinned ?? false;
    final favorited = summary.prefs?.favorited ?? false;
    return [
      CcMenuItem(
        label: pinned
            ? l10n.documentUnpinFromDocuments
            : l10n.documentPinToDocuments,
        icon: pinned ? AppIcons.pinOff : AppIcons.pin,
        onSelected: () =>
            run(() => actions().setPrefs(documentId: id, pinned: !pinned)),
      ),
      CcMenuItem(
        label: favorited ? l10n.documentUnfavorite : l10n.documentFavorite,
        icon: AppIcons.star,
        onSelected: () => run(
          () => actions().setPrefs(documentId: id, favorited: !favorited),
        ),
      ),
      const CcMenuItem.divider(),
      CcMenuItem(
        label: l10n.documentDuplicate,
        icon: AppIcons.copy,
        // The copy appears in the grid; the person stays where they are.
        onSelected: () => run(() => actions().duplicate(documentId: id)),
      ),
      CcMenuItem(
        label: l10n.documentCopyLink,
        icon: AppIcons.link,
        onSelected: () =>
            helper.copyText(context, documentDetailRoute(workspaceId, id)),
      ),
      if (summary.capabilities.canDelete) ...[
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.documentDelete,
          icon: AppIcons.trash2,
          destructive: true,
          onSelected: () => run(() => actions().delete(id)),
        ),
      ],
    ];
  }

  Future<void> _deletePermanently(
    BuildContext context,
    WidgetRef ref,
    DocumentSummary summary,
  ) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showCcConfirmDialog(
      context: context,
      title: l10n.documentDeleteConfirmTitle,
      message: l10n.documentDeleteConfirmBody(summary.document.title),
      confirmLabel: l10n.documentDeletePermanently,
      cancelLabel: l10n.cancel,
      danger: true,
    );
    if (!ok || !context.mounted) {
      return;
    }
    await DocumentDetailActions(ref: ref, workspaceId: workspaceId).run(
      context,
      () => ref
          .read(documentActionsProvider(workspaceId))
          .delete(summary.document.id, permanent: true),
    );
  }
}
