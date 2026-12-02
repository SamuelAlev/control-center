import 'package:cc_domain/core/domain/entities/memory_access_grant.dart';
import 'package:cc_domain/core/domain/value_objects/agent_role.dart';
import 'package:cc_domain/core/domain/value_objects/memory_permission.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_access_grant_repository.dart';
import 'package:cc_persistence/database/daos/rebac_dao.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart'
    as db;
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:drift/drift.dart';

/// ReBAC-backed implementation of [MemoryAccessGrantRepository].
///
/// Stores role grants on `memory_domain:<slug>` in `rebac_tuples` for subject
/// `agent_role:<role>#member` using relations:
/// - `writer` ↔ [MemoryPermission.write]
/// - `reader` ↔ [MemoryPermission.read]
/// - `denied` ↔ [MemoryPermission.none]
class DaoMemoryAccessGrantRepository implements MemoryAccessGrantRepository {
  /// Creates a [DaoMemoryAccessGrantRepository] over the per-workspace
  /// databases.
  DaoMemoryAccessGrantRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;

  static const _objectType = 'memory_domain';
  static const _subjectType = 'agent_role';
  static const _subjectRelation = 'member';
  static const _grantRelations = ['writer', 'reader', 'denied'];

  RebacDao _dao(String workspaceId) => _dbs.of(workspaceId).rebacDao;

  @override
  Future<List<MemoryAccessGrant>> getByWorkspace(String workspaceId) async {
    final rows = await _dao(
      workspaceId,
    ).tuplesForObjectType(workspaceId, _objectType);
    return _rowsToGrants(rows);
  }

  @override
  Stream<List<MemoryAccessGrant>> watchByWorkspace(String workspaceId) =>
      _dao(workspaceId)
          .watchTuplesForObjectType(workspaceId, _objectType)
          .map(_rowsToGrants);

  @override
  Future<void> upsert(MemoryAccessGrant grant) => _dao(grant.workspaceId)
      .replaceForObjectAndSubject(
        workspaceId: grant.workspaceId,
        objectType: _objectType,
        objectId: grant.memoryDomain,
        subjectType: _subjectType,
        subjectId: grant.agentRole.name,
        subjectRelation: _subjectRelation,
        clearRelations: _grantRelations,
        replacement: _companion(grant),
      );

  @override
  Future<void> upsertAll(List<MemoryAccessGrant> grants) async {
    final byWorkspace = <String, List<MemoryAccessGrant>>{};
    for (final grant in grants) {
      byWorkspace.putIfAbsent(grant.workspaceId, () => []).add(grant);
    }
    for (final entry in byWorkspace.entries) {
      final dao = _dao(entry.key);
      await dao.transaction(() async {
        for (final grant in entry.value) {
          await dao.replaceForObjectAndSubject(
            workspaceId: grant.workspaceId,
            objectType: _objectType,
            objectId: grant.memoryDomain,
            subjectType: _subjectType,
            subjectId: grant.agentRole.name,
            subjectRelation: _subjectRelation,
            clearRelations: _grantRelations,
            replacement: _companion(grant),
          );
        }
      });
    }
  }

  List<MemoryAccessGrant> _rowsToGrants(List<db.RebacTuplesTableData> rows) {
    final grants = <MemoryAccessGrant>[];
    for (final row in rows) {
      if (row.subjectType != _subjectType ||
          row.subjectRelation != _subjectRelation) {
        continue;
      }
      final role = AgentRole.tryParse(row.subjectId);
      final permission = _relationToPermission(row.relation);
      if (role == null || permission == null) {
        continue;
      }
      grants.add(
        MemoryAccessGrant(
          workspaceId: row.workspaceId,
          agentRole: role,
          memoryDomain: row.objectId,
          permission: permission,
        ),
      );
    }
    return grants;
  }

  static String _permissionToRelation(MemoryPermission p) => switch (p) {
    MemoryPermission.write => 'writer',
    MemoryPermission.read => 'reader',
    MemoryPermission.none => 'denied',
  };

  static MemoryPermission? _relationToPermission(String rel) => switch (rel) {
    'writer' => MemoryPermission.write,
    'reader' => MemoryPermission.read,
    'denied' => MemoryPermission.none,
    _ => null,
  };

  db.RebacTuplesTableCompanion _companion(MemoryAccessGrant grant) =>
      db.RebacTuplesTableCompanion(
        workspaceId: Value(grant.workspaceId),
        objectType: const Value(_objectType),
        objectId: Value(grant.memoryDomain),
        relation: Value(_permissionToRelation(grant.permission)),
        subjectType: const Value(_subjectType),
        subjectId: Value(grant.agentRole.name),
        subjectRelation: const Value(_subjectRelation),
      );
}
