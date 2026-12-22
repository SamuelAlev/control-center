import 'package:cc_domain/features/pipelines/domain/ports/pipeline_budget_gate.dart';
import 'package:cc_persistence/cc_persistence.dart'
    show WorkspaceDatabaseManager;
import 'package:drift/drift.dart' show Variable;

/// [PipelineRunCapStore] over the workspace database: one conditional
/// `UPDATE` of `pipeline_runs.max_cost_micros`, touching that column only.
class WorkspacePipelineRunCapStore implements PipelineRunCapStore {
  /// Creates the store over [_dbs] (resolved per call).
  WorkspacePipelineRunCapStore(this._dbs);

  final WorkspaceDatabaseManager _dbs;

  @override
  Future<bool> raiseCap(
    String workspaceId,
    String pipelineRunId, {
    required int fromMicros,
    required int toMicros,
  }) async {
    final db = _dbs.of(workspaceId);
    final changed = await db.customUpdate(
      'UPDATE pipeline_runs SET max_cost_micros = ? '
      'WHERE id = ? AND workspace_id = ? AND max_cost_micros = ?',
      variables: [
        Variable.withInt(toMicros),
        Variable.withString(pipelineRunId),
        Variable.withString(workspaceId),
        Variable.withInt(fromMicros),
      ],
      updates: {db.pipelineRunsTable},
    );
    return changed == 1;
  }
}
