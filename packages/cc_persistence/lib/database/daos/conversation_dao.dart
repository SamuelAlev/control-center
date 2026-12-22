import 'package:cc_domain/cc_domain.dart' show SpaceArchivedException;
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

  /// Lists the conversations of a space, scoped to [workspaceId]; roots only
  /// with [rootsOnly].
  Future<List<ConversationsTableData>> listForSpace(
    String workspaceId,
    String spaceId, {
    bool rootsOnly = false,
  }) =>
      (select(conversationsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.spaceId.equals(spaceId) &
                  (rootsOnly
                      ? t.parentConversationId.isNull()
                      : const Constant(true)),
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
  /// unanchored root, or a newly minted untitled row in the column's default
  /// mode, `chat` (no main-id aliasing). Excludes archived rows, threads and
  /// child conversations. An archived space mints nothing: it answers its
  /// newest archived unanchored root (a read sees the history; anything that
  /// would start a run there is refused as archived), and with none throws
  /// [SpaceArchivedException].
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
      final existing = await listForSpace(
        workspaceId,
        spaceId,
        rootsOnly: true,
      );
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
      final space = await _spaceState(spaceId);
      if (space == null) {
        throw StateError(
          'Cannot open a conversation in space "$spaceId" of workspace '
          '"$workspaceId": no such space. (A conversation id passed as a space '
          'id looks exactly like this — the two are never the same value.)',
        );
      }
      if (space.archived) {
        final roots =
            [
              for (final c in existing)
                if (c.anchorMessageId == null) c,
            ]..sort(
              (a, b) => (b.archivedAt ?? b.createdAt).compareTo(
                a.archivedAt ?? a.createdAt,
              ),
            );
        return roots.firstOrNull?.id ?? (throw const SpaceArchivedException());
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
  /// Whether [spaceId] exists and is archived; null when it does not exist.
  Future<({bool archived})?> _spaceState(String spaceId) async {
    final rows = await customSelect(
      'SELECT archived_at IS NOT NULL AS archived FROM spaces WHERE id = ?',
      variables: [Variable.withString(spaceId)],
    ).get();
    if (rows.isEmpty) {
      return null;
    }
    return (archived: rows.first.read<bool>('archived'));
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
  /// its `conversation:<id> --space--> space:<spaceId>` ReBAC tuple. Every
  /// conversation is minted here, so this is where an archived space takes
  /// none (a root, a thread, a fork, a child): [SpaceArchivedException].
  Future<void> insertConversation(ConversationsTableCompanion entry) =>
      transaction(() async {
        if ((await _spaceState(entry.spaceId.value))?.archived ?? false) {
          throw const SpaceArchivedException();
        }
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
  /// Sets the title, and a child's [titleKey] with it (null for a root).
  Future<void> updateTitle(
    String workspaceId,
    String conversationId,
    String title, {
    required String? titleKey,
  }) =>
      (update(conversationsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) & t.id.equals(conversationId),
          ))
          .write(
            ConversationsTableCompanion(
              title: Value(title),
              titleKey: Value(titleKey),
              updatedAt: Value(DateTime.now()),
            ),
          );

  /// Sets (or clears, with nulls) the run settings of a conversation, scoped
  /// to [workspaceId]. The adapter and the model are written together, so the
  /// table's pairing check always holds.
  Future<void> updateRunSettings(
    String workspaceId,
    String conversationId, {
    required String? adapterId,
    required String? modelId,
    required String? effort,
  }) =>
      (update(conversationsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) & t.id.equals(conversationId),
          ))
          .write(
            ConversationsTableCompanion(
              adapterId: Value(adapterId),
              modelId: Value(modelId),
              effort: Value(effort),
              updatedAt: Value(DateTime.now()),
            ),
          );

  /// Updates the instructions and skill selection of a conversation, scoped
  /// to [workspaceId].
  Future<void> updateAgentDefinition(
    String workspaceId,
    String conversationId, {
    required String? instructions,
    required String? skillsJson,
  }) =>
      (update(conversationsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) & t.id.equals(conversationId),
          ))
          .write(
            ConversationsTableCompanion(
              instructions: Value(instructions),
              skillsJson: Value(skillsJson),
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
              archivedWithSpace: const Value(false),
              updatedAt: Value(DateTime.now()),
            ),
          );

  // ── Child conversations ──

  /// The direct children of [parentConversationId], oldest first.
  Future<List<ConversationsTableData>> childrenOf(
    String workspaceId,
    String parentConversationId,
  ) =>
      (select(conversationsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.parentConversationId.equals(parentConversationId),
            )
            ..orderBy([
              (t) => OrderingTerm.asc(t.createdAt),
              (t) => OrderingTerm.asc(t.id),
            ]))
          .get();

  /// The tree rooted at [rootConversationId]: the root first, then every
  /// descendant, oldest first. Empty when it is no root of [workspaceId].
  Future<List<ConversationsTableData>> treeOf(
    String workspaceId,
    String rootConversationId,
  ) async {
    final rows = await customSelect(
      'WITH RECURSIVE tree(id) AS ('
      'SELECT id FROM conversations WHERE id = ? AND workspace_id = ? '
      'AND parent_conversation_id IS NULL '
      'UNION SELECT c.id FROM conversations c '
      'JOIN tree ON c.parent_conversation_id = tree.id) '
      'SELECT c.* FROM conversations c JOIN tree ON c.id = tree.id '
      'ORDER BY c.spawn_depth, c.created_at, c.id',
      variables: [
        Variable.withString(rootConversationId),
        Variable.withString(workspaceId),
      ],
      readsFrom: {conversationsTable},
    ).get();
    return [for (final row in rows) conversationsTable.map(row.data)];
  }

  /// How many children of the tree rooted at [rootConversationId] are not
  /// stopped.
  Future<int> countActiveChildrenOfTree(String rootConversationId) async {
    final row = await customSelect(
      'WITH RECURSIVE tree(id) AS ('
      'SELECT id FROM conversations WHERE id = ? '
      'UNION SELECT c.id FROM conversations c '
      'JOIN tree ON c.parent_conversation_id = tree.id) '
      'SELECT COUNT(*) AS n FROM conversations '
      'WHERE id IN (SELECT id FROM tree) '
      "AND parent_conversation_id IS NOT NULL AND sub_agent_state <> 'stopped'",
      variables: [Variable.withString(rootConversationId)],
      readsFrom: {conversationsTable},
    ).getSingle();
    return row.read<int>('n');
  }

  /// Whether a child of [parentConversationId] other than [exceptId] has
  /// the title whose key is [titleKey] (`AgentBusLimits.titleKey`).
  Future<bool> siblingHasTitle(
    String parentConversationId,
    String titleKey, {
    String? exceptId,
  }) async {
    final row = await customSelect(
      'SELECT 1 FROM conversations WHERE parent_conversation_id = ? '
      'AND title_key = ?'
      '${exceptId == null ? '' : ' AND id <> ?'} LIMIT 1',
      variables: [
        Variable.withString(parentConversationId),
        Variable.withString(titleKey),
        if (exceptId != null) Variable.withString(exceptId),
      ],
      readsFrom: {conversationsTable},
    ).getSingleOrNull();
    return row != null;
  }

  /// Sets the child [conversationId]'s state to [to] only while it is one
  /// of [from]. Returns whether the row changed.
  Future<bool> setSubAgentState(
    String workspaceId,
    String conversationId, {
    required Set<String> from,
    required String to,
  }) async =>
      await (update(conversationsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.id.equals(conversationId) &
                t.parentConversationId.isNotNull() &
                t.subAgentState.isIn(from),
          ))
          .write(
            ConversationsTableCompanion(
              subAgentState: Value(to),
              updatedAt: Value(DateTime.now()),
            ),
          ) ==
      1;

  /// Every child conversation of [workspaceId], oldest first.
  Future<List<ConversationsTableData>> listChildren(String workspaceId) =>
      (select(conversationsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.parentConversationId.isNotNull(),
            )
            ..orderBy([
              (t) => OrderingTerm.asc(t.createdAt),
              (t) => OrderingTerm.asc(t.id),
            ]))
          .get();

  /// Marks every `running` child of [workspaceId] `idle`. Returns how many
  /// changed.
  Future<int> settleRunningChildren(String workspaceId) =>
      (update(conversationsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.subAgentState.equals('running'),
          ))
          .write(
            ConversationsTableCompanion(
              subAgentState: const Value('idle'),
              updatedAt: Value(DateTime.now()),
            ),
          );

  /// Sets the status of every conversation of [ids] and stamps (or clears)
  /// its archive time and its space mark ([withSpace]: the space's archive
  /// took it, which is what the space's restore reopens); on reopen a
  /// `running` or `queued` child becomes `idle` and the mark goes. A
  /// conversation already archived keeps its time and its mark: an archive
  /// that is retried or repeated (a space's, a person's) does not move
  /// either, so a tree a person archived stays theirs.
  Future<void> setTreeStatus(
    List<String> ids, {
    required bool archived,
    required bool withSpace,
  }) async {
    if (ids.isEmpty) {
      return;
    }
    final now = DateTime.now();
    await (update(conversationsTable)..where(
          (t) =>
              t.id.isIn(ids) &
              (archived
                  ? t.status.equals('archived').not()
                  : const Constant(true)),
        ))
        .write(
          ConversationsTableCompanion(
            status: Value(archived ? 'archived' : 'active'),
            archivedAt: Value(archived ? now : null),
            archivedWithSpace: Value(archived && withSpace),
            updatedAt: Value(now),
          ),
        );
    if (!archived) {
      await (update(conversationsTable)..where(
            (t) =>
                t.id.isIn(ids) &
                t.subAgentState.isIn(const ['running', 'queued']),
          ))
          .write(
            const ConversationsTableCompanion(subAgentState: Value('idle')),
          );
    }
  }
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
