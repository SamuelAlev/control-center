import 'package:cc_persistence/database/tables/checks/stored_values_documents.dart';
import 'package:cc_persistence/database/tables/documents_table.dart';
import 'package:drift/drift.dart';

/// Immutable version history for [DocumentsTable].
@TableIndex(
  name: 'idx_document_revisions_base',
  columns: {#baseRevisionId},
)
class DocumentRevisionsTable extends Table {
  /// Unique revision id.
  TextColumn get id => text()();

  /// Parent document id (cascades on permanent delete).
  TextColumn get documentId =>
      text().references(DocumentsTable, #id, onDelete: KeyAction.cascade)();

  /// Owning workspace.
  TextColumn get workspaceId => text()();

  /// Monotonic 1-based revision number within [documentId].
  IntColumn get revisionNumber => integer()();

  /// Title at this revision.
  TextColumn get title => text()();

  /// Full document body at this revision.
  TextColumn get content => text()();

  /// Optimistic-concurrency base revision id.
  TextColumn get baseRevisionId => text().nullable().references(
    DocumentRevisionsTable,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Author principal type (`user`, `agent`, `system`).
  TextColumn get authorType => text()
      // ignore: recursive_getters
      .check(authorType.isIn(DocumentsStoredValues.principalKind))();

  /// Author principal id, if known.
  TextColumn get authorId => text().nullable()();

  /// Optional short summary of what changed.
  TextColumn get summary => text().nullable()();

  /// Creation timestamp.
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'document_revisions';

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {documentId, revisionNumber},
  ];
}
