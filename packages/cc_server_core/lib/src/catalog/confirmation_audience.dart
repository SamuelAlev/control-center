import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/ports/confirmation_port.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/guardrails/domain/entities/action_policy_rule.dart';
import 'package:cc_domain/features/guardrails/domain/value_objects/action_decision.dart';
import 'package:cc_harness/tools.dart';

/// The refusal `kind` for answering an approval that only the person the
/// agent works for, or a workspace admin, may answer.
const String kApprovalAuthorityRequiredKind = 'approval_authority_required';

/// Whether [userId], holding [role] in the card's workspace, may answer
/// [request].
///
/// Every card is open to whoever it is routed to, except one about an agent
/// changing Control Center itself
/// ([ConfirmationRequest.answeredByActingPersonOrAdmin]): the run acts with
/// one person's authority, so only that person or an admin answers. A member
/// approving another member's (or an admin's) agent would otherwise lend
/// authority that is not theirs to lend.
bool mayAnswerConfirmation(
  ConfirmationRequest request, {
  required String userId,
  required WorkspaceRole? role,
}) =>
    !request.answeredByActingPersonOrAdmin ||
    userId == request.actingUserId ||
    (role?.isAdmin ?? false);

/// Who is asked to answer [request]: [routed] (the routing policy's audience
/// for the card's age), or for a card only the acting person or an admin may
/// answer, exactly those people from [roster], so it is never routed to
/// someone who cannot answer it.
List<String> confirmationAudience(
  ConfirmationRequest request, {
  required List<String> routed,
  required List<WorkspaceMember> roster,
}) {
  if (!request.answeredByActingPersonOrAdmin) {
    return routed;
  }
  final acting = request.actingUserId;
  return [
    for (final m in roster)
      if (m.userId == acting || m.role.isAdmin) m.userId,
  ];
}

/// `data.kind` of the refusal to store an `allow` rule for a class a person
/// answers every time ([ActionClass.personAnswersEveryTime]).
const kPersonAnswersEveryTimeKind = 'person_answers_every_time';

/// Whether [rule] would allow a class a person answers every time. The
/// resolver reads such a rule as an ask; the policy ops refuse to store one.
bool allowsWhatAPersonAnswers(ActionPolicyRule rule) =>
    rule.decision == ActionDecision.allow &&
    ActionClass.personAnswersEveryTime.contains(rule.actionClass);
