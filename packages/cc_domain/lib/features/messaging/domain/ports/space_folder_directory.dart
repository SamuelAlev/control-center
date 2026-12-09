import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';

/// What one person may do with a workspace's sidebar folders.
///
/// The one path for the RPC ops and the agent tools, so both are judged by the
/// same rules. Every method acts for [userId] and refuses with an
/// `AuthException` what that person may not do:
///
/// * anyone in the workspace creates a folder, and owns it;
/// * renaming, restyling and filing need the folder's `edit`;
/// * deleting needs its `delete`, and never deletes a space;
/// * a space that is not open to the whole workspace is filed only by someone
///   who may share that space, since a folder's grants reach what it holds.
abstract interface class SpaceFolderDirectory {
  /// The folders [userId] can see, each with the spaces inside that they can
  /// read.
  Future<List<SpaceFolderView>> list(String workspaceId, String userId);

  /// Watches [list].
  Stream<List<SpaceFolderView>> watch(String workspaceId, String userId);

  /// Creates a private folder owned by [userId].
  Future<SpaceFolder> create(
    String workspaceId,
    String userId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  });

  /// Replaces a folder's name and appearance.
  Future<SpaceFolder> update(
    String workspaceId,
    String userId,
    String folderId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  });

  /// Deletes a folder. The spaces it held become unfiled.
  Future<void> delete(String workspaceId, String userId, String folderId);

  /// Files [spaceId] in [folderId], or unfiles it when null.
  ///
  /// With [keepAudience], a move that would change who can read a space that
  /// is not open to the workspace is refused even when [userId] could make
  /// it: the agent tools pass true, so widening access stays a person's act.
  Future<void> moveSpace(
    String workspaceId,
    String userId,
    String spaceId,
    String? folderId, {
    required bool keepAudience,
  });
}
