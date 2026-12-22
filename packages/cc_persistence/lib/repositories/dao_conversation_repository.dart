import 'dart:convert';

import 'package:cc_domain/cc_domain.dart'
    show
        ChildConversationRefusedException,
        ConcurrencyConflictException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/thread_summary.dart';
import 'package:cc_persistence/database/daos/conversation_dao.dart';
import 'package:cc_persistence/database/utils/storage_errors.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:drift/drift.dart' as drift;
import 'package:uuid/uuid.dart';

/// Drift DAO-backed [ConversationRepository].
///
/// Holds the [WorkspaceDatabaseManager] and resolves
/// `_dbs.of(workspaceId).conversationDao` per call: conversations live in their
/// workspace's own database file, so the workspace id picks the file before any
/// SQL runs.
class DaoConversationRepository
    implements ConversationRepository, SpaceTreeArchive {
  /// Creates a [DaoConversationRepository] over the per-workspace databases.
  DaoConversationRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;
  final _uuid = const Uuid();

  ConversationDao _dao(String workspaceId) =>
      _dbs.of(workspaceId).conversationDao;

  Conversation _toDomain(ConversationsTableData row) => Conversation(
    id: row.id,
    workspaceId: row.workspaceId,
    spaceId: row.spaceId,
    title: row.title,
    status: ConversationStatus.fromWire(row.status),
    mode: Mode.fromDbValue(row.mode),
    anchorMessageId: row.anchorMessageId,
    createdByPrincipalId: row.createdByPrincipalId,
    runSettings: RunSettings.tryOf(
      adapterId: row.adapterId,
      modelId: row.modelId,
      effort: row.effort,
    ),
    instructions: _instructionsOf(row.instructions),
    skills: _skillsOf(row.skillsJson),
    archivedAt: row.archivedAt,
    archivedWithSpace: row.archivedWithSpace,
    parentConversationId: row.parentConversationId,
    spawnDepth: row.spawnDepth,
    subAgentState: SubAgentState.tryParse(row.subAgentState),
    task: row.task,
    readOnly: row.readOnly,
    requestedByUserId: row.requestedByUserId,
    createdByRunId: row.createdByRunId,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  /// Blank stored instructions read as none: the entity refuses them.
  static String? _instructionsOf(String? stored) =>
      stored == null || stored.trim().isEmpty ? null : stored;

  /// The stored skill refs, or null when none were chosen. A malformed array
  /// or a blank ref is skipped rather than failing every conversation read.
  static List<String>? _skillsOf(String? json) {
    if (json == null) {
      return null;
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(json);
    } on FormatException {
      return null;
    }
    if (decoded is! List) {
      return null;
    }
    return [
      for (final ref in decoded)
        if (ref is String && ref.trim().isNotEmpty) ref,
    ];
  }

  @override
  Future<Conversation> ensure({
    required String workspaceId,
    required String spaceId,
  }) async {
    final dao = _dao(workspaceId);
    // The standing conversation mints UNTITLED (resolved by the DAO, so every
    // mint path agrees) — the title model names it from its first human
    // message. Minted only when the space has no active, unanchored
    // conversation at all.
    final id = await dao.ensureStandingConversation(
      workspaceId: workspaceId,
      spaceId: spaceId,
    );
    final row = await dao.getById(workspaceId, id);
    if (row == null) {
      throw StateError('Failed to ensure a conversation for $spaceId');
    }
    return _toDomain(row);
  }

  @override
  Future<Conversation> create({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    required RunSettings? runSettings,
    required String? instructions,
    required List<String>? skills,
    String? anchorMessageId,
    String? createdByPrincipalId,
  }) async {
    if (instructions != null && instructions.trim().isEmpty) {
      throw ArgumentError.value(
        instructions,
        'instructions',
        'must be null or non-empty',
      );
    }
    final dao = _dao(workspaceId);
    final id = _uuid.v4();
    await dao.insertConversation(
      ConversationsTableCompanion(
        id: drift.Value(id),
        workspaceId: drift.Value(workspaceId),
        spaceId: drift.Value(spaceId),
        title: drift.Value(title),
        status: const drift.Value('active'),
        mode: drift.Value(mode.toDbValue()),
        adapterId: drift.Value(runSettings?.adapterId),
        modelId: drift.Value(runSettings?.modelId),
        effort: drift.Value(runSettings?.effort),
        instructions: drift.Value(instructions),
        skillsJson: drift.Value(skills == null ? null : jsonEncode(skills)),
        anchorMessageId: anchorMessageId != null
            ? drift.Value(anchorMessageId)
            : const drift.Value.absent(),
        createdByPrincipalId: createdByPrincipalId != null
            ? drift.Value(createdByPrincipalId)
            : const drift.Value.absent(),
      ),
    );
    final row = await dao.getById(workspaceId, id);
    if (row == null) {
      throw StateError('Failed to create conversation $id');
    }
    return _toDomain(row);
  }

  @override
  Future<void> setRunSettings({
    required String workspaceId,
    required String conversationId,
    required RunSettings? runSettings,
  }) => _dao(workspaceId).updateRunSettings(
    workspaceId,
    conversationId,
    adapterId: runSettings?.adapterId,
    modelId: runSettings?.modelId,
    effort: runSettings?.effort,
  );

  @override
  Future<void> setAgentDefinition({
    required String workspaceId,
    required String conversationId,
    required String? instructions,
    required List<String>? skills,
  }) => _dao(workspaceId).updateAgentDefinition(
    workspaceId,
    conversationId,
    instructions: instructions,
    skillsJson: skills == null ? null : jsonEncode(skills),
  );

  @override
  Future<void> rename({
    required String workspaceId,
    required String conversationId,
    required String title,
  }) {
    final dao = _dao(workspaceId);
    return _titleTakenOnUniqueViolation(
      () => dao.transaction(() async {
        final row = await dao.getById(workspaceId, conversationId);
        final parent = row?.parentConversationId;
        // A child's title is stored normalised with its key: the sibling
        // index compares keys, so padding or case never makes a second one.
        final key = parent == null ? null : AgentBusLimits.titleKey(title);
        if (parent != null &&
            await dao.siblingHasTitle(parent, key!, exceptId: conversationId)) {
          throw _titleTaken(title);
        }
        await dao.updateTitle(
          workspaceId,
          conversationId,
          parent == null ? title : AgentBusLimits.normaliseTitle(title),
          titleKey: key,
        );
      }),
      title,
    );
  }

  @override
  Future<void> setMode({
    required String workspaceId,
    required String conversationId,
    required Mode mode,
  }) => _dao(
    workspaceId,
  ).updateMode(workspaceId, conversationId, mode.toDbValue());

  @override
  Future<void> setStatus({
    required String workspaceId,
    required String conversationId,
    required ConversationStatus status,
  }) =>
      _dao(workspaceId).updateStatus(workspaceId, conversationId, status.wire);

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async {
    final row = await _dao(workspaceId).getById(workspaceId, conversationId);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<List<Conversation>> listForSpace({
    required String workspaceId,
    required String spaceId,
    bool rootsOnly = false,
  }) async {
    final rows = await _dao(
      workspaceId,
    ).listForSpace(workspaceId, spaceId, rootsOnly: rootsOnly);
    return rows.map(_toDomain).toList(growable: false);
  }

  @override
  Future<Conversation> insertChildWithinCap({
    required Conversation child,
    required String rootConversationId,
    required int maxChildren,
  }) {
    final workspaceId = child.workspaceId;
    final parentId = child.parentConversationId;
    if (workspaceId == null || parentId == null) {
      throw ArgumentError('insertChildWithinCap needs a child of a workspace');
    }
    final dao = _dao(workspaceId);
    return _titleTakenOnUniqueViolation(
      () => dao.transaction(() async {
        final parent = await dao.getById(workspaceId, parentId);
        final tree = await dao.treeOf(workspaceId, rootConversationId);
        if (parent == null ||
            parent.spaceId != child.spaceId ||
            !tree.any((c) => c.id == parentId)) {
          throw WorkspaceMismatchException(
            'Conversation $parentId is not in the tree of '
            '$rootConversationId in workspace $workspaceId',
          );
        }
        // A closed parent, or an archived tree, takes no child: a spawn that
        // raced its parent's close or its tree's archive lands nowhere.
        if (parent.subAgentState == SubAgentState.stopped.name ||
            tree.any((c) => c.status == ConversationStatus.archived.wire)) {
          throw const ConcurrencyConflictException(
            'This conversation was closed or archived and takes no child.',
            code: AgentBusRefusal.childClosedKind,
          );
        }
        if (await dao.countActiveChildrenOfTree(rootConversationId) >=
            maxChildren) {
          throw ConcurrencyConflictException(
            'This conversation already has $maxChildren child conversations '
            'that are not stopped.',
            code: AgentBusRefusal.rosterFullKind,
          );
        }
        if (await dao.siblingHasTitle(
          parentId,
          AgentBusLimits.titleKey(child.title),
        )) {
          throw _titleTaken(child.title);
        }
        await dao.insertConversation(_childCompanion(child));
        final row = await dao.getById(workspaceId, child.id);
        if (row == null) {
          throw StateError('Failed to create child conversation ${child.id}');
        }
        return _toDomain(row);
      }),
      child.title,
    );
  }

  ConversationsTableCompanion _childCompanion(Conversation child) =>
      ConversationsTableCompanion(
        id: drift.Value(child.id),
        workspaceId: drift.Value(child.workspaceId!),
        spaceId: drift.Value(child.spaceId),
        title: drift.Value(AgentBusLimits.normaliseTitle(child.title)),
        titleKey: drift.Value(AgentBusLimits.titleKey(child.title)),
        status: drift.Value(child.status.wire),
        mode: drift.Value(child.mode.toDbValue()),
        createdByPrincipalId: drift.Value(child.createdByPrincipalId),
        adapterId: drift.Value(child.runSettings?.adapterId),
        modelId: drift.Value(child.runSettings?.modelId),
        effort: drift.Value(child.runSettings?.effort),
        instructions: drift.Value(child.instructions),
        skillsJson: drift.Value(
          child.skills == null ? null : jsonEncode(child.skills),
        ),
        parentConversationId: drift.Value(child.parentConversationId),
        spawnDepth: drift.Value(child.spawnDepth),
        subAgentState: drift.Value(child.subAgentState?.name),
        task: drift.Value(child.task),
        readOnly: drift.Value(child.readOnly),
        requestedByUserId: drift.Value(child.requestedByUserId),
        createdByRunId: drift.Value(child.createdByRunId),
        createdAt: drift.Value(child.createdAt),
        updatedAt: drift.Value(child.updatedAt),
      );

  static ConcurrencyConflictException _titleTaken(String title) =>
      ConcurrencyConflictException(
        'A child conversation of this conversation is already titled '
        '"${title.trim()}".',
        code: AgentBusRefusal.titleTakenKind,
      );

  /// Runs [write], answering the child-title index's violation (two writes
  /// racing past the sibling check) as `agent_title_taken`.
  static Future<T> _titleTakenOnUniqueViolation<T>(
    Future<T> Function() write,
    String title,
  ) async {
    try {
      return await write();
    } on Object catch (error) {
      final sqlite = sqliteCauseOf(error);
      if (sqlite != null &&
          sqlite.extendedResultCode == _sqliteConstraintUnique &&
          sqlite.message.contains('uq_conversations_child_title')) {
        throw _titleTaken(title);
      }
      rethrow;
    }
  }

  /// `SQLITE_CONSTRAINT_UNIQUE`.
  static const int _sqliteConstraintUnique = 2067;

  @override
  Future<List<Conversation>> childrenOf({
    required String workspaceId,
    required String parentConversationId,
  }) async => [
    for (final row in await _dao(
      workspaceId,
    ).childrenOf(workspaceId, parentConversationId))
      _toDomain(row),
  ];

  @override
  Future<List<Conversation>> treeOf({
    required String workspaceId,
    required String rootConversationId,
  }) async => [
    for (final row in await _dao(
      workspaceId,
    ).treeOf(workspaceId, rootConversationId))
      _toDomain(row),
  ];

  @override
  Future<Conversation?> rootOf({
    required String workspaceId,
    required String conversationId,
  }) async {
    final dao = _dao(workspaceId);
    var row = await dao.getById(workspaceId, conversationId);
    // At most two hops: the depth is capped at 2.
    for (var hop = 0; row != null && hop <= Conversation.maxSpawnDepth; hop++) {
      final parent = row.parentConversationId;
      if (parent == null) {
        return _toDomain(row);
      }
      row = await dao.getById(workspaceId, parent);
    }
    return null;
  }

  @override
  Future<bool> setSubAgentState({
    required String workspaceId,
    required String conversationId,
    required Set<SubAgentState> from,
    required SubAgentState to,
  }) => _dao(workspaceId).setSubAgentState(
    workspaceId,
    conversationId,
    from: {for (final s in from) s.name},
    to: to.name,
  );

  @override
  Future<List<Conversation>> listChildrenForWorkspace({
    required String workspaceId,
  }) async => [
    for (final row in await _dao(workspaceId).listChildren(workspaceId))
      _toDomain(row),
  ];

  @override
  Future<int> settleRunningChildrenAtBoot({required String workspaceId}) =>
      _dao(workspaceId).settleRunningChildren(workspaceId);

  @override
  Future<List<String>> archiveTree({
    required String workspaceId,
    required String rootConversationId,
  }) => _setTree(workspaceId, rootConversationId, archived: true);

  @override
  Future<List<String>> archiveTreeWithSpace({
    required String workspaceId,
    required String rootConversationId,
  }) => _setTree(
    workspaceId,
    rootConversationId,
    archived: true,
    withSpace: true,
  );

  @override
  Future<List<String>> reopenTree({
    required String workspaceId,
    required String rootConversationId,
  }) => _setTree(workspaceId, rootConversationId, archived: false);

  Future<List<String>> _setTree(
    String workspaceId,
    String rootConversationId, {
    required bool archived,
    bool withSpace = false,
  }) {
    final dao = _dao(workspaceId);
    return dao.transaction(() async {
      final root = await dao.getById(workspaceId, rootConversationId);
      if (root != null && root.parentConversationId != null) {
        throw const ChildConversationRefusedException(
          'A child conversation is archived and reopened with its root.',
          kind: ChildConversationRefusedException.childArchiveKind,
        );
      }
      final ids = [
        for (final row in await dao.treeOf(workspaceId, rootConversationId))
          row.id,
      ];
      await dao.setTreeStatus(
        ids,
        archived: archived,
        withSpace: withSpace,
      );
      return ids;
    });
  }

  @override
  Stream<List<Conversation>> watchForSpace({
    required String workspaceId,
    required String spaceId,
  }) => _dao(workspaceId)
      .watchForSpace(workspaceId, spaceId)
      .map((rows) => rows.map(_toDomain).toList(growable: false));

  @override
  Stream<List<ThreadSummary>> watchThreadSummaries({
    required String workspaceId,
    required String spaceId,
  }) => _dao(workspaceId)
      .watchThreadSummaries(workspaceId, spaceId)
      .map(
        (rows) => [
          for (final row in rows)
            ThreadSummary(
              threadId: row.threadId,
              anchorMessageId: row.anchorMessageId,
              title: row.title,
              replyCount: row.replyCount,
              lastReplyAt: row.lastReplyAt,
              // Newest sender first: the avatar stack reads as "who spoke
              // last", which is what a reader scanning the row wants.
              participantIds: row.senderIds.reversed
                  .take(5)
                  .toList(growable: false),
            ),
        ],
      );
}
