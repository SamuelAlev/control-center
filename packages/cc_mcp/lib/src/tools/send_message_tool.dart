import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_mcp/src/mcp_scoped_tool.dart';
import 'package:cc_mcp/src/tools/hidden_spaces_for_caller.dart';

/// Send space message tool: a run posts a message into its own
/// conversation, as itself.
///
/// The space and the conversation are the run's own, filled from its scope
/// (forced: a value the model passes is replaced), and the sender is the
/// calling conversation. A run never writes into another conversation with
/// it: a foreign row in a conversation's history would read as that
/// conversation's own words. Children and parents talk through the bus
/// (`agent_send`), whose text reaches a model only inside the wake-data
/// envelope. A space the person the run acts for can no longer read is
/// refused ([HiddenSpacesForCaller]).
class SendSpaceMessageTool extends McpScopedTool {
  /// Creates a new [Send space message tool]. A host that wires no gate
  /// checks only that the space is the workspace's.
  SendSpaceMessageTool({required this._repository, this._hiddenSpaces});

  final MessagingRepository _repository;
  final HiddenSpacesForCaller? _hiddenSpaces;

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

  /// Not for scripts: it posts into the conversation as its agent (see
  /// [McpTool.scriptCallable]).
  @override
  bool get scriptCallable => false;

  @override
  bool get isMutating => true;

  /// The run's own space and conversation, whatever the model passes.
  @override
  Set<String> get forcedScopeKeys => const {'space_id', 'conversation_id'};

  @override
  Set<String> get requiredScopeKeys => const {
    'workspace_id',
    'space_id',
    'conversation_id',
  };

  @override
  String get description =>
      'Posts a message into this conversation as you, before your final '
      'answer (a progress note a person should see now). workspace_id, '
      'space_id and conversation_id are filled from the session; values you '
      'pass for them are ignored. To reach a child conversation or your '
      'parent use agent_send.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': 'The workspace the space must belong to.',
      },
      'space_id': {
        'type': 'string',
        'description': 'This run\'s space. Filled from the session.',
      },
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
        'description': 'This run\'s conversation. Filled from the session.',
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
    final conversationId = arguments['conversation_id'];
    if (conversationId is! String ||
        conversationId.isEmpty ||
        conversationId != senderId) {
      return CallResult.error(
        'send_message posts only into the calling run\'s own conversation.',
      );
    }

    await _repository.sendMessage(
      workspaceId: workspaceId,
      spaceId: spaceId,
      senderId: senderId,
      content: content,
      senderType: 'agent',
      conversationId: conversationId,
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
