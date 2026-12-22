import 'package:cc_data/src/wire_decode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/repositories/space_checker_repository.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// A [SpaceCheckerRepository] over `checker.get` / `checker.setForSpace`:
/// the model and effort a space's checker (a read-only run with fresh
/// history that reviews the space's completed runs) runs on.
class RpcSpaceCheckerRepository implements SpaceCheckerRepository {
  /// Creates an [RpcSpaceCheckerRepository] over [_client].
  RpcSpaceCheckerRepository(this._client);

  final RemoteRpcClient _client;

  @override
  Future<RunSettings?> checkerOf(String workspaceId, String spaceId) async {
    final data = await _client.call('checker.get', {
      'workspace_id': workspaceId,
      'space_id': spaceId,
    });
    return runSettingsFromWire(data['run_settings']);
  }

  @override
  Future<void> setChecker(
    String workspaceId,
    String spaceId,
    RunSettings settings,
  ) => _client.call('checker.setForSpace', {
    'workspace_id': workspaceId,
    'space_id': spaceId,
    'run_settings': settings.toJson(),
  });

  /// Sends `run_settings: null` explicitly: the server reads it as "no
  /// checker".
  @override
  Future<void> clearChecker(String workspaceId, String spaceId) => _client.call(
    'checker.setForSpace',
    {'workspace_id': workspaceId, 'space_id': spaceId, 'run_settings': null},
  );
}
