import 'package:cc_domain/core/domain/entities/working_memory_item.dart';
import 'package:cc_domain/features/memory/domain/repositories/working_memory_item_repository.dart';
import 'package:cc_persistence/database/daos/working_memory_item_dao.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart'
    as db;
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/mappers/working_memory_item_mapper.dart';
import 'package:drift/drift.dart';

/// DAO-based repository for the hot working-memory tier.
///
/// Working memory is per-agent and therefore per-workspace: items live in the
/// workspace's own database file, which the `workspaceId` on each method (or on
/// the entity being written) selects.
class DaoWorkingMemoryItemRepository implements WorkingMemoryItemRepository {
  /// Creates a [DaoWorkingMemoryItemRepository] over the per-workspace
  /// databases.
  DaoWorkingMemoryItemRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;
  final WorkingMemoryItemMapper _mapper = const WorkingMemoryItemMapper();

  WorkingMemoryItemDao _dao(String workspaceId) =>
      _dbs.of(workspaceId).workingMemoryItemDao;

  @override
  Future<void> add(WorkingMemoryItem item) => _dao(item.workspaceId).upsert(
    db.WorkingMemoryItemsTableCompanion(
      id: Value(item.id),
      workspaceId: Value(item.workspaceId),
      conversationId: Value(item.conversationId),
      sessionId: Value(item.sessionId),
      content: Value(item.content),
      memoryType: Value(item.memoryType.wireName),
      veracity: Value(item.veracity.wireName),
      importance: Value(item.importance),
      createdAt: Value(item.createdAt),
      expiresAt: Value(item.expiresAt),
    ),
  );

  @override
  Future<List<WorkingMemoryItem>> getForConversation(
    String workspaceId,
    String conversationId,
  ) => _dao(workspaceId)
      .getForConversation(workspaceId, conversationId)
      .then((rows) => rows.map(_mapper.toDomain).toList());

  @override
  Future<List<WorkingMemoryItem>> getForWorkspace(String workspaceId) =>
      _dao(workspaceId)
          .getForWorkspace(workspaceId)
          .then((rows) => rows.map(_mapper.toDomain).toList());

  @override
  Stream<List<WorkingMemoryItem>> watchForConversation(
    String workspaceId,
    String conversationId,
  ) => _dao(workspaceId)
      .watchForConversation(workspaceId, conversationId)
      .map((rows) => rows.map(_mapper.toDomain).toList());

  @override
  Future<void> deleteByIds(String workspaceId, List<String> ids) =>
      _dao(workspaceId).deleteByIds(workspaceId, ids);

  @override
  Future<int> deleteExpired(String workspaceId, DateTime now) =>
      _dao(workspaceId).deleteExpired(workspaceId, now);
}
