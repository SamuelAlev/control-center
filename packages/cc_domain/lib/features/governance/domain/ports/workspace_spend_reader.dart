/// Reads what a workspace's runs have cost.
///
/// Implemented over the run log (`agent_run_logs.cost_micros`); the budget
/// check asks it before every wake and spawn.
abstract interface class WorkspaceSpendReader {
  /// Micro-dollars spent by every run of [workspaceId] that started at or
  /// after [since].
  Future<int> spentMicrosSince(String workspaceId, DateTime since);
}
