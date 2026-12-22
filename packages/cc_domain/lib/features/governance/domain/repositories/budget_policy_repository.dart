import 'package:cc_domain/features/governance/domain/entities/budget_incident.dart';
import 'package:cc_domain/features/governance/domain/entities/budget_policy.dart';

/// Repository for budget policies and the incidents they raise. Every method is
/// workspace-scoped — `workspaceId` is required and never optional.
abstract interface class BudgetPolicyRepository {
  /// Watches all budget policies for [workspaceId].
  Stream<List<BudgetPolicy>> watchPolicies(String workspaceId);

  /// Returns all budget policies for [workspaceId].
  Future<List<BudgetPolicy>> listPolicies(String workspaceId);

  /// Returns a single policy by [id] within [workspaceId], or null.
  Future<BudgetPolicy?> getPolicyById(String workspaceId, String id);

  /// Returns the budget of [workspaceId], or null when it is uncapped.
  Future<BudgetPolicy?> policyForWorkspace(String workspaceId);

  /// Inserts or updates a budget policy.
  Future<void> upsertPolicy(BudgetPolicy policy);

  /// Deletes a policy by [id] within [workspaceId].
  Future<void> deletePolicy(String workspaceId, String id);

  /// Watches budget incidents for [workspaceId], newest first.
  Stream<List<BudgetIncident>> watchIncidents(String workspaceId);

  /// Records a budget incident.
  Future<void> recordIncident(BudgetIncident incident);
}
