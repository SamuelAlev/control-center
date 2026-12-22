import 'dart:convert';

import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document_repository.dart';
import 'package:cc_persistence/database/daos/plan_document_dao.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:drift/drift.dart';

/// Drift-backed [PlanDocumentRepository]: Plan mode's plans in each
/// workspace's own database.
class DaoPlanDocumentRepository implements PlanDocumentRepository {
  /// Creates a [DaoPlanDocumentRepository] over the per-workspace
  /// databases.
  DaoPlanDocumentRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;

  PlanDocumentDao _dao(String workspaceId) =>
      _dbs.of(workspaceId).planDocumentDao;

  @override
  Future<void> upsert(PlanDocument doc) =>
      _dao(doc.workspaceId).upsertPlanDocument(_toCompanion(doc));

  @override
  Future<PlanDocument?> getById(String workspaceId, String id) async {
    final row = await _dao(workspaceId).getPlanDocumentById(workspaceId, id);
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<PlanDocument?> latestForConversation(
    String workspaceId,
    String conversationId,
  ) async {
    final row = await _dao(
      workspaceId,
    ).latestPlanDocumentForConversation(workspaceId, conversationId);
    return row == null ? null : _fromRow(row);
  }

  @override
  Stream<PlanDocument?> watchById(String workspaceId, String id) =>
      _dao(workspaceId)
          .watchPlanDocumentById(workspaceId, id)
          .map((row) => row == null ? null : _fromRow(row));

  @override
  Future<bool> setStatus(
    String workspaceId,
    String id, {
    required Set<PlanDocumentStatus> from,
    required PlanDocumentStatus to,
  }) => _dao(workspaceId).setStatus(
    workspaceId,
    id,
    from: {for (final s in from) s.name},
    to: to.name,
    at: DateTime.now().toUtc(),
  );

  PlanDocumentsTableCompanion _toCompanion(PlanDocument doc) =>
      PlanDocumentsTableCompanion(
        id: Value(doc.id),
        workspaceId: Value(doc.workspaceId),
        conversationId: Value(doc.conversationId),
        planJson: Value(doc.bodyToJsonString()),
        status: Value(doc.status.name),
        revision: Value(doc.revision),
        createdAt: Value(doc.createdAt),
        updatedAt: Value(doc.updatedAt),
      );

  PlanDocument _fromRow(PlanDocumentsTableData row) => PlanDocument.fromBody(
    id: row.id,
    workspaceId: row.workspaceId,
    conversationId: row.conversationId,
    body: jsonDecode(row.planJson) as Map<String, dynamic>,
    status: PlanDocumentStatus.fromName(row.status),
    revision: row.revision,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
