/// Who may change a ticket's collaborators, and who may be one.
///
/// A collaborator is a relationship tuple on the ticket (`assignee`,
/// `collaborator`, `reviewer`), so seating or unseating one is managing the
/// ticket's grants: it needs the ticket's share permission (an `assignee`, or
/// a workspace admin). The person or agent seated must be a member of the
/// workspace, in a shape the schema takes for that relation.
library;

import 'package:cc_domain/cc_domain.dart'
    show AuthException, ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_collaborator.dart';
import 'package:cc_server_core/src/catalog/catalog_wire.dart'
    show collaboratorFromWire;

/// The collaborator [args] describe, or a [ValidationException] when they
/// name a role no ticket takes.
TicketCollaborator ticketCollaboratorFromArgs(Map<String, dynamic> args) {
  try {
    return collaboratorFromWire(args);
  } on ArgumentError {
    throw ValidationException(
      'Unknown ticket collaborator role: ${args['role']}',
    );
  }
}

/// Refuses [userId] unless they may change who collaborates on [ticketId]
/// in [workspaceId].
Future<void> requireTicketCollaboratorChange(
  RebacEngine rebac, {
  required String workspaceId,
  required String userId,
  required String ticketId,
}) async {
  final ticket = RebacObject.ticket(ticketId);
  final permission = rebac.schema.sharePermissionFor(ticket.type)!;
  if (!await rebac.check(
    workspaceId,
    RebacSubject.user(userId),
    ticket,
    permission,
  )) {
    throw const AuthException(
      "Only the ticket's assignee or a workspace admin can change who "
      'collaborates on it.',
    );
  }
}

/// Refuses [collaborator] as a grant on its ticket in [workspaceId]: a
/// relation or subject the schema does not take there, or a person or agent
/// who is not a member of the workspace.
Future<void> validateTicketCollaborator(
  RebacEngine rebac,
  String workspaceId,
  TicketCollaborator collaborator,
) async {
  final subject = RebacSubject(
    type: collaborator.collaboratorType.wireName,
    id: collaborator.principalId,
  );
  rebac.schema.validateGrantSubject(
    workspaceId,
    RebacObject.ticket(collaborator.ticketId).type,
    collaborator.role.toStorageString(),
    subject,
  );
  if (!await rebac.isWorkspaceMember(workspaceId, subject)) {
    throw const ValidationException(
      'A ticket collaborator must be a member of this workspace.',
    );
  }
}
