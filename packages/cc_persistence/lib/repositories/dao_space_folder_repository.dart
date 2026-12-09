import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/repositories/space_folder_repository.dart';
import 'package:cc_persistence/database/daos/space_folder_dao.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/mappers/space_folder_mapper.dart';

/// Drift-backed [SpaceFolderRepository].
///
/// Resolves `_dbs.of(workspaceId).spaceFolderDao` per call: folders live in
/// their workspace's own database file.
class DaoSpaceFolderRepository implements SpaceFolderRepository {
  /// Creates a [DaoSpaceFolderRepository] over the per-workspace databases.
  DaoSpaceFolderRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;
  static const _mapper = SpaceFolderMapper();

  SpaceFolderDao _dao(String workspaceId) =>
      _dbs.of(workspaceId).spaceFolderDao;

  @override
  Future<bool> insert(SpaceFolder folder) =>
      _dao(folder.workspaceId).insertFolder(_mapper.toCompanion(folder));

  @override
  Future<int> update(SpaceFolder folder) => _dao(folder.workspaceId)
      .updateFolder(
        folder.id,
        folder.workspaceId,
        _mapper.toStyleCompanion(folder),
      );

  @override
  Future<int> delete(String workspaceId, String folderId) =>
      _dao(workspaceId).deleteFolder(folderId, workspaceId);

  @override
  Future<SpaceFolder?> getById(String workspaceId, String folderId) async {
    final row = await _dao(workspaceId).getById(folderId, workspaceId);
    return row == null ? null : _mapper.fromRow(row);
  }

  @override
  Future<List<SpaceFolder>> getForWorkspace(String workspaceId) async {
    final rows = await _dao(workspaceId).getForWorkspace(workspaceId);
    return rows.map(_mapper.fromRow).toList();
  }

  @override
  Stream<List<SpaceFolder>> watchForWorkspace(String workspaceId) =>
      _dao(workspaceId)
          .watchForWorkspace(workspaceId)
          .map((rows) => rows.map(_mapper.fromRow).toList());
}
