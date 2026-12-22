import 'package:cc_domain/cc_domain.dart' show NotFoundException;
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_host/cc_host.dart' show WatchQuery;
import 'package:cc_server_core/src/catalog/catalog_wire.dart'
    show agentWorkingMemoryToWire;

/// `agent_working_memory.watchByConversation {conversation_id}` (watch):
/// `{memory}`, the conversation's working notes, for as long as the caller
/// may read its space. [requireConversationSpace] checks the space once and
/// names it; [guardSpace] ends the stream when the caller loses read on it
/// (a grant moved, the space turned hidden).
WatchQuery workingMemoryWatchByConversation({
  required AgentWorkingMemoryRepository memories,
  required Future<String> Function(
    String workspaceId,
    String userId,
    String conversationId,
  )
  requireConversationSpace,
  required Stream<Map<String, dynamic>> Function(
    String workspaceId,
    String userId,
    String spaceId,
    Stream<Map<String, dynamic>> source,
  )
  guardSpace,
}) => WatchQuery(
  name: 'agent_working_memory.watchByConversation',
  handler: (ctx) async* {
    final workspaceId = ctx.workspaceId!;
    final conversationId = ctx.args['conversation_id'] as String?;
    if (conversationId == null || conversationId.isEmpty) {
      throw const NotFoundException('Missing conversation_id');
    }
    final spaceId = await requireConversationSpace(
      workspaceId,
      ctx.userId,
      conversationId,
    );
    yield* guardSpace(
      workspaceId,
      ctx.userId,
      spaceId,
      memories
          .watchByConversation(workspaceId, conversationId)
          .map(
            (memory) => {
              'memory': memory == null
                  ? null
                  : agentWorkingMemoryToWire(memory),
            },
          ),
    );
  },
);
