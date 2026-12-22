import 'package:cc_persistence/database/tables/checks/stored_values_agents.dart';
import 'package:cc_persistence/database/tables/conversations.dart';
import 'package:drift/drift.dart';

/// The agent bus (`AgentMessage`): what the agents of one conversation tree
/// write to each other, recorded before it is delivered.
///
/// A row names its sender and recipient conversations; it goes with either
/// (`CASCADE`). A person never writes here: a person writes in the
/// conversation's own feed. The question an answer replies to is a value,
/// not a key. Times are epoch milliseconds: several messages in one second
/// are normal, and their order and the rate window must survive. Lists read
/// oldest first by `(created_at_ms, id)`.
@TableIndex(
  name: 'idx_agent_messages_to_created',
  columns: {#toConversationId, #createdAtMs},
)
@TableIndex(
  name: 'idx_agent_messages_from_created',
  columns: {#fromConversationId, #createdAtMs},
)
@TableIndex(
  name: 'idx_agent_messages_pair_created',
  columns: {#fromConversationId, #toConversationId, #createdAtMs},
)
@TableIndex.sql(
  'CREATE INDEX idx_agent_messages_undelivered '
  'ON agent_messages (to_conversation_id, created_at_ms) '
  'WHERE delivered_at_ms IS NULL',
)
class AgentMessagesTable extends Table {
  /// Unique id; also the dedup key of the wake that delivers it.
  TextColumn get id => text()();

  /// Owning workspace (this file's workspace).
  TextColumn get workspaceId => text()();

  /// The sending conversation. `CASCADE`.
  @ReferenceName('agentMessagesSent')
  TextColumn get fromConversationId =>
      text().references(ConversationsTable, #id, onDelete: KeyAction.cascade)();

  /// The receiving conversation. `CASCADE`.
  @ReferenceName('agentMessagesReceived')
  TextColumn get toConversationId =>
      text().references(ConversationsTable, #id, onDelete: KeyAction.cascade)();

  /// What it is: an `AgentMessageKind` wire name.
  TextColumn get kind => text().check(
    // ignore: recursive_getters
    kind.isIn(AgentsStoredValues.agentMessageKind),
  )();

  /// The text.
  TextColumn get body => text()();

  /// The question an `answer` replies to. A value, not a key.
  TextColumn get replyTo => text().nullable()();

  /// The person the sender acts for, or null for a bot run. No key: users
  /// live in `global.db`.
  TextColumn get requestedByUserId => text().nullable()();

  /// When it was recorded, in epoch milliseconds.
  IntColumn get createdAtMs => integer()();

  /// When it reached its recipient, in epoch milliseconds; null while
  /// undelivered.
  IntColumn get deliveredAtMs => integer().nullable()();

  /// On a question: when its answer was recorded, in epoch milliseconds.
  IntColumn get answeredAtMs => integer().nullable()();

  /// On a question: the answer that closed it (a question takes one). A
  /// value, not a key. Null while open, and on every other kind.
  TextColumn get answeredBy => text().nullable()();

  @override
  String get tableName => 'agent_messages';

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'CHECK (from_conversation_id <> to_conversation_id)',
    "CHECK (trim(body) <> '')",
    "CHECK ((kind = 'answer') = (reply_to IS NOT NULL))",
    "CHECK (answered_by IS NULL OR kind = 'question')",
    'CHECK ((answered_by IS NULL) = (answered_at_ms IS NULL))',
  ];
}
