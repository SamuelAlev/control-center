import 'dart:convert' show utf8;

import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_upload_transport.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart'
    show DocumentImageUploadFn, documentFileSlug;
import 'package:control_center/features/documents/presentation/widgets/document_move_dialog.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/messaging/providers/space_attachment_upload_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Imperative UI and server action helpers for `DocumentDetailScreen`.
class DocumentDetailActions {
  /// Creates a [DocumentDetailActions] helper bound to [ref] and [workspaceId].
  const DocumentDetailActions({required this.ref, required this.workspaceId});

  /// Riverpod ref.
  final WidgetRef ref;

  /// Active workspace id.
  final String workspaceId;

  DocumentActions get _actions =>
      ref.read(documentActionsProvider(workspaceId));

  /// Runs [action] and tells the person when the server refuses it. Without
  /// this a refused rename, move or restore fails with nothing on screen.
  Future<void> run(BuildContext context, Future<void> Function() action) async {
    final l10n = AppLocalizations.of(context);
    final toasts = CcToastScope.maybeOf(context);
    try {
      await action();
    } on Object catch (error) {
      toasts?.show(
        documentErrorMessage(l10n, error),
        variant: CcToastVariant.danger,
      );
    }
  }

  /// Uploads an image or preview PNG blob to the workspace BlobStore.
  ///
  /// The service is taken now, not when the upload runs: a board uploads its
  /// last picture after its screen is gone, when [ref] refuses to be read.
  DocumentImageUploadFn get uploadBlob {
    final svc = ref.read(spaceAttachmentUploadServiceProvider(workspaceId));
    return (bytes, name, mime) async {
      try {
        final res = await svc.upload(
          ComposerAttachment(
            id: 'doc-${DateTime.now().microsecondsSinceEpoch}',
            kind: mime.startsWith('image/') ? 'image' : 'file',
            label: name,
            bytes: bytes,
            mimeType: mime,
          ),
        );
        return res.blobRef;
      } on Object {
        return null;
      }
    };
  }

  /// How a board sends a dropped file: in pieces from a certain size, so
  /// that it reports how far it is and can be held and taken up again.
  CanvasUploadTransport get canvasUploads {
    final svc = ref.read(spaceAttachmentUploadServiceProvider(workspaceId));
    return CanvasUploadTransport(
      piecesFromBytes: SpaceAttachmentUploadService.piecesFromBytes,
      send:
          (
            bytes, {
            required uploadId,
            required name,
            required mimeType,
            required from,
            required onConfirmed,
            required hold,
          }) async {
            final stored =
                bytes.length < SpaceAttachmentUploadService.piecesFromBytes
                ? await svc.upload(
                    ComposerAttachment(
                      id: 'doc-$uploadId',
                      kind: mimeType.startsWith('image/') ? 'image' : 'file',
                      label: name,
                      bytes: bytes,
                      mimeType: mimeType,
                    ),
                  )
                : await svc.uploadInPieces(
                    bytes,
                    uploadId: uploadId,
                    name: name,
                    mediaType: mimeType,
                    from: from,
                    onConfirmed: onConfirmed,
                    hold: hold,
                  );
            return stored == null
                ? null
                : (ref: stored.blobRef, fileId: stored.fileId);
          },
      abandon: (uploadId, name) => svc.abandonPieces(uploadId, name: name),
      discard: svc.discard,
    );
  }

  /// Copies [text] to clipboard and shows a confirmation toast.
  Future<void> copyText(BuildContext context, String text) async {
    final l10n = AppLocalizations.of(context);
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      CcToastScope.maybeOf(context)?.show(l10n.documentCopied);
    }
  }

  /// Downloads a Markdown document as a `.md` file.
  Future<void> downloadText(Document doc, String text) async {
    final name = '${documentFileSlug(doc.title, fallback: 'document')}.md';
    final file = XFile.fromData(
      Uint8List.fromList(utf8.encode(text)),
      name: name,
      mimeType: 'text/markdown',
    );
    if (kIsWeb) {
      // The browser saves it as a download, under the file's own name.
      await file.saveTo(name);
      return;
    }
    final loc = await getSaveLocation(suggestedName: name);
    if (loc != null) {
      await file.saveTo(loc.path);
    }
  }

  /// Creates a nested sub-page under [parent] and navigates to it.
  Future<void> addSubpage(BuildContext context, Document parent) {
    final l10n = AppLocalizations.of(context);
    // The router, not the context: the screen may be gone by the time the
    // server answers, and the navigation still has to happen.
    final router = GoRouter.of(context);
    return run(context, () async {
      final created = await _actions.create(
        title: l10n.documentsUntitled,
        kind: parent.kind,
        parentId: parent.id,
      );
      router.go(documentDetailRoute(workspaceId, created.id));
    });
  }

  /// Opens the move dialog, which reparents [doc] itself: a refused move is
  /// said in the dialog, which stays open for another pick.
  Future<void> moveTo(
    BuildContext context,
    Document doc,
    List<DocumentSummary> allSummaries,
  ) async {
    await showDocumentMoveDialog(
      context,
      document: doc,
      allSummaries: allSummaries,
      onMove: (parentId) async {
        await _actions.move(documentId: doc.id, parentId: parentId);
      },
    );
  }

  /// Duplicates [doc] and navigates to the new copy.
  Future<void> duplicate(BuildContext context, Document doc) {
    final router = GoRouter.of(context);
    return run(context, () async {
      final copy = await _actions.duplicate(documentId: doc.id);
      router.go(documentDetailRoute(workspaceId, copy.id));
    });
  }

  /// Soft-deletes [doc] and returns to the Documents hub.
  Future<void> deleteDoc(BuildContext context, Document doc) {
    final router = GoRouter.of(context);
    return run(context, () async {
      await _actions.delete(doc.id);
      // The detail watch reports the deletion first and takes this screen
      // down; the way back to the hub must not depend on it still standing.
      router.go(documentsRoute(workspaceId));
    });
  }
}
