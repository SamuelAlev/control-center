import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/repositories/space_folder_client_repository.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Client RPC bridge for sidebar folders (`messaging.*SpaceFolder*`).
///
/// Every call names its workspace: the client would otherwise fill in the one
/// on screen at that instant, which is not always the one being asked about.
class RpcSpaceFolderRepository implements SpaceFolderClientRepository {
  /// Creates an [RpcSpaceFolderRepository] over [_client].
  RpcSpaceFolderRepository(this._client);

  final RemoteRpcClient _client;

  @override
  Stream<List<SpaceFolderView>> watch(String workspaceId) => _client
      .subscribe('messaging.watchSpaceFolders', {'workspace_id': workspaceId})
      .map(
        (data) => [
          for (final raw in (data['folders'] as List?) ?? const <Object?>[])
            ?SpaceFolderView.fromJson(raw),
        ],
      );

  @override
  Future<String> create(
    String workspaceId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
    required List<String> spaceIds,
  }) async {
    final data = await _client.call('messaging.createSpaceFolder', {
      'workspace_id': workspaceId,
      'name': name,
      'icon': icon?.toJson(),
      'color': color.name,
      if (spaceIds.isNotEmpty) 'space_ids': spaceIds,
    });
    return data['folder_id'] as String;
  }

  @override
  Future<void> update(
    String workspaceId,
    String folderId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  }) => _client.call('messaging.updateSpaceFolder', {
    'workspace_id': workspaceId,
    'folder_id': folderId,
    'name': name,
    'icon': icon?.toJson(),
    'color': color.name,
  });

  @override
  Future<void> delete(String workspaceId, String folderId) => _client.call(
    'messaging.deleteSpaceFolder',
    {'workspace_id': workspaceId, 'folder_id': folderId},
  );

  @override
  Future<void> moveSpace(
    String workspaceId,
    String spaceId,
    String? folderId,
  ) => _client.call('messaging.moveSpaceToFolder', {
    'workspace_id': workspaceId,
    'space_id': spaceId,
    'folder_id': folderId,
  });
}
