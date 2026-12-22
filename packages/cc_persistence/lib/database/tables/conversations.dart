import 'package:cc_persistence/database/tables/checks/column_checks.dart';
import 'package:cc_persistence/database/tables/checks/stored_values_spaces.dart';
import 'package:cc_persistence/database/tables/spaces.dart';
import 'package:drift/drift.dart';

/// Drift table for conversations (message streams) inside a space.
///
/// A space owns the worktree, participants, autonomy and provisioning; a conversation owns
/// a stream of messages and the agent run sessions bound to it.
/// A space holds MANY conversations, all sharing its one worktree while keeping their own
/// history + agent sessions.
@TableIndex(name: 'idx_conversations_spaceId', columns: {#spaceId})
@TableIndex(
  name: 'idx_conversations_anchorMessageId',
  columns: {#anchorMessageId},
)
@TableIndex(name: 'idx_conversations_leafMessageId', columns: {#leafMessageId})
@TableIndex.sql(
  'CREATE UNIQUE INDEX uq_conversations_child_title ON conversations '
  '(parent_conversation_id, title_key) '
  'WHERE parent_conversation_id IS NOT NULL',
)
// Full, not partial: it is the self-reference's cover, and the schema rules
// accept only a full index as a foreign key's.
@TableIndex.sql(
  'CREATE INDEX idx_conversations_parent ON conversations '
  '(parent_conversation_id)',
)
@TableIndex.sql(
  'CREATE INDEX idx_conversations_sub_agent_state ON conversations '
  '(sub_agent_state) WHERE sub_agent_state IS NOT NULL',
)
class ConversationsTable extends Table {
  /// Conversation id — its own uuid, never the owning space's.
  TextColumn get id => text()();

  /// Owning workspace (isolation scope), the same as its space's.
  TextColumn get workspaceId => text()();

  /// The space this conversation belongs to.
  TextColumn get spaceId =>
      text().references(SpacesTable, #id, onDelete: KeyAction.cascade)();

  /// Human-readable title (sentence case). Empty ⇒ untitled: the UI renders
  /// the untitled placeholder and the workspace's title model names the
  /// conversation from its first human message. There is no 'Main' default —
  /// every mint path writes its title explicitly.
  TextColumn get title => text().withDefault(const Constant(''))();

  /// `active` | `archived` (`ConversationStatus.wire`).
  TextColumn get status => text()
      .check(
        // ignore: recursive_getters
        status.isIn(SpacesStoredValues.conversationStatus),
      )
      .withDefault(const Constant('active'))();

  /// The mode this conversation's runs work under (`Mode.toDbValue()`):
  /// their sandbox, tool allow-list and prompt block.
  TextColumn get mode => text()
      .check(
        // ignore: recursive_getters
        mode.isIn(SpacesStoredValues.conversationMode),
      )
      .withDefault(const Constant('chat'))();

  /// Anchor message when this conversation is a thread: a message in a
  /// sibling conversation of the same space that seeds the thread's fresh
  /// agent context. Threads never nest — the anchor's own conversation must
  /// be unanchored.
  ///
  /// `ON DELETE SET NULL`: deleting the anchor deletes that one message, not
  /// the thread hanging off it and every reply in it. The thread lives on as
  /// an ordinary conversation of the space; a caller that means "this message
  /// and its threads" says so (`MessagingDao.clearSpaceMessages`).
  TextColumn get anchorMessageId => text().nullable().customConstraint(
    'REFERENCES conversation_messages(id) ON DELETE SET NULL',
  )();

  /// Principal that opened this conversation, when known. No foreign key:
  /// a principal is a user (in `global.db`) or an agent.
  TextColumn get createdByPrincipalId => text().nullable()();

  /// The lane its agent runs on; null (with [modelId]) for the workspace
  /// default. Set together with [modelId].
  TextColumn get adapterId => text().nullable()();

  /// The model its agent runs, as [adapterId] names it.
  TextColumn get modelId => text().nullable()();

  /// The model's effort; null for its default.
  TextColumn get effort => text().nullable()();

  /// System prompt text its runs carry, set only by a pipeline step from its
  /// Agent nodes; null for none.
  TextColumn get instructions => text().nullable()();

  /// JSON array of the skill refs its runs are offered; null offers every
  /// workspace and repository skill.
  TextColumn get skillsJson =>
      text().nullable()
      // ignore: recursive_getters
      .check(isJsonArray(skillsJson))();

  /// The tip of the branch this conversation is currently on.
  ///
  /// Branching writes nothing: it moves this pointer, and the next message
  /// appended takes whatever it names as its parent. That one decision is what
  /// makes rewind, fork and `/tree` non-destructive by construction, and what
  /// makes a failed branch switch a pointer move back rather than a restore.
  ///
  /// Null means "the newest message", which is what every conversation written
  /// before the tree existed means.
  ///
  /// `ON DELETE SET NULL`: deleting the tip message falls back to that.
  TextColumn get leafMessageId => text().nullable().customConstraint(
    'REFERENCES conversation_messages(id) ON DELETE SET NULL',
  )();

  /// The conversation whose agent started this one as a child; null for a
  /// root (a person, a pipeline, a ticket or a bridge started it).
  /// `CASCADE`: a child goes with its parent.
  TextColumn get parentConversationId => text().nullable().customConstraint(
    'NULL REFERENCES conversations(id) ON DELETE CASCADE',
  )();

  /// How deep in its tree: 0 for a root, 1 for a child, 2 for a grandchild.
  IntColumn get spawnDepth => integer()
      // ignore: recursive_getters
      .check(spawnDepth.isBetweenValues(0, 2))
      .withDefault(const Constant(0))();

  /// A child's state (`SubAgentState.name`); null on a root.
  TextColumn get subAgentState =>
      text().nullable()
      // ignore: recursive_getters
      .check(subAgentState.isIn(SpacesStoredValues.subAgentState))();

  /// A child's brief; null on a root.
  TextColumn get task => text().nullable()();

  /// A child's title as the bus compares titles (`AgentBusLimits.titleKey`:
  /// blanks collapsed, case-folded beyond ASCII, which SQLite cannot do);
  /// the sibling index is on it. Written with the title; null on a root.
  TextColumn get titleKey => text().nullable()();

  /// Whether a child's runs use the read-only run profile; false on a root.
  BoolColumn get readOnly => boolean().withDefault(const Constant(false))();

  /// A child's: the person the spawning run acted for; null for a bot run
  /// and on a root. No key: users live in `global.db`.
  TextColumn get requestedByUserId => text().nullable()();

  /// A child's: the run that spawned it. A value, not a key: the run log
  /// ages out on its own clock.
  TextColumn get createdByRunId => text().nullable()();

  /// When the conversation was archived; null while it is active. Stamped
  /// and cleared with `status` (`ConversationDao.updateStatus`).
  DateTimeColumn get archivedAt => dateTime().nullable()();

  /// Whether its space's archive archived it (`SpaceTreeArchive`): the
  /// space's restore reopens exactly these. Set with `status` only on a
  /// conversation not archived yet, cleared on reopen.
  BoolColumn get archivedWithSpace =>
      boolean().withDefault(const Constant(false))();

  /// Created at.
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// Updated at.
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'conversations';

  @override
  Set<Column> get primaryKey => {id};

  // Run settings name a lane and a model or nothing; the effort needs both.
  // A child has a state, a depth, a brief and a title, and is a plain chat
  // conversation (no thread anchor); a root has none of the child fields.
  @override
  List<String> get customConstraints => [
    'CHECK ((adapter_id IS NULL) = (model_id IS NULL))',
    'CHECK (effort IS NULL OR model_id IS NOT NULL)',
    'CHECK ((parent_conversation_id IS NULL) = (sub_agent_state IS NULL))',
    'CHECK ((parent_conversation_id IS NULL) = (spawn_depth = 0))',
    'CHECK ((parent_conversation_id IS NULL) = (title_key IS NULL))',
    // ignore: no_adjacent_strings_in_list
    'CHECK (parent_conversation_id IS NULL OR (anchor_message_id IS NULL '
        "AND mode = 'chat' AND trim(task) <> ''))",
    // ignore: no_adjacent_strings_in_list
    'CHECK (parent_conversation_id IS NOT NULL OR '
        '(task IS NULL AND read_only = 0))',
    "CHECK (parent_conversation_id IS NULL OR trim(title) <> '')",
  ];
}
