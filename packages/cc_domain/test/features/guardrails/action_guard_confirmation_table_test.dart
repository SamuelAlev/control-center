import 'package:cc_domain/core/domain/ports/confirmation_port.dart';
import 'package:cc_domain/features/guardrails/domain/entities/action_policy_rule.dart';
import 'package:cc_domain/features/guardrails/domain/repositories/action_policy_repository.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/guardrails/domain/value_objects/action_decision.dart';
import 'package:cc_harness/tools.dart';
import 'package:test/test.dart';

class _Rules implements ActionPolicyRepository {
  _Rules(this._rules);

  final List<ActionPolicyRule> _rules;

  @override
  Future<List<ActionPolicyRule>> rules(String workspaceId) async => _rules;

  @override
  Stream<List<ActionPolicyRule>> watchRules(String workspaceId) =>
      Stream.value(_rules);

  @override
  Future<List<ActionPolicyRule>> rulesForScope(
    String workspaceId,
    ActionScopeType scopeType,
    String scopeId,
  ) async => _rules;

  @override
  Future<ActionPolicyRule?> ruleById(String workspaceId, String id) async =>
      null;

  @override
  Future<void> upsertRule(ActionPolicyRule rule) async {}

  @override
  Future<void> deleteRule(String workspaceId, String id) async {}
}

class _Approver implements ConfirmationPort {
  final requests = <ConfirmationRequest>[];

  @override
  Future<bool> requestApproval(ConfirmationRequest request) async {
    requests.add(request);
    return true;
  }
}

/// Pins the severity and kind a person sees for every [ActionClass], so a new
/// class is placed on purpose rather than inheriting a fallback.
void main() {
  final now = DateTime.utc(2026, 6, 1);

  const severity = <ActionClass, ConfirmationSeverity>{
    ActionClass.fileDelete: ConfirmationSeverity.destructive,
    ActionClass.fileWriteOutsideWorktree: ConfirmationSeverity.warning,
    ActionClass.gitCommit: ConfirmationSeverity.warning,
    ActionClass.gitPush: ConfirmationSeverity.destructive,
    ActionClass.prCreate: ConfirmationSeverity.warning,
    ActionClass.prPublish: ConfirmationSeverity.destructive,
    ActionClass.vendorSyncWrite: ConfirmationSeverity.warning,
    ActionClass.networkEgress: ConfirmationSeverity.warning,
    ActionClass.secretAccess: ConfirmationSeverity.warning,
    ActionClass.packageInstall: ConfirmationSeverity.warning,
    ActionClass.processSpawn: ConfirmationSeverity.warning,
    ActionClass.workspaceMutation: ConfirmationSeverity.warning,
    ActionClass.enclosureControl: ConfirmationSeverity.warning,
    ActionClass.hostExecution: ConfirmationSeverity.warning,
  };

  const kind = <ActionClass, ConfirmationKind>{
    ActionClass.fileDelete: ConfirmationKind.fileWrite,
    ActionClass.fileWriteOutsideWorktree: ConfirmationKind.fileWrite,
    ActionClass.gitCommit: ConfirmationKind.command,
    ActionClass.gitPush: ConfirmationKind.command,
    ActionClass.prCreate: ConfirmationKind.command,
    ActionClass.prPublish: ConfirmationKind.command,
    ActionClass.vendorSyncWrite: ConfirmationKind.command,
    ActionClass.networkEgress: ConfirmationKind.networkEgress,
    ActionClass.secretAccess: ConfirmationKind.capabilityEscalation,
    ActionClass.packageInstall: ConfirmationKind.command,
    ActionClass.processSpawn: ConfirmationKind.command,
    ActionClass.workspaceMutation: ConfirmationKind.command,
    ActionClass.enclosureControl: ConfirmationKind.command,
    ActionClass.hostExecution: ConfirmationKind.command,
  };

  test('the tables name every action class', () {
    expect(severity.keys.toSet(), ActionClass.values.toSet());
    expect(kind.keys.toSet(), ActionClass.values.toSet());
  });

  for (final cls in ActionClass.values) {
    test('a prompt for ${cls.wire} carries its severity and kind', () async {
      final approver = _Approver();
      final guard = ActionGuardService(
        repository: _Rules([
          ActionPolicyRule(
            id: 'r1',
            workspaceId: 'ws',
            scopeType: ActionScopeType.workspace,
            scopeId: '',
            actionClass: cls,
            decision: ActionDecision.prompt,
            createdAt: now,
            updatedAt: now,
          ),
        ]),
        confirmationPort: approver,
      );
      await guard.check(workspaceId: 'ws', classes: {cls});
      final prompt = approver.requests.single;
      expect(prompt.severity, severity[cls]);
      expect(prompt.kind, kind[cls]);
    });
  }
}
