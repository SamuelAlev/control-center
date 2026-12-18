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
    ActionClass.controlPlaneWrite: ConfirmationSeverity.warning,
    ActionClass.controlPlaneDelete: ConfirmationSeverity.destructive,
    ActionClass.automationChange: ConfirmationSeverity.warning,
    ActionClass.runStart: ConfirmationSeverity.warning,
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
    ActionClass.controlPlaneWrite: ConfirmationKind.command,
    ActionClass.controlPlaneDelete: ConfirmationKind.command,
    ActionClass.automationChange: ConfirmationKind.command,
    ActionClass.runStart: ConfirmationKind.command,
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
      // A class that changes Control Center itself is asked of the person
      // the run acts for, so the check names one.
      await guard.check(
        workspaceId: 'ws',
        classes: {cls},
        onBehalfOfUserId: 'alice',
      );
      final prompt = approver.requests.single;
      expect(
        prompt.answeredByActingPersonOrAdmin,
        ActionClass.controlPlane.contains(cls),
      );
      expect(prompt.severity, severity[cls]);
      expect(prompt.kind, kind[cls]);
    });
  }

  test(
    'a class that changes Control Center is refused with nobody to ask',
    () async {
      for (final cls in ActionClass.controlPlane) {
        final approver = _Approver();
        final guard = ActionGuardService(
          repository: _Rules(const []),
          confirmationPort: approver,
        );
        final verdict = await guard.check(workspaceId: 'ws', classes: {cls});
        expect(verdict.allowed, isFalse, reason: cls.wire);
        expect(verdict.source, kRequesterRequiredSource);
        expect(approver.requests, isEmpty, reason: cls.wire);
      }
    },
  );

  test('nothing allows a class a person answers every time', () async {
    for (final cls in ActionClass.personAnswersEveryTime) {
      final approver = _Approver();
      final guard = ActionGuardService(
        repository: _Rules([
          ActionPolicyRule(
            id: 'r1',
            workspaceId: 'ws',
            scopeType: ActionScopeType.workspace,
            scopeId: '',
            actionClass: cls,
            decision: ActionDecision.allow,
            createdAt: now,
            updatedAt: now,
          ),
        ]),
        confirmationPort: approver,
      );
      await guard.check(
        workspaceId: 'ws',
        classes: {cls},
        onBehalfOfUserId: 'alice',
      );
      expect(approver.requests, hasLength(1), reason: cls.wire);
      expect(approver.requests.single.actingUserId, 'alice');
    }
  });

  test('an allow rule lets a change or a run start through unasked', () async {
    for (final cls in [ActionClass.controlPlaneWrite, ActionClass.runStart]) {
      final approver = _Approver();
      final guard = ActionGuardService(
        repository: _Rules([
          ActionPolicyRule(
            id: 'r1',
            workspaceId: 'ws',
            scopeType: ActionScopeType.workspace,
            scopeId: '',
            actionClass: cls,
            decision: ActionDecision.allow,
            createdAt: now,
            updatedAt: now,
          ),
        ]),
        confirmationPort: approver,
      );
      final verdict = await guard.check(
        workspaceId: 'ws',
        classes: {cls},
        onBehalfOfUserId: 'alice',
      );
      expect(verdict.allowed, isTrue, reason: cls.wire);
      expect(approver.requests, isEmpty, reason: cls.wire);
    }
  });
}
