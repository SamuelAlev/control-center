import 'package:cc_domain/features/messaging/domain/value_objects/autonomy_level.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// A space's autonomy dial over `autonomy.watchForSpace` /
/// `autonomy.setForSpace`: one level for every run in the space, or null for
/// the server's default.
class RpcSpaceAutonomyRepository {
  /// Creates an [RpcSpaceAutonomyRepository] over [_client].
  RpcSpaceAutonomyRepository(this._client);

  final RemoteRpcClient _client;

  /// The live level of [spaceId] in [workspaceId]; null when unset (or a
  /// level this build does not know).
  Stream<AutonomyLevel?> watch({
    required String workspaceId,
    required String spaceId,
  }) => _client
      .subscribe('autonomy.watchForSpace', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
      })
      .map(
        (data) => switch (data['level']) {
          final String level => AutonomyLevel.tryFromWire(level),
          _ => null,
        },
      );

  /// Sets the level of [spaceId] in [workspaceId], or clears it with null
  /// (sent explicitly). Workspace admins only.
  Future<void> set({
    required String workspaceId,
    required String spaceId,
    required AutonomyLevel? level,
  }) => _client.call('autonomy.setForSpace', {
    'workspace_id': workspaceId,
    'space_id': spaceId,
    'level': level?.wire,
  });
}
