import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_collaborator.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_provider.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';

/// Persistence boundary for tickets — a dumb issue-tracking artifact. The
/// pipeline-coupling / suspend-resume methods moved to the agent-run layer
/// (`AgentRunLogRepository`); tickets now carry only mirror + overlay data.
abstract interface class TicketRepository {
  /// Inserts a new ticket.
  Future<void> insert(Ticket ticket);

  /// Persists changes to an existing ticket (mirror + overlay columns).
  ///
  /// [expectedVersion] is the version the row is expected to currently hold
  /// (i.e. the version read *before* mutating). The write only lands when the
  /// row still matches it; otherwise a `ConcurrencyConflictException` is thrown.
  /// Pass the pre-mutation version here and the post-mutation (incremented)
  /// version on [ticket]. Omit [expectedVersion] for an unguarded blind write.
  Future<void> update(Ticket ticket, {int? expectedVersion});

  /// Upserts only the mirror columns from a remote sync, preserving the local
  /// overlay (assignee/space/conversation).
  Future<void> upsertMirror(Ticket ticket);

  /// Deletes a ticket (and its collaborators + child tickets via cascade),
  /// scoped to [workspaceId]. A ticket belonging to another workspace is not
  /// matched.
  Future<void> delete(String ticketId, {required String workspaceId});

  /// Fetches a ticket by id (collaborators hydrated), or null.
  ///
  /// The id resolves only within [workspaceId]: a ticket owned by another
  /// workspace is simply not found.
  Future<Ticket?> getById(String workspaceId, String id);

  /// Fetches a ticket by its provider + external key, or null.
  ///
  /// The only lookup with no workspace id, because the caller is an inbound
  /// provider webhook that carries nothing else. Implementations resolve the
  /// owning workspace from `provider` + [externalKey] and must not search
  /// workspaces they were not pointed at.
  Future<Ticket?> getByExternal(TicketProvider provider, String externalKey);

  /// Tickets assigned to the person [userId], scoped to [workspaceId].
  Future<List<Ticket>> forAssignee(String workspaceId, String userId);

  /// Direct children of a parent ticket, scoped to [workspaceId].
  Future<List<Ticket>> childrenOf(String workspaceId, String parentTicketId);

  /// Watches all tickets in a workspace (newest first).
  Stream<List<Ticket>> watchForWorkspace(String workspaceId);

  /// Watches tickets in a workspace filtered by status.
  Stream<List<Ticket>> watchByStatus(String workspaceId, TicketStatus status);

  /// Watches tickets assigned to the person [userId], scoped to
  /// [workspaceId].
  Stream<List<Ticket>> watchByAssignee(String workspaceId, String userId);

  // --- collaborators ---

  /// Adds a collaborator (idempotent on (ticketId, userId)), scoped to
  /// [workspaceId].
  Future<void> addCollaborator(
    String workspaceId,
    TicketCollaborator collaborator,
  );

  /// Removes a collaborator, scoped to [workspaceId].
  Future<void> removeCollaborator(
    String workspaceId,
    String ticketId,
    String userId,
  );

  /// Watches the collaborators of a ticket, scoped to [workspaceId].
  Stream<List<TicketCollaborator>> watchCollaborators(
    String workspaceId,
    String ticketId,
  );

  /// Reads the collaborators of a ticket, scoped to [workspaceId].
  Future<List<TicketCollaborator>> getCollaborators(
    String workspaceId,
    String ticketId,
  );
}
