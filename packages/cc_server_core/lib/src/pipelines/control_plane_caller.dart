import 'package:cc_domain/cc_domain.dart' show AuthException;
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_role_repository.dart';
import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_server_core/src/catalog/steering_force_ops.dart'
    show steeringRoleResolver;

/// Reads a member's role in a workspace at the call; null for a non-member.
typedef WorkspaceRoleOf =
    Future<WorkspaceRole?> Function(String workspaceId, String userId);

/// The member's effective role as the RPC dispatcher's gate reads it: the
/// base preset of their role definition, a custom role included (reading
/// `member.role` alone floors a custom role to guest). Null [members] (a
/// host without identity wiring) answers null for everyone.
WorkspaceRoleOf effectiveRoleOf({
  required WorkspaceMembershipRepository? members,
  required WorkspaceRoleRepository? roles,
}) {
  final resolve = steeringRoleResolver(members: members, roles: roles);
  return (workspaceId, userId) async =>
      (await resolve?.call(workspaceId, userId))?.basePreset;
}

/// The role a control-plane call runs with: the one the RPC dispatcher
/// already gated ([gated]), or, for an agent tool's call, [userId]'s read
/// now: a non-member is refused, and so is a read-only member on a [write].
Future<WorkspaceRole?> controlPlaneRole(
  WorkspaceRoleOf roleOf, {
  required String workspaceId,
  required String userId,
  required GatedRole? gated,
  required bool write,
}) async {
  if (gated != null) {
    return gated.role;
  }
  final role = await roleOf(workspaceId, userId);
  if (role == null) {
    throw const AuthException('Not a member of this workspace');
  }
  if (write && !role.canWrite) {
    throw AuthException(
      'This needs the member role; ${role.wireName}s may only read.',
    );
  }
  return role;
}

/// Refuses a [userId] who is not a member of [workspaceId], and a read-only
/// member on a [write]: what the RPC dispatcher checks before a person's own
/// call, repeated for a call an agent makes for them. A null [roleOf] (a
/// host without identity wiring) checks nothing.
Future<void> requireWorkspaceMember(
  WorkspaceRoleOf? roleOf,
  String workspaceId,
  String userId, {
  required bool write,
}) async {
  if (roleOf == null) {
    return;
  }
  await controlPlaneRole(
    roleOf,
    workspaceId: workspaceId,
    userId: userId,
    gated: null,
    write: write,
  );
}

/// The pipelines of the pipeline run that started the agent run
/// [runLogId] and of the runs above it (a sub-pipeline's parents), or empty
/// for a run no pipeline started. Read from rows, never from arguments.
Future<Set<String>> pipelinesOfRun({
  required AgentRunLogRepository runLogs,
  required PipelineRunReader runs,
  required String workspaceId,
  required String? runLogId,
}) async {
  if (runLogId == null || runLogId.isEmpty) {
    return const {};
  }
  final log = await runLogs.getById(workspaceId, runLogId);
  var pipelineRunId = log?.workspaceId == workspaceId
      ? log?.pipelineRunId
      : null;
  final pipelines = <String>{};
  final seen = <String>{};
  // A chain of sub-pipelines is short; the bound only stops a cycle.
  while (pipelineRunId != null && seen.add(pipelineRunId) && seen.length < 32) {
    final run = await runs.getRun(pipelineRunId);
    if (run == null || run.workspaceId != workspaceId) {
      break;
    }
    pipelines.add(run.pipelineId);
    pipelineRunId = run.parentPipelineRunId;
  }
  return pipelines;
}
