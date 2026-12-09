import 'dart:convert';

import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_mcp/src/tools/hidden_spaces_for_caller.dart';

/// Get space messages tool.
class GetSpaceMessagesTool extends McpTool {
  /// Creates a new [Get space messages tool].
  GetSpaceMessagesTool({
    required this._repository,
    required this._hiddenSpaces,
  });

  final MessagingRepository _repository;

  /// Review spaces of pull requests the run's requester cannot see.
  final HiddenSpacesForCaller _hiddenSpaces;

  @override
  String get name => 'get_messages';

  @override
  String get description =>
      'Fetches messages from a space, optionally limited. Pass conversation_id '
      'to read a specific conversation (stream) inside the space — for '
      'example a thread; omit it to read your own conversation when it is in '
      'this space, or the space\'s standing conversation otherwise.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': 'The workspace the space must belong to.',
      },
      'space_id': {'type': 'string', 'description': 'The space ID.'},
      'conversation_id': {
        'type': 'string',
        'description':
            'The conversation (stream) to read, inside the space — for '
            'example a thread. Defaults to your own conversation when it is '
            'in this space, and to the space\'s standing conversation '
            'otherwise.',
      },
      McpCallScope.callerConversationKey: callerConversationProperty,
      'limit': {
        'type': 'integer',
        'description': 'Maximum number of messages to return (default 50).',
        'default': 50,
      },
    },
    'required': ['workspace_id', 'space_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final rawWorkspaceId = arguments['workspace_id'];
    if (rawWorkspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    final rawSpaceId = arguments['space_id'];
    if (rawSpaceId is! String) {
      return CallResult.error(
        'Missing or invalid argument: space_id (expected string)',
      );
    }
    final workspaceId = rawWorkspaceId;
    final spaceId = rawSpaceId;
    final limit = McpTool.clampLimit(arguments, 50);

    // Workspace isolation (hard invariant): the space MUST belong to the
    // caller's workspace. A bare space_id is NOT proof of ownership — scope
    // it against the workspace's spaces (same pattern as ListSpacesTool).
    // Reject loudly on a foreign/unknown space.
    final spaces = await _repository.watchSpacesByWorkspace(workspaceId).first;
    if (!spaces.any((c) => c.id == spaceId)) {
      return CallResult.error('Space belongs to a different workspace.');
    }
    // An agent acts for its requester: a review space of a pull request
    // that person cannot see is not readable to the run either.
    if (await isSpaceHiddenFromCaller(
      _hiddenSpaces,
      arguments,
      workspaceId: workspaceId,
      spaceId: spaceId,
    )) {
      return CallResult.error(hiddenSpaceRefusal);
    }

    // Which conversation: the one named, else the calling run's own when it
    // lives in this space, else the space's standing one. A run in a side
    // conversation that asked for "the messages" used to get the standing
    // conversation's, which is another piece of work.
    final named = arguments['conversation_id'];
    List<Message> inSpace(List<Message> rows) => [
      // A conversation id is not proof it belongs to [spaceId], which is the
      // space the checks above cleared.
      for (final m in rows)
        if (m.spaceId == spaceId) m,
    ];
    var messages = const <Message>[];
    if (named is String) {
      messages = inSpace(
        await _repository.getMessages(
          workspaceId,
          spaceId,
          conversationId: named,
        ),
      );
    } else {
      final own = callerConversationOf(arguments);
      if (own != null) {
        messages = inSpace(
          await _repository.getMessages(
            workspaceId,
            spaceId,
            conversationId: own,
          ),
        );
      }
      // A running turn is a row of its conversation, so none here means the
      // caller's conversation is in another space (or there is no caller).
      if (messages.isEmpty) {
        messages = await _repository.getMessages(workspaceId, spaceId);
      }
    }

    final list = messages
        .take(limit)
        .map(
          (m) => {
            'id': m.id,
            'content': m.content,
            'sender_id': m.senderId,
            'sender_type': m.senderType.name,
            'message_type': m.messageType.name,
            'metadata': m.metadata,
            'created_at': m.createdAt.toIso8601String(),
          },
        )
        .toList();

    return CallResult.success(
      jsonEncode({'messages': list, 'count': list.length}),
    );
  }
}
