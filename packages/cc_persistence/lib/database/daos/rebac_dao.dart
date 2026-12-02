import 'package:cc_persistence/database/tables/rebac_tuples_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'rebac_dao.g.dart';

/// Data access for workspace-scoped Zanzibar ReBAC tuples.
@DriftAccessor(tables: [RebacTuplesTable])
class RebacDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$RebacDaoMixin {
  /// Creates a [RebacDao].
  RebacDao(super.db);

  /// Returns every tuple targeting `(objectType, objectId)` in [workspaceId].
  Future<List<RebacTuplesTableData>> tuplesForObject(
    String workspaceId,
    String objectType,
    String objectId,
  ) =>
      (select(rebacTuplesTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.objectType.equals(objectType) &
                  t.objectId.equals(objectId),
            )
            ..orderBy([
              (t) => OrderingTerm.asc(t.createdAt),
              (t) => OrderingTerm.asc(t.subjectId),
            ]))
          .get();

  /// Returns every tuple targeting [objectType] in [workspaceId].
  Future<List<RebacTuplesTableData>> tuplesForObjectType(
    String workspaceId,
    String objectType,
  ) =>
      (select(rebacTuplesTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.objectType.equals(objectType),
          ))
          .get();

  /// Returns every tuple referencing a subject in [workspaceId].
  Future<List<RebacTuplesTableData>> tuplesForSubject(
    String workspaceId,
    String subjectType,
    String subjectId,
    String subjectRelation, {
    String? objectType,
  }) =>
      (select(rebacTuplesTable)..where((t) {
            final base =
                t.workspaceId.equals(workspaceId) &
                t.subjectType.equals(subjectType) &
                t.subjectId.equals(subjectId) &
                t.subjectRelation.equals(subjectRelation);
            return objectType == null
                ? base
                : base & t.objectType.equals(objectType);
          }))
          .get();

  /// Watches every tuple targeting `(objectType, objectId)` in [workspaceId].
  Stream<List<RebacTuplesTableData>> watchTuplesForObject(
    String workspaceId,
    String objectType,
    String objectId,
  ) =>
      (select(rebacTuplesTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.objectType.equals(objectType) &
                  t.objectId.equals(objectId),
            )
            ..orderBy([
              (t) => OrderingTerm.asc(t.createdAt),
              (t) => OrderingTerm.asc(t.subjectId),
            ]))
          .watch();

  /// Watches every tuple targeting [objectType] in [workspaceId].
  Stream<List<RebacTuplesTableData>> watchTuplesForObjectType(
    String workspaceId,
    String objectType,
  ) =>
      (select(rebacTuplesTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.objectType.equals(objectType),
          ))
          .watch();

  /// Watches every tuple referencing a subject in [workspaceId].
  Stream<List<RebacTuplesTableData>> watchTuplesForSubject(
    String workspaceId,
    String subjectType,
    String subjectId,
    String subjectRelation, {
    String? objectType,
  }) =>
      (select(rebacTuplesTable)..where((t) {
            final base =
                t.workspaceId.equals(workspaceId) &
                t.subjectType.equals(subjectType) &
                t.subjectId.equals(subjectId) &
                t.subjectRelation.equals(subjectRelation);
            return objectType == null
                ? base
                : base & t.objectType.equals(objectType);
          }))
          .watch();

  /// Idempotently writes [entry] on the tuple unique key.
  Future<void> writeTuple(RebacTuplesTableCompanion entry) =>
      into(rebacTuplesTable).insert(
        entry,
        onConflict: DoUpdate(
          (_) => entry,
          target: [
            rebacTuplesTable.objectType,
            rebacTuplesTable.objectId,
            rebacTuplesTable.relation,
            rebacTuplesTable.subjectType,
            rebacTuplesTable.subjectId,
            rebacTuplesTable.subjectRelation,
          ],
        ),
      );

  /// Inserts [entry] only if its exact unique key does not already exist.
  Future<void> insertTupleIfAbsent(RebacTuplesTableCompanion entry) =>
      into(rebacTuplesTable).insert(
        entry,
        onConflict: DoNothing(
          target: [
            rebacTuplesTable.objectType,
            rebacTuplesTable.objectId,
            rebacTuplesTable.relation,
            rebacTuplesTable.subjectType,
            rebacTuplesTable.subjectId,
            rebacTuplesTable.subjectRelation,
          ],
        ),
      );

  /// Deletes a specific tuple in [workspaceId].
  Future<int> deleteTuple({
    required String workspaceId,
    required String objectType,
    required String objectId,
    required String relation,
    required String subjectType,
    required String subjectId,
    required String subjectRelation,
  }) =>
      (delete(rebacTuplesTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.objectType.equals(objectType) &
                t.objectId.equals(objectId) &
                t.relation.equals(relation) &
                t.subjectType.equals(subjectType) &
                t.subjectId.equals(subjectId) &
                t.subjectRelation.equals(subjectRelation),
          ))
          .go();

  /// Deletes every tuple targeting `(objectType, objectId)` in [workspaceId].
  Future<int> deleteForObject(
    String workspaceId,
    String objectType,
    String objectId,
  ) =>
      (delete(rebacTuplesTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.objectType.equals(objectType) &
                t.objectId.equals(objectId),
          ))
          .go();

  /// Deletes every tuple mentioning `(subjectType, subjectId, subjectRelation)`
  /// in [workspaceId].
  Future<int> deleteForSubject(
    String workspaceId,
    String subjectType,
    String subjectId, {
    String? subjectRelation,
  }) =>
      (delete(rebacTuplesTable)..where((t) {
            final base =
                t.workspaceId.equals(workspaceId) &
                t.subjectType.equals(subjectType) &
                t.subjectId.equals(subjectId);
            return subjectRelation == null
                ? base
                : base & t.subjectRelation.equals(subjectRelation);
          }))
          .go();

  /// Deletes tuples matching `(objectType, objectId)` and
  /// `(subjectType, subjectId)` in [workspaceId], optionally restricted by
  /// [subjectRelation] and [relations].
  Future<int> deleteForObjectAndSubject({
    required String workspaceId,
    required String objectType,
    required String objectId,
    required String subjectType,
    required String subjectId,
    String? subjectRelation,
    Iterable<String>? relations,
  }) {
    final relList = relations?.toList(growable: false);
    return (delete(rebacTuplesTable)..where((t) {
          var pred =
              t.workspaceId.equals(workspaceId) &
              t.objectType.equals(objectType) &
              t.objectId.equals(objectId) &
              t.subjectType.equals(subjectType) &
              t.subjectId.equals(subjectId);
          if (subjectRelation != null) {
            pred = pred & t.subjectRelation.equals(subjectRelation);
          }
          if (relList != null) {
            pred = pred & t.relation.isIn(relList);
          }
          return pred;
        }))
        .go();
  }

  /// Atomically replaces all tuples for `(objectType, objectId, relation)` in
  /// [workspaceId] with [replacement] (or clears them when null).
  Future<void> replaceRelation({
    required String workspaceId,
    required String objectType,
    required String objectId,
    required String relation,
    RebacTuplesTableCompanion? replacement,
  }) => transaction(() async {
    await (delete(rebacTuplesTable)..where(
          (t) =>
              t.workspaceId.equals(workspaceId) &
              t.objectType.equals(objectType) &
              t.objectId.equals(objectId) &
              t.relation.equals(relation),
        ))
        .go();
    if (replacement != null) {
      await writeTuple(replacement);
    }
  });

  /// Atomically clears [clearRelations] on `(objectType, objectId,
  /// subjectType, subjectId, subjectRelation)` and optionally inserts
  /// [replacement].
  Future<void> replaceForObjectAndSubject({
    required String workspaceId,
    required String objectType,
    required String objectId,
    required String subjectType,
    required String subjectId,
    String subjectRelation = '',
    required Iterable<String> clearRelations,
    RebacTuplesTableCompanion? replacement,
  }) => transaction(() async {
    final relList = clearRelations.toList(growable: false);
    if (relList.isNotEmpty) {
      await deleteForObjectAndSubject(
        workspaceId: workspaceId,
        objectType: objectType,
        objectId: objectId,
        subjectType: subjectType,
        subjectId: subjectId,
        subjectRelation: subjectRelation,
        relations: relList,
      );
    }
    if (replacement != null) {
      await writeTuple(replacement);
    }
  });

  /// Watches any change to ReBAC tuples in [workspaceId].
  Stream<void> watchChanges(String workspaceId) =>
      (selectOnly(rebacTuplesTable)
            ..addColumns([rebacTuplesTable.objectId])
            ..where(rebacTuplesTable.workspaceId.equals(workspaceId)))
          .watch()
          .map((_) {});
}
