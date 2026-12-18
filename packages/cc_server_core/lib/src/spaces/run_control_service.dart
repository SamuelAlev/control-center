import 'package:cc_domain/cc_domain.dart'
    show ValidationException, WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/ports/run_control_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';
import 'package:cc_server_core/src/pipelines/control_plane_caller.dart';

/// [RunControlPort] over the run log and the dispatch stack: the gates and
/// the calls `dispatch.stopRun`, `.pauseRun` and `.resumeRun` share with the
/// agent tools.
class RunControlService implements RunControlPort {
  /// Creates the service. `dispatch` is read at each call: the dispatch
  /// stack is built after the tools that hold this service, and a host
  /// without one stops nothing.
  RunControlService({
    required this._runLogs,
    required this._spaceData,
    required this._dispatch,
    this._conversations,
    this._roleOf,
  });

  /// Reads a member's role at the call (see `requireWorkspaceMember`).
  final WorkspaceRoleOf? _roleOf;

  final AgentRunLogRepository _runLogs;
  final PrDataGate _spaceData;
  final MessagingPort? Function() _dispatch;
  final ConversationRepository? _conversations;

  MessagingPort get _stack =>
      _dispatch() ??
      (throw const ValidationException('This server runs no agents.'));

  @override
  Future<AgentRunLog> readableRun({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async {
    await requireWorkspaceMember(_roleOf, workspaceId, userId, write: false);
    // Ownership: the run log carries the workspace; an id alone never proves
    // it. Deny loudly on mismatch.
    final log = await _runLogs.getById(workspaceId, runId);
    if (log == null || log.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Run belongs to a different workspace.',
      );
    }
    // A run's controls act in its space: the space's read gate applies.
    await _spaceData.requireRunLog(workspaceId, userId, log);
    return log;
  }

  @override
  Future<int> activeRunCount({
    required String workspaceId,
    required String spaceId,
  }) async => (await _active(workspaceId, spaceId)).length;

  Future<List<AgentRunLog>> _active(String workspaceId, String spaceId) async {
    final conversations = await _conversations?.listForSpace(
      workspaceId: workspaceId,
      spaceId: spaceId,
    );
    final runs = <String, AgentRunLog>{};
    for (final conversation in conversations ?? const <Conversation>[]) {
      for (final run in await _runLogs.activeByConversation(
        workspaceId,
        conversation.id,
      )) {
        runs[run.id] = run;
      }
    }
    return runs.values.toList()
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
  }

  @override
  Future<List<AgentRunLog>> activeRuns({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async {
    await requireWorkspaceMember(_roleOf, workspaceId, userId, write: false);
    await _spaceData.requireSpace(workspaceId, userId, spaceId);
    return _active(workspaceId, spaceId);
  }

  @override
  Future<void> stop({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async {
    await requireWorkspaceMember(_roleOf, workspaceId, userId, write: true);
    await readableRun(workspaceId: workspaceId, userId: userId, runId: runId);
    await _stack.stopRun(workspaceId, runId);
  }

  @override
  Future<bool> pause({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async {
    await requireWorkspaceMember(_roleOf, workspaceId, userId, write: true);
    await readableRun(workspaceId: workspaceId, userId: userId, runId: runId);
    return _stack.pauseRun(runId);
  }

  @override
  Future<bool> resume({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async {
    await requireWorkspaceMember(_roleOf, workspaceId, userId, write: true);
    await readableRun(workspaceId: workspaceId, userId: userId, runId: runId);
    return _stack.resumeRun(runId);
  }
}
