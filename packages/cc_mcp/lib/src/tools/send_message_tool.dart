import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_mcp/src/mcp_scoped_tool.dart';
import 'package:cc_mcp/src/tools/hidden_spaces_for_caller.dart';

/// Whether `userId` may post in a space (the space's `post` permission).
typedef MayPostInSpace =
    Future<bool> Function({
      required String workspaceId,
      required String spaceId,
      required String userId,
    });

/// Send space message tool.
///
/// A run posts only where the person it acts for could: never into a space
/// that person may not read ([HiddenSpacesForCaller]), and into a space other
/// than the one the run works in only when that person may post there
/// ([MayPostInSpace]). Either refusal reads as a missing space.
class SendSpaceMessageTool extends McpScopedTool {
  /// Creates a new [Send space message tool]. A host that wires neither gate
  /// checks only that the space is the workspace's.
  SendSpaceMessageTool({
    required this._repository,
    this._hiddenSpaces,
    this._mayPost,
  });

  final MessagingRepository _repository;
  final HiddenSpacesForCaller? _hiddenSpaces;
  final MayPostInSpace? _mayPost;

  /// The in-process harness's call carries its run's attested scope.
  @override
  Future<CallResult> callForRun(
    Map<String, dynamic> arguments,
    McpCallScope scope, {
    Future<void>? abandoned,
  }) =>
      callScoped(arguments, McpCallContext(scope: scope), abandoned: abandoned);

  @override
  String get name => 'send_message';

  /// Not for scripts: it posts into a space as an agent, and the space's agents
  /// answer (see [McpTool.scriptCallable]).
  @override
  bool get scriptCallable => false;

  @override
  bool get isMutating => true;

  @override
  String get description =>
      'Sends a message into a space as the calling agent. The space '
      'must belong to the given workspace. Pass conversation_id to target a '
      'specific conversation (stream) inside the space — for example a thread '
      'opened with start-thread semantics; omit it to post into the space\'s '
      'standing conversation. Supersedes the old send_channel_message tool.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': 'The workspace the space must belong to.',
      },
      'space_id': {'type': 'string', 'description': 'The space ID.'},
      // One of `McpCallScope.callerIdentityKeys`: an agent run always sends
      // as itself.
      'sender_id': {
        'type': 'string',
        'description':
            'Set by Control Center to the calling agent; any value you pass '
            'is replaced.',
      },
      'content': {'type': 'string', 'description': 'Message content.'},
      McpCallScope.callerConversationKey: callerConversationProperty,
      'conversation_id': {
        'type': 'string',
        'description':
            'Optional conversation (stream) id inside the space. Omit to use '
            'the standing conversation.',
      },
    },
    'required': ['workspace_id', 'space_id', 'sender_id', 'content'],
  };

  @override
  Future<CallResult> runScoped(
    Map<String, dynamic> arguments,
    McpCallContext context, {
    Future<void>? abandoned,
  }) async {
    final rawWorkspaceId = arguments['workspace_id'];
    if (rawWorkspaceId is! String || rawWorkspaceId.isEmpty) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    final rawSpaceId = arguments['space_id'];
    if (rawSpaceId is! String) {
      return CallResult.error(
        'Missing or invalid argument: space_id (expected string)',
      );
    }
    final rawSenderId = arguments['sender_id'];
    if (rawSenderId is! String) {
      return CallResult.error(
        'Missing or invalid argument: sender_id (expected string)',
      );
    }
    final rawContent = arguments['content'];
    if (rawContent is! String) {
      return CallResult.error(
        'Missing or invalid argument: content (expected string)',
      );
    }
    final workspaceId = rawWorkspaceId;
    final spaceId = rawSpaceId;
    final senderId = rawSenderId;
    final content = rawContent;

    // A bare space_id proves nothing: reject a space that does not resolve
    // inside the caller's workspace instead of writing across the boundary.
    if (!await _repository.spaceExists(workspaceId, spaceId)) {
      return CallResult.error('Space belongs to a different workspace.');
    }
    // The same words as a space of another workspace: the difference would
    // confirm the space exists.
    final hiddenSpaces = _hiddenSpaces;
    if (hiddenSpaces != null &&
        await isSpaceHiddenFromCaller(
          hiddenSpaces,
          arguments,
          workspaceId: workspaceId,
          spaceId: spaceId,
        )) {
      return CallResult.error('Space belongs to a different workspace.');
    }
    final scope = context.scope;
    final person = (scope?.attested ?? false) ? scope?.actingUserId : null;
    final mayPost = _mayPost;
    if (mayPost != null &&
        person != null &&
        spaceId != scope?.spaceId &&
        !await mayPost(
          workspaceId: workspaceId,
          spaceId: spaceId,
          userId: person,
        )) {
      return CallResult.error('Space belongs to a different workspace.');
    }

    await _repository.sendMessage(
      workspaceId: workspaceId,
      spaceId: spaceId,
      senderId: senderId,
      content: content,
      senderType: 'agent',
      conversationId: arguments['conversation_id'] is String
          ? arguments['conversation_id'] as String
          : null,
    );

    return CallResult.success(
      jsonEncode({
        'space_id': spaceId,
        'sender_id': senderId,
        'status': 'sent',
      }),
    );
  }
}
