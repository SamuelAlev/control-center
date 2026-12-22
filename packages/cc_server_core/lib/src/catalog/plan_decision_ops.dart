import 'package:cc_domain/cc_domain.dart'
    show RepoOpKind, UndoClass, ValidationException, WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show PlanDecisionService;
import 'package:cc_server_core/src/catalog/catalog_wire.dart'
    show planDocumentToWire;
import 'package:cc_server_core/src/catalog/child_conversation_ops.dart'
    show SpaceGate;

/// A person's answer to a plan delivered in a conversation, and the plan as
/// they watch it:
///
/// - `messaging.approvePlan {conversation_id, plan_id}`: the plan is
///   approved and the conversation's own agent starts carrying it out as the
///   person ([PlanDecisionService.approve]). → `{run_id}`, null when the run
///   could not start (a system row in the conversation says why).
/// - `messaging.rejectPlan {conversation_id, plan_id, reason?}`: the plan is
///   rejected; no run starts. → `{ok: true}`.
/// - `messaging.planById {conversation_id, plan_id}` (watch): frames
///   `{plan}` ([planDocumentToWire], null once it is gone or belongs to
///   another conversation).
///
/// Approve and reject need `post` on the conversation's space and refuse a
/// plan that is no longer proposed with `plan_already_decided`; the watch
/// needs read on the space for as long as it is open ([guardSpace] ends it
/// when the caller loses read). The conversation is looked up in the
/// caller's workspace: an id from another workspace is a
/// [WorkspaceMismatchException].
({List<RepoOp> ops, List<WatchQuery> watches}) buildPlanDecisionOps({
  required ConversationRepository conversations,
  required PlanDocumentRepository plans,
  required PlanDecisionService decisions,
  required SpaceGate requireSpace,
  required SpaceGate requireSpaceWrite,
  required Stream<Map<String, dynamic>> Function(
    String workspaceId,
    String userId,
    String spaceId,
    Stream<Map<String, dynamic>> source,
  )
  guardSpace,
}) {
  Future<Conversation> conversationOf(
    String workspaceId,
    Map<String, dynamic> args,
  ) async {
    final id = args['conversation_id'];
    if (id is! String || id.isEmpty) {
      throw const ValidationException('conversation_id is required');
    }
    final conversation = await conversations.getById(
      workspaceId: workspaceId,
      conversationId: id,
    );
    if (conversation == null || conversation.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Conversation not found in this workspace',
      );
    }
    return conversation;
  }

  String planIdOf(Map<String, dynamic> args) {
    final id = args['plan_id'];
    if (id is! String || id.isEmpty) {
      throw const ValidationException('plan_id is required');
    }
    return id;
  }

  Future<Conversation> writable(RepoOpContext ctx) async {
    final conversation = await conversationOf(ctx.workspaceId!, ctx.args);
    await requireSpaceWrite(ctx.workspaceId!, ctx.userId, conversation.spaceId);
    return conversation;
  }

  return (
    ops: [
      RepoOp(
        name: 'messaging.approvePlan',
        kind: RepoOpKind.mutate,
        undoClass: UndoClass.irreversible,
        requiredArgs: const ['conversation_id', 'plan_id'],
        minRole: WorkspaceRole.member,
        handler: (ctx) async {
          final conversation = await writable(ctx);
          final runId = await decisions.approve(
            workspaceId: ctx.workspaceId!,
            conversationId: conversation.id,
            planId: planIdOf(ctx.args),
            userId: ctx.userId,
          );
          return {'run_id': runId};
        },
      ),
      RepoOp(
        name: 'messaging.rejectPlan',
        kind: RepoOpKind.mutate,
        undoClass: UndoClass.irreversible,
        requiredArgs: const ['conversation_id', 'plan_id'],
        minRole: WorkspaceRole.member,
        handler: (ctx) async {
          final conversation = await writable(ctx);
          final reason = ctx.args['reason'];
          await decisions.reject(
            workspaceId: ctx.workspaceId!,
            conversationId: conversation.id,
            planId: planIdOf(ctx.args),
            reason: reason is String ? reason : null,
          );
          return {'ok': true};
        },
      ),
    ],
    watches: [
      WatchQuery(
        name: 'messaging.planById',
        minRole: WorkspaceRole.member,
        handler: (ctx) async* {
          final workspaceId = ctx.workspaceId!;
          final conversation = await conversationOf(workspaceId, ctx.args);
          final planId = planIdOf(ctx.args);
          await requireSpace(workspaceId, ctx.userId, conversation.spaceId);
          yield* guardSpace(
            workspaceId,
            ctx.userId,
            conversation.spaceId,
            plans
                .watchById(workspaceId, planId)
                .map(
                  (plan) => {
                    'plan':
                        plan == null || plan.conversationId != conversation.id
                        ? null
                        : planDocumentToWire(plan),
                  },
                ),
          );
        },
      ),
    ],
  );
}
