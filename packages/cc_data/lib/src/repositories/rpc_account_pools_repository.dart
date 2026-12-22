import 'package:cc_data/src/absent_op.dart';
import 'package:cc_domain/core/domain/value_objects/account_pool.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Reads and writes account pools — which credentials a workspace's runs may
/// spend, in what order, and how to choose between them.
///
/// One repository for every lane (see `AccountPoolLanes`). `claude-code` names the CLI adapter's account
/// directories and `harness:<providerId>` names one harness provider's stored
/// credentials; the thing being edited is identical, so the surface is too.
class RpcAccountPoolsRepository {
  /// Creates an [RpcAccountPoolsRepository] over [_client].
  RpcAccountPoolsRepository(this._client);

  final RemoteRpcClient _client;

  /// The workspace's pool for [lane]; an empty pool when none is set.
  Future<AccountPool> get(String lane) async {
    final data = await _client.readOr('account_pools.get', {
      'lane': lane,
    }, const {});
    final pool = data['pool'];
    return pool is Map<String, dynamic>
        ? AccountPool.fromJson(pool)
        : const AccountPool();
  }

  /// Writes the workspace's [pool] for [lane]. A null pool clears it.
  Future<void> set(String lane, AccountPool? pool) => _client.call(
    'account_pools.set',
    {'lane': lane, 'pool': ?pool?.toJson()},
  );
}
