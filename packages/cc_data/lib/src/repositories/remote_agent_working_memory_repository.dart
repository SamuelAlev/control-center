import 'package:cc_domain/cc_domain.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Reads/mutates each conversation's working memory (its notes) over the RPC
/// client instead of a local database.
///
/// Backs the web build and the desktop in REMOTE mode. Every call names its
/// `workspace_id`; a conversation id resolves only inside its own workspace.
/// Mirrors the `agent_working_memory.*` ops + the
/// `agent_working_memory.watchByConversation` /
/// `agent_working_memory.watchByWorkspace` subscriptions in the host catalog.
class RemoteAgentWorkingMemoryRepository {
  /// Creates a [RemoteAgentWorkingMemoryRepository] over [_client].
  RemoteAgentWorkingMemoryRepository(this._client);

  final RemoteRpcClient _client;

  /// The working memory of [conversationId] in [workspaceId], or null.
  Future<AgentWorkingMemoryDto?> getByConversation(
    String workspaceId,
    String conversationId,
  ) async {
    final data = await _client.call('agent_working_memory.getByConversation', {
      'workspace_id': workspaceId,
      'conversation_id': conversationId,
    });
    return _memory(data);
  }

  /// Inserts or updates [memory] (the host owns persistence).
  Future<void> upsert(AgentWorkingMemoryDto memory) => _client.call(
    'agent_working_memory.upsert',
    {'workspace_id': memory.workspaceId, 'memory': memory.toJson()},
  );

  /// Live working memory of [conversationId] in [workspaceId] — a fresh
  /// snapshot on every change (null when none exists yet).
  Stream<AgentWorkingMemoryDto?> watchByConversation(
    String workspaceId,
    String conversationId,
  ) => _client
      .subscribe('agent_working_memory.watchByConversation', {
        'workspace_id': workspaceId,
        'conversation_id': conversationId,
      })
      .map(_memory);

  /// Live working memories across [workspaceId] — a fresh snapshot on every
  /// change.
  Stream<List<AgentWorkingMemoryDto>> watchByWorkspace(String workspaceId) =>
      _client
          .subscribe('agent_working_memory.watchByWorkspace', {
            'workspace_id': workspaceId,
          })
          .map(_memories);

  static AgentWorkingMemoryDto? _memory(Map<String, dynamic> data) {
    final memory = data['memory'];
    return memory is Map
        ? AgentWorkingMemoryDto.fromJson(memory.cast<String, dynamic>())
        : null;
  }

  List<AgentWorkingMemoryDto> _memories(Map<String, dynamic> data) =>
      ((data['memories'] as List?) ?? const [])
          .whereType<Map<Object?, Object?>>()
          .map((m) => AgentWorkingMemoryDto.fromJson(m.cast<String, dynamic>()))
          .toList();
}
