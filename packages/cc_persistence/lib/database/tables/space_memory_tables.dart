import 'package:cc_persistence/database/tables/checks/stored_values_spaces.dart';
import 'package:cc_persistence/database/tables/documents_table.dart';
import 'package:cc_persistence/database/tables/spaces.dart';
import 'package:cc_persistence/database/tables/tickets_table.dart';
import 'package:drift/drift.dart';

/// The text of each space's memory (`SpaceMemory`): what the space's people
/// and agents keep across its conversations, given to every run in the space
/// as data.
///
/// One row per space, written only by a save that names the revision it
/// read (`revision`, 1 for the first save). A space with no row has an empty
/// memory at revision 0. The memory goes with its space (`CASCADE`).
class SpaceMemoriesTable extends Table {
  /// The space. `CASCADE`.
  TextColumn get spaceId =>
      text().references(SpacesTable, #id, onDelete: KeyAction.cascade)();

  /// The memory text (markdown).
  TextColumn get content => text()();

  /// Who saved it last: a principal wire string (`user:<id>`,
  /// `agent:<conversationId>/<handle>`). No key: a person lives in
  /// `global.db`.
  TextColumn get updatedBy => text()();

  /// When it was saved last.
  DateTimeColumn get updatedAt => dateTime()();

  /// One more per save: the token a save names to prove it read the latest.
  IntColumn get revision => integer()();

  @override
  String get tableName => 'space_memories';

  @override
  Set<Column> get primaryKey => {spaceId};

  @override
  List<String> get customConstraints => [
    'CHECK (revision >= 1)',
    "CHECK (updated_by <> '')",
  ];
}

/// The attachments of each space's memory (`SpaceMemoryAttachment`): the
/// tickets and documents of the workspace the memory points at.
///
/// A row names its target through the key column of its [kind]
/// (`ticket_id` or `document_id`; the other one is null), so deleting a
/// ticket, or a document for good, deletes the rows that point at it
/// (`CASCADE`); a document in the trash keeps them. A target is attached at
/// most once per space. The rows go with their space (`CASCADE`).
@TableIndex(
  name: 'uq_space_memory_attachments_ticket',
  columns: {#spaceId, #ticketId},
  unique: true,
)
@TableIndex(
  name: 'uq_space_memory_attachments_document',
  columns: {#spaceId, #documentId},
  unique: true,
)
@TableIndex(
  name: 'idx_space_memory_attachments_ticket_id',
  columns: {#ticketId},
)
@TableIndex(
  name: 'idx_space_memory_attachments_document_id',
  columns: {#documentId},
)
class SpaceMemoryAttachmentsTable extends Table {
  /// Row id.
  IntColumn get id => integer().autoIncrement()();

  /// The space whose memory holds it. `CASCADE`.
  TextColumn get spaceId =>
      text().references(SpacesTable, #id, onDelete: KeyAction.cascade)();

  /// What it points at: a `SpaceMemoryAttachmentKind` wire name.
  TextColumn get kind => text().check(
    // ignore: recursive_getters
    kind.isIn(SpacesStoredValues.spaceMemoryAttachmentKind),
  )();

  /// The ticket, for a `ticket` attachment. `CASCADE`.
  TextColumn get ticketId => text().nullable().references(
    TicketsTable,
    #id,
    onDelete: KeyAction.cascade,
  )();

  /// The document, for a `document` attachment. `CASCADE`.
  TextColumn get documentId => text().nullable().references(
    DocumentsTable,
    #id,
    onDelete: KeyAction.cascade,
  )();

  /// Who attached it (principal wire string). No key.
  TextColumn get addedBy => text()();

  /// When it was attached.
  DateTimeColumn get addedAt => dateTime()();

  @override
  String get tableName => 'space_memory_attachments';

  @override
  List<String> get customConstraints => [_oneTarget, "CHECK (added_by <> '')"];

  /// The key column of the row's kind is set and the other one is null.
  static const String _oneTarget =
      "CHECK ((kind = 'ticket' AND ticket_id IS NOT NULL "
      'AND document_id IS NULL) OR '
      "(kind = 'document' AND document_id IS NOT NULL "
      'AND ticket_id IS NULL))';
}
