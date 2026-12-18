import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/ports/confirmation_port.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/guardrails/domain/entities/action_policy_rule.dart';
import 'package:cc_domain/features/guardrails/domain/value_objects/action_decision.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_server_core/src/catalog/confirmation_audience.dart';
import 'package:test/test.dart';

WorkspaceMember _member(String userId, WorkspaceRole role) => WorkspaceMember(
  id: 'm-$userId',
  workspaceId: 'ws1',
  userId: userId,
  role: role,
  joinedAt: DateTime.utc(2026),
);

void main() {
  final roster = [
    _member('owner', WorkspaceRole.owner),
    _member('admin', WorkspaceRole.admin),
    _member('alice', WorkspaceRole.member),
    _member('bob', WorkspaceRole.member),
    _member('viewer', WorkspaceRole.viewer),
  ];

  const ordinary = ConfirmationRequest(
    spaceId: 's1',
    title: 'Push?',
    detail: 'git push',
    actingUserId: 'alice',
  );
  const controlPlane = ConfirmationRequest(
    spaceId: 's1',
    title: 'Delete the space "Release"?',
    detail: '…',
    actingUserId: 'alice',
    answeredByActingPersonOrAdmin: true,
  );

  group('an ordinary card', () {
    test('is answered by whoever it is routed to', () {
      for (final member in roster) {
        expect(
          mayAnswerConfirmation(
            ordinary,
            userId: member.userId,
            role: member.role,
          ),
          isTrue,
        );
      }
      expect(confirmationAudience(ordinary, routed: ['bob'], roster: roster), [
        'bob',
      ]);
    });
  });

  group('a card about an agent changing Control Center', () {
    test('is answered by the person the run acts for', () {
      expect(
        mayAnswerConfirmation(
          controlPlane,
          userId: 'alice',
          role: WorkspaceRole.member,
        ),
        isTrue,
      );
    });

    test('is answered by an admin or the owner', () {
      for (final who in ['admin', 'owner']) {
        expect(
          mayAnswerConfirmation(
            controlPlane,
            userId: who,
            role: roster.firstWhere((m) => m.userId == who).role,
          ),
          isTrue,
          reason: who,
        );
      }
    });

    test('is not answered by another member, a viewer or a stranger', () {
      expect(
        mayAnswerConfirmation(
          controlPlane,
          userId: 'bob',
          role: WorkspaceRole.member,
        ),
        isFalse,
      );
      expect(
        mayAnswerConfirmation(
          controlPlane,
          userId: 'viewer',
          role: WorkspaceRole.viewer,
        ),
        isFalse,
      );
      expect(
        mayAnswerConfirmation(controlPlane, userId: 'mallory', role: null),
        isFalse,
      );
    });

    test('is routed only to those who can answer it', () {
      expect(
        confirmationAudience(
          controlPlane,
          routed: ['bob', 'viewer'],
          roster: roster,
        ),
        unorderedEquals(['owner', 'admin', 'alice']),
      );
    });

    test('with no acting person only admins are asked', () {
      const orphan = ConfirmationRequest(
        spaceId: 's1',
        title: 't',
        detail: 'd',
        answeredByActingPersonOrAdmin: true,
      );
      expect(
        confirmationAudience(orphan, routed: ['alice'], roster: roster),
        unorderedEquals(['owner', 'admin']),
      );
      expect(
        mayAnswerConfirmation(
          orphan,
          userId: 'alice',
          role: WorkspaceRole.member,
        ),
        isFalse,
      );
    });
  });

  group('a rule for a class a person answers every time', () {
    final now = DateTime.utc(2026);
    ActionPolicyRule rule(ActionClass cls, ActionDecision decision) =>
        ActionPolicyRule(
          id: 'r',
          workspaceId: 'ws1',
          scopeType: ActionScopeType.workspace,
          scopeId: '',
          actionClass: cls,
          decision: decision,
          createdAt: now,
          updatedAt: now,
        );

    test('is never stored as an allow', () {
      for (final cls in ActionClass.personAnswersEveryTime) {
        expect(
          allowsWhatAPersonAnswers(rule(cls, ActionDecision.allow)),
          isTrue,
        );
        expect(
          allowsWhatAPersonAnswers(rule(cls, ActionDecision.prompt)),
          isFalse,
        );
        expect(
          allowsWhatAPersonAnswers(rule(cls, ActionDecision.deny)),
          isFalse,
        );
      }
    });

    test('other classes keep their allow', () {
      for (final cls in [
        ActionClass.controlPlaneWrite,
        ActionClass.runStart,
        ActionClass.gitPush,
      ]) {
        expect(
          allowsWhatAPersonAnswers(rule(cls, ActionDecision.allow)),
          isFalse,
        );
      }
    });
  });
}
