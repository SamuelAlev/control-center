import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_collaborator.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_origin_kind.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_priority.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_provider.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_persistence/mappers/ticket_mapper.dart';
import 'package:test/test.dart';

import 'helpers/seed_parents.dart';
import 'helpers/test_database.dart';

void main() {
  late WorkspaceDatabase db;
  const mapper = TicketMapper();

  setUp(() async {
    db = createTestDatabase();
    await seedParents(
      db,
      projects: ['proj-1'],
      spaces: ['chan-1'],
      conversations: ['conv-1'],
    );
  });

  tearDown(() async {
    await db.close();
  });

  Ticket fullTicket() => Ticket(
    id: 'ticket-1',
    workspaceId: 'ws-1',
    provider: TicketProvider.local,
    externalKey: 'ext-1',
    url: 'https://example.com/t/1',
    title: 'Test ticket',
    description: 'body',
    priority: TicketPriority.high,
    labels: const ['bug', 'ui'],
    status: TicketStatus.inProgress,
    rawStatus: 'In Progress',
    parentTicketId: null,
    projectId: 'proj-1',
    assignedUserId: 'user-1',
    conversationId: 'conv-1',
    delegatedFromConversationId: 'conv-9',
    spaceId: 'chan-1',
    errorMessage: null,
    linkedPrIds: const ['PR_1'],
    metadata: const {'k': 'v'},
    createdAt: DateTime.utc(2024, 1, 1),
    startedAt: DateTime.utc(2024, 1, 2),
    updatedAt: DateTime.utc(2024, 1, 3),
    version: 7,
    originKind: TicketOriginKind.manual,
    collaborators: const [],
  );

  test('toCompanion writes every kept column', () {
    final companion = mapper.toCompanion(fullTicket());
    expect(companion.status.value, TicketStatus.inProgress.toStorageString());
    expect(companion.assignedUserId.value, 'user-1');
    expect(companion.conversationId.value, 'conv-1');
    expect(companion.title.value, 'Test ticket');
    expect(companion.spaceId.value, 'chan-1');
    expect(companion.version.value, 7);
  });

  test('toMirrorCompanion writes only mirror columns', () {
    final companion = mapper.toMirrorCompanion(fullTicket());

    expect(companion.title.value, 'Test ticket');
    expect(companion.status.value, TicketStatus.inProgress.toStorageString());
  });

  test('round-trips through the database keeping all fields', () async {
    final ticket = fullTicket();
    await db.ticketDao.insert(mapper.toCompanion(ticket));
    final row = await db.ticketDao.getById(ticket.id);
    expect(row, isNotNull);

    final restored = mapper.fromRow(row!, collaborators: const []);

    expect(restored.id, ticket.id);
    expect(restored.workspaceId, ticket.workspaceId);
    expect(restored.title, ticket.title);
    expect(restored.description, ticket.description);
    expect(restored.status, ticket.status);
    expect(restored.priority, ticket.priority);
    expect(restored.labels, ticket.labels);
    expect(restored.assignedUserId, ticket.assignedUserId);
    expect(restored.conversationId, ticket.conversationId);
    expect(restored.delegatedFromConversationId, 'conv-9');
    expect(restored.spaceId, ticket.spaceId);
    expect(restored.projectId, ticket.projectId);
    expect(restored.linkedPrIds, ticket.linkedPrIds);
    expect(restored.metadata, ticket.metadata);
    expect(restored.version, ticket.version);
    expect(restored.originKind, ticket.originKind);
    expect(restored.url, ticket.url);
    expect(restored.externalKey, ticket.externalKey);
    expect(restored.rawStatus, ticket.rawStatus);
  });

  test('collaborator round-trips', () {
    final c = TicketCollaborator(
      id: 'c1',
      ticketId: 't1',
      userId: 'u1',
      role: TicketCollaboratorRole.reviewer,
      joinedAt: DateTime.utc(2024, 1, 1),
    );
    final companion = mapper.collaboratorToTupleCompanion('ws-1', c);
    expect(companion.workspaceId.value, 'ws-1');
    expect(companion.objectType.value, 'ticket');
    expect(companion.objectId.value, 't1');
    expect(companion.subjectId.value, 'u1');
    expect(companion.subjectType.value, 'user');
    expect(companion.relation.value, 'reviewer');
    final roundTrip = mapper.collaboratorFromTuple(
      RebacTuplesTableData(
        workspaceId: companion.workspaceId.value,
        objectType: companion.objectType.value,
        objectId: companion.objectId.value,
        relation: companion.relation.value,
        subjectType: companion.subjectType.value,
        subjectId: companion.subjectId.value,
        subjectRelation: companion.subjectRelation.value,
        grantedBy: null,
        createdAt: companion.createdAt.value,
      ),
    );
    expect(roundTrip.ticketId, 't1');
    expect(roundTrip.userId, 'u1');
    expect(roundTrip.role, TicketCollaboratorRole.reviewer);
  });
}
