import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentListFilter;
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_detail_actions.dart';
import 'package:control_center/features/documents/presentation/widgets/documents_hub_grid.dart';
import 'package:control_center/features/documents/presentation/widgets/documents_hub_page.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/mouse_navigation_handler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Workspace Documents hub: `Recent` / `My documents` / `Shared with me` tabs
/// over a grid of document cards, the `View recently deleted documents`
/// overflow menu, live search, and instant creation for Text documents or
/// Markdraw Canvas boards.
///
/// Each list is its own location (`documentsListRoute`), so Back steps through
/// the tabs and out of Recently deleted.
class DocumentsHubScreen extends ConsumerWidget {
  /// Creates a [DocumentsHubScreen].
  const DocumentsHubScreen({super.key, this.workspaceId, required this.filter});

  /// Explicit workspace id (when routed under `/workspaces/:workspaceId/...`).
  final String? workspaceId;

  /// The list the route names.
  final DocumentListFilter filter;

  Future<void> _createDoc(
    BuildContext context,
    WidgetRef ref,
    String wsId,
    DocumentKind kind,
  ) {
    final l10n = AppLocalizations.of(context);
    final router = GoRouter.of(context);
    return _run(context, ref, wsId, () async {
      final doc = await ref
          .read(documentActionsProvider(wsId))
          .create(
            title: kind == DocumentKind.canvas
                ? l10n.documentsUntitledCanvas
                : l10n.documentsUntitled,
            kind: kind,
          );
      router.go(documentDetailRoute(wsId, doc.id));
    });
  }

  Future<void> _run(
    BuildContext context,
    WidgetRef ref,
    String wsId,
    Future<void> Function() action,
  ) => DocumentDetailActions(ref: ref, workspaceId: wsId).run(context, action);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wsId = workspaceId ?? ref.watch(activeWorkspaceIdProvider) ?? '';
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final search = ref.watch(documentsSearchProvider);
    final isTrash = filter == DocumentListFilter.trash;
    final listAsync = ref.watch(
      documentsListProvider((
        workspaceId: wsId,
        filter: filter,
        search: search,
      )),
    );

    return ColoredBox(
      color: t.canvas,
      child: DocumentsHubPage(
        filter: filter,
        onFilterChanged: (next) =>
            context.go(documentsListRoute(wsId, next)),
        // Back to the tab it was opened from; Recent for a linked URL.
        onLeaveTrash: () => ref
            .read(navigationHistoryProvider.notifier)
            .backOr(documentsRoute(wsId)),
        onSearchChanged: (q) =>
            ref.read(documentsSearchProvider.notifier).setQuery(q),
        onCreateDocument: (kind) => _createDoc(context, ref, wsId, kind),
        child: listAsync.when(
          loading: () => const Center(child: CcSpinner()),
          error: (e, _) => CcEmptyState(
            icon: AppIcons.circleAlert,
            message: documentErrorMessage(l10n, e),
          ),
          data: (items) {
            if (items.isEmpty) {
              // Nothing matching a search is not an empty workspace.
              return search.trim().isEmpty
                  ? _buildEmpty(context, ref, l10n, wsId, isTrash)
                  : CcEmptyState(
                      icon: AppIcons.search,
                      message: l10n.searchNoResults,
                    );
            }
            return DocumentsHubGrid(
              workspaceId: wsId,
              items: items,
              isTrash: isTrash,
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmpty(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String wsId,
    bool isTrash,
  ) => CcEmptyState(
    icon: isTrash ? AppIcons.trash2 : AppIcons.fileText,
    message: isTrash ? l10n.documentsEmptyTrash : l10n.documentsEmptyTitle,
    description: isTrash ? null : l10n.documentsEmptySubtitle,
    action: isTrash
        ? null
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CcButton(
                size: CcButtonSize.sm,
                variant: CcButtonVariant.primary,
                onPressed: () =>
                    _createDoc(context, ref, wsId, DocumentKind.text),
                child: Text(l10n.documentsNewDocument),
              ),
              const SizedBox(width: AppSpacing.xs),
              CcButton(
                size: CcButtonSize.sm,
                variant: CcButtonVariant.secondary,
                onPressed: () =>
                    _createDoc(context, ref, wsId, DocumentKind.canvas),
                child: Text(l10n.documentsNewCanvas),
              ),
            ],
          ),
  );
}
