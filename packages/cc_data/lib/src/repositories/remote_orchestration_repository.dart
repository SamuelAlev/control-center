import 'package:cc_domain/cc_domain.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Reads orchestrations, and raises a cap, over the RPC client instead of a
/// local database. Orchestration rows are written by the server's use cases
/// only: no op inserts or rewrites one from a client.
///
/// Backs the web build and the desktop in REMOTE mode. Workspace-scoped calls
/// take no `workspaceId` argument here because `RemoteRpcClient` injects its
/// `activeWorkspaceId` as `workspace_id` into any call that does not already
/// name one (a CLIENT-side default — the server holds no session workspace).
/// The server then
/// enforces ownership before touching a row. Mirrors the `orchestration.*` ops
/// + the `orchestration.watchForWorkspace` / `orchestration.watchById`
/// subscriptions in the host catalog.
class RemoteOrchestrationRepository {
  /// Creates a [RemoteOrchestrationRepository] over [_client].
  RemoteOrchestrationRepository(this._client);

  final RemoteRpcClient _client;

  /// Raises orchestration [id]'s cap to [maxCostMicros]
  /// (`orchestration.raiseCap`); the reply carries `old_micros` and
  /// `new_micros`.
  Future<Map<String, dynamic>> raiseCap(String id, int maxCostMicros) async {
    final data = await _client.call('orchestration.raiseCap', {
      'orchestration_id': id,
      'max_cost_micros': maxCostMicros,
    });
    return data;
  }

  /// A single orchestration by id (scoped by the `workspace_id` the request carries),
  /// or null when it does not exist.
  Future<OrchestrationDto?> getById(String id) async {
    final data = await _client.call('orchestration.getById', {'id': id});
    return _one(data);
  }

  /// The orchestration anchored to [ticketId] in the bound workspace, or null.
  Future<OrchestrationDto?> forParentTicket(String ticketId) async {
    final data = await _client.call('orchestration.forParentTicket', {
      'ticket_id': ticketId,
    });
    return _one(data);
  }

  /// The orchestration owning [pipelineRunId] in the bound workspace, or null.
  Future<OrchestrationDto?> forPipelineRun(String pipelineRunId) async {
    final data = await _client.call('orchestration.forPipelineRun', {
      'pipeline_run_id': pipelineRunId,
    });
    return _one(data);
  }

  /// The orchestration owning [pipelineRunId] across ALL workspaces (event
  /// routers that receive only a run id), or null.
  Future<OrchestrationDto?> forPipelineRunAnyWorkspace(
    String pipelineRunId,
  ) async {
    final data = await _client.call(
      'orchestration.forPipelineRunAnyWorkspace',
      {'pipeline_run_id': pipelineRunId},
    );
    return _one(data);
  }

  /// Approved orchestrations with no pipeline run yet, across ALL workspaces
  /// (materialization resume on startup).
  Future<List<OrchestrationDto>> approvedNeedingMaterialization() async {
    final data = await _client.call(
      'orchestration.approvedNeedingMaterialization',
      const {},
    );
    return _many(data);
  }

  /// Live orchestrations in the bound workspace — a fresh snapshot on every
  /// change, newest first.
  Stream<List<OrchestrationDto>> watchForWorkspace() =>
      _client.subscribe('orchestration.watchForWorkspace', const {}).map(_many);

  /// Live single orchestration by id in the bound workspace — a fresh snapshot
  /// ([OrchestrationDto] or null) on every change.
  Stream<OrchestrationDto?> watchById(String id, {String? workspaceId}) =>
      _client
          .subscribe('orchestration.watchById', {
            'workspace_id': ?workspaceId,
            'id': id,
          })
          .map(_one);

  OrchestrationDto? _one(Map<String, dynamic> data) {
    final o = data['orchestration'];
    return o is Map
        ? OrchestrationDto.fromJson(o.cast<String, dynamic>())
        : null;
  }

  List<OrchestrationDto> _many(Map<String, dynamic> data) =>
      ((data['orchestrations'] as List?) ?? const [])
          .whereType<Map<Object?, Object?>>()
          .map((o) => OrchestrationDto.fromJson(o.cast<String, dynamic>()))
          .toList();
}
