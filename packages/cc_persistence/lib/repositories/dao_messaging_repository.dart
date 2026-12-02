import 'dart:convert';
import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart'
    show NotFoundException, ValidationException;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/ports/embedding_port.dart';
import 'package:cc_domain/core/domain/value_objects/feed_position.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/prompt_history.dart';
import 'package:cc_domain/features/messaging/domain/services/side_channel_render.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_context_history.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_outline_entry.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_token_totals.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/dispatch_reply_hints.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/message_cursor.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/message_lifecycle_states.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/message_page.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_activity.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_kind.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_provisioning_status.dart';
import 'package:cc_harness/context.dart' show TokenEstimator;
import 'package:cc_persistence/database/cross_workspace_queries.dart';
import 'package:cc_persistence/database/daos/conversation_dao.dart';
import 'package:cc_persistence/database/daos/messaging_dao.dart';
import 'package:cc_persistence/database/daos/run_transcript_dao.dart';
import 'package:cc_persistence/database/tables/checks/stored_values_spaces.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/mappers/messaging_mapper.dart';
import 'package:cc_persistence/repositories/distinct_rows.dart';
import 'package:drift/drift.dart' as drift;
import 'package:uuid/uuid.dart';

/// Drift DAO-backed implementation of [MessagingRepository].
///
/// Holds the [WorkspaceDatabaseManager] and resolves
/// `_dbs.of(workspaceId).messagingDao` per call: spaces, conversations,
/// participants and messages all live in the workspace's own database file, so
/// the workspace id picks the file before any SQL runs. [watchSpaces] is the
/// one read that spans files.
class DaoMessagingRepository implements MessagingRepository {
  /// Creates a [DaoMessagingRepository] over the per-workspace databases.
  DaoMessagingRepository(this._dbs) : _cross = CrossWorkspaceQueries(_dbs);

  final WorkspaceDatabaseManager _dbs;
  final CrossWorkspaceQueries _cross;
  final MessagingMapper _mapper = const MessagingMapper();
  final _uuid = const Uuid();

  MessagingDao _dao(String workspaceId) => _dbs.of(workspaceId).messagingDao;
  RunTranscriptDao _transcripts(String workspaceId) =>
      _dbs.of(workspaceId).runTranscriptDao;
  ConversationDao _conversations(String workspaceId) =>
      _dbs.of(workspaceId).conversationDao;

  /// Suppresses value-identical re-emissions of a drift watch. Shared with
  /// the other hot list watches — see `distinct_rows.dart` for why.
  Stream<List<T>> _distinctRows<T>(Stream<List<T>> source) =>
      distinctRows(source);

  /// Domain equality for a message list.
  ///
  /// Drift re-emits a watch when any column of the table changes, including
  /// the meter counters. Those counters are not on [Message], so a tool-only
  /// flush that leaves the list projection alone would still rebuild the
  /// feed if the row objects were compared. Comparing the domain rows drops
  /// that emission before it is encoded onto the socket.
  bool _sameMessages(List<Message> a, List<Message> b) {
    if (identical(a, b)) {
      return true;
    }
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }

  /// Newest-activity-first, the order the space list is displayed in. Applied
  /// to the merged cross-workspace list, which concatenation would otherwise
  /// leave interleaved by workspace.
  static int _newestFirst(SpacesTableData a, SpacesTableData b) =>
      b.updatedAt.compareTo(a.updatedAt);

  /// CROSS-WORKSPACE BY DESIGN: the dashboard's all-spaces view, which is
  /// defined over every workspace. Workspace-scoped surfaces use
  /// [watchSpacesByWorkspace].
  @override
  Stream<List<Space>> watchSpaces() => _cross
      .mergeStreams((db) => db.messagingDao.watchSpaces(), sort: _newestFirst)
      .map(_mapper.spacesToDomain);

  @override
  Stream<List<SpaceParticipant>> watchParticipants(
    String workspaceId,
    String spaceId,
  ) => _dao(
    workspaceId,
  ).watchParticipants(spaceId).map(_mapper.participantsFromTuples);

  @override
  Stream<List<Space>> watchSpacesByWorkspace(String workspaceId) => _dao(
    workspaceId,
  ).watchSpacesByWorkspace(workspaceId).map(_mapper.spacesToDomain);

  @override
  Stream<List<Message>> watchMessages(
    String workspaceId,
    String spaceId,
    String conversationId,
  ) => _distinctRows(
    _dao(workspaceId).watchMessages(conversationId),
  ).map(_mapper.listedMessagesToDomain).distinct(_sameMessages);

  @override
  Stream<({List<Message> messages, bool hasMore})> watchMessagesWindow(
    String workspaceId,
    String spaceId,
    String conversationId, {
    required int limit,
  }) =>
      _distinctRows(
            _dao(workspaceId).watchMessagesWindow(conversationId, limit: limit),
          )
          .map((rows) {
            final hasMore = rows.length > limit;
            // Rows are ascending (oldest-first); the extra hasMore row is the
            // oldest, so trim from the front to keep the newest `limit`.
            final windowRows = hasMore
                ? rows.sublist(rows.length - limit)
                : rows;
            return (
              messages: _mapper.listedMessagesToDomain(windowRows),
              hasMore: hasMore,
            );
          })
          .distinct(
            (a, b) =>
                a.hasMore == b.hasMore && _sameMessages(a.messages, b.messages),
          );

  /// The anchor is resolved once, before any row streams: a missing,
  /// reverted or foreign anchor fails the subscription with a
  /// [NotFoundException], and a live one pins the keyset the watch runs on.
  @override
  Stream<({List<Message> messages, bool hasOlder, bool hasNewer})>
  watchMessagesRange(
    String workspaceId,
    String spaceId,
    String conversationId, {
    required String anchorId,
    required int before,
    required int after,
  }) async* {
    if (before < 0 || after < 0) {
      throw ArgumentError('before and after must not be negative');
    }
    final dao = _dao(workspaceId);
    final anchor = await dao.messagePosition(spaceId, conversationId, anchorId);
    if (anchor == null) {
      throw const NotFoundException('Message not found in this conversation');
    }
    yield* dao
        .watchMessagesRange(
          spaceId,
          conversationId,
          anchor: anchor,
          before: before,
          after: after,
        )
        .distinct(
          (a, b) =>
              a.hasOlder == b.hasOlder &&
              a.hasNewer == b.hasNewer &&
              _sameRows(a.rows, b.rows),
        )
        .map(
          (range) => (
            messages: _mapper.listedMessagesToDomain(range.rows),
            hasOlder: range.hasOlder,
            hasNewer: range.hasNewer,
          ),
        )
        .distinct(
          (a, b) =>
              a.hasOlder == b.hasOlder &&
              a.hasNewer == b.hasNewer &&
              _sameMessages(a.messages, b.messages),
        );
  }

  static bool _sameRows(List<ListedMessageRow> a, List<ListedMessageRow> b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  Future<List<ConversationOutlineEntry>> getConversationOutline(
    String workspaceId,
    String spaceId,
    String conversationId,
  ) async => [
    for (final row in await _dao(
      workspaceId,
    ).conversationOutline(spaceId, conversationId))
      ConversationOutlineEntry(
        id: row.id,
        createdAt: row.createdAt,
        senderId: row.senderId,
        senderType: SenderType.fromWire(row.senderType),
        messageType: MessageType.fromWire(row.messageType),
        contentChars: row.contentChars,
        segmentCount: row.segmentCount,
        steerState: SteeringState.tryFromWire(row.steerState),
        answered: row.answered,
        revision: row.revision,
      ),
  ];

  /// The size of a conversation's live region, computed in SQL. NOT part of
  /// [MessagingRepository] — like [watchSpaceActivity] it is a server-only
  /// read-model projection, reached over `messaging.watchConversationTokens`
  /// and consumed through `MessagingSummariesPort`.
  ///
  /// The per-message counts are stored columns
  /// (`content_chars`, `transcript_chars`), not `LENGTH(content)` and not a
  /// parse of each transcript. Token estimates still round per message.
  ///
  /// The newest provider-reported context reading rides along: it is the
  /// number the meter prefers, and the estimate is its fallback.
  Stream<ConversationTokenTotals> watchConversationTokens(
    String workspaceId,
    String spaceId,
    String conversationId,
  ) {
    const estimator = TokenEstimator.instance;
    final dao = _dao(workspaceId);
    return dao
        .watchConversationCharCounts(conversationId)
        .asyncMap((rows) async {
          var tokens = 0;
          var chars = 0;
          for (final row in rows) {
            // Mirrors `ConversationTokenEstimate.estimateMessage`: an agent turn is
            // measured by its transcript (the answer text is a fraction of what the
            // turn actually carries), everything else by its content.
            final counted =
                row.messageType == 'agent_turn' && row.transcriptChars > 0
                ? row.transcriptChars
                : row.contentChars;
            tokens += estimator.estimateChars(counted);
            chars += row.contentChars;
          }
          final reading = await dao.latestContextReading(conversationId);
          return ConversationTokenTotals(
            tokens: tokens,
            chars: chars,
            reportedContextTokens: reading?.tokens,
            reportedWindowTokens: reading?.window,
          );
        })
        // The subscription re-runs on ANY write to `conversation_messages`,
        // including ones that move neither number (a reaction, a read cursor, a
        // message in a sibling conversation). Two ints have value equality, so
        // this drops every emission that would have rebuilt the meter for a
        // reading it was already showing.
        .distinct();
  }

  /// How many of the caller's recent text rows [watchUserPromptHistory] reads.
  ///
  /// Collapse drops empties, compacted rows and consecutive duplicates, so
  /// the list the composer walks is at most this long — and a long thread
  /// never ships its history to answer an up-arrow.
  static const promptHistoryRowLimit = 64;

  /// The caller's recent plain-text prompts, oldest first.
  ///
  /// NOT part of [MessagingRepository]. Server-only projection behind
  /// `messaging.watchUserPromptHistory`: the composer recalls what this user
  /// typed, and reading the conversation to find those rows re-sent every
  /// message on every write.
  Stream<List<String>> watchUserPromptHistory(
    String workspaceId,
    String spaceId,
    String conversationId,
    String userId,
  ) => distinctRows(
    _dao(workspaceId)
        .watchRecentUserTexts(
          conversationId,
          userId,
          limit: promptHistoryRowLimit,
        )
        .map((rows) => collapsePromptHistory(rows.reversed)),
  );

  /// Per-space activity signals for [workspaceId], read from the stored
  /// per-conversation activity rows. NOT part of [MessagingRepository]:
  /// server-only projection behind `messaging.watchSpaceActivity`.
  ///
  /// The DAO emits one row per conversation; we fold those into one
  /// [SpaceActivity] per space so the wire stays one list the sidebar already
  /// knows, while still carrying which conversation has the unseen agent
  /// message (the unread dot belongs on that row, not on the parent space).
  Stream<List<SpaceActivity>> watchSpaceActivity(String workspaceId) =>
      _distinctRows(
        _dao(
          workspaceId,
        ).watchSpaceActivity(workspaceId).map(_foldSpaceActivity),
      );

  /// Folds per-conversation rows into one [SpaceActivity] per space:
  /// space-level maxima/sums plus the conversation → newest agent message
  /// map the sidebar uses to place the unread dot.
  static List<SpaceActivity> _foldSpaceActivity(
    List<
      ({
        String spaceId,
        String conversationId,
        DateTime lastMessageAt,
        FeedPosition? lastAgentMessage,
        int openQuestionCount,
      })
    >
    rows,
  ) {
    final bySpace = <String, _SpaceActivityAcc>{};
    for (final row in rows) {
      final acc = bySpace.putIfAbsent(row.spaceId, _SpaceActivityAcc.new);
      acc.openQuestionCount += row.openQuestionCount;
      if (row.openQuestionCount > 0) {
        acc.conversationsNeedingInput.add(row.conversationId);
      }
      final lastAt = acc.lastMessageAt;
      if (lastAt == null || row.lastMessageAt.isAfter(lastAt)) {
        acc.lastMessageAt = row.lastMessageAt;
      }
      final agent = row.lastAgentMessage;
      if (agent != null) {
        acc.lastAgentMessageByConversation[row.conversationId] = agent;
      }
    }
    return [
      for (final e in bySpace.entries)
        SpaceActivity(
          spaceId: e.key,
          lastMessageAt: e.value.lastMessageAt,
          lastAgentMessageByConversation: Map.unmodifiable(
            e.value.lastAgentMessageByConversation,
          ),
          openQuestionCount: e.value.openQuestionCount,
          conversationsNeedingInput: Set.unmodifiable(
            e.value.conversationsNeedingInput,
          ),
        ),
    ];
  }

  /// A one-shot read of a single message, with its transcript as
  /// `metadata['segments']` when it has one.
  @override
  Future<Message?> getMessageById(String workspaceId, String messageId) async {
    final row = await _dao(workspaceId).getMessageById(messageId);
    if (row == null) {
      return null;
    }
    final segments = await _transcripts(
      workspaceId,
    ).segmentBodiesForMessages([messageId]);
    return _mapper.messageToDomain(row, segmentBodies: segments[messageId]);
  }

  /// [rows] as domain messages, each carrying its transcript.
  Future<List<Message>> _withTranscripts(
    String workspaceId,
    List<ConversationMessagesTableData> rows,
  ) async => _mapper.messagesToDomain(
    rows,
    segmentBodies: await _transcripts(
      workspaceId,
    ).segmentBodiesForMessages(rows.map((row) => row.id)),
  );

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async {
    final row = await _dao(workspaceId).getSpaceById(spaceId);
    if (row == null) {
      return null;
    }
    return _mapper.spaceToDomain(row);
  }

  @override
  Future<Space> createSpace(
    String workspaceId,
    String name,
    List<String> agentIds, {
    Mode mode = Mode.chat,
    String? pipelineRunId,
    String? createdByUserId,
    SpaceKind kind = SpaceKind.topic,
    List<String>? repoIds,
    Map<String, String>? repoBranches,
    bool isHidden = false,
  }) async {
    final id = _uuid.v4();
    final dao = _dao(workspaceId);
    return dao.transaction(() async {
      await dao.insertSpace(
        SpacesTableCompanion(
          id: drift.Value(id),
          name: drift.Value(name),
          kind: drift.Value(kind.wire),
          // New spaces start provisioning; the background provisioner flips
          // this to `ready` (or `failed`). Spaces with no repos/agents short-
          // circuit to `ready` immediately.
          provisioningStatus: drift.Value(
            SpaceProvisioningStatus.provisioning.toDbValue(),
          ),
          workspaceId: drift.Value(workspaceId),
          pipelineRunId: pipelineRunId != null
              ? drift.Value(pipelineRunId)
              : const drift.Value.absent(),
          // An EXPLICITLY empty selection ("check out nothing") gets its own
          // flag — `space_repos` holding no rows already means "all repos".
          noRepos: drift.Value(repoIds != null && repoIds.isEmpty),
          isHidden: drift.Value(isHidden),
        ),
      );
      // Mode belongs to a conversation, so a space opened in any mode but
      // chat gets its standing conversation now, in that mode: the first
      // message must already run under it. A chat space is seeded none: its
      // standing conversation is minted lazily, in chat, by
      // ConversationDao.ensureStandingConversation on first use. Either way
      // the conversation has its own id (no main-conversation aliasing).
      if (mode != Mode.chat) {
        await _conversations(workspaceId).insertConversation(
          ConversationsTableCompanion(
            id: drift.Value(_uuid.v4()),
            workspaceId: drift.Value(workspaceId),
            spaceId: drift.Value(id),
            title: const drift.Value(''),
            status: const drift.Value('active'),
            mode: drift.Value(mode.toDbValue()),
          ),
        );
      }
      if (createdByUserId != null) {
        await dao.insertParticipant(
          RebacTuplesTableCompanion(
            workspaceId: drift.Value(workspaceId),
            objectType: const drift.Value('space'),
            objectId: drift.Value(id),
            relation: const drift.Value('owner'),
            subjectType: const drift.Value('user'),
            subjectId: drift.Value(createdByUserId),
            subjectRelation: const drift.Value(''),
          ),
        );
      }
      await dao.insertParticipant(
        RebacTuplesTableCompanion(
          workspaceId: drift.Value(workspaceId),
          objectType: const drift.Value('space'),
          objectId: drift.Value(id),
          relation: const drift.Value('editor'),
          subjectType: const drift.Value('workspace'),
          subjectId: drift.Value(workspaceId),
          subjectRelation: const drift.Value('member'),
        ),
      );
      for (final agentId in agentIds) {
        await dao.insertParticipant(
          RebacTuplesTableCompanion(
            workspaceId: drift.Value(workspaceId),
            objectType: const drift.Value('space'),
            objectId: drift.Value(id),
            relation: const drift.Value('participant'),
            subjectType: const drift.Value('agent'),
            subjectId: drift.Value(agentId),
            subjectRelation: const drift.Value(''),
          ),
        );
      }

      // Record the per-space repo selection. Null → no selection (all repos,
      // no rows); empty → "no repos", carried by the `noRepos` flag above.
      if (repoIds != null && repoIds.isNotEmpty) {
        // Isolation chokepoint: a repo id only exists inside its own
        // workspace's database file, so refuse any id not registered here
        // instead of persisting a dangling — or cross-workspace — selection.
        final repoDao = _dbs.of(workspaceId).repoDao;
        for (final repoId in repoIds) {
          if (!await repoDao.exists(repoId)) {
            throw ValidationException(
              'Repo $repoId does not belong to workspace $workspaceId.',
            );
          }
        }
        await _dbs
            .of(workspaceId)
            .spaceRepoDao
            .setReposForSpace(
              workspaceId: workspaceId,
              spaceId: id,
              repoIds: repoIds,
              branches: repoBranches ?? const {},
            );
      }

      final row = await dao.getSpaceById(id);
      if (row == null) {
        throw StateError('Failed to create space');
      }
      return _mapper.spaceToDomain(row);
    });
  }

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) async =>
      await _dao(workspaceId).getSpaceById(spaceId) != null;

  @override
  Future<void> addParticipant(
    String workspaceId,
    String spaceId,
    String principalId, {
    PrincipalType participantType = PrincipalType.agent,
  }) async {
    await _dao(workspaceId).insertParticipant(
      RebacTuplesTableCompanion(
        workspaceId: drift.Value(workspaceId),
        objectType: const drift.Value('space'),
        objectId: drift.Value(spaceId),
        relation: const drift.Value('participant'),
        subjectType: drift.Value(participantType.wireName),
        subjectId: drift.Value(principalId),
        subjectRelation: const drift.Value(''),
      ),
    );
  }

  @override
  Future<List<SpaceParticipant>> getParticipants(
    String workspaceId,
    String spaceId,
  ) async {
    final rows = await _dao(workspaceId).getParticipants(spaceId);
    return _mapper.participantsFromTuples(rows);
  }

  @override
  Future<String> sendMessage({
    required String workspaceId,
    required String spaceId,
    required String content,
    required String senderId,
    required String senderType,
    String? conversationId,
    String messageType = 'text',
    Map<String, dynamic>? metadata,
    String? id,
  }) async {
    // The columns' checks refuse these too, but as a storage failure; a
    // caller passing a client's value gets an input refusal instead.
    if (!SpacesStoredValues.messageType.contains(messageType)) {
      throw ValidationException('Unknown message type "$messageType".');
    }
    if (!SpacesStoredValues.senderType.contains(senderType)) {
      throw ValidationException('Unknown sender type "$senderType".');
    }
    final messageId = id ?? _uuid.v4();
    final dao = _dao(workspaceId);
    // Default to the space's standing conversation (oldest active; minted
    // untitled and uuid-keyed when none exists yet). No main-id aliasing.
    //
    // The workspace MUST be stamped on the minted row: a `conversations` row
    // with a null `workspace_id` is invisible to `ConversationDao.listForSpace`
    // and the sync trigger fires only `WHEN NEW.workspace_id IS NOT NULL`.
    final convId =
        conversationId ??
        await _conversations(workspaceId).ensureStandingConversation(
          workspaceId: workspaceId,
          spaceId: spaceId,
        );
    // ONE transaction for the whole send. These three writes used to
    // auto-commit separately: three fsyncs and three rounds of trigger +
    // watch-subscriber invalidation per message, and an agent streaming
    // replies multiplies it. They are also logically atomic — a message that
    // landed without its space's `updated_at` bump sorts wrong in the
    // sidebar until the next write.
    await dao.transaction(() async {
      // The new message continues the branch the conversation is currently
      // on, and becomes its tip. Reading the leaf INSIDE the transaction is
      // what makes two concurrent sends produce a chain rather than two
      // siblings that both claim to be last.
      final parentId = await dao.currentLeaf(convId);
      await dao.insertMessage(
        ConversationMessagesTableCompanion(
          id: drift.Value(messageId),
          spaceId: drift.Value(spaceId),
          conversationId: drift.Value(convId),
          senderId: drift.Value(senderId),
          senderType: drift.Value(senderType),
          content: drift.Value(content),
          messageType: drift.Value(messageType),
          metadata: drift.Value(metadata != null ? jsonEncode(metadata) : null),
          parentMessageId: drift.Value(parentId),
        ),
      );
      await dao.setLeaf(convId, messageId);
      await dao.updateSpaceUpdatedAt(spaceId, DateTime.now());
    });
    return messageId;
  }

  @override
  Future<String> insertSteeringMessage({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String content,
    required String senderId,
    required Map<String, dynamic> metadata,
    String? id,
  }) async {
    final messageId = id ?? _uuid.v4();
    final dao = _dao(workspaceId);
    // Deliberately NOT the sendMessage shape: no setLeaf (a steering row
    // annotates the running turn; it must not become the branch tip) and no
    // space updated_at bump (queue chatter must not reorder the sidebar).
    // Hanging the row off the CURRENT leaf keeps it inside the branch it was
    // written in for tree inspection, without anything ever pointing to it.
    final parentId = await dao.currentLeaf(conversationId);
    await dao.insertMessage(
      ConversationMessagesTableCompanion(
        id: drift.Value(messageId),
        spaceId: drift.Value(spaceId),
        conversationId: drift.Value(conversationId),
        senderId: drift.Value(senderId),
        senderType: const drift.Value('user'),
        content: drift.Value(content),
        messageType: const drift.Value('steering'),
        metadata: drift.Value(jsonEncode(metadata)),
        parentMessageId: drift.Value(parentId),
      ),
    );
    return messageId;
  }

  @override
  Future<void> deleteSteeringMessage(
    String workspaceId,
    String messageId,
  ) async {
    await _dao(workspaceId).deleteMessageById(messageId);
  }

  @override
  Future<void> updateMessage(
    String workspaceId,
    String messageId, {
    String? content,
    Map<String, dynamic>? metadata,
    // Rewrites the message's TYPE (snake_case wire value) — used by the
    // steering queue's run-end conversion (steering → text). Null leaves it.
    String? messageType,
    // Dedup happens at the RPC dispatcher's write ledger before this handler
    // runs (PRD 19 §3); the DAO write itself needs no key.
    String? idempotencyKey,
  }) => _dao(workspaceId).updateMessage(
    messageId,
    content: content,
    metadata: metadata,
    messageType: messageType,
  );

  /// One flush of a streaming agent turn: see
  /// [MessagingDao.flushStreamingTurn].
  ///
  /// [changedSegments] holds only the segments that are new or changed since
  /// the previous flush (position → encoded segment), and only those rows are
  /// written. [writeMetadata] is false when the visible state of the turn did
  /// not change: the meter's counts are still written, but not the metadata
  /// the message list shows, so a tool-only flush does not rebuild the chat.
  Future<void> flushStreamingMessage(
    String workspaceId,
    String messageId, {
    String? content,
    required Map<String, dynamic> metadata,
    required Map<int, Map<String, dynamic>> changedSegments,
    required int segmentCount,
    required bool writeMetadata,
  }) => _dao(workspaceId).flushStreamingTurn(
    messageId,
    content: content,
    metadata: metadata,
    writeMetadata: writeMetadata,
    changedSegments: {
      for (final MapEntry(:key, :value) in changedSegments.entries)
        key: jsonEncode(value),
    },
    segmentCount: segmentCount,
  );

  /// Idempotently resolves (minting when absent) the space's standing
  /// conversation id — exposed for callers that key a stream before their
  /// first message exists.
  Future<String> ensureStandingConversation(
    String workspaceId,
    String spaceId,
  ) => _conversations(
    workspaceId,
  ).ensureStandingConversation(workspaceId: workspaceId, spaceId: spaceId);

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
  }) async {
    final convId =
        conversationId ??
        await _conversations(workspaceId).ensureStandingConversation(
          workspaceId: workspaceId,
          spaceId: spaceId,
        );
    return _withTranscripts(
      workspaceId,
      await _dao(workspaceId).getMessages(convId),
    );
  }

  /// [DispatchReplyHints] for a send, without reading message bodies.
  ///
  /// [conversationId] defaults to the space's standing conversation, same as
  /// [getMessages]. The previous message is the second-newest live row.
  Future<DispatchReplyHints> dispatchReplyHints({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
  }) async {
    final convId =
        conversationId ??
        await _conversations(workspaceId).ensureStandingConversation(
          workspaceId: workspaceId,
          spaceId: spaceId,
        );
    final dao = _dao(workspaceId);
    final kinds = await dao.recentLiveMessageKinds(convId);
    final previous = kinds.length >= 2 ? kinds[1] : null;
    final pending =
        previous != null &&
        previous.messageType == 'plan' &&
        (previous.planStatus == null || previous.planStatus == 'pending');
    return DispatchReplyHints(
      previousIsPendingPlan: pending,
      lastAgentSenderId: await dao.latestAgentSenderId(convId),
    );
  }

  /// The plan a refinement should update: the newest still-pending plan, or
  /// the newest plan of any status when none are pending.
  ///
  /// Scoped to [conversationId], or the standing conversation when it is
  /// null, matching [getMessages]. A reply to a plan in a side conversation
  /// must refine THAT plan, not whatever the standing one last held. One plan
  /// row is loaded, not the conversation.
  Future<Message?> latestPlanMessage({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
  }) async {
    final convId =
        conversationId ??
        await _conversations(workspaceId).ensureStandingConversation(
          workspaceId: workspaceId,
          spaceId: spaceId,
        );
    final dao = _dao(workspaceId);
    final id =
        await dao.latestPlanMessageId(convId, pendingOnly: true) ??
        await dao.latestPlanMessageId(convId);
    if (id == null) {
      return null;
    }
    return getMessageById(workspaceId, id);
  }

  /// History for an agent dispatch, without older transcript blobs.
  ///
  /// [characterBudget] is the verbatim window in Dart `content.length`, the
  /// same check the prompt builder uses. Pages of [pageSize] walk back from
  /// the newest live row until that budget is crossed. Summaries are a
  /// separate read so a compacted span still stands in for the history the
  /// tail no longer includes. The last agent turn is loaded on its own,
  /// because the run digest needs that one transcript.
  Future<ConversationContextHistory> dispatchContextHistory({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    required int characterBudget,
    int pageSize = 48,
  }) async {
    final convId =
        conversationId ??
        await _conversations(workspaceId).ensureStandingConversation(
          workspaceId: workspaceId,
          spaceId: spaceId,
        );
    final dao = _dao(workspaceId);
    final summaries = _mapper.messagesToDomain(
      await dao.contextSummaries(convId),
    );
    final newestFirst = <Message>[];
    var counted = 0;
    var filled = false;
    int? beforeSeconds;
    int? beforeRowid;
    while (!filled) {
      final page = await dao.contextTailPage(
        convId,
        limit: pageSize,
        beforeCreatedAtSeconds: beforeSeconds,
        beforeRowid: beforeRowid,
      );
      if (page.isEmpty) {
        break;
      }
      for (final row in page) {
        final message = _mapper.messageToDomain(row.data);
        newestFirst.add(message);
        if (!messageCountsTowardContextBudget(message)) {
          continue;
        }
        counted += message.content.length;
        if (counted > characterBudget) {
          filled = true;
          break;
        }
      }
      if (page.length < pageSize) {
        break;
      }
      final oldest = page.last;
      beforeSeconds = oldest.data.createdAt.millisecondsSinceEpoch ~/ 1000;
      beforeRowid = oldest.rowid;
    }
    final turnId = await dao.latestContextAgentTurnId(convId);
    final lastAgentTurn = turnId == null
        ? null
        : await getMessageById(workspaceId, turnId);
    return ConversationContextHistory(
      messages: newestFirst.reversed.toList(growable: false),
      summaries: summaries,
      lastAgentTurn: lastAgentTurn,
    );
  }

  /// Queued steering cards, oldest delivery order first.
  ///
  /// Does not read other message types. [spaceId] is bound in SQL so a
  /// conversation id from another space cannot leak into this one.
  Future<List<Message>> queuedSteeringMessages({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
  }) async {
    final rows = await _dao(
      workspaceId,
    ).queuedSteeringMessages(conversationId, spaceId);
    final queued = _mapper.messagesToDomain(rows)
      ..sort((a, b) => a.steerOrder.compareTo(b.steerOrder));
    return queued;
  }

  /// See [MessagingDao.heldSteeringMessages]: the workspace's held steering
  /// cards, every conversation.
  Future<List<Message>> heldSteeringMessages(String workspaceId) async =>
      _mapper.messagesToDomain(await _dao(workspaceId).heldSteeringMessages());

  /// See [MessagingDao.openSteeringMessagesOf]: the queued and held
  /// steering cards [senderId] wrote in [workspaceId].
  Future<List<Message>> openSteeringMessagesOf(
    String workspaceId,
    String senderId,
  ) async => _mapper.messagesToDomain(
    await _dao(workspaceId).openSteeringMessagesOf(senderId),
  );

  /// See [MessagingDao.openLimitParkRows]: the workspace's usage-limit park
  /// rows with no outcome yet.
  Future<List<Message>> openLimitParkRows(String workspaceId) async =>
      _mapper.messagesToDomain(await _dao(workspaceId).openLimitParkRows());

  /// See [MessagingDao.patchSteering]: a conditional merge onto the card's
  /// current metadata, applied only while it is in [fromState].
  Future<bool> patchSteering(
    String workspaceId,
    String messageId, {
    required String fromState,
    required Map<String, dynamic> patch,
    String? content,
    String? messageType,
  }) => _dao(workspaceId).patchSteering(
    messageId,
    fromState: fromState,
    patch: patch,
    content: content,
    messageType: messageType,
  );

  /// Text of the oldest live human message, for conversation titling.
  ///
  /// Null [conversationId] resolves the space's standing conversation, same
  /// as [getMessages]. The read is one row of `content`.
  Future<String?> firstHumanContent({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
  }) async {
    if (spaceId.isEmpty) {
      return null;
    }
    final convId =
        conversationId ??
        await _conversations(workspaceId).ensureStandingConversation(
          workspaceId: workspaceId,
          spaceId: spaceId,
        );
    final content = await _dao(workspaceId).firstHumanContent(convId);
    final trimmed = content?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }
    return trimmed;
  }

  /// Newest live message text from [agentId] in [conversationId].
  ///
  /// One row of `content`. Null when that agent has not spoken.
  Future<String?> latestAgentContent({
    required String workspaceId,
    required String conversationId,
    required String agentId,
  }) => _dao(workspaceId).latestAgentContent(conversationId, agentId);

  /// Messages a side-channel prompt would render, newest window only.
  ///
  /// Pages of [pageSize] walk back from the newest live row until
  /// [sideChannelLine] crosses [maxChars]. The crossing row is included so
  /// the renderer still emits its omission marker. An agent turn with empty
  /// content is loaded in full (its transcript is the body); every other row
  /// keeps no transcript, so older turns' segments are not read.
  Future<List<Message>> sideChannelMessages({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    required int maxChars,
    int pageSize = 32,
  }) async {
    final convId =
        conversationId ??
        await _conversations(workspaceId).ensureStandingConversation(
          workspaceId: workspaceId,
          spaceId: spaceId,
        );
    final dao = _dao(workspaceId);
    final newestFirst = <Message>[];
    var counted = 0;
    int? beforeSeconds;
    int? beforeRowid;
    while (true) {
      final page = await dao.sideChannelTailPage(
        convId,
        limit: pageSize,
        beforeCreatedAtSeconds: beforeSeconds,
        beforeRowid: beforeRowid,
      );
      if (page.isEmpty) {
        break;
      }
      final litePage = [
        for (final row in page) _mapper.messageToDomain(row.data),
      ];
      final upgradeIds = <String>[
        for (final message in litePage)
          if (message.isAgentTurn && message.content.trim().isEmpty) message.id,
      ];
      final transcripts = upgradeIds.isEmpty
          ? const <String, List<String>>{}
          : await _transcripts(
              workspaceId,
            ).segmentBodiesForMessages(upgradeIds);
      final fullById = {
        for (final row in page)
          if (transcripts[row.data.id] case final bodies?)
            row.data.id: _mapper.messageToDomain(
              row.data,
              segmentBodies: bodies,
            ),
      };
      var crossed = false;
      for (final lite in litePage) {
        final message = fullById[lite.id] ?? lite;
        newestFirst.add(message);
        final line = sideChannelLine(message);
        if (line == null) {
          continue;
        }
        if (counted + line.length > maxChars) {
          crossed = true;
          break;
        }
        counted += line.length;
      }
      if (crossed || page.length < pageSize) {
        break;
      }
      final oldest = page.last;
      beforeSeconds = oldest.data.createdAt.millisecondsSinceEpoch ~/ 1000;
      beforeRowid = oldest.rowid;
    }
    return newestFirst.reversed.toList(growable: false);
  }

  @override
  Future<List<Message>> getSpaceMessages(
    String workspaceId,
    String spaceId,
  ) async {
    return _withTranscripts(
      workspaceId,
      await _dao(workspaceId).getMessagesForSpace(spaceId),
    );
  }

  @override
  Stream<List<Message>> watchSpaceMessages(
    String workspaceId,
    String spaceId,
  ) => _distinctRows(
    _dao(workspaceId).watchMessagesForSpace(spaceId),
  ).map(_mapper.listedMessagesToDomain).distinct(_sameMessages);

  @override
  Future<List<Message>> searchInSpace(
    String workspaceId,
    String spaceId,
    String query, {
    int limit = 50,
  }) async {
    final rows = await _dao(
      workspaceId,
    ).searchInSpace(spaceId, query, limit: limit);
    return _mapper.listedMessagesToDomain(rows);
  }

  /// Max extra messages pulled to back the page up to a user-message boundary,
  /// so a loaded page never begins mid-exchange (the assistant-boundary
  /// backfill, capped to avoid loading a whole runaway turn).
  static const int _backfillCap = 20;

  @override
  Future<MessagePage> getMessagePage(
    String workspaceId,
    String spaceId,
    String conversationId, {
    int limit = defaultMessagePageSize,
    String? cursor,
  }) async {
    final dao = _dao(workspaceId);
    final decoded = MessageCursor.decode(cursor);
    // Fetch one extra to detect whether older history remains.
    final rows = await dao.getMessagePageRows(
      spaceId,
      conversationId,
      limit: limit + 1,
      beforeCreatedAtSeconds: decoded == null
          ? null
          : decoded.createdAtMs ~/ 1000,
      beforeRowid: decoded?.rowid,
    );

    var hasMore = rows.length > limit;
    var page = hasMore ? rows.sublist(0, limit) : rows;

    // Backfill: if the oldest row in the page is an agent message, pull older
    // rows until we reach a user message (turn start) or the cap.
    if (hasMore &&
        page.isNotEmpty &&
        page.last.listed.data.senderType != 'user') {
      final oldest = page.last;
      final extra = await dao.getMessagePageRows(
        spaceId,
        conversationId,
        limit: _backfillCap + 1,
        beforeCreatedAtSeconds:
            oldest.listed.data.createdAt.millisecondsSinceEpoch ~/ 1000,
        beforeRowid: oldest.rowid,
      );
      final taken = <({ListedMessageRow listed, int rowid})>[];
      for (final r in extra.take(_backfillCap)) {
        taken.add(r);
        if (r.listed.data.senderType == 'user') {
          break;
        }
      }
      page = [...page, ...taken];
      // hasMore reflects whether anything remains before the backfilled tail.
      hasMore = extra.length > taken.length;
    }

    String? nextCursor;
    if (hasMore && page.isNotEmpty) {
      final boundary = page.last;
      nextCursor = MessageCursor(
        createdAtMs: boundary.listed.data.createdAt.millisecondsSinceEpoch,
        rowid: boundary.rowid,
      ).encode();
    }

    // Rows are newest-first; reverse for oldest-first display.
    final messages = page.reversed
        .map((r) => _mapper.listedMessageToDomain(r.listed))
        .toList(growable: false);
    return MessagePage(
      messages: messages,
      hasMore: hasMore,
      nextCursor: nextCursor,
    );
  }

  @override
  Future<void> markCompacted(String workspaceId, List<String> ids) =>
      _dao(workspaceId).markCompacted(ids);

  @override
  Future<List<String>> revertConversationTo(
    String workspaceId,
    String spaceId,
    String messageId, {
    bool inclusive = false,
  }) async {
    final dao = _dao(workspaceId);
    // ONE transaction: reading the live tail, hiding it and moving the
    // branch tip used to auto-commit separately, so a message landing in
    // between was hidden without being read, or took the reverted tail as
    // its parent.
    return dao.transaction(() async {
      // Resolve the space's standing conversation — no main-id aliasing.
      final convId = await _conversations(
        workspaceId,
      ).ensureStandingConversation(workspaceId: workspaceId, spaceId: spaceId);
      final live = await dao.liveMessageIds(convId);
      final targetIndex = live.indexOf(messageId);
      if (targetIndex < 0) {
        return const <String>[];
      }
      final from = inclusive ? targetIndex : targetIndex + 1;
      final toRevert = live.sublist(from);
      if (toRevert.isEmpty) {
        return const <String>[];
      }
      await dao.revertMessages(toRevert, DateTime.now().millisecondsSinceEpoch);
      // The branch tip moves with the revert. Without this the next message
      // would still take the reverted tail as its parent, so the tree would
      // record a lineage the conversation no longer shows — and `/tree` would
      // draw a branch nobody made.
      await dao.setLeaf(
        convId,
        inclusive
            ? (targetIndex > 0 ? live[targetIndex - 1] : null)
            : messageId,
      );
      return toRevert;
    });
  }

  @override
  Future<List<String>> unrevertConversation(
    String workspaceId,
    String spaceId,
  ) async {
    final dao = _dao(workspaceId);
    // The batch lookup is space-scoped by design (messages carry space_id).
    final batch = await dao.getLatestRevertedBatch(spaceId);
    if (batch.isEmpty) {
      return const [];
    }
    await dao.unrevertMessages(batch);
    return batch;
  }

  @override
  Future<ConversationTree> conversationTree({
    required String workspaceId,
    required String conversationId,
  }) async {
    final dao = _dao(workspaceId);
    // Projected: the navigator needs lineage, sender, time and a preview, so
    // neither transcripts nor embeddings leave the disk.
    final rows = await dao.treeNodes(conversationId);
    final leaf = await dao.currentLeaf(conversationId);

    final childCounts = <String, int>{};
    final hasChild = <String>{};
    for (final row in rows) {
      final parent = row.parentMessageId;
      if (parent != null) {
        childCounts[parent] = (childCounts[parent] ?? 0) + 1;
        hasChild.add(parent);
      }
    }
    final onBranch = <String>{};
    if (leaf != null) {
      onBranch.addAll(await dao.branchIds(conversationId, leaf));
    }
    // A leaf is a message nothing continues from. Counting them is how many
    // distinct paths the conversation holds, which is the one number a
    // navigator needs before it decides whether to appear at all.
    final leaves = rows.where((r) => !hasChild.contains(r.id)).length;

    return ConversationTree(
      nodes: [
        for (final row in rows)
          ConversationTreeNode(
            messageId: row.id,
            parentMessageId: row.parentMessageId,
            senderType: row.senderType,
            senderId: row.senderId,
            preview: _previewOf(row.contentHead),
            createdAt: row.createdAt,
            onCurrentBranch: onBranch.contains(row.id),
            childCount: childCounts[row.id] ?? 0,
          ),
      ],
      leafMessageId: leaf,
      branchCount: leaves,
    );
  }

  @override
  Future<void> branchConversationAt({
    required String workspaceId,
    required String conversationId,
    required String messageId,
  }) => _dao(workspaceId).setLeaf(conversationId, messageId);

  @override
  Future<String> forkConversation({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    String? messageId,
    String? title,
  }) async {
    final dao = _dao(workspaceId);
    final tip = messageId ?? await dao.currentLeaf(conversationId);
    final path = tip == null
        ? const <ConversationMessagesTableData>[]
        : await dao.branchFrom(conversationId, tip);

    final forkId = _uuid.v4();
    await dao.transaction(() async {
      final source = await _conversations(
        workspaceId,
      ).getById(workspaceId, conversationId);
      await _conversations(workspaceId).insertConversation(
        ConversationsTableCompanion(
          id: drift.Value(forkId),
          workspaceId: drift.Value(workspaceId),
          spaceId: drift.Value(spaceId),
          title: drift.Value(title ?? ''),
          status: const drift.Value('active'),
          // The fork works under what it was forked from: taking a review
          // somewhere else does not make it writable.
          mode: source == null
              ? const drift.Value.absent()
              : drift.Value(source.mode),
        ),
      );
      // Copied with FRESH ids: sharing rows would make the fork show the
      // original's later messages, which is the one thing a fork must not do.
      String? parent;
      for (final row in path) {
        final copyId = _uuid.v4();
        await dao.insertMessage(
          ConversationMessagesTableCompanion(
            id: drift.Value(copyId),
            spaceId: drift.Value(spaceId),
            conversationId: drift.Value(forkId),
            senderId: drift.Value(row.senderId),
            senderType: drift.Value(row.senderType),
            content: drift.Value(row.content),
            messageType: drift.Value(row.messageType),
            metadata: drift.Value(_withPromotedKeys(row)),
            parentMessageId: drift.Value(parent),
            createdAt: drift.Value(row.createdAt),
          ),
        );
        await _transcripts(workspaceId).copyMessageTranscript(row.id, copyId);
        parent = copyId;
      }
      await dao.setLeaf(forkId, parent);
    });
    return forkId;
  }

  /// [row]'s metadata JSON with its promoted columns folded back in, so a
  /// copied row stores them the way `insertMessage` lifts them out.
  String? _withPromotedKeys(ConversationMessagesTableData row) {
    if (!row.answered && row.planStatus == null && row.steerState == null) {
      return row.metadata;
    }
    final metadata = _mapper.messageToDomain(row).metadata;
    return metadata == null ? null : jsonEncode(metadata);
  }

  /// A one-line preview for the tree navigator.
  static String _previewOf(String content, {int max = 80}) {
    final flat = content.replaceAll(RegExp(r'\s+'), ' ').trim();
    return flat.length > max ? '${flat.substring(0, max)}…' : flat;
  }

  @override
  Future<void> deleteSpace(String workspaceId, String spaceId) =>
      _dao(workspaceId).deleteSpaceCascade(spaceId);

  @override
  Future<void> archiveSpace(String workspaceId, String spaceId) =>
      _dao(workspaceId).setSpaceArchived(spaceId, DateTime.now());

  @override
  Future<void> unarchiveSpace(String workspaceId, String spaceId) =>
      _dao(workspaceId).setSpaceArchived(spaceId, null);

  /// Marks whether [spaceId] in [workspaceId] is hidden from user-facing
  /// space lists and navigation.
  Future<void> setSpaceHidden(
    String workspaceId,
    String spaceId,
    bool isHidden,
  ) => _dao(workspaceId).setSpaceHidden(spaceId, isHidden);

  @override
  Future<void> updateSpaceName(
    String workspaceId,
    String spaceId,
    String name,
  ) => _dao(workspaceId).updateSpaceName(spaceId, name);

  @override
  Future<List<String>?> spaceRepoSelection(
    String workspaceId,
    String spaceId,
  ) async {
    final db = _dbs.of(workspaceId);
    final row = await db.messagingDao.getSpaceById(spaceId);
    if (row == null || row.noRepos) {
      // Unknown space reads as "no selection"; an explicit none stays
      // distinguishable as the EMPTY list.
      return row == null ? null : const [];
    }
    final ids = await db.spaceRepoDao.repoIdsForSpace(workspaceId, spaceId);
    return ids.isEmpty ? null : ids;
  }

  @override
  Future<Map<String, String>> spaceRepoBranches(
    String workspaceId,
    String spaceId,
  ) => _dbs
      .of(workspaceId)
      .spaceRepoDao
      .repoBranchesForSpace(workspaceId, spaceId);

  @override
  Future<void> setSpaceRepos(
    String workspaceId,
    String spaceId,
    List<String>? repoIds,
  ) async {
    final db = _dbs.of(workspaceId);
    await db.messagingDao.transaction(() async {
      // Same isolation chokepoint as createSpace: a repo id only exists
      // inside its own workspace's file, so a foreign/unknown id is refused
      // before anything is written.
      if (repoIds != null && repoIds.isNotEmpty) {
        for (final repoId in repoIds) {
          if (!await db.repoDao.exists(repoId)) {
            throw ValidationException(
              'Repo $repoId does not belong to workspace $workspaceId.',
            );
          }
        }
      }
      // Clear-then-reinsert keeps one write path for every shape: null → the
      // "all repos" default (no rows, flag off), empty → explicit none (no
      // rows, flag ON), subset → exactly those rows (flag off).
      await db.messagingDao.updateSpaceNoRepos(
        spaceId,
        repoIds != null && repoIds.isEmpty,
      );
      await db.spaceRepoDao.clearReposForSpace(workspaceId, spaceId);
      if (repoIds != null && repoIds.isNotEmpty) {
        await db.spaceRepoDao.setReposForSpace(
          workspaceId: workspaceId,
          spaceId: spaceId,
          repoIds: repoIds,
        );
      }
    });
  }

  @override
  Future<void> clearSpaceMessages(String workspaceId, String spaceId) =>
      _dao(workspaceId).clearSpaceMessages(spaceId);

  @override
  Future<void> removeParticipant(
    String workspaceId,
    String spaceId,
    String principalId,
  ) => _dao(workspaceId).removeParticipant(spaceId, principalId);

  @override
  Future<void> updateMessageEmbedding(
    String workspaceId,
    String messageId,
    Uint8List embedding,
  ) => _dao(workspaceId).updateMessageEmbedding(messageId, embedding);

  @override
  Future<List<EmbeddedMessage>> getMessagesWithEmbedding(
    String workspaceId,
    String spaceId,
  ) async {
    final rows = await _dao(workspaceId).getMessagesWithEmbedding(spaceId);
    return _mapper.embeddedMessagesToDomain(rows);
  }

  /// Embeds the messages of [workspaceId] that have no vector yet with
  /// [embedder], [batchSize] at a time, and returns how many vectors were
  /// stored.
  ///
  /// A message is embedded when it is written, but only while the on-device
  /// model is ready; this covers the ones written without it, and every
  /// message after a schema change dropped the stored vectors. Zero when the
  /// model is not ready. The messages are walked once, oldest first; one that
  /// was edited or embedded by its own writer while its batch was being
  /// embedded is skipped.
  Future<int> backfillEmbeddings(
    String workspaceId,
    EmbeddingPort embedder, {
    int batchSize = 64,
  }) async {
    var stored = 0;
    var position = 0;
    while (embedder.isReady) {
      final pending = await _dao(
        workspaceId,
      ).messagesToEmbed(after: position, limit: batchSize);
      if (pending.isEmpty) {
        break;
      }
      position = pending.last.position;
      final vectors = await embedder.embedAll([
        for (final message in pending) message.content,
      ]);
      stored += await _dao(workspaceId).putBackfilledEmbeddings([
        for (final (i, message) in pending.indexed)
          (
            messageId: message.id,
            content: message.content,
            embedding: Uint8List.view(vectors[i].buffer),
          ),
      ]);
    }
    return stored;
  }
}

/// Mutable fold of one space's per-conversation activity rows.
class _SpaceActivityAcc {
  DateTime? lastMessageAt;
  int openQuestionCount = 0;
  final Set<String> conversationsNeedingInput = {};
  final Map<String, FeedPosition> lastAgentMessageByConversation = {};
}
