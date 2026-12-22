import 'dart:convert';

import 'package:cc_domain/core/domain/entities/agent_working_memory.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_mcp/src/tools/caller_agent.dart';
import 'package:uuid/uuid.dart';

/// MCP tool that replaces the working notes of the calling agent's
/// conversation.
class UpdateMyNotesTool extends McpTool {
  /// Creates a [UpdateMyNotesTool].
  UpdateMyNotesTool({required this._repository});

  final AgentWorkingMemoryRepository _repository;

  @override
  String get name => 'update_my_notes';

  /// The conversation is the calling run's own, from its attested scope.
  @override
  Set<String> get requiredScopeKeys => callerAgentScopeKeys;

  @override
  String get description =>
      "Replaces this conversation's working notes, which every agent of the "
      'conversation shares. Read them first with get_my_notes.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'The workspace ID.'},
      ...callerAgentProperties,
      'content': {
        'type': 'string',
        'description': 'New content for the notes (markdown).',
      },
    },
    'required': ['workspace_id', 'content'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    final content = arguments['content'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (content is! String) {
      return CallResult.error('Missing content');
    }
    final caller = callerAgentOf(arguments);
    if (caller == null) {
      return callerAgentRefusal(name);
    }

    final existing = await _repository.getByConversation(
      workspaceId,
      caller.conversationId,
    );

    await _repository.upsert(
      AgentWorkingMemory(
        id: existing?.id ?? const Uuid().v4(),
        workspaceId: workspaceId,
        conversationId: caller.conversationId,
        content: content,
        updatedAt: DateTime.now(),
      ),
    );

    return CallResult.success(
      jsonEncode({
        'status': 'updated',
        'conversation_id': caller.conversationId,
      }),
    );
  }
}
