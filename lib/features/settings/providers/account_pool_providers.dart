import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/core/domain/value_objects/account_pool.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Repository for reading/writing account pools over RPC.
final accountPoolsRepositoryProvider = Provider<RpcAccountPoolsRepository>(
  (ref) => RpcAccountPoolsRepository(ref.watch(rpcClientProvider)),
);

/// Identifies one editable pool: the workspace's pool for a lane.
///
/// A value class so Riverpod keys the family by equality: two scopes with the
/// same lane resolve to the same provider.
class AccountPoolScope {
  /// Creates an [AccountPoolScope].
  const AccountPoolScope({required this.lane});

  /// `claude-code`, or `harness:<providerId>`.
  final String lane;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountPoolScope &&
          runtimeType == other.runtimeType &&
          lane == other.lane;

  @override
  int get hashCode => lane.hashCode;
}

/// Reads one scope's pool.
final accountPoolProvider = FutureProvider.autoDispose
    .family<AccountPool, AccountPoolScope>(
      (ref, scope) => ref.watch(accountPoolsRepositoryProvider).get(scope.lane),
    );

/// Whether [scope]'s pool is configured but every account on it is gone from
/// [existingIds]. False while the pool is still loading.
///
/// A surface that lists editors only when there is a choice checks this
/// first: the Claude lane refuses to dispatch on such a pool, so it must
/// stay fixable.
bool watchPoolNamesOnlyRemoved(
  WidgetRef ref,
  AccountPoolScope scope,
  Iterable<String> existingIds,
) =>
    ref
        .watch(accountPoolProvider(scope))
        .value
        ?.namesOnlyRemoved(existingIds.toSet()) ??
    false;

/// Whether [scope]'s editor has anything to show: a choice between two or
/// more credentials, or a pool naming only removed ones that must stay fixable.
///
/// What a surface listing editors asks to decide whether it has anything to
/// list. An editor shown on its own page does not hide below
/// two accounts: it stays, inert, and says a second account is needed.
bool watchAccountPoolEditorVisible(
  WidgetRef ref,
  AccountPoolScope scope,
  List<String> existingIds,
) =>
    existingIds.length > 1 ||
    (existingIds.isNotEmpty &&
        watchPoolNamesOnlyRemoved(ref, scope, existingIds));

/// Writes a scope's pool and refreshes the read.
///
/// A null [pool] clears it, so every credential runs in its natural order —
/// distinct from an empty pool, which the server also treats as unconfigured
/// but which the editor never writes deliberately.
Future<void> saveAccountPool(
  WidgetRef ref,
  AccountPoolScope scope,
  AccountPool? pool,
) async {
  await ref.read(accountPoolsRepositoryProvider).set(scope.lane, pool);
  ref.invalidate(accountPoolProvider(scope));
}
