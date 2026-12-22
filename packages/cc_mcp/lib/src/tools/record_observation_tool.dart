import 'dart:convert';

import 'package:cc_domain/core/domain/entities/agent_working_memory.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_mcp/src/tools/caller_agent.dart';
import 'package:uuid/uuid.dart';

/// MCP tool that appends an observation to the working notes of the calling
/// agent's conversation.
class RecordObservationTool extends McpTool {
  /// Creates a [RecordObservationTool].
  RecordObservationTool({required this._repository});

  final AgentWorkingMemoryRepository _repository;

  @override
  String get name => 'record_observation';

  /// The conversation is the calling run's own, from its attested scope.
  @override
  Set<String> get requiredScopeKeys => callerAgentScopeKeys;

  @override
  String get description =>
      "Appends an observation to this conversation's working notes, which "
      'every agent of the conversation shares.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'The workspace ID.'},
      ...callerAgentProperties,
      'content': {
        'type': 'string',
        'description': 'The observation to record.',
      },
    },
    'required': ['workspace_id', 'content'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    final observation = arguments['content'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (observation is! String) {
      return CallResult.error('Missing or invalid argument: content');
    }

    final caller = callerAgentOf(arguments);
    if (caller == null) {
      return callerAgentRefusal(name);
    }

    final existing = await _repository.getByConversation(
      workspaceId,
      caller.conversationId,
    );
    final now = DateTime.now();
    final updatedContent = existing != null
        ? '${existing.content}\n- $observation'
        : '- $observation';

    final memory = AgentWorkingMemory(
      id: existing?.id ?? const Uuid().v4(),
      workspaceId: workspaceId,
      conversationId: caller.conversationId,
      content: updatedContent,
      updatedAt: now,
    );

    await _repository.upsert(memory);

    return CallResult.success(
      jsonEncode({
        'status': 'recorded',
        'conversation_id': caller.conversationId,
        'observation_length': observation.length,
      }),
    );
  }
}
