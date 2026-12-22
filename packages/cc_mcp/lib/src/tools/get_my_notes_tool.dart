import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_mcp/src/tools/caller_agent.dart';

/// MCP tool that reads the working notes of the calling agent's
/// conversation.
class GetMyNotesTool extends McpTool {
  /// Creates a [GetMyNotesTool].
  GetMyNotesTool({required this._repository});

  final AgentWorkingMemoryRepository _repository;

  @override
  String get name => 'get_my_notes';

  /// The conversation is the calling run's own, from its attested scope.
  @override
  Set<String> get requiredScopeKeys => callerAgentScopeKeys;

  @override
  String get description =>
      "Reads this conversation's working notes, which every agent of the "
      'conversation shares.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'The workspace ID.'},
      ...callerAgentProperties,
    },
    'required': ['workspace_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    final caller = callerAgentOf(arguments);
    if (caller == null) {
      return callerAgentRefusal(name);
    }

    final memory = await _repository.getByConversation(
      workspaceId,
      caller.conversationId,
    );

    if (memory == null) {
      return CallResult.success(
        jsonEncode({
          'workspace_id': workspaceId,
          'conversation_id': caller.conversationId,
          'content': null,
          'message': 'No working notes in this conversation yet.',
        }),
      );
    }

    return CallResult.success(
      jsonEncode({
        'workspace_id': workspaceId,
        'conversation_id': caller.conversationId,
        'content': memory.content,
        'updated_at': memory.updatedAt.toIso8601String(),
      }),
    );
  }
}
