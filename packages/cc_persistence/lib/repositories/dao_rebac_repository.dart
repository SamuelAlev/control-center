import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_persistence/database/daos/rebac_dao.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/mappers/rebac_mapper.dart';

/// Drift-backed [RebacRepository] resolving the per-workspace DB per call.
class DaoRebacRepository implements RebacRepository {
  /// Creates a [DaoRebacRepository].
  DaoRebacRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;
  final RebacMapper _mapper = const RebacMapper();

  RebacDao _dao(String workspaceId) => _dbs.of(workspaceId).rebacDao;

  @override
  Future<List<RebacTuple>> tuplesForObject(
    String workspaceId,
    RebacObject object,
  ) async {
    final rows = await _dao(
      workspaceId,
    ).tuplesForObject(workspaceId, object.type, object.id);
    return rows.map(_mapper.toDomain).toList();
  }

  @override
  Future<List<RebacTuple>> tuplesForObjectType(
    String workspaceId,
    String objectType,
  ) async {
    final rows = await _dao(
      workspaceId,
    ).tuplesForObjectType(workspaceId, objectType);
    return rows.map(_mapper.toDomain).toList();
  }

  @override
  Future<List<RebacTuple>> tuplesForSubject(
    String workspaceId,
    RebacSubject subject, {
    String? objectType,
  }) async {
    final rows = await _dao(workspaceId).tuplesForSubject(
      workspaceId,
      subject.type,
      subject.id,
      subject.relation ?? '',
      objectType: objectType,
    );
    return rows.map(_mapper.toDomain).toList();
  }

  @override
  Future<void> writeTuple(RebacTuple tuple) =>
      _dao(tuple.workspaceId).writeTuple(_mapper.toCompanion(tuple));

  @override
  Future<void> deleteTuple(
    String workspaceId,
    RebacObject object,
    String relation,
    RebacSubject subject,
  ) => _dao(workspaceId)
      .deleteTuple(
        workspaceId: workspaceId,
        objectType: object.type,
        objectId: object.id,
        relation: relation,
        subjectType: subject.type,
        subjectId: subject.id,
        subjectRelation: subject.relation ?? '',
      )
      .then((_) {});

  @override
  Future<void> replaceRelation(
    String workspaceId,
    RebacObject object,
    String relation,
    RebacSubject? subject, {
    String? grantedBy,
    DateTime? createdAt,
  }) => _dao(workspaceId).replaceRelation(
    workspaceId: workspaceId,
    objectType: object.type,
    objectId: object.id,
    relation: relation,
    replacement: subject == null
        ? null
        : _mapper.toCompanion(
            RebacTuple(
              workspaceId: workspaceId,
              object: object,
              relation: relation,
              subject: subject,
              grantedBy: grantedBy,
              createdAt: createdAt ?? DateTime.now().toUtc(),
            ),
          ),
  );

  @override
  Future<void> deleteForObject(String workspaceId, RebacObject object) =>
      _dao(workspaceId)
          .deleteForObject(workspaceId, object.type, object.id)
          .then((_) {});

  @override
  Future<void> deleteForSubject(String workspaceId, RebacSubject subject) =>
      _dao(workspaceId)
          .deleteForSubject(
            workspaceId,
            subject.type,
            subject.id,
            subjectRelation: subject.relation ?? '',
          )
          .then((_) {});

  @override
  Future<void> deleteForObjectAndSubject(
    String workspaceId,
    RebacObject object,
    RebacSubject subject, {
    Iterable<String>? relations,
  }) => _dao(workspaceId)
      .deleteForObjectAndSubject(
        workspaceId: workspaceId,
        objectType: object.type,
        objectId: object.id,
        subjectType: subject.type,
        subjectId: subject.id,
        subjectRelation: subject.relation ?? '',
        relations: relations,
      )
      .then((_) {});

  @override
  Future<void> replaceForObjectAndSubject(
    String workspaceId,
    RebacObject object,
    RebacSubject subject, {
    required Iterable<String> clearRelations,
    String? newRelation,
    String? grantedBy,
    DateTime? createdAt,
  }) => _dao(workspaceId).replaceForObjectAndSubject(
    workspaceId: workspaceId,
    objectType: object.type,
    objectId: object.id,
    subjectType: subject.type,
    subjectId: subject.id,
    subjectRelation: subject.relation ?? '',
    clearRelations: clearRelations,
    replacement: newRelation == null
        ? null
        : _mapper.toCompanion(
            RebacTuple(
              workspaceId: workspaceId,
              object: object,
              relation: newRelation,
              subject: subject,
              grantedBy: grantedBy,
              createdAt: createdAt ?? DateTime.now().toUtc(),
            ),
          ),
  );

  @override
  Stream<List<RebacTuple>> watchTuplesForObject(
    String workspaceId,
    RebacObject object,
  ) => _dao(workspaceId)
      .watchTuplesForObject(workspaceId, object.type, object.id)
      .map((rows) => rows.map(_mapper.toDomain).toList());

  @override
  Stream<List<RebacTuple>> watchTuplesForObjectType(
    String workspaceId,
    String objectType,
  ) => _dao(workspaceId)
      .watchTuplesForObjectType(workspaceId, objectType)
      .map((rows) => rows.map(_mapper.toDomain).toList());

  @override
  Stream<List<RebacTuple>> watchTuplesForSubject(
    String workspaceId,
    RebacSubject subject, {
    String? objectType,
  }) => _dao(workspaceId)
      .watchTuplesForSubject(
        workspaceId,
        subject.type,
        subject.id,
        subject.relation ?? '',
        objectType: objectType,
      )
      .map((rows) => rows.map(_mapper.toDomain).toList());

  @override
  Stream<void> watchChanges(String workspaceId) =>
      _dao(workspaceId).watchChanges(workspaceId);

  @override
  Future<T> transaction<T>(String workspaceId, Future<T> Function() action) =>
      _dao(workspaceId).transaction(action);
}
