/// A person invited to collaborate on a ticket.
///
/// [userId] has no foreign key (a removed member is tolerated and cleaned up
/// in application code).
class TicketCollaborator {
  /// Creates a [TicketCollaborator].
  TicketCollaborator({
    required this.id,
    required this.ticketId,
    required this.userId,
    this.role = TicketCollaboratorRole.collaborator,
    required this.joinedAt,
  }) {
    if (userId.isEmpty) {
      throw ArgumentError('userId must not be empty');
    }
  }

  /// Unique row id (UUID v4).
  final String id;

  /// Ticket this collaborator belongs to.
  final String ticketId;

  /// The collaborating person.
  final String userId;

  /// The collaborator's role on the ticket.
  final TicketCollaboratorRole role;

  /// When they joined.
  final DateTime joinedAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TicketCollaborator &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          ticketId == other.ticketId &&
          userId == other.userId &&
          role == other.role;

  @override
  int get hashCode => Object.hash(id, ticketId, userId, role);
}

/// The role a [TicketCollaborator] plays on a ticket.
enum TicketCollaboratorRole {
  /// Primary owner of the work (in addition to the ticket's assignee).
  assignee,

  /// Invited to help.
  collaborator,

  /// Reviews the work.
  reviewer;

  /// Parses the persisted value. A null value defaults to [collaborator]; an
  /// unknown value throws so a corrupt role surfaces loudly instead of being
  /// silently downgraded (which could grant the wrong permissions).
  static TicketCollaboratorRole fromStorage(String? raw) {
    if (raw == null) {
      return TicketCollaboratorRole.collaborator;
    }
    for (final r in values) {
      if (r.name == raw) {
        return r;
      }
    }
    throw ArgumentError('Unknown ticket collaborator role in storage: "$raw"');
  }

  /// Serializes for storage.
  String toStorageString() => name;
}
