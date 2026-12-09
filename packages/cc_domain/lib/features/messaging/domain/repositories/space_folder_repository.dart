import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';

/// Persistence boundary for a workspace's sidebar folders.
///
/// Rows only: which spaces a folder holds and who may see it are relationship
/// tuples, written beside these rows by `SpaceFolderDirectory`.
abstract interface class SpaceFolderRepository {
  /// Inserts [folder]. Returns false when a folder with that id exists.
  Future<bool> insert(SpaceFolder folder);

  /// Writes [folder]'s name and appearance, scoped to its workspace. Returns
  /// the rows written.
  Future<int> update(SpaceFolder folder);

  /// Deletes the folder and every tuple naming it, on either side, in one
  /// transaction: its grants and the `folder` relation of the spaces it held.
  /// Returns the folder rows deleted.
  Future<int> delete(String workspaceId, String folderId);

  /// The folder [folderId] of [workspaceId], or null. A folder of another
  /// workspace is not found.
  Future<SpaceFolder?> getById(String workspaceId, String folderId);

  /// Every folder of [workspaceId], oldest first.
  Future<List<SpaceFolder>> getForWorkspace(String workspaceId);

  /// Watches every folder of [workspaceId], oldest first.
  Stream<List<SpaceFolder>> watchForWorkspace(String workspaceId);
}
