import 'package:cc_domain/core/domain/ports/mode_resolver.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mode_tool_policy.dart';

/// MCP-layer per-mode tool allow-list guard (keys off `conversations.mode`).
///
/// Mode is server-authoritative: it is read from the conversation the call's
/// scope names (a run's scope always names its own). Allow-lists live in
/// [ModeToolPolicy] (shared with the harness); new mutating tools default to
/// denied.
class ModeToolGuard {
  /// Creates a new [ModeToolGuard].
  ModeToolGuard(this._resolver);

  final ModeResolver _resolver;

  /// Resolves the caller's conversation mode server-side, or `null` when there
  /// is no conversation to scope to (an unscoped call — treated as
  /// unrestricted, same as chat). Pair it with [isAllowed]; when checking many
  /// tools at once (e.g. `list_my_tools`) resolve the mode from the DB exactly
  /// once instead of per tool. [workspaceId] scopes every lookup.
  Future<Mode?> resolveMode({
    required String workspaceId,
    String? conversationId,
  }) async {
    if (conversationId == null || conversationId.isEmpty) {
      return null;
    }
    return _resolver.resolveForConversation(workspaceId, conversationId);
  }

  /// Whether [toolName] is permitted in [mode]. Pure and in-memory; delegates
  /// to the shared [ModeToolPolicy] table.
  bool isAllowed(String toolName, Mode mode) =>
      ModeToolPolicy.isAllowed(toolName, mode);

  /// The refusal message surfaced when [toolName] is blocked in [mode]. Only
  /// meaningful when [isAllowed] returns false; returns an empty string for the
  /// unrestricted [Mode.chat].
  String refusalMessage(String toolName, Mode mode) => switch (mode) {
    Mode.chat => '',
    Mode.review =>
      'Tool `$toolName` is not available in a review-mode conversation. '
          'Review spaces are restricted to commentary, suggestions, '
          'ticket creation and delegation — not mutations of unrelated '
          'state. If you need to take action on the result of this review, '
          'finalize the review and let the user act on the published '
          'summary.',
    Mode.plan =>
      'Tool `$toolName` is not available in a plan-mode conversation. Plan '
          'agents produce a plan and do not execute. To begin executing, '
          'call `exit_plan_mode` to request approval — a human must approve '
          'before this conversation leaves plan mode and mutating tools '
          'unlock.',
    Mode.orchestrate =>
      'Tool `$toolName` is not available in orchestrate mode. Hand the work '
          'to child conversations instead: start one per independent part '
          'with `spawn_agent` (a title and a self-contained task), follow '
          'them with `agent_wait`, and report what they delivered.',
  };
}
