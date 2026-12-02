import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

/// Maps between [RebacTuplesTableData] rows and domain [RebacTuple] entities.
class RebacMapper {
  /// Creates a [RebacMapper].
  const RebacMapper();

  /// Converts a ReBAC tuple row to a domain [RebacTuple].
  RebacTuple toDomain(RebacTuplesTableData row) => RebacTuple(
    workspaceId: row.workspaceId,
    object: RebacObject(type: row.objectType, id: row.objectId),
    relation: row.relation,
    subject: RebacSubject(
      type: row.subjectType,
      id: row.subjectId,
      relation: row.subjectRelation.isEmpty ? null : row.subjectRelation,
    ),
    grantedBy: row.grantedBy,
    createdAt: row.createdAt,
  );

  /// Converts a domain [RebacTuple] to a Drift companion.
  RebacTuplesTableCompanion toCompanion(RebacTuple tuple) =>
      RebacTuplesTableCompanion(
        workspaceId: Value(tuple.workspaceId),
        objectType: Value(tuple.object.type),
        objectId: Value(tuple.object.id),
        relation: Value(tuple.relation),
        subjectType: Value(tuple.subject.type),
        subjectId: Value(tuple.subject.id),
        subjectRelation: Value(tuple.subject.relation ?? ''),
        grantedBy: Value(tuple.grantedBy),
        createdAt: Value(tuple.createdAt),
      );
}
