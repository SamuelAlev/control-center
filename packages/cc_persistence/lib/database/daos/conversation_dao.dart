import 'package:cc_persistence/database/tables/conversation_messages.dart';
import 'package:cc_persistence/database/tables/conversations.dart';
import 'package:cc_persistence/database/tables/rebac_tuples_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

part 'conversation_dao.g.dart';

/// Data access object for [ConversationsTable] (the message streams inside a
/// space). Every read is workspace-scoped (isolation invariant).
@DriftAccessor(
  tables: [ConversationsTable, ConversationMessagesTable, RebacTuplesTable],
)
class ConversationDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$ConversationDaoMixin {
  /// Creates a [ConversationDao].
  ConversationDao(super.attachedDatabase);

  /// Watches the conversations of a space (active first, then oldest-first),
  /// scoped to [workspaceId].
  Stream<List<ConversationsTableData>> watchForSpace(
    String workspaceId,
    String spaceId,
  ) =>
      (select(conversationsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) & t.spaceId.equals(spaceId),
            )
            ..orderBy([
              // Active first, then oldest-first within a status. Ordered on an
              // explicit predicate rather than the raw column: 'archived'
              // sorts AFTER 'active' ascending, so a plain DESC on `status`
              // put the closed ones on top.
              (t) => OrderingTerm(
                expression: t.status.equals('active'),
                mode: OrderingMode.desc,
              ),
              (t) => OrderingTerm.asc(t.createdAt),
            ]))
          .watch();

  /// Lists the conversations of a space, scoped to [workspaceId].
  Future<List<ConversationsTableData>> listForSpace(
    String workspaceId,
    String spaceId,
  ) =>
      (select(conversationsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) & t.spaceId.equals(spaceId),
            )
            ..orderBy([
              (t) => OrderingTerm(
                expression: t.status.equals('active'),
                mode: OrderingMode.desc,
              ),
              (t) => OrderingTerm.asc(t.createdAt),
            ]))
          .get();

  /// Idempotently returns the space's standing conversation id: oldest active
  /// unanchored conversation, or a newly minted untitled row in the column's
  /// default mode, `chat` (no main-id aliasing). Excludes archived rows and
  /// threads.
  ///
  /// Lookup+insert run in one transaction (no unique index on the standing
  /// predicate; concurrent openers otherwise mint duplicates). Empty title is
  /// intentional — `ConversationTitleService` names from the first human
  /// message.
  Future<String> ensureStandingConversation({
    required String workspaceId,
    required String spaceId,
  }) async {
    return transaction(() async {
      final existing = await listForSpace(workspaceId, spaceId);
      final standing = existing
          .where((c) => c.status == 'active' && c.anchorMessageId == null)
          .firstOrNull;
      if (standing != null) {
        return standing.id;
      }
      // Refuse a space that does not exist rather than letting the insert
      // below fail on its foreign key. `INSERT OR IGNORE` does NOT cover FK
      // violations (SQLite's conflict clause applies to UNIQUE/NOT NULL/CHECK/
      // PRIMARY KEY only), so it threw `FOREIGN KEY constraint failed` — a
      // message naming neither the column nor the id. Callers reach here by
      // passing an id positionally, and a CONVERSATION id in the space slot is
      // the mistake that actually happens, so say so.
      final spaceName = await _spaceName(spaceId);
      if (spaceName == null) {
        throw StateError(
          'Cannot open a conversation in space "$spaceId" of workspace '
          '"$workspaceId": no such space. (A conversation id passed as a space '
          'id looks exactly like this — the two are never the same value.)',
        );
      }
      final id = const Uuid().v4();
      await insertConversation(
        ConversationsTableCompanion(
          id: Value(id),
          workspaceId: Value(workspaceId),
          spaceId: Value(spaceId),
          // Untitled: the switcher shows the untitled placeholder and the
          // title model names the conversation after its first human message.
          title: const Value(''),
          status: const Value('active'),
        ),
      );
      return id;
    });
  }

  /// Live per-thread rollup for a space: one row per anchored conversation
  /// with its live reply count, newest reply and distinct senders.
  ///
  /// One grouped statement rather than a query per thread — a space with
  /// twenty threads would otherwise open twenty message watches to render
  /// twenty "N replies" rows. `readsFrom` names both tables so drift
  /// re-emits when a reply lands OR a thread is created/renamed.
  Stream<List<ThreadSummaryRow>> watchThreadSummaries(
    String workspaceId,
    String spaceId,
  ) =>
      customSelect(
        'SELECT c.id AS thread_id, '
        'c.anchor_message_id AS anchor_message_id, '
        'c.title AS title, '
        'COUNT(m.id) AS reply_count, '
        'MAX(m.created_at) AS last_reply_at, '
        'GROUP_CONCAT(DISTINCT m.sender_id) AS sender_ids '
        'FROM conversations c '
        'LEFT JOIN conversation_messages m '
        '  ON m.conversation_id = c.id AND m.reverted = 0 '
        'WHERE c.workspace_id = ? AND c.space_id = ? '
        '  AND c.anchor_message_id IS NOT NULL '
        'GROUP BY c.id, c.anchor_message_id, c.title '
        'ORDER BY MAX(m.created_at) ASC',
        variables: [
          Variable.withString(workspaceId),
          Variable.withString(spaceId),
        ],
        readsFrom: {conversationsTable, conversationMessagesTable},
      ).watch().map(
        (rows) => [
          for (final row in rows)
            ThreadSummaryRow(
              threadId: row.read<String>('thread_id'),
              anchorMessageId: row.read<String>('anchor_message_id'),
              title: row.read<String>('title'),
              replyCount: row.read<int>('reply_count'),
              lastReplyAt: row.readNullable<DateTime>('last_reply_at'),
              senderIds: (row.readNullable<String>('sender_ids') ?? '')
                  .split(',')
                  .where((s) => s.isNotEmpty)
                  .toList(growable: false),
            ),
        ],
      );

  /// The space's display name, for titling a freshly minted conversation —
  /// or null when there is NO such space (distinct from a space with an empty
  /// name, which is an empty string).
  ///
  /// Read with a raw statement because this accessor deliberately declares
  /// only [ConversationsTable] — it has no business selecting from `spaces`
  /// through the typed API.
  Future<String?> _spaceName(String spaceId) async {
    final rows = await customSelect(
      'SELECT name FROM spaces WHERE id = ?',
      variables: [Variable.withString(spaceId)],
    ).get();
    if (rows.isEmpty) {
      return null;
    }
    return rows.first.readNullable<String>('name') ?? '';
  }

  /// One conversation by id, scoped to [workspaceId] (null when not found /
  /// foreign).
  Future<ConversationsTableData?> getById(
    String workspaceId,
    String conversationId,
  ) =>
      (select(conversationsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) & t.id.equals(conversationId),
          ))
          .getSingleOrNull();

  /// Inserts a conversation (ignoring conflicts on the primary key) and seeds
  /// its `conversation:<id> --space--> space:<spaceId>` ReBAC tuple.
  Future<void> insertConversation(ConversationsTableCompanion entry) =>
      transaction(() async {
        await into(
          conversationsTable,
        ).insert(entry, mode: InsertMode.insertOrIgnore);
        await into(rebacTuplesTable).insert(
          RebacTuplesTableCompanion.insert(
            workspaceId: entry.workspaceId.value,
            objectType: 'conversation',
            objectId: entry.id.value,
            relation: 'space',
            subjectType: 'space',
            subjectId: entry.spaceId.value,
            subjectRelation: const Value(''),
          ),
          mode: InsertMode.insertOrIgnore,
        );
      });

  /// Updates the title of a conversation, scoped to [workspaceId].
  Future<void> updateTitle(
    String workspaceId,
    String conversationId,
    String title,
  ) =>
      (update(conversationsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) & t.id.equals(conversationId),
          ))
          .write(
            ConversationsTableCompanion(
              title: Value(title),
              updatedAt: Value(DateTime.now()),
            ),
          );

  /// Updates the mode of a conversation, scoped to [workspaceId].
  Future<void> updateMode(
    String workspaceId,
    String conversationId,
    String mode,
  ) =>
      (update(conversationsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) & t.id.equals(conversationId),
          ))
          .write(
            ConversationsTableCompanion(
              mode: Value(mode),
              updatedAt: Value(DateTime.now()),
            ),
          );

  /// Updates the status of a conversation, scoped to [workspaceId], and
  /// stamps its archive time: now when it becomes archived, none otherwise.
  Future<void> updateStatus(
    String workspaceId,
    String conversationId,
    String status,
  ) =>
      (update(conversationsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) & t.id.equals(conversationId),
          ))
          .write(
            ConversationsTableCompanion(
              status: Value(status),
              archivedAt: Value(status == 'archived' ? DateTime.now() : null),
              updatedAt: Value(DateTime.now()),
            ),
          );
}

/// One row of [ConversationDao.watchThreadSummaries] — the storage shape,
/// mapped to the domain's `ThreadSummary` by the repository.
class ThreadSummaryRow {
  /// Creates a [ThreadSummaryRow].
  const ThreadSummaryRow({
    required this.threadId,
    required this.anchorMessageId,
    required this.title,
    required this.replyCount,
    required this.lastReplyAt,
    required this.senderIds,
  });

  /// The thread's own conversation id.
  final String threadId;

  /// The message the thread hangs off.
  final String anchorMessageId;

  /// The thread's title.
  final String title;

  /// Live (non-reverted) message count.
  final int replyCount;

  /// Newest reply, or null while the thread is empty.
  final DateTime? lastReplyAt;

  /// Distinct sender ids, in SQLite's `GROUP_CONCAT` order.
  final List<String> senderIds;
}
