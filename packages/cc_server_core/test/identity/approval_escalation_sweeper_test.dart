import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/features/governance/domain/repositories/approval_escalation_repository.dart';
import 'package:cc_domain/features/governance/domain/repositories/approval_repository.dart';
import 'package:cc_domain/features/governance/domain/repositories/approval_routing_policy_repository.dart';
import 'package:cc_domain/features/governance/domain/services/approval_workflow_service.dart';
import 'package:cc_domain/features/governance/domain/value_objects/approval_routing_policy.dart';
import 'package:cc_server_core/src/identity/approval_escalation_sweeper.dart';
import 'package:test/test.dart';

void main() {
  test(
    'a policy that cannot be read routes by the defaults, and says so',
    () async {
      final errors = <String>[];
      final sweeper = ApprovalEscalationSweeper(
        approvals: _Approvals(),
        workspaces: _Workspaces(),
        members: _Members(),
        escalations: _Escalations(),
        policies: _UnreadablePolicies(),
        workflow: _Workflow(),
        onError: errors.add,
      );

      final policy = await sweeper.policyFor('ws-1');

      expect(policy, ApprovalRoutingPolicy.defaults);
      expect(errors, [contains('ws-1')]);
    },
  );
}

class _UnreadablePolicies implements ApprovalRoutingPolicyRepository {
  @override
  Future<ApprovalRoutingPolicy?> get(String workspaceId) async =>
      throw StateError('database is locked');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Approvals implements ApprovalRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Workspaces implements WorkspaceRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Members implements WorkspaceMembershipRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Escalations implements ApprovalEscalationRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Workflow implements ApprovalWorkflowService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
