import 'package:cc_persistence/database/tables/rebac_tuples_table.dart';
import 'package:cc_persistence/database/tables/space_folders_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'space_folder_dao.g.dart';

/// Data access for sidebar folders.
@DriftAccessor(tables: [SpaceFoldersTable, RebacTuplesTable])
class SpaceFolderDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$SpaceFolderDaoMixin {
  /// Creates a [SpaceFolderDao].
  SpaceFolderDao(super.db);

  /// Inserts a folder row. Returns false when the id is taken.
  Future<bool> insertFolder(SpaceFoldersTableCompanion folder) async =>
      await into(
        spaceFoldersTable,
      ).insert(folder, mode: InsertMode.insertOrIgnore) >
      0;

  /// Writes a folder's name and appearance, scoped to [workspaceId]. Returns
  /// the rows written.
  Future<int> updateFolder(
    String id,
    String workspaceId,
    SpaceFoldersTableCompanion folder,
  ) =>
      (update(spaceFoldersTable)
            ..where((f) => f.id.equals(id) & f.workspaceId.equals(workspaceId)))
          .write(folder);

  /// Deletes a folder scoped to [workspaceId], with every tuple naming it:
  /// its grants, and the `folder` relation of the spaces it held, which
  /// become unfiled. Returns the folder rows deleted.
  ///
  /// The tuples are deleted here, before the row, and not left to the delete
  /// trigger: a trigger's write tells no stream it happened, and a statement
  /// that then finds nothing left to delete tells none either. The watches
  /// that close a space's feed when its grant ends listen to this table.
  Future<int> deleteFolder(String id, String workspaceId) =>
      transaction(() async {
        if (await getById(id, workspaceId) == null) {
          return 0;
        }
        await (delete(rebacTuplesTable)..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  ((t.objectType.equals('space_folder') &
                          t.objectId.equals(id)) |
                      (t.subjectType.equals('space_folder') &
                          t.subjectId.equals(id))),
            ))
            .go();
        return (delete(spaceFoldersTable)..where(
              (f) => f.id.equals(id) & f.workspaceId.equals(workspaceId),
            ))
            .go();
      });

  /// Fetches a folder by id within [workspaceId].
  Future<SpaceFoldersTableData?> getById(String id, String workspaceId) =>
      (select(spaceFoldersTable)
            ..where((f) => f.id.equals(id) & f.workspaceId.equals(workspaceId)))
          .getSingleOrNull();

  SimpleSelectStatement<$SpaceFoldersTableTable, SpaceFoldersTableData>
  _forWorkspace(String workspaceId) => select(spaceFoldersTable)
    ..where((f) => f.workspaceId.equals(workspaceId))
    ..orderBy([
      (f) => OrderingTerm.asc(f.createdAt),
      (f) => OrderingTerm.asc(f.id),
    ]);

  /// Every folder of a workspace, oldest first.
  Future<List<SpaceFoldersTableData>> getForWorkspace(String workspaceId) =>
      _forWorkspace(workspaceId).get();

  /// Watches every folder of a workspace, oldest first.
  Stream<List<SpaceFoldersTableData>> watchForWorkspace(String workspaceId) =>
      _forWorkspace(workspaceId).watch();
}
