import 'package:cc_persistence/database/tables/checks/stored_values_documents.dart';
import 'package:cc_persistence/database/tables/conversations.dart';
import 'package:cc_persistence/database/tables/spaces.dart';
import 'package:cc_persistence/database/tables/tickets_table.dart';
import 'package:drift/drift.dart';

/// Workspace-scoped collaborative documents (`text` Markdown, `canvas`
/// `.markdraw`, and `blocks` reserved for Phase-0 Artifacts unification).
@TableIndex(
  name: 'idx_documents_deleted_updated',
  columns: {#deletedAt, #updatedAt},
)
@TableIndex(name: 'idx_documents_parent', columns: {#parentId})
@TableIndex(name: 'idx_documents_origin_space', columns: {#originSpaceId})
@TableIndex(
  name: 'idx_documents_origin_conv',
  columns: {#originConversationId},
)
@TableIndex(name: 'idx_documents_origin_ticket', columns: {#originTicketId})
class DocumentsTable extends Table {
  /// Unique document identifier.
  TextColumn get id => text()();

  /// Owning workspace.
  TextColumn get workspaceId => text()();

  /// Optional parent document id for hierarchical sub-pages.
  TextColumn get parentId => text().nullable().references(
    DocumentsTable,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Document kind: `'text'`, `'canvas'`, or `'blocks'`.
  TextColumn get kind => text()
      // ignore: recursive_getters
      .check(kind.isIn(DocumentsStoredValues.documentKind))
      .withDefault(const Constant('text'))();

  /// Display title.
  TextColumn get title => text()();

  /// Optional icon kind (`'icon'` or `'emoji'`).
  TextColumn get iconType => text()
      // ignore: recursive_getters
      .check(iconType.isNull() | iconType.isIn(DocumentsStoredValues.iconType))
      .nullable()();

  /// Optional icon name or emoji grapheme.
  TextColumn get iconValue => text().nullable()();

  /// Optional icon tint color key/hex.
  TextColumn get iconColor => text().nullable()();

  /// Head document body (Markdown, `.markdraw`, or `blocks@1` JSON).
  TextColumn get content => text().withDefault(const Constant(''))();

  /// Head revision id in `document_revisions` (optimistic-concurrency token).
  TextColumn get currentRevisionId => text().nullable()();

  /// `blob:sha256:...` PNG snapshot for canvas previews & vision `@mention`.
  TextColumn get previewBlobRef => text().nullable()();

  /// Revision id corresponding to [previewBlobRef].
  TextColumn get previewRevisionId => text().nullable()();

  /// Creator principal type (`user`, `agent`, `system`).
  TextColumn get createdByType => text()
      // ignore: recursive_getters
      .check(createdByType.isIn(DocumentsStoredValues.principalKind))();

  /// Creator principal id.
  TextColumn get createdById => text()();

  /// Last editor principal type (`user`, `agent`, `system`).
  TextColumn get updatedByType => text()
      // ignore: recursive_getters
      .check(updatedByType.isIn(DocumentsStoredValues.principalKind))();

  /// Last editor principal id.
  TextColumn get updatedById => text()();

  /// Phase-0 Artifacts unification hook: originating space id.
  TextColumn get originSpaceId => text().nullable().references(
    SpacesTable,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Phase-0 Artifacts unification hook: originating conversation id.
  TextColumn get originConversationId => text().nullable().references(
    ConversationsTable,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Phase-0 Artifacts unification hook: originating ticket id.
  TextColumn get originTicketId => text().nullable().references(
    TicketsTable,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Phase-0 Artifacts unification hook: artifact subtype (`plan`, `report`, …).
  TextColumn get artifactSubtype => text().nullable()();

  /// Soft-delete timestamp (non-null while in Recently Deleted).
  DateTimeColumn get deletedAt => dateTime().nullable()();

  /// Principal id that soft-deleted the document.
  TextColumn get deletedById => text().nullable()();

  /// Creation timestamp.
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// Last update timestamp.
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'documents';

  @override
  Set<Column> get primaryKey => {id};
}
