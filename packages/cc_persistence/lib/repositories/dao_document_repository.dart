import 'package:cc_domain/cc_domain.dart' show ConcurrencyConflictException;
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_persistence/database/daos/document_dao.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/mappers/document_mapper.dart';

/// Drift-backed [DocumentRepository] resolving the per-workspace DB per call.
class DaoDocumentRepository implements DocumentRepository {
  /// Creates a [DaoDocumentRepository].
  DaoDocumentRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;
  final DocumentMapper _mapper = const DocumentMapper();

  DocumentDao _dao(String workspaceId) => _dbs.of(workspaceId).documentDao;

  @override
  Future<T> transaction<T>(String workspaceId, Future<T> Function() action) =>
      _dbs.of(workspaceId).transaction(action);

  @override
  Future<Document?> getById(
    String workspaceId,
    String id, {
    bool includeDeleted = false,
  }) async {
    final row = await _dao(
      workspaceId,
    ).getById(workspaceId, id, includeDeleted: includeDeleted);
    return row == null ? null : _mapper.toDomain(row);
  }

  @override
  Future<List<DocumentHead>> listByWorkspace(
    String workspaceId, {
    bool includeDeleted = false,
    bool onlyDeleted = false,
  }) async => [
    for (final head in await _dao(workspaceId).listHeadsByWorkspace(
      workspaceId,
      includeDeleted: includeDeleted,
      onlyDeleted: onlyDeleted,
    ))
      DocumentHead(
        document: _mapper.toDomain(head.row),
        bodyHead: head.bodyHead,
      ),
  ];

  @override
  Future<List<Document>> listChildren(
    String workspaceId,
    String parentId,
  ) async => _mapper.toDomainList(
    await _dao(workspaceId).listChildren(workspaceId, parentId),
  );

  @override
  Future<List<Document>> search(
    String workspaceId,
    String query, {
    int limit = 50,
  }) async => _mapper.toDomainList(
    await _dao(workspaceId).search(workspaceId, query, limit: limit),
  );

  @override
  Future<bool> anyBodyContains(String workspaceId, String text) =>
      _dao(workspaceId).anyBodyContains(workspaceId, text);

  @override
  Future<void> upsert(Document document) =>
      _dao(document.workspaceId).upsert(_mapper.toCompanion(document));

  @override
  Future<void> hardDelete(String workspaceId, String id) =>
      _dao(workspaceId).hardDelete(workspaceId, id).then((_) {});

  @override
  Stream<void> watchWorkspaceChanges(String workspaceId) =>
      _dao(workspaceId).watchWorkspaceChanges(workspaceId);

  @override
  Future<List<DocumentRevision>> getRevisions(
    String workspaceId,
    String documentId,
  ) async => _mapper.revisionsToDomain(
    await _dao(workspaceId).getRevisions(workspaceId, documentId),
  );

  @override
  Future<DocumentRevision?> getLatestRevision(
    String workspaceId,
    String documentId,
  ) async {
    final row = await _dao(
      workspaceId,
    ).getLatestRevision(workspaceId, documentId);
    return row == null ? null : _mapper.revisionToDomain(row);
  }

  @override
  Future<DocumentRevision?> getRevisionById(
    String workspaceId,
    String revisionId,
  ) async {
    final row = await _dao(
      workspaceId,
    ).getRevisionById(workspaceId, revisionId);
    return row == null ? null : _mapper.revisionToDomain(row);
  }

  @override
  Future<void> addRevision(DocumentRevision revision) async {
    final inserted = await _dao(
      revision.workspaceId,
    ).insertRevision(_mapper.revisionToCompanion(revision));
    if (!inserted) {
      throw ConcurrencyConflictException(
        'Document ${revision.documentId} already has revision '
        '${revision.revisionNumber}.',
      );
    }
  }

  @override
  Future<void> updateRevisionContent(
    String workspaceId,
    String revisionId, {
    required String title,
    required String content,
    String? summary,
    String? newId,
  }) => _dao(workspaceId).updateRevisionContent(
    workspaceId,
    revisionId,
    title: title,
    content: content,
    summary: summary,
    newId: newId,
  );

  @override
  Future<DocumentUserPrefs?> getUserPrefs(
    String workspaceId,
    String documentId,
    String userId,
  ) async {
    final row = await _dao(
      workspaceId,
    ).getUserPrefs(workspaceId, documentId, userId);
    return row == null ? null : _mapper.prefsToDomain(row);
  }

  @override
  Future<Map<String, DocumentUserPrefs>> getUserPrefsForWorkspace(
    String workspaceId,
    String userId,
  ) async {
    final rows = await _dao(
      workspaceId,
    ).getUserPrefsForWorkspace(workspaceId, userId);
    return {for (final r in rows) r.documentId: _mapper.prefsToDomain(r)};
  }

  @override
  Future<void> upsertUserPrefs(DocumentUserPrefs prefs) =>
      _dao(prefs.workspaceId).upsertUserPrefs(_mapper.prefsToCompanion(prefs));
}
