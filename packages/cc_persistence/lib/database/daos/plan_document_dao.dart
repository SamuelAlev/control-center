import 'package:cc_persistence/database/tables/plan_documents_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'plan_document_dao.g.dart';

/// Data access for Plan mode's plans (`plan_documents`). Every read filters
/// by `workspaceId` (workspace isolation invariant).
@DriftAccessor(tables: [PlanDocumentsTable])
class PlanDocumentDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$PlanDocumentDaoMixin {
  /// Creates a [PlanDocumentDao].
  PlanDocumentDao(super.db);

  /// Inserts or replaces a plan document (keyed by id).
  Future<void> upsertPlanDocument(PlanDocumentsTableCompanion entry) =>
      into(planDocumentsTable).insertOnConflictUpdate(entry);

  /// One plan document by id within [workspaceId], or null.
  Future<PlanDocumentsTableData?> getPlanDocumentById(
    String workspaceId,
    String id,
  ) =>
      (select(planDocumentsTable)
            ..where((t) => t.workspaceId.equals(workspaceId) & t.id.equals(id)))
          .getSingleOrNull();

  /// The newest document submitted in [conversationId] within
  /// [workspaceId], or null.
  Future<PlanDocumentsTableData?> latestPlanDocumentForConversation(
    String workspaceId,
    String conversationId,
  ) =>
      (select(planDocumentsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.conversationId.equals(conversationId),
            )
            ..orderBy([
              (t) => OrderingTerm.desc(t.updatedAt),
              (t) => OrderingTerm.desc(t.id),
            ])
            ..limit(1))
          .getSingleOrNull();

  /// Live single plan document within [workspaceId].
  Stream<PlanDocumentsTableData?> watchPlanDocumentById(
    String workspaceId,
    String id,
  ) =>
      (select(planDocumentsTable)
            ..where((t) => t.workspaceId.equals(workspaceId) & t.id.equals(id)))
          .watchSingleOrNull();

  /// Sets the status of the plan [id] to [to] only while it is one of
  /// [from]. Returns whether the row changed.
  Future<bool> setStatus(
    String workspaceId,
    String id, {
    required Set<String> from,
    required String to,
    required DateTime at,
  }) async =>
      await (update(planDocumentsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.id.equals(id) &
                t.status.isIn(from),
          ))
          .write(
            PlanDocumentsTableCompanion(
              status: Value(to),
              updatedAt: Value(at),
            ),
          ) ==
      1;
}
