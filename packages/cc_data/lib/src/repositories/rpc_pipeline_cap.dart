import 'package:cc_data/src/run_refusals.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Raises a held pipeline run's cost cap (`pipeline_run.raiseCap`).
///
/// Only the run's requester may raise it (a workspace admin when the run has
/// none). The raise is conditional: `fromMicros` is the cap the person saw,
/// and when another raise landed first the server refuses with
/// `pipeline_cap_changed` and the stored cap, typed as
/// `PipelineCapRefusedException` with its `currentMicros` ([runRefusalOf]).
class RpcPipelineCap {
  /// Creates the client over [_client].
  RpcPipelineCap(this._client);

  final RemoteRpcClient _client;

  /// Raises run [pipelineRunId]'s cap from [fromMicros] to [toMicros]; a
  /// run held at its cap resumes.
  Future<void> raiseCap({
    required String workspaceId,
    required String pipelineRunId,
    required int fromMicros,
    required int toMicros,
  }) => _client.callForRun('pipeline_run.raiseCap', {
    'workspace_id': workspaceId,
    'pipeline_run_id': pipelineRunId,
    'from_micros': fromMicros,
    'to_micros': toMicros,
  });
}
