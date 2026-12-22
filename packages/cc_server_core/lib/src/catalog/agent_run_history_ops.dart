import 'package:cc_domain/cc_domain.dart'
    show
        NotFoundException,
        RepoOpKind,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_persistence/cc_persistence.dart'
    show DaoAgentRunLogRepository;
import 'package:cc_server_core/src/catalog/catalog_wire.dart'
    show agentRunLogToWire;

/// The most runs one `agent_run_log.page` returns.
const int maxRunPageSize = 200;

/// The page size when the call names none.
const int defaultRunPageSize = 50;

/// A workspace's run history, as the Runs page and a conversation read it.
///
/// - `agent_run_log.page {limit?, space_id?, conversation_id?, run_role?,
///   child_of?, adapter_id?, model_id?, status?, end_reason?, parent_run_id?,
///   before?}`
///   → `{logs}`, newest first: at most `limit` runs (default
///   [defaultRunPageSize], at most [maxRunPageSize]) that started before the
///   run `before` (the previous page's last run id). `model_id` needs
///   `adapter_id`; `status` is a `RunStatus` name, `end_reason` a
///   `RunEndReason` wire name; `run_role` is `agent` or `checker`;
///   `child_of` lists the runs of that conversation's child conversations;
///   `parent_run_id` lists the runs a run started. Runs in spaces the caller cannot read are left out; naming
///   such a space or conversation is refused.
/// - `agent_run_log.activeRunFor {conversation_id, run_role?}` → `{log}`:
///   the conversation's live run of that role (default `agent`), or null.
///
/// One run's own record, its transcript and its raw log are
/// `agent_run_log.get`, `.getTranscript` and `.readEvents`; a record names
/// its parent in `parent_run_id`.
List<RepoOp> buildAgentRunHistoryOps({
  required DaoAgentRunLogRepository runs,
  required ConversationRepository conversations,
  required Future<void> Function(
    String workspaceId,
    String userId,
    String spaceId,
  )
  requireSpace,
  required Future<Set<String>> Function(String workspaceId, String userId)
  hiddenSpaces,
}) {
  Future<String> conversationSpace(
    String workspaceId,
    String userId,
    String conversationId,
  ) async {
    final conversation = await conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    if (conversation == null || conversation.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Conversation not found in this workspace',
      );
    }
    await requireSpace(workspaceId, userId, conversation.spaceId);
    return conversation.spaceId;
  }

  String? text(Map<String, dynamic> args, String key) {
    final value = args[key];
    if (value == null) {
      return null;
    }
    if (value is! String || value.isEmpty) {
      throw ValidationException('$key must be a non-empty string');
    }
    return value;
  }

  RunRole? roleOf(Map<String, dynamic> args) {
    final raw = text(args, 'run_role');
    if (raw == null) {
      return null;
    }
    return RunRole.tryParse(raw) ??
        (throw const ValidationException('run_role must be agent or checker'));
  }

  return [
    RepoOp(
      name: 'agent_run_log.page',
      kind: RepoOpKind.read,
      minRole: WorkspaceRole.member,
      handler: (ctx) async {
        final workspaceId = ctx.workspaceId!;
        final args = ctx.args;
        final rawLimit = args['limit'];
        if (rawLimit != null && rawLimit is! num) {
          throw const ValidationException('limit must be a number');
        }
        final limit = ((rawLimit as num?)?.toInt() ?? defaultRunPageSize).clamp(
          1,
          maxRunPageSize,
        );
        final spaceId = text(args, 'space_id');
        final conversationId = text(args, 'conversation_id');
        final runRole = roleOf(args);
        final childOf = text(args, 'child_of');
        final adapterId = text(args, 'adapter_id');
        final modelId = text(args, 'model_id');
        if (modelId != null && adapterId == null) {
          throw const ValidationException(
            'model_id needs adapter_id: a model id means something only on '
            'its lane.',
          );
        }
        final statusName = text(args, 'status');
        final status = statusName == null
            ? null
            : RunStatus.values.asNameMap()[statusName] ??
                  (throw ValidationException(
                    'status must be one of '
                    '${RunStatus.values.map((s) => s.name).join(', ')}',
                  ));
        final endReasonName = text(args, 'end_reason');
        final endReason = endReasonName == null
            ? null
            : RunEndReasonWire.tryParse(endReasonName) ??
                  (throw ValidationException(
                    'end_reason must be one of '
                    '${RunEndReasonWire.wireNames.join(', ')}',
                  ));
        if (spaceId != null) {
          await requireSpace(workspaceId, ctx.userId, spaceId);
        }
        if (conversationId != null) {
          await conversationSpace(workspaceId, ctx.userId, conversationId);
        }
        if (childOf != null) {
          await conversationSpace(workspaceId, ctx.userId, childOf);
        }
        final beforeId = text(args, 'before');
        AgentRunLog? before;
        if (beforeId != null) {
          before = await runs.getById(workspaceId, beforeId);
          if (before == null || before.workspaceId != workspaceId) {
            throw const NotFoundException(
              'The run the page starts after is not in this workspace',
            );
          }
        }
        final page = await runs.page(
          workspaceId,
          limit: limit,
          spaceId: spaceId,
          conversationId: conversationId,
          runRole: runRole,
          childOf: childOf,
          adapterId: adapterId,
          modelId: modelId,
          status: status,
          endReason: endReason,
          parentRunId: text(args, 'parent_run_id'),
          excludedSpaceIds: await hiddenSpaces(workspaceId, ctx.userId),
          before: before,
        );
        return {'logs': page.map(agentRunLogToWire).toList()};
      },
    ),
    RepoOp(
      name: 'agent_run_log.activeRunFor',
      kind: RepoOpKind.read,
      requiredArgs: const ['conversation_id'],
      minRole: WorkspaceRole.member,
      handler: (ctx) async {
        final workspaceId = ctx.workspaceId!;
        final conversationId = text(ctx.args, 'conversation_id')!;
        final role = roleOf(ctx.args) ?? RunRole.agent;
        await conversationSpace(workspaceId, ctx.userId, conversationId);
        final log = await runs.activeRunFor(
          workspaceId: workspaceId,
          conversationId: conversationId,
          role: role,
        );
        return {
          'log': log == null || log.workspaceId != workspaceId
              ? null
              : agentRunLogToWire(log),
        };
      },
    ),
  ];
}
