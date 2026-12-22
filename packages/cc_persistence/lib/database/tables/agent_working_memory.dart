import 'package:cc_persistence/database/tables/conversations.dart';
import 'package:drift/drift.dart';

@TableIndex(
  name: 'uq_agent_working_memory_conversation',
  columns: {#conversationId},
  unique: true,
)
/// Drift table for a conversation's working notes (`get_my_notes` /
/// `update_my_notes`): one entry per conversation, shared by its agents,
/// written with one `INSERT … ON CONFLICT (conversation_id)`.
class AgentWorkingMemoryTable extends Table {
  /// Unique entry identifier.
  TextColumn get id => text()();

  /// Owning workspace.
  TextColumn get workspaceId => text()();

  /// The conversation the notes belong to. `CASCADE`: they go with it.
  TextColumn get conversationId =>
      text().references(ConversationsTable, #id, onDelete: KeyAction.cascade)();

  /// The working notes, as the agents wrote them (free text).
  TextColumn get content => text().withDefault(const Constant(''))();

  /// Last update timestamp.
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'agent_working_memory';

  @override
  Set<Column> get primaryKey => {id};
}
