import 'package:cc_domain/core/domain/entities/working_memory_item.dart';
import 'package:cc_domain/features/memory/domain/repositories/working_memory_item_repository.dart';
import 'package:cc_domain/features/memory/domain/usecases/record_memory_fact_use_case.dart';

/// Two-tier consolidation: the `sleep()` job that rolls the hot working-memory
/// tier into durable episodic facts
/// (`trimWorkingMemory` + consolidation pass).
class MemoryConsolidationService {
  /// Creates a [MemoryConsolidationService].
  const MemoryConsolidationService({
    required WorkingMemoryItemRepository workingMemory,
    required this._recordFact,
    this.maxItemsPerConversation = 50,
  }) : _working = workingMemory;

  final WorkingMemoryItemRepository _working;
  final RecordMemoryFactUseCase _recordFact;

  /// Count-based eviction cap per conversation (after TTL eviction).
  final int maxItemsPerConversation;

  /// The memory domain consolidated working items land in.
  static const String consolidatedDomain = 'working-memory';

  /// Runs a consolidation pass. When [conversationId] is given, only that
  /// conversation's hot tier is consolidated; otherwise the whole workspace
  /// is. Returns the audit report (also persisted).
  Future<ConsolidationPassReport> sleep({
    required String workspaceId,
    String? conversationId,
    DateTime? now,
  }) async {
    final startedAt = now ?? DateTime.now();

    // 1. TTL eviction.
    final ttlEvicted = await _working.deleteExpired(workspaceId, startedAt);

    // 2. Load surviving items.
    final items = conversationId != null
        ? await _working.getForConversation(workspaceId, conversationId)
        : await _working.getForWorkspace(workspaceId);

    // 3. Count-based eviction (oldest-first beyond the per-conversation cap).
    var countEvicted = 0;
    final byConversation = <String, List<WorkingMemoryItem>>{};
    for (final item in items) {
      byConversation
          .putIfAbsent(item.conversationId, () => <WorkingMemoryItem>[])
          .add(item);
    }
    final keep = <WorkingMemoryItem>[];
    final overflowIds = <String>[];
    for (final conversationItems in byConversation.values) {
      // items arrive newest-first; keep the newest [maxItemsPerConversation].
      for (var i = 0; i < conversationItems.length; i++) {
        if (i < maxItemsPerConversation) {
          keep.add(conversationItems[i]);
        } else {
          overflowIds.add(conversationItems[i].id);
        }
      }
    }
    if (overflowIds.isNotEmpty) {
      await _working.deleteByIds(workspaceId, overflowIds);
      countEvicted = overflowIds.length;
    }

    // 4. Consolidate the consolidatable survivors into durable facts.
    var created = 0;
    var updated = 0;
    var conflicts = 0;
    final consolidatedIds = <String>[];
    for (final item in keep) {
      if (!item.memoryType.consolidatable) {
        continue;
      }
      final result = await _recordFact.record(
        workspaceId: workspaceId,
        domain: consolidatedDomain,
        topic: item.sessionId ?? 'conversation ${_short(item.conversationId)}',
        content: item.content,
        confidence: item.importance.clamp(0.0, 1.0),
        memoryType: item.memoryType,
        veracity: item.veracity,
      );
      if (result == null) {
        continue;
      }
      consolidatedIds.add(item.id);
      conflicts += result.conflictsDetected;
      switch (result.outcome) {
        case RecordOutcome.created:
        case RecordOutcome.supersededByConflict:
          created++;
        case RecordOutcome.deduplicated:
          updated++;
      }
    }
    if (consolidatedIds.isNotEmpty) {
      await _working.deleteByIds(workspaceId, consolidatedIds);
    }

    final report = ConsolidationPassReport(
      workspaceId: workspaceId,
      conversationId: conversationId,
      itemsConsidered: items.length,
      factsCreated: created,
      factsUpdated: updated,
      conflictsDetected: conflicts,
      evicted: ttlEvicted + countEvicted,
      startedAt: startedAt,
      finishedAt: DateTime.now(),
    );
    return report;
  }

  static String _short(String s) => s.length <= 8 ? s : s.substring(0, 8);
}
