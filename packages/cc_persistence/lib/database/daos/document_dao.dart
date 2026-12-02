import 'package:cc_persistence/database/tables/document_revisions_table.dart';
import 'package:cc_persistence/database/tables/document_user_prefs_table.dart';
import 'package:cc_persistence/database/tables/documents_table.dart';
import 'package:cc_persistence/database/utils/fts_query_utils.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'document_dao.g.dart';

/// Data access for workspace documents, revisions, and per-user prefs.
@DriftAccessor(
  tables: [DocumentsTable, DocumentRevisionsTable, DocumentUserPrefsTable],
)
class DocumentDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$DocumentDaoMixin {
  /// Creates a [DocumentDao].
  DocumentDao(super.db);

  /// Returns one document by [id] within [workspaceId], or null.
  Future<DocumentsTableData?> getById(
    String workspaceId,
    String id, {
    bool includeDeleted = false,
  }) {
    final query = select(documentsTable)
      ..where((t) {
        final base = t.workspaceId.equals(workspaceId) & t.id.equals(id);
        return includeDeleted ? base : base & t.deletedAt.isNull();
      });
    return query.getSingleOrNull();
  }

  /// Lists documents in [workspaceId], newest updated first.
  Future<List<DocumentsTableData>> listByWorkspace(
    String workspaceId, {
    bool includeDeleted = false,
    bool onlyDeleted = false,
  }) {
    final query = select(documentsTable)
      ..where((t) {
        final ws = t.workspaceId.equals(workspaceId);
        if (onlyDeleted) {
          return ws & t.deletedAt.isNotNull();
        }
        if (includeDeleted) {
          return ws;
        }
        return ws & t.deletedAt.isNull();
      })
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);
    return query.get();
  }

  /// Lists direct non-deleted children of [parentId] in [workspaceId].
  Future<List<DocumentsTableData>> listChildren(
    String workspaceId,
    String parentId,
  ) =>
      (select(documentsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.parentId.equals(parentId) &
                  t.deletedAt.isNull(),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.title)]))
          .get();

  /// Searches non-deleted documents in [workspaceId] via `documents_fts`, with
  /// a title substring fallback for single-character or symbol queries.
  Future<List<DocumentsTableData>> search(
    String workspaceId,
    String query, {
    int limit = 50,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return listByWorkspace(workspaceId);
    }
    final match = toWorkspaceScopedFtsMatch(
      trimmed,
      workspaceId,
      textColumns: const ['title', 'content'],
    );
    if (match.isNotEmpty) {
      final ftsRows = await customSelect(
        'SELECT d.* FROM documents d '
        'JOIN documents_fts fts ON fts.rowid = d.rowid '
        'WHERE fts.documents_fts MATCH ? '
        'AND d.workspace_id = ? '
        'AND d.deleted_at IS NULL '
        'ORDER BY rank '
        'LIMIT ?',
        variables: [
          Variable<String>(match),
          Variable<String>(workspaceId),
          Variable<int>(limit),
        ],
        readsFrom: {documentsTable},
      ).map((row) => documentsTable.map(row.data)).get();
      if (ftsRows.isNotEmpty) {
        return ftsRows;
      }
    }
    // Fallback for 1-char / symbol / substring title queries.
    final escaped = trimmed
        .toLowerCase()
        .replaceAll(r'\', r'\\')
        .replaceAll('%', r'\%')
        .replaceAll('_', r'\_');
    final pattern = '%$escaped%';
    return customSelect(
      'SELECT * FROM documents '
      'WHERE workspace_id = ? AND deleted_at IS NULL '
      r"AND lower(title) LIKE ? ESCAPE '\' "
      'ORDER BY updated_at DESC LIMIT ?',
      variables: [
        Variable<String>(workspaceId),
        Variable<String>(pattern),
        Variable<int>(limit),
      ],
      readsFrom: {documentsTable},
    ).map((row) => documentsTable.map(row.data)).get();
  }

  /// Inserts or updates a document row.
  Future<void> upsert(DocumentsTableCompanion entry) =>
      into(documentsTable).insertOnConflictUpdate(entry);

  /// Permanently deletes a document by [id] within [workspaceId].
  Future<int> hardDelete(String workspaceId, String id) => (delete(
    documentsTable,
  )..where((t) => t.workspaceId.equals(workspaceId) & t.id.equals(id))).go();

  /// Watches any row change on [documentsTable] or [documentUserPrefsTable]
  /// for [workspaceId].
  ///
  /// Prefs count: a pin, a favorite and the last-viewed time are part of every
  /// list and detail frame, so a watch that only followed `documents` kept the
  /// old star on screen until some document happened to change.
  Stream<void> watchWorkspaceChanges(String workspaceId) => customSelect(
    'SELECT (SELECT COUNT(*) FROM documents WHERE workspace_id = ?1) + '
    '(SELECT COUNT(*) FROM document_user_prefs WHERE workspace_id = ?1) AS n',
    variables: [Variable<String>(workspaceId)],
    readsFrom: {documentsTable, documentUserPrefsTable},
  ).watch().map((_) {});

  // ── Revisions ──

  /// Lists revisions for [documentId] in [workspaceId], newest first.
  Future<List<DocumentRevisionsTableData>> getRevisions(
    String workspaceId,
    String documentId,
  ) =>
      (select(documentRevisionsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.documentId.equals(documentId),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.revisionNumber)]))
          .get();

  /// Returns the newest revision of [documentId] in [workspaceId], or null.
  Future<DocumentRevisionsTableData?> getLatestRevision(
    String workspaceId,
    String documentId,
  ) =>
      (select(documentRevisionsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.documentId.equals(documentId),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.revisionNumber)])
            ..limit(1))
          .getSingleOrNull();

  /// Returns one revision by [id] in [workspaceId], or null.
  Future<DocumentRevisionsTableData?> getRevisionById(
    String workspaceId,
    String id,
  ) =>
      (select(documentRevisionsTable)
            ..where((t) => t.workspaceId.equals(workspaceId) & t.id.equals(id)))
          .getSingleOrNull();

  /// Inserts a revision, returning false if `(documentId, revisionNumber)`
  /// already exists.
  Future<bool> insertRevision(DocumentRevisionsTableCompanion entry) async =>
      await into(documentRevisionsTable).insertReturningOrNull(
        entry,
        onConflict: DoNothing(
          target: [
            documentRevisionsTable.documentId,
            documentRevisionsTable.revisionNumber,
          ],
        ),
      ) !=
      null;

  /// Updates an existing revision in place (autosave coalescing).
  Future<void> updateRevisionContent(
    String workspaceId,
    String revisionId, {
    required String title,
    required String content,
    String? summary,
    String? newId,
  }) =>
      (update(documentRevisionsTable)..where(
            (t) => t.workspaceId.equals(workspaceId) & t.id.equals(revisionId),
          ))
          .write(
            DocumentRevisionsTableCompanion(
              id: newId == null ? const Value.absent() : Value(newId),
              title: Value(title),
              content: Value(content),
              summary: summary == null ? const Value.absent() : Value(summary),
            ),
          );

  // ── Per-user prefs ──

  /// Returns [userId]'s preferences on [documentId] in [workspaceId].
  Future<DocumentUserPrefsTableData?> getUserPrefs(
    String workspaceId,
    String documentId,
    String userId,
  ) =>
      (select(documentUserPrefsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.documentId.equals(documentId) &
                t.userId.equals(userId),
          ))
          .getSingleOrNull();

  /// Returns all document preferences for [userId] in [workspaceId].
  Future<List<DocumentUserPrefsTableData>> getUserPrefsForWorkspace(
    String workspaceId,
    String userId,
  ) =>
      (select(documentUserPrefsTable)..where(
            (t) => t.workspaceId.equals(workspaceId) & t.userId.equals(userId),
          ))
          .get();

  /// Inserts or updates a user's document preference row.
  Future<void> upsertUserPrefs(DocumentUserPrefsTableCompanion entry) =>
      into(documentUserPrefsTable).insertOnConflictUpdate(entry);
}
