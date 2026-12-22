import 'package:cc_persistence/database/tables/space_memory_tables.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'space_memory_dao.g.dart';

/// Data access for the space memories (`space_memories`,
/// `space_memory_attachments`) of ONE workspace.
///
/// Scoped by hanging off a [WorkspaceDatabase]: the isolation boundary is the
/// database file, so a space of another workspace is not there.
@DriftAccessor(tables: [SpaceMemoriesTable, SpaceMemoryAttachmentsTable])
class SpaceMemoryDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$SpaceMemoryDaoMixin {
  /// Creates a [SpaceMemoryDao] bound to one workspace's database.
  SpaceMemoryDao(super.attachedDatabase);

  /// The memory text row of [spaceId], or null when it was never saved.
  Future<SpaceMemoriesTableData?> memoryFor(String spaceId) => (select(
    spaceMemoriesTable,
  )..where((t) => t.spaceId.equals(spaceId))).getSingleOrNull();

  /// The attachments of [spaceId], oldest first.
  Future<List<SpaceMemoryAttachmentsTableData>> attachmentsFor(
    String spaceId,
  ) =>
      (select(spaceMemoryAttachmentsTable)
            ..where((t) => t.spaceId.equals(spaceId))
            ..orderBy([
              (t) => OrderingTerm.asc(t.addedAt),
              (t) => OrderingTerm.asc(t.id),
            ]))
          .get();

  /// Emits once now and again after every write to either table.
  Stream<void> watchChanges() => customSelect(
    'SELECT 1',
    readsFrom: {spaceMemoriesTable, spaceMemoryAttachmentsTable},
  ).watch().map((_) {});

  /// Writes the first text of [spaceId] at revision 1. Returns false when the
  /// space already has one (the insert is ignored).
  Future<bool> insertFirst({
    required String spaceId,
    required String content,
    required String updatedBy,
    required DateTime updatedAt,
  }) async {
    final inserted = await customUpdate(
      'INSERT INTO space_memories '
      '(space_id, content, updated_by, updated_at, revision) '
      'VALUES (?, ?, ?, ?, 1) ON CONFLICT (space_id) DO NOTHING',
      variables: [
        Variable<String>(spaceId),
        Variable<String>(content),
        Variable<String>(updatedBy),
        Variable<DateTime>(updatedAt),
      ],
      updates: {spaceMemoriesTable},
      updateKind: UpdateKind.insert,
    );
    return inserted == 1;
  }

  /// Replaces the text of [spaceId] and moves its revision one up, when the
  /// stored revision is [expectedRevision]. Returns false when it is not.
  Future<bool> updateIfRevision({
    required String spaceId,
    required String content,
    required int expectedRevision,
    required String updatedBy,
    required DateTime updatedAt,
  }) async {
    final changed =
        await (update(spaceMemoriesTable)..where(
              (t) =>
                  t.spaceId.equals(spaceId) &
                  t.revision.equals(expectedRevision),
            ))
            .write(
              SpaceMemoriesTableCompanion(
                content: Value(content),
                updatedBy: Value(updatedBy),
                updatedAt: Value(updatedAt),
                revision: Value(expectedRevision + 1),
              ),
            );
    return changed == 1;
  }

  /// Adds an attachment, ignored when [spaceId] already holds the same
  /// target. Exactly one of [ticketId] and [documentId] is set, as [kind]
  /// says.
  Future<void> insertAttachment({
    required String spaceId,
    required String kind,
    required String? ticketId,
    required String? documentId,
    required String addedBy,
    required DateTime addedAt,
  }) => customUpdate(
    'INSERT INTO space_memory_attachments '
    '(space_id, kind, ticket_id, document_id, added_by, added_at) '
    'VALUES (?, ?, ?, ?, ?, ?) ON CONFLICT DO NOTHING',
    variables: [
      Variable<String>(spaceId),
      Variable<String>(kind),
      Variable<String>(ticketId),
      Variable<String>(documentId),
      Variable<String>(addedBy),
      Variable<DateTime>(addedAt),
    ],
    updates: {spaceMemoryAttachmentsTable},
    updateKind: UpdateKind.insert,
  );

  /// Removes the attachment of [spaceId] that names [ticketId] or
  /// [documentId] (whichever is set); the number of rows removed.
  Future<int> deleteAttachment({
    required String spaceId,
    required String? ticketId,
    required String? documentId,
  }) =>
      (delete(spaceMemoryAttachmentsTable)..where(
            (t) =>
                t.spaceId.equals(spaceId) &
                (ticketId != null
                    ? t.ticketId.equals(ticketId)
                    : t.documentId.equals(documentId!)),
          ))
          .go();
}
