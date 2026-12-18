import 'package:cc_domain/cc_domain.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Reads/mutates pipelines over the RPC client instead of a local
/// database.
///
/// Backs the web build and the desktop in REMOTE mode. Workspace-scoped calls
/// take no `workspaceId` argument here because `RemoteRpcClient` injects its
/// `activeWorkspaceId` as `workspace_id` into any call that does not already
/// name one (a CLIENT-side default — the server holds no session workspace).
/// The server then
/// enforces that any pipeline read/written/deleted belongs to that workspace.
/// Mirrors the `pipeline.*` ops + the
/// `pipeline.watchForWorkspace` subscription in the host catalog.
class RemotePipelineRepository {
  /// Creates a [RemotePipelineRepository] over [_client].
  RemotePipelineRepository(this._client);

  final RemoteRpcClient _client;

  /// Live pipelines for [workspaceId] — a fresh snapshot on every change,
  /// built-ins first then alpha.
  Stream<List<PipelineDto>> watchForWorkspace(String workspaceId) =>
      _client
          .subscribe('pipeline.watchForWorkspace', {
            'workspace_id': workspaceId,
          })
          .map(_pipelines);

  /// One-shot fetch of every pipeline in the bound workspace.
  Future<List<PipelineDto>> forWorkspace() async {
    final data = await _client.call('pipeline.forWorkspace', const {});
    return _pipelines(data);
  }

  /// A single pipeline by id (scoped by the `workspace_id` the request carries), or
  /// null when it does not exist.
  Future<PipelineDto?> getById(String pipelineId) async {
    final data = await _client.call('pipeline.getById', {
      'pipeline_id': pipelineId,
    });
    final pipeline = data['pipeline'];
    return pipeline is Map
        ? PipelineDto.fromJson(pipeline.cast<String, dynamic>())
        : null;
  }

  /// Inserts or replaces [pipeline] (the host owns persistence + validation +
  /// version bumping).
  Future<void> upsert(PipelineDto pipeline) =>
      _client.call('pipeline.upsert', {'pipeline': pipeline.toJson()});

  /// Deletes a pipeline by id in the bound workspace. Returns the number of
  /// rows removed.
  Future<int> deleteById(String pipelineId) async {
    final data = await _client.call('pipeline.deleteById', {
      'pipeline_id': pipelineId,
    });
    return (data['deleted'] as num?)?.toInt() ?? 0;
  }

  List<PipelineDto> _pipelines(Map<String, dynamic> data) =>
      ((data['pipelines'] as List?) ?? const [])
          .whereType<Map<Object?, Object?>>()
          .map((t) => PipelineDto.fromJson(t.cast<String, dynamic>()))
          .toList();
}
