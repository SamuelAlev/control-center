import 'package:cc_domain/core/domain/value_objects/mode.dart';

/// Resolves the [Mode] of a conversation within one workspace.
///
/// Consulted by:
///   * the sandbox dispatch adapter, to carve filesystem write-allow rules.
///   * the MCP tool guard, to gate which tools may be called.
///   * the prompt builder, to inject mode-specific system blocks.
///
/// Implementations must return `Mode.chat` when `conversationId` is `null`
/// or the row is missing: a dispatch outside any conversation (a one-off
/// agent) has no mode to be held to.
abstract interface class ModeResolver {
  /// Returns the mode for `conversationId` within `workspaceId`, or `Mode.chat`
  /// if the id is null or the row cannot be found in that workspace.
  ///
  /// The id resolves only inside `workspaceId`: a conversation of another
  /// workspace is not found and the default applies. A space id names no
  /// conversation and resolves to the default too.
  Future<Mode> resolveForConversation(
    String workspaceId,
    String? conversationId,
  );
}
