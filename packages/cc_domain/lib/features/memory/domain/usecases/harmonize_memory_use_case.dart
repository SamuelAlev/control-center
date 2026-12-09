import 'package:cc_domain/core/domain/entities/memory_conflict.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_conflict_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_fact_repository.dart';
import 'package:cc_domain/features/memory/domain/services/shmr_harmonizer.dart'
    as shmr;
import 'package:uuid/uuid.dart';

/// Summary of a harmonization pass.
class HarmonizeSummary {
  /// Creates a [HarmonizeSummary].
  const HarmonizeSummary({required this.contradictionsFlagged});

  /// Number of cross-agent contradictions recorded as conflicts.
  final int contradictionsFlagged;
}

/// Cross-agent SHMR memory harmonization: clusters semantically-similar active
/// facts across agents and flags cross-agent contradictions as conflicts.
class HarmonizeMemoryUseCase {
  /// Creates a [HarmonizeMemoryUseCase].
  const HarmonizeMemoryUseCase({
    required MemoryFactRepository factRepository,
    MemoryConflictRepository? conflictRepository,
  }) : _facts = factRepository,
       _conflicts = conflictRepository;

  final MemoryFactRepository _facts;
  final MemoryConflictRepository? _conflicts;

  static const _uuid = Uuid();

  /// Runs a harmonization pass over the workspace's active facts.
  Future<HarmonizeSummary> harmonize(String workspaceId) async {
    final facts = await _facts.getActiveByWorkspace(workspaceId);
    final items = [
      for (final f in facts)
        shmr.ShmrItem(
          factId: f.id,
          agentId: f.authoredByAgentId ?? '',
          topic: f.topic,
          content: f.content,
          confidence: f.confidence,
        ),
    ];

    final result = shmr.harmonize(items);

    for (final c in result.contradictions) {
      await _conflicts?.record(
        MemoryConflict(
          id: _uuid.v4(),
          workspaceId: workspaceId,
          factAId: c.itemA.factId,
          factBId: c.itemB.factId,
          conflictType: 'cross_agent',
          createdAt: DateTime.now(),
        ),
      );
    }

    return HarmonizeSummary(
      contradictionsFlagged: result.contradictions.length,
    );
  }
}
