import 'package:cc_persistence/database/tables/documents_table.dart';
import 'package:drift/drift.dart';

/// Per-user personal state on a workspace document (pinned, favorited, viewed).
@TableIndex(
  name: 'idx_doc_user_prefs_user',
  columns: {#userId},
)
class DocumentUserPrefsTable extends Table {
  /// Target document id.
  TextColumn get documentId =>
      text().references(DocumentsTable, #id, onDelete: KeyAction.cascade)();

  /// Owning workspace.
  TextColumn get workspaceId => text()();

  /// Human user id.
  TextColumn get userId => text()();

  /// Whether pinned to the top of the Documents hub.
  BoolColumn get pinned => boolean().withDefault(const Constant(false))();

  /// Whether starred/favorited by [userId].
  BoolColumn get favorited => boolean().withDefault(const Constant(false))();

  /// Last time [userId] opened this document.
  DateTimeColumn get lastViewedAt => dateTime().nullable()();

  /// Scene x at the middle of [userId]'s last view of this canvas. The three
  /// canvas columns are set together or not at all.
  RealColumn get canvasCenterX => real().nullable()();

  /// Scene y at the middle of [userId]'s last view of this canvas.
  RealColumn get canvasCenterY => real().nullable()();

  /// Zoom of [userId]'s last view of this canvas.
  RealColumn get canvasZoom => real().nullable()();

  @override
  String get tableName => 'document_user_prefs';

  @override
  Set<Column> get primaryKey => {documentId, userId};
}
