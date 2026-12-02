import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_domain/core/domain/authz/rebac_client_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_client_repository.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentListFilter;
import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:control_center/di/providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Query key for [documentsListProvider].
typedef DocumentsListQuery = ({
  String workspaceId,
  DocumentListFilter filter,
  String search,
});

/// Search query in the Documents hub.
final documentsSearchProvider =
    NotifierProvider.autoDispose<DocumentsSearchNotifier, String>(
      DocumentsSearchNotifier.new,
    );

/// State notifier for [documentsSearchProvider].
class DocumentsSearchNotifier extends Notifier<String> {
  Timer? _settle;

  @override
  String build() {
    ref.onDispose(() => _settle?.cancel());
    return '';
  }

  /// Updates the search string once typing pauses: every distinct query is a
  /// server watch of its own, so a keystroke must not open one.
  void setQuery(String q) {
    _settle?.cancel();
    _settle = Timer(const Duration(milliseconds: 250), () => state = q);
  }
}

/// Whether author attribution badges are toggled on in Document detail views.
final documentShowAuthorNamesProvider =
    NotifierProvider<DocumentShowAuthorNamesNotifier, bool>(
      DocumentShowAuthorNamesNotifier.new,
    );

/// State notifier for [documentShowAuthorNamesProvider].
class DocumentShowAuthorNamesNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  /// Toggles author attribution visibility.
  void toggle() => state = !state;
}

/// One document of one workspace: the key of every per-document provider.
///
/// The workspace is part of the key because it is part of the question. Keyed
/// by document id alone, a provider opened under one workspace would keep
/// answering for it after the route moved to another.
typedef DocumentRef = ({String workspaceId, String documentId});

// Every provider below closes with its last listener. A live one would keep
// its server watch open for the whole session, re-running the list or the
// detail on every autosave anywhere in the workspace.

/// Live stream of accessible workspace documents for a given filter & search.
final documentsListProvider = StreamProvider.autoDispose
    .family<List<DocumentSummary>, DocumentsListQuery>(
      (ref, query) => ref
          .watch(documentRepositoryProvider(query.workspaceId))
          .watchList(
            filter: query.filter,
            search: query.search.trim().isEmpty ? null : query.search.trim(),
          ),
    );

/// Recent/viewable workspace documents for composer `@<document>` mention
/// autocomplete (lightweight shared stream across composers).
final mentionableDocumentsProvider = StreamProvider.autoDispose
    .family<List<DocumentSummary>, String>(
      (ref, workspaceId) => ref
          .watch(documentRepositoryProvider(workspaceId))
          .watchList(filter: DocumentListFilter.recent),
    );

/// Live stream of one document + caller capabilities + prefs + visible children.
final documentDetailProvider = StreamProvider.autoDispose
    .family<DocumentWatchState, DocumentRef>(
      (ref, doc) => ref
          .watch(documentRepositoryProvider(doc.workspaceId))
          .watchOne(doc.documentId),
    );

/// Live stream of direct + inherited Zanzibar ReBAC grants on a document.
final documentGrantsProvider = StreamProvider.autoDispose
    .family<DocumentGrantsWatchState, DocumentRef>(
      (ref, doc) => ref
          .watch(rebacRepositoryProvider(doc.workspaceId))
          .watchGrants(doc.documentId),
    );

/// Revision history for one document (newest first).
final documentRevisionsProvider = FutureProvider.autoDispose
    .family<List<DocumentRevision>, DocumentRef>(
      (ref, doc) => ref
          .watch(documentRepositoryProvider(doc.workspaceId))
          .revisions(doc.documentId),
    );

/// One revision of a document with its body, for the history preview. A
/// revision id names one body for good, so nothing ever invalidates this.
final documentRevisionBodyProvider = FutureProvider.autoDispose
    .family<DocumentRevision, ({DocumentRef doc, String revisionId})>(
      (ref, key) => ref
          .watch(documentRepositoryProvider(key.doc.workspaceId))
          .revision(
            documentId: key.doc.documentId,
            revisionId: key.revisionId,
          ),
    );

/// Mutation facade for one workspace's documents and ReBAC grants.
///
/// Not closed with its last listener: an editor's final save lands after its
/// screen is gone and still goes through here.
final documentActionsProvider = Provider.family<DocumentActions, String>((
  ref,
  workspaceId,
) {
      return DocumentActions(
        docs: ref.watch(documentRepositoryProvider(workspaceId)),
        rebac: ref.watch(rebacRepositoryProvider(workspaceId)),
        invalidateRevisions: (docId) => ref.invalidate(
          documentRevisionsProvider((
            workspaceId: workspaceId,
            documentId: docId,
          )),
        ),
      );
});

/// Imperative document + ReBAC RPC actions consumed by hub/detail UI.
class DocumentActions {
  /// Creates a [DocumentActions] facade.
  const DocumentActions({
    required this.docs,
    required this.rebac,
    required this.invalidateRevisions,
  });

  /// Document client repository.
  final DocumentClientRepository docs;

  /// ReBAC grants client repository.
  final RebacClientRepository rebac;

  /// Invalidates cached revision list for a document after edits/restores.
  final void Function(String documentId) invalidateRevisions;

  /// Creates a document or canvas and returns it.
  Future<Document> create({
    required String title,
    DocumentKind kind = DocumentKind.text,
    String content = '',
    String? parentId,
    DocumentIcon? icon,
    bool shareWithWorkspace = false,
  }) => docs.create(
    title: title,
    kind: kind,
    content: content,
    parentId: parentId,
    icon: icon,
    shareWithWorkspace: shareWithWorkspace,
  );

  /// Updates document metadata or body and refreshes revision history.
  Future<Document> update({
    required String documentId,
    String? title,
    String? content,
    DocumentIcon? icon,
    bool clearIcon = false,
    String? baseRevisionId,
    String? summary,
    bool forceNewRevision = false,
  }) async {
    final res = await docs.update(
      documentId: documentId,
      title: title,
      content: content,
      icon: icon,
      clearIcon: clearIcon,
      baseRevisionId: baseRevisionId,
      summary: summary,
      forceNewRevision: forceNewRevision,
    );
    invalidateRevisions(documentId);
    return res;
  }

  /// Registers a fresh PNG preview blob for a canvas document revision.
  Future<Document> updatePreview({
    required String documentId,
    required String blobRef,
    required String revisionId,
  }) => docs.updatePreview(
    documentId: documentId,
    blobRef: blobRef,
    revisionId: revisionId,
  );

  /// Moves a document under [parentId] (or root when null).
  Future<Document> move({required String documentId, String? parentId}) =>
      docs.move(documentId: documentId, parentId: parentId);

  /// Duplicates a document into a sibling copy owned by the caller.
  Future<Document> duplicate({required String documentId, String? title}) =>
      docs.duplicate(documentId: documentId, title: title);

  /// Soft-deletes or permanently removes [documentId].
  Future<void> delete(String documentId, {bool permanent = false}) =>
      docs.delete(documentId, permanent: permanent);

  /// Restores a soft-deleted document from Recently Deleted.
  Future<Document> restore(String documentId) => docs.restore(documentId);

  /// Restores a historical revision snapshot.
  Future<Document> restoreRevision({
    required String documentId,
    required String revisionId,
  }) async {
    final doc = await docs.restoreRevision(
      documentId: documentId,
      revisionId: revisionId,
    );
    invalidateRevisions(documentId);
    return doc;
  }

  /// Toggles pin/favorite, records last-viewed timestamp, or remembers
  /// where the caller last looked on a canvas.
  Future<void> setPrefs({
    required String documentId,
    bool? pinned,
    bool? favorited,
    bool recordView = false,
    CanvasViewport? canvasViewport,
  }) => docs.setPrefs(
    documentId: documentId,
    pinned: pinned,
    favorited: favorited,
    recordView: recordView,
    canvasViewport: canvasViewport,
  );

  /// Keeps the "recent" order or a canvas position without waiting: a
  /// failure only costs that convenience, so it is not reported.
  void keepPrefs({
    required String documentId,
    bool recordView = false,
    CanvasViewport? canvasViewport,
  }) => unawaited(
    setPrefs(
      documentId: documentId,
      recordView: recordView,
      canvasViewport: canvasViewport,
    ).then<void>((_) {}, onError: (Object _) {}),
  );

  /// Grants [relation] to [subject] on [documentId].
  Future<void> grant({
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  }) => rebac.grant(
    documentId: documentId,
    relation: relation,
    subject: subject,
  );

  /// Revokes [relation] from [subject] on [documentId].
  Future<void> revoke({
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  }) => rebac.revoke(
    documentId: documentId,
    relation: relation,
    subject: subject,
  );
}

/// Whether [error] is the server refusing a save because the document's body
/// changed since the revision the save was based on.
bool isDocumentConflict(Object error) =>
    error is RemoteRpcException && error.code == RpcErrorCodes.conflict;

/// Maps server document/Zanzibar RPC refusals (keyed by `data.kind`) to
/// localized user-facing copy.
String documentErrorMessage(AppLocalizations l10n, Object error) {
  if (error is RemoteRpcException) {
    final kind = error.data is Map ? (error.data as Map)['kind'] : null;
    if (kind == 'document_permission_denied' ||
        error.code == RpcErrorCodes.unauthorized) {
      return l10n.documentPermissionDenied;
    }
    if (error.code == RpcErrorCodes.notFound) {
      return l10n.documentNotFound;
    }
    if (error.code == RpcErrorCodes.conflict) {
      return l10n.documentConflictMessage;
    }
    if (error.message.isNotEmpty) {
      return error.message;
    }
  }
  return error.toString();
}
