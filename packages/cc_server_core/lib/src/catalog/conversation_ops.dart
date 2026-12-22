import 'package:cc_domain/cc_domain.dart'
    show NotFoundException, RepoOpKind, ValidationException;
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show WorkspaceDefaultRunSettings;
import 'package:cc_server_core/src/catalog/catalog_wire.dart'
    show conversationToWire;
import 'package:cc_server_core/src/catalog/run_settings_wire.dart';
import 'package:cc_server_core/src/spaces/space_control_service.dart';

/// The conversation ops of a space: `conversation.ensure`, `.create`,
/// `.setMode`, `.rename`, `.archive`, `.getById` and `.list`. Every change
/// goes through [spaces] (the gates the agent tools pass too); a read asks
/// the space gate ([assertSpaceOwned]) of the conversation's own space.
///
/// - `conversation.archive {conversation_id, reopen?}` archives (or, with
///   `reopen: true`, reopens) a root with its whole tree, its runs stopped
///   first; on a child it is refused (`conversation_child_archive`).
/// - `conversation.setMode` on a child is refused
///   (`conversation_child_mode`); `conversation.rename` of a child follows
///   the title rules of a spawn (`agent_title_invalid`, `agent_title_taken`).
/// - `conversation.list {space_id, roots_only?}`: with `roots_only: true`
///   none of the space's child conversations.
/// - `conversation.create {space_id, title, mode?, anchor_message_id?,
///   run_settings?}`: `run_settings` the workspace cannot run are refused
///   (`run_settings_unavailable`); given, they are the conversation's own
///   and, in a workspace with no default, its default too by the rule of
///   `conversation.setRunSettings` ([WorkspaceDefaultRunSettings.adoptPick])
///   when the caller may post in the space and it is not a thread.
///   → `{conversation, workspace_default_set}`.
/// - In an archived space `conversation.create` is refused
///   (`space_archived`), and `conversation.ensure` answers its newest
///   archived root (refused with `space_archived` when it has none).
List<RepoOp> buildConversationOps({
  required ConversationRepository conversations,
  required SpaceControlService spaces,
  required Future<bool> Function(String workspaceId, RunSettings settings)
  modelAvailable,
  required WorkspaceDefaultRunSettings defaults,
  required Future<void> Function(String ws, String spaceId, String user)
  assertSpaceOwned,
}) => [
  RepoOp(
    name: 'conversation.ensure',
    kind: RepoOpKind.mutate,
    // Idempotent ensure-on-open (like `pr.ensureSpace`) — auditing every
    // space open is noise.
    audited: false,
    requiredArgs: ['space_id'],
    handler: (ctx) async {
      final spaceId = ctx.args['space_id'] as String;
      await assertSpaceOwned(ctx.workspaceId!, spaceId, ctx.userId);
      final conv = await conversations.ensure(
        workspaceId: ctx.workspaceId!,
        spaceId: spaceId,
      );
      return {'conversation': conversationToWire(conv)};
    },
  ),
  RepoOp(
    name: 'conversation.create',
    kind: RepoOpKind.mutate,
    requiredArgs: ['space_id', 'title'],
    handler: (ctx) async {
      final anchorMessageId = ctx.args['anchor_message_id'];
      // The mode the caller names. Without one a thread works under the
      // conversation it hangs off and any other conversation starts in chat.
      final modeArg = ctx.args['mode'];
      final workspaceId = ctx.workspaceId!;
      final settings = await runnableSettingsArg(
        ctx.args['run_settings'],
        workspaceId: workspaceId,
        modelAvailable: modelAvailable,
      );
      final conv = await spaces.createConversation(
        workspaceId: workspaceId,
        userId: ctx.userId,
        spaceId: ctx.args['space_id'] as String,
        title: ctx.args['title'] as String,
        runSettings: settings,
        mode: modeArg is String ? modeNamed(modeArg) : null,
        anchorMessageId: anchorMessageId is String ? anchorMessageId : null,
      );
      // The first default is a pick by a member who may start runs in the
      // space (`post`, as `dispatch.dispatchAgent` asks), on a root: a reader
      // who may only open conversations, and a thread, set none.
      final defaultSet =
          settings != null &&
          !conv.isThread &&
          await spaces.mayPost(workspaceId, conv.spaceId, ctx.userId) &&
          await defaults.adoptPick(
            workspaceId: workspaceId,
            settings: settings,
            conversation: conv,
            userId: ctx.userId,
            deviceId: ctx.deviceId,
            via: 'conversation.create',
          );
      return {
        'conversation': conversationToWire(conv),
        'workspace_default_set': defaultSet,
      };
    },
  ),
  RepoOp(
    name: 'conversation.setMode',
    kind: RepoOpKind.mutate,
    requiredArgs: ['conversation_id', 'mode'],
    handler: (ctx) async {
      await spaces.setConversationMode(
        workspaceId: ctx.workspaceId!,
        userId: ctx.userId,
        conversationId: ctx.args['conversation_id'] as String,
        mode: modeNamed(ctx.args['mode'] as String),
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'conversation.rename',
    kind: RepoOpKind.mutate,
    requiredArgs: ['conversation_id', 'title'],
    handler: (ctx) async {
      await spaces.renameConversation(
        workspaceId: ctx.workspaceId!,
        userId: ctx.userId,
        conversationId: ctx.args['conversation_id'] as String,
        title: ctx.args['title'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'conversation.archive',
    kind: RepoOpKind.mutate,
    requiredArgs: ['conversation_id'],
    handler: (ctx) async {
      await spaces.setConversationArchived(
        workspaceId: ctx.workspaceId!,
        userId: ctx.userId,
        conversationId: ctx.args['conversation_id'] as String,
        archived: ctx.args['reopen'] != true,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    // Scope-loaded by id: the repository filters on the bound workspace,
    // so a foreign conversation is simply not found. There is no space
    // argument because a caller holding only a conversation id has no
    // space to name — which is what made resolving this through
    // `conversation.list` (with the conversation id passed as `space_id`)
    // fail its ownership check every time.
    name: 'conversation.getById',
    kind: RepoOpKind.read,
    requiredArgs: ['conversation_id'],
    handler: (ctx) async {
      final conversation = await conversations.getById(
        workspaceId: ctx.workspaceId!,
        conversationId: ctx.args['conversation_id'] as String,
      );
      // Its space's gate, derived from the conversation itself.
      if (conversation != null) {
        await assertSpaceOwned(
          ctx.workspaceId!,
          conversation.spaceId,
          ctx.userId,
        );
      }
      return {
        'conversation': conversation == null
            ? null
            : conversationToWire(conversation),
      };
    },
  ),
  RepoOp(
    name: 'conversation.list',
    kind: RepoOpKind.read,
    requiredArgs: ['space_id'],
    handler: (ctx) async {
      final rootsOnly = ctx.args['roots_only'];
      if (rootsOnly != null && rootsOnly is! bool) {
        throw const ValidationException('roots_only must be a boolean.');
      }
      final list = await spaces.listConversations(
        workspaceId: ctx.workspaceId!,
        userId: ctx.userId,
        spaceId: ctx.args['space_id'] as String,
        rootsOnly: rootsOnly == true,
      );
      return {'conversations': list.map(conversationToWire).toList()};
    },
  ),
];

/// `conversation.watchForSpace {space_id}`: the space's conversations
/// (threads and child conversations included) as `{conversations}` frames.
/// The read gate is asked at the start and again whenever the space's
/// access moves ([guardSpace]): a frame carries titles and each child's
/// task, so none reaches someone who lost the space.
WatchQuery conversationsForSpaceWatch({
  required Stream<List<Conversation>> Function(String ws, String spaceId) watch,
  required Future<void> Function(String ws, String spaceId, String user)
  assertSpaceOwned,
  required Stream<Map<String, dynamic>> Function(
    String workspaceId,
    String userId,
    String spaceId,
    Stream<Map<String, dynamic>> source,
  )
  guardSpace,
}) => WatchQuery(
  name: 'conversation.watchForSpace',
  handler: (ctx) async* {
    final spaceId = ctx.args['space_id'] as String?;
    if (spaceId == null) {
      throw const NotFoundException('Missing space_id');
    }
    await assertSpaceOwned(ctx.workspaceId!, spaceId, ctx.userId);
    yield* guardSpace(
      ctx.workspaceId!,
      ctx.userId,
      spaceId,
      watch(
        ctx.workspaceId!,
        spaceId,
      ).map((list) => {'conversations': list.map(conversationToWire).toList()}),
    );
  },
);

/// The [Mode] named [name], refused when there is none.
Mode modeNamed(String name) =>
    Mode.values.asNameMap()[name] ??
    (throw ValidationException('Unknown mode "$name".'));
