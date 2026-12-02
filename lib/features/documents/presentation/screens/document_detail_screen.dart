import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentListFilter;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/media_proxy_provider.dart';
import 'package:control_center/features/documents/presentation/widgets/document_detail_body.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Detail screen hosting a Text Markdown WYSIWYG document or Markdraw Canvas.
class DocumentDetailScreen extends ConsumerWidget {
  /// Creates a [DocumentDetailScreen].
  const DocumentDetailScreen({
    super.key,
    required this.workspaceId,
    required this.documentId,
  });

  /// Owning workspace identifier.
  final String workspaceId;

  /// Document identifier being viewed or edited.
  final String documentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final watchAsync = ref.watch(
      documentDetailProvider((
        workspaceId: workspaceId,
        documentId: documentId,
      )),
    );
    final allSummaries =
        ref
            .watch(
              documentsListProvider((
                workspaceId: workspaceId,
                filter: DocumentListFilter.recent,
                search: '',
              )),
            )
            .value ??
        const <DocumentSummary>[];
    final mediaProxy = ref
        .watch(mediaProxyConfigProvider)
        ?.forWorkspace(workspaceId);

    return ColoredBox(
      color: t.canvas,
      child: watchAsync.when(
        // An open document stays open while its stream restarts (the
        // connection came back) or fails: swapping it for a spinner would end
        // the editor mid-stroke and drop its undo history. Its saver reports
        // what does not reach the server, and a document that is gone or no
        // longer readable arrives as data below.
        skipLoadingOnReload: true,
        skipError: true,
        loading: () => const Center(child: CcSpinner()),
        error: (e, _) =>
            _errorState(context, l10n, documentErrorMessage(l10n, e)),
        data: (state) {
          final detail = state.detail;
          if (detail == null) {
            return _errorState(
              context,
              l10n,
              state.denied
                  ? l10n.documentPermissionDenied
                  : l10n.documentNotFound,
              icon: AppIcons.lock,
            );
          }
          return DocumentDetailBody(
            // One State per document: moving to another document ends this
            // one's editors, which save what they still hold on the way out.
            // Reused, they would carry one document's unsaved text and
            // in-flight saves into the next.
            key: ValueKey((workspaceId, detail.document.id)),
            workspaceId: workspaceId,
            detail: detail,
            allSummaries: allSummaries,
            mediaProxy: mediaProxy,
          );
        },
      ),
    );
  }

  Widget _errorState(
    BuildContext context,
    AppLocalizations l10n,
    String message, {
    IconData icon = AppIcons.circleAlert,
  }) => CcEmptyState(
    icon: icon,
    message: message,
    action: CcButton(
      size: CcButtonSize.sm,
      onPressed: () => context.go(documentsRoute(workspaceId)),
      child: Text(l10n.documents),
    ),
  );
}
