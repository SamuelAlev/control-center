import 'package:cc_data/src/run_refusals.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// A person's actions on a child conversation (one another conversation's
/// agent started), over the `conversation.stopChildRun` and
/// `conversation.closeChild` ops. Both need write access on the space; the
/// server refuses a root with `conversation_not_child`.
class RpcChildConversationActions {
  /// Creates the actions over [_client].
  RpcChildConversationActions(this._client);

  final RemoteRpcClient _client;

  /// Stops the child's live run, as the person. The child stays open (its
  /// state goes back to idle) and its later wakes wait until the person
  /// writes in it.
  Future<void> stopRun({
    required String workspaceId,
    required String conversationId,
  }) => _client.callForRun('conversation.stopChildRun', {
    'workspace_id': workspaceId,
    'conversation_id': conversationId,
  });

  /// Closes the child for good: its run stops, its pending wakes are
  /// cancelled and its parent can no longer write to it. Writing in it
  /// later reopens it while the root has room for another child.
  Future<void> close({
    required String workspaceId,
    required String conversationId,
  }) => _client.callForRun('conversation.closeChild', {
    'workspace_id': workspaceId,
    'conversation_id': conversationId,
  });
}
