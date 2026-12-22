import 'package:cc_data/src/repositories/remote_agent_run_log_repository.dart';
import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/ports/run_transcript_relay_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_reader.dart';
import 'package:cc_domain/core/domain/value_objects/agent_run_role.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/retry_meta.dart';
import 'package:cc_domain/core/domain/value_objects/run_cost.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_update_codec.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/observability/domain/run_stage.dart';
import 'package:cc_domain/features/observability/domain/run_verification.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// An [AgentRunLogReader] backed by the RPC client — the thin-client data
/// path.
///
/// Implements the domain interface over the host's `agent_run_log.*` ops + the
/// `agent_run_log.watchActiveByConversation` / `agent_run_log.watchRecent`
/// subscriptions, mapping the [AgentRunLogDto] wire
/// shape back to [AgentRunLog]. The host owns persistence; this client never
/// touches a database. Reads and watches are served; every write is the
/// server's own, so this class has none (a person's stop is
/// `RemoteAgentRunLogRepository.stop`).
class RpcAgentRunLogRepository
    implements AgentRunLogReader, RunTranscriptRelayPort {
  /// Creates an [RpcAgentRunLogRepository] over [client].
  RpcAgentRunLogRepository(RemoteRpcClient client)
    : _remote = RemoteAgentRunLogRepository(client);

  final RemoteAgentRunLogRepository _remote;

  /// Rebuilds an [AgentRunLog] from its wire DTO. Enum fields are encoded as
  /// `.name`; timestamps are ISO-8601 strings.
  static AgentRunLog _fromDto(AgentRunLogDto d) => AgentRunLog(
    id: d.id,
    runRole: RunRole.fromWire(d.runRole),
    workspaceId: d.workspaceId,
    conversationId: d.conversationId,
    ticketId: d.ticketId,
    spaceId: d.spaceId,
    startedAt: DateTime.parse(d.startedAt),
    completedAt: d.completedAt == null ? null : DateTime.parse(d.completedAt!),
    status: _runStatusByName[d.status] ?? RunStatus.pending,
    summary: d.summary,
    adapter: d.adapter,
    modelId: d.modelId,
    pid: d.pid,
    logPath: d.logPath,
    cost: RunCost(
      inputTokens: d.inputTokens,
      outputTokens: d.outputTokens,
      thoughtTokens: d.thoughtTokens,
      cachedReadTokens: d.cachedReadTokens,
      cachedWriteTokens: d.cachedWriteTokens,
      costMicros: d.costMicros,
      costBasis: CostBasis.fromWire(d.costBasis),
      durationMs: d.durationMs,
      timeToFirstTokenMs: d.timeToFirstTokenMs,
    ),
    liveness: d.liveness == null ? null : _runLivenessByName[d.liveness],
    errorFamily: d.errorFamily == null
        ? null
        : _runErrorFamilyByName[d.errorFamily],
    lastOutputAt: d.lastOutputAt == null
        ? null
        : DateTime.parse(d.lastOutputAt!),
    contextSnapshotJson: d.contextSnapshotJson,
    pipelineRunId: d.pipelineRunId,
    pipelineStepId: d.pipelineStepId,
    errorCode: d.errorCode,
    expectedOutputSchema: d.expectedOutputSchema,
    outputContractMode: OutputContractMode.fromStorage(d.outputContractMode),
    outputJson: d.outputJson,
    outputRejections: d.outputRejections,
    retry: RetryMeta(parentRunId: d.retryOfRunId, attempt: d.retryAttempt),
    role: AgentRunRole.tryParse(d.agentRole),
    childCostMicros: d.childCostMicros,
    effort: d.effort,
    taskFamily: d.taskFamily,
    latency: RunLatencyProfile.fromJson(d.latency),
    verification: RunVerification.fromJson(d.verification),
    nativeSessionId: d.nativeSessionId,
    resumedNativeSession: d.resumedNativeSession,
    parentRunId: d.parentRunId,
    spawnToolCallId: d.spawnToolCallId,
    endReason: RunEndReasonWire.tryParse(d.endReason),
    wakeIds: d.wakeIds,
    requestedByUserId: (d.requestedByUserId?.isEmpty ?? true)
        ? null
        : d.requestedByUserId,
    wakeReason: WakeReasonWire.tryParse(d.wakeReason),
  );

  @override
  Stream<List<AgentRunLog>> watchActiveByConversation(
    String workspaceId,
    String conversationId,
  ) => _remote
      .watchActiveByConversation(workspaceId, conversationId)
      .map((dtos) => dtos.map(_fromDto).toList());

  @override
  Stream<List<AgentRunLog>> watchActiveBySpace(
    String workspaceId,
    String spaceId,
  ) => _remote
      .watchActiveBySpace(workspaceId, spaceId)
      .map((dtos) => dtos.map(_fromDto).toList());

  @override
  Stream<List<AgentRunLog>> watchByConversation(
    String workspaceId,
    String conversationId,
  ) => _remote
      .watchByConversation(workspaceId, conversationId)
      .map((dtos) => dtos.map(_fromDto).toList());

  @override
  Stream<List<AgentRunLog>> watchBySpace(String workspaceId, String spaceId) =>
      _remote
          .watchBySpace(workspaceId, spaceId)
          .map((dtos) => dtos.map(_fromDto).toList());

  @override
  Stream<List<AgentRunLog>> watchNonTerminalForWorkspace(String workspaceId) =>
      _remote
          .watchActiveByWorkspace(workspaceId)
          .map((dtos) => dtos.map(_fromDto).toList());

  @override
  Stream<List<AgentRunLog>> watchRecent(int limit) =>
      _remote.watchRecent(limit).map((dtos) => dtos.map(_fromDto).toList());

  @override
  Future<List<AgentRunLog>> forPipelineRun(
    String workspaceId,
    String pipelineRunId,
  ) async {
    final dtos = await _remote.forPipelineRun(workspaceId, pipelineRunId);
    return dtos.map(_fromDto).toList();
  }

  @override
  Future<List<AgentRunLog>> forPipelineStep(
    String workspaceId,
    String pipelineRunId,
    String pipelineStepId,
  ) async {
    final dtos = await _remote.forPipelineStep(
      workspaceId,
      pipelineRunId,
      pipelineStepId,
    );
    return dtos.map(_fromDto).toList();
  }

  /// One page of [workspaceId]'s runs, newest first
  /// ([RemoteAgentRunLogRepository.page]): at most [limit] runs that started
  /// before the run [beforeRunId], narrowed by the filters given. [childOf]
  /// keeps the runs of that conversation's child conversations; [status]
  /// is a [RunStatus] and [endReason] a [RunEndReason]; [modelId] needs
  /// [adapterId].
  Future<List<AgentRunLog>> page({
    required String workspaceId,
    int? limit,
    String? spaceId,
    String? conversationId,
    String? childOf,
    RunRole? runRole,
    String? adapterId,
    String? modelId,
    RunStatus? status,
    RunEndReason? endReason,
    String? parentRunId,
    String? beforeRunId,
  }) async {
    final dtos = await _remote.page(
      workspaceId: workspaceId,
      limit: limit,
      spaceId: spaceId,
      conversationId: conversationId,
      childOf: childOf,
      runRole: runRole,
      adapterId: adapterId,
      modelId: modelId,
      status: status?.name,
      endReason: endReason?.wire,
      parentRunId: parentRunId,
      beforeRunId: beforeRunId,
    );
    return dtos.map(_fromDto).toList();
  }

  @override
  Future<AgentRunLog?> getById(String workspaceId, String id) async {
    try {
      final dto = await _remote.get(workspaceId, id);
      return dto == null ? null : _fromDto(dto);
    } on RemoteRpcException catch (e) {
      if (e.code == RpcErrorCodes.notFound) {
        return null;
      }
      rethrow;
    }
  }

  @override
  Future<AgentRunLog?> activeRunFor({
    required String workspaceId,
    required String conversationId,
    RunRole role = RunRole.agent,
  }) async {
    final dto = await _remote.activeRunFor(
      workspaceId: workspaceId,
      conversationId: conversationId,
      role: role,
    );
    return dto == null ? null : _fromDto(dto);
  }

  // ---- RunTranscriptRelayPort ----
  //
  // The same class serves both, exactly as `RpcMessagingRepository` also
  // implements `SpaceTurnRelayPort`: one RPC client, one place that knows the
  // `agent_run_log.*` wire shapes. Only the READ side lives here — the server
  // that runs the agent loop owns every transcript write.

  @override
  Stream<RunTranscriptEvent> watchRunTranscript(String runId) => _remote
      .watchRunTranscript(runId)
      .map(runTranscriptEventFromWire)
      .where((e) => e != null)
      .cast<RunTranscriptEvent>();

  @override
  Future<List<TranscriptSegment>> fetchRunTranscript(String runId) async {
    try {
      final data = await _remote.getTranscript(runId);
      return decodeTranscript(data['segments']);
    } on RemoteRpcException catch (e) {
      // A server that does not serve the op at all is a different situation
      // from a run with nothing recorded — surface it so the UI can say so.
      if (e.code == RpcErrorCodes.opUnknown) {
        throw const RunActivityUnsupportedException();
      }
      // A run that vanished genuinely has nothing to show.
      if (e.code == RpcErrorCodes.notFound) {
        return const [];
      }
      rethrow;
    }
  }
}

// Enum name→value lookups, built ONCE.
//
// `EnumType.values.asNameMap()` ALLOCATES A NEW MAP on every call, and
// these run per field per row per emission — the delta path re-maps a whole
// table on every frame, so a single ticket change built four fresh maps per
// ticket in the workspace.
final Map<String, RunErrorFamily> _runErrorFamilyByName = RunErrorFamily.values
    .asNameMap();
final Map<String, RunLiveness> _runLivenessByName = RunLiveness.values
    .asNameMap();
final Map<String, RunStatus> _runStatusByName = RunStatus.values.asNameMap();
