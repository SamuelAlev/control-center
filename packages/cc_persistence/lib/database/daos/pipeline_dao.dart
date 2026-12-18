import 'package:cc_persistence/database/tables/pipelines_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'pipeline_dao.g.dart';

/// DAO for [PipelinesTable].
@DriftAccessor(tables: [PipelinesTable])
class PipelineDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$PipelineDaoMixin {
  /// Creates a [PipelineDao].
  PipelineDao(super.db);

  /// Watches every pipeline in [workspaceId], built-ins first then alpha.
  Stream<List<PipelinesTableData>> watchForWorkspace(
    String workspaceId,
  ) {
    return (select(pipelinesTable)
          ..where((t) => t.workspaceId.equals(workspaceId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.isBuiltIn),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .watch();
  }

  /// Returns all pipelines in [workspaceId] as a one-shot fetch.
  Future<List<PipelinesTableData>> forWorkspace(String workspaceId) {
    return (select(pipelinesTable)
          ..where((t) => t.workspaceId.equals(workspaceId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.isBuiltIn),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .get();
  }

  /// Gets a pipeline by its (workspaceId, pipelineId) tuple.
  Future<PipelinesTableData?> getById(
    String workspaceId,
    String pipelineId,
  ) {
    return (select(pipelinesTable)..where(
          (t) => t.workspaceId.equals(workspaceId) & t.id.equals(pipelineId),
        ))
        .getSingleOrNull();
  }

  /// Inserts a pipeline row, or updates the existing row with the same id in
  /// place.
  ///
  /// Never `INSERT OR REPLACE`: a replace deletes the row first, which would
  /// fire the `ON DELETE` actions of every trigger and orchestration pointing
  /// at the pipeline on each built-in re-seed.
  Future<void> upsert(PipelinesTableCompanion row) =>
      into(pipelinesTable).insertOnConflictUpdate(row);

  /// Deletes a pipeline. Returns the number of rows removed.
  Future<int> deleteById(String workspaceId, String pipelineId) {
    return (delete(pipelinesTable)..where(
          (t) => t.workspaceId.equals(workspaceId) & t.id.equals(pipelineId),
        ))
        .go();
  }
}
