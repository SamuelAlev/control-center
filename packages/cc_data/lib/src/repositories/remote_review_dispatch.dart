import 'package:cc_data/src/run_refusals.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Starts a review-fix run in a space over the RPC client — the thin-client
/// "send findings to an agent" path.
///
/// Forwards to the host's `dispatch.reviewFeedbackAgent` op. The agent process
/// spawns SERVER-SIDE via the flutter-bound dispatch stack, so the op is wired
/// only by a host that owns it (the desktop in-process host). Against a HEADLESS
/// server (which omits the op) the call fails loudly and the web client surfaces
/// an honest "runs on the server host" state. The agent's reply streams back
/// through the space's existing `messaging.watchMessages` subscription.
///
/// Carries no `workspace_id` and no working directory: the op is
/// workspace-scoped, so the host injects the authoritative bound workspace per
/// session and resolves the working directory from it server-side — a client
/// can never aim the agent at an arbitrary directory (the workspace-isolation
/// invariant).
class RemoteReviewDispatch {
  /// Creates a [RemoteReviewDispatch] over [_client].
  RemoteReviewDispatch(this._client);

  final RemoteRpcClient _client;

  /// Starts a run with [prompt] in [spaceId] (server-side), optionally in a
  /// [conversationId] parenthesis so the fix stays off the main review
  /// conversation. The run takes the conversation's model, else the
  /// workspace default.
  Future<void> dispatch({
    required String prompt,
    required String spaceId,
    String? conversationId,
  }) => _client.callForRun('dispatch.reviewFeedbackAgent', {
    'prompt': prompt,
    'space_id': spaceId,
    'conversation_id': ?conversationId,
  });
}
