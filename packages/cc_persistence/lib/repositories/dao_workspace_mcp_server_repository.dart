import 'package:cc_domain/features/mcp/domain/entities/mcp_server_definition.dart';
import 'package:cc_domain/features/mcp/domain/repositories/mcp_server_definition_repository.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/mappers/mcp_server_mapper.dart';
import 'package:drift/drift.dart';

const _mapper = McpServerMapper();

/// Drift-backed [WorkspaceMcpServerRepository].
///
/// Holds the [WorkspaceDatabaseManager] and resolves the DAO per call: a cached
/// per-workspace DAO would answer every workspace from the first one. The
/// manager refuses an invalid or deleted workspace id before opening a file.
class DaoWorkspaceMcpServerRepository
    implements WorkspaceMcpServerRepository {
  /// Creates a [DaoWorkspaceMcpServerRepository].
  DaoWorkspaceMcpServerRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;

  @override
  Future<List<McpServerDefinition>> list(String workspaceId) async {
    final rows = await _dbs.of(workspaceId).mcpServerDao.all();
    return [for (final row in rows) _mapper.fromRow(row, workspaceId)];
  }

  @override
  Future<McpServerDefinition?> get(String workspaceId, String id) async {
    final row = await _dbs.of(workspaceId).mcpServerDao.byId(id);
    return row == null ? null : _mapper.fromRow(row, workspaceId);
  }

  @override
  Future<void> save(McpServerDefinition definition) async {
    final db = _dbs.of(definition.workspaceId);
    await db.transaction(() async {
      final isNew = await db.mcpServerDao.byId(definition.id) == null;
      final saved = await db.mcpServerDao.upsert(
        _mapper.toCompanion(definition),
      );
      if (!saved) {
        throw const McpServerDefinitionException.nameTaken();
      }
      if (!isNew) {
        // Who owns and may call a server is set when it is added and changed
        // through its grants. A later save (a new URL, a renamed server) must
        // not put back a grant somebody took away or drop a second owner.
        return;
      }
      final userId = definition.userId;
      final personal = userId != null && userId.isNotEmpty;
      Future<void> grant(String relation, String type, String id, String rel) =>
          db.rebacDao.insertTupleIfAbsent(
            RebacTuplesTableCompanion.insert(
              workspaceId: definition.workspaceId,
              objectType: 'mcp_server',
              objectId: definition.id,
              relation: relation,
              subjectType: type,
              subjectId: id,
              subjectRelation: Value(rel),
            ),
          );
      if (personal) {
        await grant('owner', 'user', userId, '');
        await grant('caller', 'user', userId, '');
      } else {
        await grant('owner', 'workspace', definition.workspaceId, 'admin');
        await grant('caller', 'workspace', definition.workspaceId, 'member');
      }
    });
  }

  @override
  Future<bool> delete(String workspaceId, String id) =>
      _dbs.of(workspaceId).mcpServerDao.deleteById(id);
}
