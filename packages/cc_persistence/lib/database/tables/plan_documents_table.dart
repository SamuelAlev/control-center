import 'package:cc_persistence/database/tables/checks/column_checks.dart';
import 'package:cc_persistence/database/tables/checks/stored_values_agents.dart';
import 'package:cc_persistence/database/tables/conversations.dart';
import 'package:drift/drift.dart';

/// Plan mode's plans (`PlanDocument`).
///
/// One row per plan a plan-mode run submitted in a conversation. The plan
/// body is a JSON-serialized `PlanDocument` (which embeds its `PlanGraph`).
/// Revisions are in place: the row keeps only the latest `planJson` and bumps
/// [revision].
@TableIndex(
  name: 'idx_plan_documents_conversation',
  columns: {#conversationId, #updatedAt},
)
@TableIndex(name: 'idx_plan_documents_updated', columns: {#updatedAt})
class PlanDocumentsTable extends Table {
  /// Unique plan document id (UUID v4).
  TextColumn get id => text()();

  /// Workspace scope.
  TextColumn get workspaceId => text()();

  /// The conversation the plan was submitted in. `CASCADE`: a plan belongs
  /// to that conversation.
  TextColumn get conversationId =>
      text().references(ConversationsTable, #id, onDelete: KeyAction.cascade)();

  /// JSON-serialized `PlanDocument`.
  TextColumn get planJson =>
      // ignore: recursive_getters
      text().check(isJsonObject(planJson))();

  /// Lifecycle status: a `PlanDocumentStatus` name (proposed → approved /
  /// rejected / superseded).
  TextColumn get status => text()
      // ignore: recursive_getters
      .check(status.isIn(AgentsStoredValues.planDocumentStatus))
      .withDefault(const Constant('proposed'))();

  /// Monotonic revision (>= 1), bumped on each replan.
  IntColumn get revision => integer().withDefault(const Constant(1))();

  /// Creation timestamp.
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// Last mutation time.
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'plan_documents';

  @override
  Set<Column> get primaryKey => {id};
}
