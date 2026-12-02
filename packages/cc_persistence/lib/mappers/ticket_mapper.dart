import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_collaborator.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_origin_kind.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_priority.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_provider.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_persistence/database/tables/checks/stored_values_agents.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

/// Maps between [Ticket] / [TicketCollaborator] domain entities and their
/// Drift rows. Stateless (`static const`), like the other repo mappers.
class TicketMapper {
  /// Creates a [TicketMapper].
  const TicketMapper();

  /// Full companion writing every column (used by insert / full update).
  TicketsTableCompanion toCompanion(Ticket t) {
    return TicketsTableCompanion(
      id: Value(t.id),
      workspaceId: Value(t.workspaceId),
      provider: Value(t.provider.toStorageString()),
      externalKey: Value(t.externalKey),
      url: Value(t.url),
      title: Value(t.title),
      description: Value(t.description),
      priority: Value(t.priority.toStorageInt()),
      labels: Value(jsonEncode(t.labels)),
      status: Value(t.status.toStorageString()),
      rawStatus: Value(t.rawStatus),
      parentTicketId: Value(t.parentTicketId),
      projectId: Value(t.projectId),
      assignedAgentId: Value(t.assignedAgentId),
      assigneeType: Value(t.assigneeType.wireName),
      createdByType: Value(
        t.createdByType?.wireName ?? AgentsStoredValues.systemTicketCreator,
      ),
      createdById: Value(t.createdById),
      assignedTeamId: Value(t.assignedTeamId),
      delegatedByAgentId: Value(t.delegatedByAgentId),
      delegatedFromConversationId: Value(t.delegatedFromConversationId),
      delegationDepth: Value(t.delegationDepth),
      delegationRootTicketId: Value(t.delegationRootTicketId),
      spaceId: Value(t.spaceId),
      errorMessage: Value(t.errorMessage),
      linkedPrIds: Value(jsonEncode(t.linkedPrIds)),
      metadata: Value(jsonEncode(t.metadata)),
      version: Value(t.version),
      originKind: Value(t.originKind.name),
      createdAt: Value(t.createdAt),
      startedAt: Value(t.startedAt),
      blockedAt: Value(t.blockedAt),
      cancelledAt: Value(t.cancelledAt),
      completedAt: Value(t.completedAt),
      finishedAt: Value(t.finishedAt),
      updatedAt: Value(t.updatedAt),
    );
  }

  /// Companion writing only the provider-owned mirror columns, leaving the
  /// Control-Center overlay untouched (used by remote sync upserts).
  TicketsTableCompanion toMirrorCompanion(Ticket t) {
    return TicketsTableCompanion(
      provider: Value(t.provider.toStorageString()),
      externalKey: Value(t.externalKey),
      url: Value(t.url),
      title: Value(t.title),
      description: Value(t.description),
      priority: Value(t.priority.toStorageInt()),
      labels: Value(jsonEncode(t.labels)),
      status: Value(t.status.toStorageString()),
      rawStatus: Value(t.rawStatus),
      updatedAt: Value(t.updatedAt),
    );
  }

  /// Builds a domain [Ticket] from a row. Collaborators are hydrated
  /// separately by the repository.
  Ticket fromRow(
    TicketsTableData row, {
    List<TicketCollaborator> collaborators = const [],
  }) {
    return Ticket(
      id: row.id,
      workspaceId: row.workspaceId,
      provider: TicketProvider.fromStorage(row.provider),
      externalKey: row.externalKey,
      url: row.url,
      title: row.title,
      description: row.description,
      priority: TicketPriority.fromStorage(row.priority),
      labels: _decodeStringList(row.labels),
      status: TicketStatus.fromStorage(row.status),
      rawStatus: row.rawStatus,
      parentTicketId: row.parentTicketId,
      projectId: row.projectId,
      assignedAgentId: row.assignedAgentId,
      assigneeType:
          PrincipalType.fromWire(row.assigneeType) ?? PrincipalType.agent,
      createdByType: PrincipalType.fromWire(row.createdByType),
      createdById: row.createdById,
      assignedTeamId: row.assignedTeamId,
      delegatedByAgentId: row.delegatedByAgentId,
      delegatedFromConversationId: row.delegatedFromConversationId,
      delegationDepth: row.delegationDepth,
      delegationRootTicketId: row.delegationRootTicketId,
      spaceId: row.spaceId,
      errorMessage: row.errorMessage,
      linkedPrIds: _decodeStringList(row.linkedPrIds),
      metadata: _decodeMap(row.metadata),
      version: row.version,
      originKind: _parseOriginKind(row.originKind),
      createdAt: row.createdAt,
      startedAt: row.startedAt,
      blockedAt: row.blockedAt,
      cancelledAt: row.cancelledAt,
      completedAt: row.completedAt,
      finishedAt: row.finishedAt,
      updatedAt: row.updatedAt,
      collaborators: collaborators,
    );
  }

  static TicketOriginKind _parseOriginKind(String value) {
    return TicketOriginKind.values.where((k) => k.name == value).firstOrNull ??
        TicketOriginKind.manual;
  }

  /// Maps a collaborator domain entity to a ReBAC tuple companion.
  RebacTuplesTableCompanion collaboratorToTupleCompanion(
    String workspaceId,
    TicketCollaborator c,
  ) {
    return RebacTuplesTableCompanion(
      workspaceId: Value(workspaceId),
      objectType: const Value('ticket'),
      objectId: Value(c.ticketId),
      relation: Value(c.role.toStorageString()),
      subjectType: Value(c.collaboratorType.wireName),
      subjectId: Value(c.principalId),
      subjectRelation: const Value(''),
      createdAt: Value(c.joinedAt),
    );
  }

  /// Maps a ReBAC `ticket` collaborator tuple row to a domain entity.
  TicketCollaborator collaboratorFromTuple(RebacTuplesTableData row) {
    return TicketCollaborator(
      id: '${row.objectId}:${row.subjectType}:${row.subjectId}',
      ticketId: row.objectId,
      principalId: row.subjectId,
      collaboratorType:
          PrincipalType.fromWire(row.subjectType) ?? PrincipalType.agent,
      role: TicketCollaboratorRole.fromStorage(row.relation),
      joinedAt: row.createdAt,
    );
  }

  List<String> _decodeStringList(String raw) {
    if (raw.isEmpty) {
      return const [];
    }
    final decoded = jsonDecode(raw);
    return decoded is List ? decoded.cast<String>() : const [];
  }

  Map<String, dynamic> _decodeMap(String raw) {
    if (raw.isEmpty) {
      return const {};
    }
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic> ? decoded : const {};
  }
}
