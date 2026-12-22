import 'package:cc_domain/features/dispatch/domain/context/context_inspection.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Reads the server-side context-window breakdown over the RPC client.
///
/// Workspace, space and conversation are explicit request arguments. The host
/// authorizes the workspace; inspection verifies conversation ownership before
/// reading the context. Backs the `context.inspect` op in the host catalog.
///
/// The payload carries only the PERSISTENT context (system prompt, rules,
/// skills, tool surface, subagents, memory); the conversation segment is
/// composed client-side from the live messages, so the meter stays live
/// without an RPC per message.
class RemoteContextRepository {
  /// Creates a [RemoteContextRepository] over [_client].
  RemoteContextRepository(this._client);

  final RemoteRpcClient _client;

  /// The persistent context breakdown for the agent of [conversationId]
  /// inside [spaceId] and [workspaceId].
  ///
  /// [includeContent] asks the server to carry every part's verbatim text (the
  /// explorer); the default summary carries counts only.
  Future<ContextInspection> inspect({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    bool includeContent = false,
  }) async {
    final data = await _client.call('context.inspect', {
      'workspace_id': workspaceId,
      'space_id': spaceId,
      'conversation_id': conversationId,
      'include_content': includeContent,
    });
    return ContextInspection.fromJson(
      (data['inspection'] as Map).cast<String, dynamic>(),
    );
  }
}
