import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';

/// Thrown when a run targets a pipeline that no longer exists. Callers that
/// retry failed starts use this to tell a permanent failure from a transient
/// one.
class PipelineNotFoundError extends StateError {
  /// Creates a [PipelineNotFoundError].
  PipelineNotFoundError(super.message);
}

/// Repository interface for persisting pipelines.
///
/// Pipelines carry the graph shape (nodes + edges + per-node config). All
/// methods are workspace-scoped because per-node config references
/// workspace-owned agent IDs.
abstract class PipelineRepository {
  /// Watches every pipeline for [workspaceId]; built-ins first, then alpha.
  Stream<List<PipelineDefinition>> watchForWorkspace(String workspaceId);

  /// One-shot fetch of every pipeline in [workspaceId].
  Future<List<PipelineDefinition>> forWorkspace(String workspaceId);

  /// Returns a pipeline by id, or null if absent.
  Future<PipelineDefinition?> getById(String workspaceId, String pipelineId);

  /// Inserts or replaces a pipeline. Caller is responsible for setting
  /// `isBuiltIn` on built-in seeds.
  Future<void> upsert(PipelineDefinition definition);

  /// Deletes a pipeline by id. Returns the number of rows removed.
  Future<int> deleteById(String workspaceId, String pipelineId);
}
