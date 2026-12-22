import 'package:cc_domain/features/governance/domain/entities/workspace_budget.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// The workspace budget over `budget.getForWorkspace`,
/// `budget.watchForWorkspace` and `budget.setForWorkspace`: the monthly
/// limit, this month's spend and whether the limit blocks now.
class RpcWorkspaceBudgetRepository {
  /// Creates an [RpcWorkspaceBudgetRepository] over [_client].
  RpcWorkspaceBudgetRepository(this._client);

  final RemoteRpcClient _client;

  static WorkspaceBudget _budget(Map<String, dynamic> data) {
    final budget = data['budget'];
    if (budget is! Map) {
      throw FormatException('No budget in $data');
    }
    return WorkspaceBudget.fromJson(budget.cast<String, Object?>());
  }

  /// [workspaceId]'s budget, once.
  Future<WorkspaceBudget> get({required String workspaceId}) async => _budget(
    await _client.call('budget.getForWorkspace', {'workspace_id': workspaceId}),
  );

  /// [workspaceId]'s budget, sent again when the limit is set or a run
  /// settles.
  Stream<WorkspaceBudget> watch({required String workspaceId}) => _client
      .subscribe('budget.watchForWorkspace', {'workspace_id': workspaceId})
      .map(_budget);

  /// Sets [workspaceId]'s monthly limit to [limitMicros], or removes it with
  /// null (sent explicitly). [softThresholdPercent] and [hardStop] are sent
  /// only when given; the server keeps the stored values otherwise.
  /// Workspace admins only. Returns the budget as stored.
  Future<WorkspaceBudget> set({
    required String workspaceId,
    required int? limitMicros,
    int? softThresholdPercent,
    bool? hardStop,
  }) async => _budget(
    await _client.call('budget.setForWorkspace', {
      'workspace_id': workspaceId,
      'monthly_micros': limitMicros,
      'soft_threshold_percent': ?softThresholdPercent,
      'hard_stop': ?hardStop,
    }),
  );
}
