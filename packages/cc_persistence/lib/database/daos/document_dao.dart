import 'package:cc_domain/features/documents/domain/entities/document_access.dart'
    show kDocumentHeadMaxLength;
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

  /// Every column of a document but its body (`content` reads empty), and
  /// the opening of a text body as `body_head`.
  static const _headColumns =
      'id, workspace_id, parent_id, kind, title, icon_type, icon_value, '
      "icon_color, '' AS content, "
      'current_revision_id, preview_blob_ref, preview_revision_id, '
      'created_by_type, created_by_id, updated_by_type, updated_by_id, '
      'origin_space_id, origin_conversation_id, origin_ticket_id, '
      'artifact_subtype, deleted_at, deleted_by_id, created_at, updated_at, '
      "CASE WHEN kind = 'text' "
      'THEN substr(content, 1, $kDocumentHeadMaxLength) '
      "ELSE '' END AS body_head";

  /// Lists the documents of [workspaceId] without their bodies, newest
  /// updated first: each row's `content` is empty, and `bodyHead` is the
  /// first [kDocumentHeadMaxLength] characters of a text body. A body runs
  /// to megabytes (a canvas above all), and a list shows none of it beyond
  /// an excerpt.
  Future<List<({DocumentsTableData row, String bodyHead})>>
  listHeadsByWorkspace(
    String workspaceId, {
    bool includeDeleted = false,
    bool onlyDeleted = false,
  }) {
    final deleted = onlyDeleted
        ? ' AND deleted_at IS NOT NULL'
        : includeDeleted
        ? ''
        : ' AND deleted_at IS NULL';
    return customSelect(
          'SELECT $_headColumns FROM documents '
          'WHERE workspace_id = ?$deleted '
          'ORDER BY updated_at DESC',
          variables: [Variable<String>(workspaceId)],
          readsFrom: {documentsTable},
        )
        .map(
          (row) => (
            row: documentsTable.map(row.data),
            bodyHead: row.read<String>('body_head'),
          ),
        )
        .get();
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
      return (select(documentsTable)
            ..where(
              (t) => t.workspaceId.equals(workspaceId) & t.deletedAt.isNull(),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .get();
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

  /// Whether any document in [workspaceId], one in the trash included,
  /// names [ref] in its body or as its preview picture.
  Future<bool> anyBodyContains(String workspaceId, String ref) async {
    final row = await customSelect(
      'SELECT EXISTS(SELECT 1 FROM documents WHERE workspace_id = ?1 '
      'AND (instr(content, ?2) > 0 OR preview_blob_ref = ?2)) AS found',
      variables: [Variable<String>(workspaceId), Variable<String>(ref)],
      readsFrom: {documentsTable},
    ).getSingle();
    return row.read<int>('found') != 0;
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
