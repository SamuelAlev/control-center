import 'package:cc_domain/cc_domain.dart'
    show
        ChildConversationRefusedException,
        RepoOpKind,
        UndoClass,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show RunActorResolver, WorkspaceDefaultRunSettings;
import 'package:cc_server_core/src/catalog/catalog_wire.dart'
    show conversationToWire;
import 'package:cc_server_core/src/catalog/run_settings_wire.dart';

/// The refusal kind of run settings a workspace cannot run: malformed, or a
/// model no installed lane lists.
const String runSettingsUnavailableKind = RunActorResolver.unavailableKind;

/// A space gate: throws unless [userId] may read (or, for the write gate,
/// post in) space [spaceId] of [workspaceId].
typedef SpaceGate =
    Future<void> Function(String workspaceId, String userId, String spaceId);

/// A conversation's run settings and a person's hold on a child
/// conversation:
///
/// - `conversation.setRunSettings {conversation_id, run_settings}`: the
///   model the conversation's agent runs on from its next run, or null for
///   the workspace default. `run_settings` must be present (null is said
///   explicitly). Needs `post` on the conversation's space; refused with
///   `run_settings_unavailable` for settings the workspace cannot run. On a
///   root conversation of a workspace with no default run settings, the
///   settings become the default too (first pick wins, never replaced;
///   [WorkspaceDefaultRunSettings.adoptPick]).
///   → `{ok, workspace_default_set}`.
/// - `conversation.stopChildRun {conversation_id}`: stops the child's live
///   run and its queued descendants, as the person; the child stays open
///   and takes the person's next message. → `{conversation}`.
/// - `conversation.closeChild {conversation_id}`: closes the child and every
///   descendant (`stopped`); a person's message reopens it.
///   → `{conversation}`.
///
/// The two child ops need `post` on the conversation's space and refuse a
/// root conversation with `conversation_not_child`. The conversation is
/// looked up in the caller's workspace: an id from another workspace is a
/// [WorkspaceMismatchException].
List<RepoOp> buildChildConversationOps({
  required ConversationRepository conversations,
  required WorkspaceDefaultRunSettings defaults,
  required SubAgentPort children,
  required Future<bool> Function(String workspaceId, RunSettings settings)
  modelAvailable,
  required SpaceGate requireSpaceWrite,
}) {
  Future<Conversation> conversationOf(
    String workspaceId,
    Object? conversationId,
  ) async {
    if (conversationId is! String || conversationId.isEmpty) {
      throw const ValidationException('conversation_id is required');
    }
    final conversation = await conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    if (conversation == null || conversation.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Conversation not found in this workspace',
      );
    }
    return conversation;
  }

  Future<Conversation> writable(RepoOpContext ctx) async {
    final conversation = await conversationOf(
      ctx.workspaceId!,
      ctx.args['conversation_id'],
    );
    await requireSpaceWrite(ctx.workspaceId!, ctx.userId, conversation.spaceId);
    return conversation;
  }

  Future<Map<String, dynamic>> fresh(String workspaceId, String id) async {
    final conversation = await conversations.getById(
      workspaceId: workspaceId,
      conversationId: id,
    );
    return {
      'conversation': conversation == null
          ? null
          : conversationToWire(conversation),
    };
  }

  return [
    RepoOp(
      name: 'conversation.setRunSettings',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['conversation_id'],
      minRole: WorkspaceRole.member,
      handler: (ctx) async {
        final workspaceId = ctx.workspaceId!;
        if (!ctx.args.containsKey('run_settings')) {
          throw const ValidationException(
            'run_settings is required: run settings, or null for the '
            'workspace default.',
            code: runSettingsUnavailableKind,
          );
        }
        final conversation = await writable(ctx);
        final settings = await runnableSettingsArg(
          ctx.args['run_settings'],
          workspaceId: workspaceId,
          modelAvailable: modelAvailable,
        );
        await conversations.setRunSettings(
          workspaceId: workspaceId,
          conversationId: conversation.id,
          runSettings: settings,
        );
        final defaultSet =
            settings != null &&
            await defaults.adoptPick(
              workspaceId: workspaceId,
              settings: settings,
              conversation: conversation,
              userId: ctx.userId,
              deviceId: ctx.deviceId,
              via: 'conversation.setRunSettings',
            );
        return {'ok': true, 'workspace_default_set': defaultSet};
      },
    ),
    RepoOp(
      name: 'conversation.stopChildRun',
      kind: RepoOpKind.mutate,
      undoClass: UndoClass.irreversible,
      requiredArgs: const ['conversation_id'],
      minRole: WorkspaceRole.member,
      handler: (ctx) async {
        final conversation = await writable(ctx);
        // A root's run is stopped from its own composer; this op is the
        // child row's Stop, so a root is refused as `closeChild` refuses it.
        if (!conversation.isChild) {
          throw const ChildConversationRefusedException(
            'Only a child conversation is stopped here.',
            kind: ChildConversationRefusedException.notChildKind,
          );
        }
        await children.stopRunForPerson(
          workspaceId: ctx.workspaceId!,
          conversationId: conversation.id,
          userId: ctx.userId,
        );
        return fresh(ctx.workspaceId!, conversation.id);
      },
    ),
    RepoOp(
      name: 'conversation.closeChild',
      kind: RepoOpKind.mutate,
      undoClass: UndoClass.irreversible,
      requiredArgs: const ['conversation_id'],
      minRole: WorkspaceRole.member,
      handler: (ctx) async {
        final conversation = await writable(ctx);
        final closed = await children.closeChild(
          workspaceId: ctx.workspaceId!,
          conversationId: conversation.id,
          userId: ctx.userId,
        );
        return {'conversation': conversationToWire(closed)};
      },
    ),
  ];
}
