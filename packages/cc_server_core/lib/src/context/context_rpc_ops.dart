import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_server_core/src/catalog/space_repo_access.dart'
    show spaceExposedRepos;
import 'package:cc_server_core/src/context/context_inspection_service.dart';

/// Repo-RPC ops exposing a conversation's context-window composition.
///
/// `context.inspect` re-derives — server-side, without running anything — what
/// the next dispatch for the (workspace, space, conversation, `run_role`,
/// default `agent`) would send, sliced into per-category segments. `include_content: false` (the
/// flyout) returns sizes only; `true` (the explorer) carries every part's
/// verbatim text.
///
/// The explorer answers the space's AGENTS.md, skills and worktree files
/// verbatim, so the caller passes the space read gate: a read grant and
/// forge read on every repository the space exposes ([spaceExposedRepos]
/// over [workspaces]), checked by the dispatcher before the handler runs.
/// Full clients only, like the other code-reading ops.
///
/// Injected into the catalog via `extraOps` (the same seam weather/chat use),
/// so `remote_rpc_catalog.dart` is left untouched.
List<RepoOp> buildContextOps({
  required ContextInspectionService inspection,
  required WorkspaceRepository workspaces,

  /// The space read gate (`PrDataGate.requireSpace`): the inspection returns
  /// the conversation's history, so the caller must be able to read the
  /// space. The repository grant alone is not that (a private space with no
  /// repositories passes it).
  required Future<void> Function(
    String workspaceId,
    String userId,
    String spaceId,
  )
  requireSpace,
}) => [
  RepoOp(
    name: 'context.inspect',
    kind: RepoOpKind.read,
    requiredArgs: const ['space_id', 'conversation_id'],
    requiredCapability: SessionCapability.fullClient,
    repoAccess: RepoGrantLevel.read,
    repoAccessVia: (ctx) async => spaceExposedRepos(
      workspaces,
      ctx.workspaceId!,
      await inspection.spaceRepoSelection(
        ctx.workspaceId!,
        ctx.args['space_id'] as String,
      ),
    ),
    handler: (ctx) async {
      await requireSpace(
        ctx.workspaceId!,
        ctx.userId,
        ctx.args['space_id'] as String,
      );
      final result = await inspection.inspect(
        workspaceId: ctx.workspaceId!,
        spaceId: ctx.args['space_id'] as String,
        conversationId: ctx.args['conversation_id'] as String,
        runRole: switch (ctx.args['run_role']) {
          null => RunRole.agent,
          final String raw when RunRole.tryParse(raw) != null =>
            RunRole.tryParse(raw)!,
          _ => throw const ValidationException(
            'run_role must be agent or checker',
          ),
        },
        actingUserId: ctx.userId,
        includeContent: ctx.args['include_content'] == true,
      );
      return {'inspection': result.toJson()};
    },
  ),
];
