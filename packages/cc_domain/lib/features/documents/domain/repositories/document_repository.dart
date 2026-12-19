import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';

/// Workspace-scoped persistence port for documents, revisions, and user prefs.
abstract interface class DocumentRepository {
  /// Runs [action] as one atomic unit against [workspaceId]'s store: every
  /// write it makes (through this repository or the workspace's ReBAC tuples)
  /// commits together or not at all, and no other writer interleaves with it.
  Future<T> transaction<T>(String workspaceId, Future<T> Function() action);

  /// Returns one document by [id] in [workspaceId], or null.
  Future<Document?> getById(
    String workspaceId,
    String id, {
    bool includeDeleted = false,
  });

  /// Lists the documents of [workspaceId] without their bodies, newest
  /// updated first.
  Future<List<DocumentHead>> listByWorkspace(
    String workspaceId, {
    bool includeDeleted = false,
    bool onlyDeleted = false,
  });

  /// Lists direct non-deleted child documents of [parentId] in [workspaceId].
  Future<List<Document>> listChildren(String workspaceId, String parentId);

  /// Searches non-deleted documents in [workspaceId] by [query] (FTS5).
  Future<List<Document>> search(
    String workspaceId,
    String query, {
    int limit = 50,
  });

  /// Whether any document of [workspaceId], one in the trash included,
  /// names the stored file [ref] in its body or as its preview picture.
  /// Revisions are not looked at: only what a document shows now holds a
  /// stored file.
  Future<bool> anyBodyContains(String workspaceId, String ref);

  /// Inserts or updates [document].
  Future<void> upsert(Document document);

  /// Permanently deletes [id] from [workspaceId] (cascading revisions/prefs).
  Future<void> hardDelete(String workspaceId, String id);

  /// Emits whenever documents in [workspaceId] change.
  Stream<void> watchWorkspaceChanges(String workspaceId);

  /// Lists immutable revisions of [documentId] in [workspaceId], newest first.
  Future<List<DocumentRevision>> getRevisions(
    String workspaceId,
    String documentId,
  );

  /// Returns the newest revision of [documentId] in [workspaceId], or null.
  Future<DocumentRevision?> getLatestRevision(
    String workspaceId,
    String documentId,
  );

  /// Returns a single revision by [revisionId] in [workspaceId], or null.
  Future<DocumentRevision?> getRevisionById(
    String workspaceId,
    String revisionId,
  );

  /// Appends [revision], throwing `ConcurrencyConflictException` on duplicate
  /// `(documentId, revisionNumber)`.
  Future<void> addRevision(DocumentRevision revision);

  /// Updates an existing revision's title/content in place (used strictly for
  /// same-author autosave coalescing within the rolling window).
  ///
  /// [newId] re-keys the revision: the head revision id is the document's
  /// concurrency token, so a coalesced content change must still change it.
  /// Only the head revision (which no other revision is based on) is re-keyed.
  Future<void> updateRevisionContent(
    String workspaceId,
    String revisionId, {
    required String title,
    required String content,
    String? summary,
    String? newId,
  });

  /// Returns [userId]'s personal preferences on [documentId], or null.
  Future<DocumentUserPrefs?> getUserPrefs(
    String workspaceId,
    String documentId,
    String userId,
  );

  /// Returns all document preferences for [userId] in [workspaceId] keyed by
  /// `documentId`.
  Future<Map<String, DocumentUserPrefs>> getUserPrefsForWorkspace(
    String workspaceId,
    String userId,
  );

  /// Upserts [prefs].
  Future<void> upsertUserPrefs(DocumentUserPrefs prefs);
}
