import 'package:cc_domain/cc_domain.dart';
import 'package:cc_persistence/database/tables/rebac_tuples_table.dart';
import 'package:cc_persistence/database/tables/tickets_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'ticket_dao.g.dart';

/// Data access for tickets + their ReBAC-backed collaborators.
@DriftAccessor(tables: [TicketsTable, RebacTuplesTable])
class TicketDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$TicketDaoMixin {
  /// Creates a [TicketDao].
  TicketDao(super.db);

  static const _collaboratorRelations = [
    'assignee',
    'collaborator',
    'reviewer',
  ];

  // --- writes ---

  /// Inserts a new ticket row.
  Future<void> insert(TicketsTableCompanion ticket) =>
      into(ticketsTable).insert(ticket);

  /// Updates a ticket by id, with optional optimistic concurrency.
  Future<void> updateById(
    String id,
    TicketsTableCompanion ticket, {
    int? expectedVersion,
  }) async {
    final query = update(ticketsTable)..where((t) => t.id.equals(id));
    if (expectedVersion != null) {
      query.where((t) => t.version.equals(expectedVersion));
    }
    final rows = await query.write(ticket);
    if (expectedVersion != null && rows == 0) {
      throw ConcurrencyConflictException(
        'Ticket $id was modified by another operation '
        '(expected version $expectedVersion)',
      );
    }
  }

  /// Patches ONLY the provided columns of a ticket, scoped to [workspaceId],
  /// in server receipt order — the per-column last-writer-wins primitive
  /// behind `tickets.patch` (PRD 16 §6). No expected-version gate: two
  /// concurrent field edits both land, each touching only its own columns,
  /// so neither clobbers the other. The version still bumps (inside one
  /// transaction; SQLite's single writer serializes it) so whole-row
  /// optimistic-lock updates observe the change. Returns the number of rows
  /// matched (0 = foreign/unknown ticket).
  Future<int> patchFields(
    String workspaceId,
    String id,
    TicketsTableCompanion changes,
  ) => transaction(() async {
    final row =
        await (select(ticketsTable)..where(
              (t) => t.id.equals(id) & t.workspaceId.equals(workspaceId),
            ))
            .getSingleOrNull();
    if (row == null) {
      return 0;
    }
    return (update(
      ticketsTable,
    )..where((t) => t.id.equals(id) & t.workspaceId.equals(workspaceId))).write(
      changes.copyWith(
        version: Value(row.version + 1),
        updatedAt: Value(DateTime.now()),
      ),
    );
  });

  /// Deletes ONE ticket scoped to [workspaceId]. Its collaborators, links and
  /// sync links go with it (`ON DELETE CASCADE`); its child tickets stay and
  /// become roots (`ON DELETE SET NULL` on `parent_ticket_id`). Scoping by
  /// `workspaceId` means a ticket from another workspace is simply not
  /// matched. Returns the number of rows deleted.
  Future<int> deleteTicket(String id, String workspaceId) =>
      transaction(() async {
        final deleted = await (delete(ticketsTable)
              ..where((t) => t.id.equals(id) & t.workspaceId.equals(workspaceId)))
            .go();
        if (deleted > 0) {
          await (delete(rebacTuplesTable)..where(
                (t) =>
                    t.workspaceId.equals(workspaceId) &
                    t.objectType.equals('ticket') &
                    t.objectId.equals(id),
              ))
              .go();
        }
        return deleted;
      });

  /// The rows of ticket [id] and of every ticket below it in the parent
  /// tree, scoped to [workspaceId] (an empty list when [id] is not a ticket
  /// of this workspace).
  Future<List<TicketsTableData>> subtreeOf(String id, String workspaceId) =>
      customSelect(
        'WITH RECURSIVE subtree(id) AS ('
        'SELECT id FROM tickets WHERE id = ? AND workspace_id = ? '
        'UNION SELECT t.id FROM tickets t JOIN subtree s '
        'ON t.parent_ticket_id = s.id'
        ') SELECT tickets.* FROM tickets JOIN subtree USING (id)',
        variables: [Variable<String>(id), Variable<String>(workspaceId)],
        readsFrom: {ticketsTable},
      ).asyncMap(ticketsTable.mapFromRow).get();

  /// Deletes ticket [id] AND its whole subtree in one transaction, scoped to
  /// [workspaceId]. Returns the deleted rows, so the caller can drop what
  /// lives outside this file (their external-key routes).
  Future<List<TicketsTableData>> deleteTicketSubtree(
    String id,
    String workspaceId,
  ) => transaction(() async {
    final rows = await subtreeOf(id, workspaceId);
    if (rows.isNotEmpty) {
      final ids = [for (final r in rows) r.id];
      await (delete(
        ticketsTable,
      )..where((t) => t.id.isIn(ids))).go();
      await (delete(rebacTuplesTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.objectType.equals('ticket') &
                t.objectId.isIn(ids),
          ))
          .go();
    }
    return rows;
  });

  // --- reads ---

  /// Fetches a ticket by id.
  Future<TicketsTableData?> getById(String id) =>
      (select(ticketsTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Fetches a ticket by provider + external key.
  Future<TicketsTableData?> getByExternalKey(
    String provider,
    String externalKey,
  ) =>
      (select(ticketsTable)..where(
            (t) =>
                t.provider.equals(provider) & t.externalKey.equals(externalKey),
          ))
          .getSingleOrNull();

  /// Tickets assigned to an agent, scoped to [workspaceId].
  Future<List<TicketsTableData>> forAgent(String workspaceId, String agentId) =>
      (select(ticketsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.assignedAgentId.equals(agentId),
          ))
          .get();

  /// Direct children of a parent ticket, scoped to [workspaceId].
  Future<List<TicketsTableData>> childrenOf(
    String workspaceId,
    String parentTicketId,
  ) =>
      (select(ticketsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.parentTicketId.equals(parentTicketId),
          ))
          .get();

  // --- watches ---

  /// Watches all tickets in a workspace, newest first.
  Stream<List<TicketsTableData>> watchForWorkspace(String workspaceId) =>
      (select(ticketsTable)
            ..where((t) => t.workspaceId.equals(workspaceId))
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .watch();

  /// The ids of the tickets of [workspaceId] that [delegatedByAgentId]
  /// delegated from [conversationId] and that are not finished yet (status
  /// not in [terminalStatuses]): work the agent is owed in that
  /// conversation, sorted.
  Future<List<String>> openDelegatedFrom(
    String workspaceId, {
    required String conversationId,
    required String delegatedByAgentId,
    required List<String> terminalStatuses,
  }) async {
    final rows =
        await (selectOnly(ticketsTable)
              ..addColumns([ticketsTable.id])
              ..where(
                ticketsTable.workspaceId.equals(workspaceId) &
                    ticketsTable.delegatedFromConversationId.equals(
                      conversationId,
                    ) &
                    ticketsTable.delegatedByAgentId.equals(delegatedByAgentId) &
                    ticketsTable.status.isNotIn(terminalStatuses),
              )
              ..orderBy([OrderingTerm.asc(ticketsTable.id)]))
            .get();
    return [for (final row in rows) row.read(ticketsTable.id)!];
  }

  /// Watches tickets in a workspace filtered by status.
  Stream<List<TicketsTableData>> watchByStatus(
    String workspaceId,
    String status,
  ) =>
      (select(ticketsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) & t.status.equals(status),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .watch();

  /// Watches tickets assigned to an agent, scoped to [workspaceId].
  Stream<List<TicketsTableData>> watchByAssignee(
    String workspaceId,
    String agentId,
  ) =>
      (select(ticketsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.assignedAgentId.equals(agentId),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .watch();

  // --- collaborators (ReBAC-backed) ---

  /// Adds a collaborator tuple to a ticket, ignoring duplicates for the same
  /// `(ticketId, subjectId)`.
  Future<void> addCollaborator(RebacTuplesTableCompanion c) =>
      transaction(() async {
        final existing =
            await (select(rebacTuplesTable)
                  ..where(
                    (t) =>
                        t.workspaceId.equals(c.workspaceId.value) &
                        t.objectType.equals('ticket') &
                        t.objectId.equals(c.objectId.value) &
                        t.subjectType.equals(c.subjectType.value) &
                        t.subjectId.equals(c.subjectId.value) &
                        t.subjectRelation.equals('') &
                        t.relation.isIn(_collaboratorRelations),
                  )
                  ..limit(1))
                .getSingleOrNull();
        if (existing != null) {
          return;
        }
        await into(rebacTuplesTable).insert(
          c,
          mode: InsertMode.insertOrIgnore,
        );
      });

  /// Removes a collaborator (agent or user) from a ticket.
  Future<void> removeCollaborator(String ticketId, String principalId) =>
      (delete(rebacTuplesTable)..where(
            (t) =>
                t.objectType.equals('ticket') &
                t.objectId.equals(ticketId) &
                t.subjectType.isIn(const ['user', 'agent']) &
                t.subjectId.equals(principalId) &
                t.subjectRelation.equals('') &
                t.relation.isIn(_collaboratorRelations),
          ))
          .go();

  /// Watches the collaborators of a ticket.
  Stream<List<RebacTuplesTableData>> watchCollaborators(String ticketId) =>
      (select(rebacTuplesTable)
            ..where(
              (t) =>
                  t.objectType.equals('ticket') &
                  t.objectId.equals(ticketId) &
                  t.subjectType.isIn(const ['user', 'agent']) &
                  t.subjectRelation.equals('') &
                  t.relation.isIn(_collaboratorRelations),
            )
            ..orderBy([
              (t) => OrderingTerm.asc(t.createdAt),
              (t) => OrderingTerm.asc(t.subjectId),
            ]))
          .watch();

  /// Reads the collaborators of a ticket.
  Future<List<RebacTuplesTableData>> getCollaborators(String ticketId) =>
      (select(rebacTuplesTable)
            ..where(
              (t) =>
                  t.objectType.equals('ticket') &
                  t.objectId.equals(ticketId) &
                  t.subjectType.isIn(const ['user', 'agent']) &
                  t.subjectRelation.equals('') &
                  t.relation.isIn(_collaboratorRelations),
            )
            ..orderBy([
              (t) => OrderingTerm.asc(t.createdAt),
              (t) => OrderingTerm.asc(t.subjectId),
            ]))
          .get();
}
