import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentDetail, DocumentListFilter;
import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';

/// Live watch snapshot of one document (or `denied`/`notFound` when access was
/// removed or the document disappeared).
class DocumentWatchState {
  /// Creates a [DocumentWatchState].
  const DocumentWatchState({this.detail, this.denied = false});

  /// Document detail when present and viewable.
  final DocumentDetail? detail;

  /// True when the subscription ended/cleared due to permission denial.
  final bool denied;

  /// True when missing (and not explicitly denied).
  bool get isNotFound => detail == null && !denied;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentWatchState &&
          runtimeType == other.runtimeType &&
          denied == other.denied &&
          detail == other.detail;

  @override
  int get hashCode => Object.hash(denied, detail);
}

/// Client-side workspace-bound document repository port implemented by `cc_data`
/// over JSON-RPC (`documents.*`).
abstract interface class DocumentClientRepository {
  /// Creates a new `text` or `canvas` document in the bound workspace.
  Future<Document> create({
    required String title,
    DocumentKind kind = DocumentKind.text,
    String content = '',
    String? parentId,
    DocumentIcon? icon,
    bool shareWithWorkspace = false,
  });

  /// Loads a single document + caller capabilities + prefs + visible children.
  Future<DocumentDetail> getDetail(
    String documentId, {
    bool includeDeleted = false,
  });

  /// Lists visible documents matching [filter], [kind], [parentId], [search].
  Future<List<DocumentSummary>> listSummaries({
    DocumentListFilter filter = DocumentListFilter.recent,
    DocumentKind? kind,
    String? parentId,
    String? search,
    bool includeBlocks = false,
  });

  /// Updates title, content, and/or icon with optional optimistic concurrency.
  Future<Document> update({
    required String documentId,
    String? title,
    String? content,
    DocumentIcon? icon,
    bool clearIcon = false,
    String? baseRevisionId,
    String? summary,
    bool forceNewRevision = false,
  });

  /// Attaches an uploaded workspace PNG blob ref as the fresh preview for
  /// [revisionId] on a `canvas` document.
  Future<Document> updatePreview({
    required String documentId,
    required String blobRef,
    required String revisionId,
  });

  /// Reparents [documentId] under [parentId] (or promotes to root when null).
  Future<Document> move({required String documentId, String? parentId});

  /// Duplicates [documentId] into a sibling document owned by the caller.
  Future<Document> duplicate({required String documentId, String? title});

  /// Soft-deletes [documentId] (or permanently removes it when [permanent] is true).
  Future<void> delete(String documentId, {bool permanent = false});

  /// Restores a soft-deleted document from Recently Deleted.
  Future<Document> restore(String documentId);

  /// Lists revision history for [documentId], newest first. The log carries
  /// no bodies (each entry's `content` is empty): read the one to show with
  /// [revision].
  Future<List<DocumentRevision>> revisions(String documentId);

  /// Reads one revision of [documentId] with its body.
  Future<DocumentRevision> revision({
    required String documentId,
    required String revisionId,
  });

  /// Restores [documentId] to an earlier revision [revisionId].
  Future<Document> restoreRevision({
    required String documentId,
    required String revisionId,
  });

  /// Updates personal pin/favorite/last-viewed/canvas-position state for
  /// [documentId].
  Future<DocumentUserPrefs> setPrefs({
    required String documentId,
    bool? pinned,
    bool? favorited,
    bool recordView = false,
    CanvasViewport? canvasViewport,
  });

  /// Subscribes to visible document summaries matching the given query.
  Stream<List<DocumentSummary>> watchList({
    DocumentListFilter filter = DocumentListFilter.recent,
    DocumentKind? kind,
    String? parentId,
    String? search,
    bool includeBlocks = false,
  });

  /// Subscribes to one document + capabilities + prefs + visible children.
  Stream<DocumentWatchState> watchOne(String documentId);
}
