import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';

/// What a client does with a workspace's sidebar folders. The server decides
/// every call against the caller's grants; a refusal names its `data.kind`.
abstract interface class SpaceFolderClientRepository {
  /// The folders the caller can see in [workspaceId], oldest first, live.
  Stream<List<SpaceFolderView>> watch(String workspaceId);

  /// Creates a folder private to the caller, filing [spaceIds] in it, and
  /// returns its id.
  Future<String> create(
    String workspaceId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
    required List<String> spaceIds,
  });

  /// Renames and restyles a folder.
  Future<void> update(
    String workspaceId,
    String folderId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  });

  /// Deletes a folder; its spaces stay, unfiled.
  Future<void> delete(String workspaceId, String folderId);

  /// Files [spaceId] in [folderId], or unfiles it when null.
  Future<void> moveSpace(String workspaceId, String spaceId, String? folderId);
}
