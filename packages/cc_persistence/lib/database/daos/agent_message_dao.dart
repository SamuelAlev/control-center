import 'package:cc_persistence/database/tables/agent_messages_table.dart';
import 'package:cc_persistence/database/tables/conversations.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'agent_message_dao.g.dart';

/// Data access for the agent bus (`agent_messages`) in ONE workspace.
///
/// Every read names a conversation the message was sent from or to: a
/// message is only ever read through a conversation it belongs to.
@DriftAccessor(tables: [AgentMessagesTable, ConversationsTable])
class AgentMessageDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$AgentMessageDaoMixin {
  /// Creates an [AgentMessageDao] bound to one workspace's database.
  AgentMessageDao(super.attachedDatabase);

  /// Records [row] unless its id exists (`ON CONFLICT DO NOTHING`).
  Future<void> insertIfAbsent(AgentMessagesTableCompanion row) => into(
    agentMessagesTable,
  ).insert(row, onConflict: DoNothing(target: [agentMessagesTable.id]));

  /// Whether every one of [conversationIds] is a conversation of
  /// [workspaceId], all in one space (the check before a row names them).
  Future<bool> sameWorkspaceAndSpace(
    String workspaceId,
    List<String> conversationIds,
  ) async {
    final ids = conversationIds.toSet().toList();
    final rows = await (select(
      conversationsTable,
    )..where((t) => t.id.isIn(ids) & t.workspaceId.equals(workspaceId))).get();
    return rows.length == ids.length &&
        rows.map((r) => r.spaceId).toSet().length == 1;
  }

  Expression<bool> _touches(
    $AgentMessagesTableTable t,
    String conversationId,
  ) =>
      t.fromConversationId.equals(conversationId) |
      t.toConversationId.equals(conversationId);

  /// The message [id] when it was sent from or to [conversationId], or null.
  Future<AgentMessagesTableData?> getMessage(
    String conversationId,
    String id,
  ) =>
      (select(agentMessagesTable)
            ..where((t) => t.id.equals(id) & _touches(t, conversationId)))
          .getSingleOrNull();

  List<OrderingTerm Function($AgentMessagesTableTable)> get _oldestFirst => [
    (t) => OrderingTerm.asc(t.createdAtMs),
    (t) => OrderingTerm.asc(t.id),
  ];

  /// Messages sent from or to any of [conversationIds] recorded after
  /// [sinceMs] (all of them when null), oldest first.
  Future<List<AgentMessagesTableData>> listForConversations(
    List<String> conversationIds, {
    int? sinceMs,
  }) {
    if (conversationIds.isEmpty) {
      return Future.value(const []);
    }
    return (select(agentMessagesTable)
          ..where(
            (t) =>
                (t.fromConversationId.isIn(conversationIds) |
                    t.toConversationId.isIn(conversationIds)) &
                (sinceMs == null
                    ? const Constant(true)
                    : t.createdAtMs.isBiggerThanValue(sinceMs)),
          )
          ..orderBy(_oldestFirst))
        .get();
  }

  /// Live view of every message sent from or to [conversationId], oldest
  /// first.
  Stream<List<AgentMessagesTableData>> watchForConversation(
    String conversationId,
  ) =>
      (select(agentMessagesTable)
            ..where((t) => _touches(t, conversationId))
            ..orderBy(_oldestFirst))
          .watch();

  Expression<bool> _undeliveredTo(
    $AgentMessagesTableTable t,
    String toConversationId,
    String? fromConversationId,
  ) =>
      t.toConversationId.equals(toConversationId) &
      t.deliveredAtMs.isNull() &
      (fromConversationId == null
          ? const Constant(true)
          : t.fromConversationId.equals(fromConversationId));

  /// Undelivered messages to [toConversationId] (only from
  /// [fromConversationId] when given), oldest first.
  Future<List<AgentMessagesTableData>> undeliveredFor(
    String toConversationId, {
    String? fromConversationId,
  }) =>
      (select(agentMessagesTable)
            ..where(
              (t) => _undeliveredTo(t, toConversationId, fromConversationId),
            )
            ..orderBy(_oldestFirst))
          .get();

  /// How many messages to [toConversationId] are undelivered (only from
  /// [fromConversationId] when given).
  Future<int> unreadCount(
    String toConversationId, {
    String? fromConversationId,
  }) async {
    final count = agentMessagesTable.id.count();
    final row =
        await (selectOnly(agentMessagesTable)
              ..addColumns([count])
              ..where(
                _undeliveredTo(
                  agentMessagesTable,
                  toConversationId,
                  fromConversationId,
                ),
              ))
            .getSingle();
    return row.read(count) ?? 0;
  }

  /// Marks [ids] delivered at [atMs]; already delivered ones keep their
  /// time.
  Future<int> markDelivered(List<String> ids, int atMs) {
    if (ids.isEmpty) {
      return Future.value(0);
    }
    return (update(agentMessagesTable)
          ..where((t) => t.id.isIn(ids) & t.deliveredAtMs.isNull()))
        .write(AgentMessagesTableCompanion(deliveredAtMs: Value(atMs)));
  }

  /// Closes the open question [questionId] sent from [askerConversationId]
  /// to [answererConversationId] with the answer [answerId] at [atMs]. 1
  /// when it closed it now, 0 when it was answered already (or is no such
  /// question).
  Future<int> closeQuestion({
    required String questionId,
    required String askerConversationId,
    required String answererConversationId,
    required String answerId,
    required int atMs,
  }) =>
      (update(agentMessagesTable)..where(
            (t) =>
                t.id.equals(questionId) &
                t.fromConversationId.equals(askerConversationId) &
                t.toConversationId.equals(answererConversationId) &
                t.kind.equals('question') &
                t.answeredBy.isNull(),
          ))
          .write(
            AgentMessagesTableCompanion(
              answeredBy: Value(answerId),
              answeredAtMs: Value(atMs),
            ),
          );

  /// How many messages [fromConversationId] sent to [toConversationId] at
  /// or after [sinceMs].
  Future<int> pairCountSince(
    String fromConversationId,
    String toConversationId,
    int sinceMs,
  ) async {
    final count = agentMessagesTable.id.count();
    final row =
        await (selectOnly(agentMessagesTable)
              ..addColumns([count])
              ..where(
                agentMessagesTable.fromConversationId.equals(
                      fromConversationId,
                    ) &
                    agentMessagesTable.toConversationId.equals(
                      toConversationId,
                    ) &
                    agentMessagesTable.createdAtMs.isBiggerOrEqualValue(
                      sinceMs,
                    ),
              ))
            .getSingle();
    return row.read(count) ?? 0;
  }

  /// How many messages of [kinds] were sent from any conversation of the
  /// tree rooted at [rootConversationId] at or after [sinceMs] (all of them
  /// when null).
  Future<int> countForRootSince(
    String rootConversationId, {
    required List<String> kinds,
    int? sinceMs,
  }) async {
    final kindMarks = List.filled(kinds.length, '?').join(', ');
    final row = await customSelect(
      'WITH RECURSIVE tree(id) AS ('
      'SELECT id FROM conversations WHERE id = ? '
      'UNION SELECT c.id FROM conversations c '
      'JOIN tree ON c.parent_conversation_id = tree.id) '
      'SELECT COUNT(*) AS n FROM agent_messages '
      'WHERE from_conversation_id IN (SELECT id FROM tree) '
      'AND kind IN ($kindMarks)'
      '${sinceMs == null ? '' : ' AND created_at_ms >= ?'}',
      variables: [
        Variable.withString(rootConversationId),
        for (final k in kinds) Variable.withString(k),
        if (sinceMs != null) Variable.withInt(sinceMs),
      ],
      readsFrom: {agentMessagesTable, conversationsTable},
    ).getSingle();
    return row.read<int>('n');
  }
}
