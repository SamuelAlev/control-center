/// Conversation-scoped behavior mode.
///
/// Stored on the conversation row (`conversations.mode`), so the same agent
/// can act in different modes across the conversations of one space.
///
/// The mode is only the *key*. What it guarantees — tool surface, required
/// output verb, denied effect classes, sandbox posture, prompt block — is
/// declared once in `ModeCapabilityProfile` and projected from there. This enum
/// deliberately carries no policy of its own: a `loopPolicy` getter used to
/// live here and it was one of five independent copies of the same fact.
///
/// * [chat]   — default. No extra constraints; agent dir + `/tmp` are writable, all MCP tools available.
/// * [review] — read-only PR review. Sandbox denies all writes; MCP guard restricts the agent to a curated allow-list of review/comms tools.
/// * [plan]   — read-only worktree. The agent must NOT write the worktree; the plan is delivered by `submit_plan` as a typed `PlanDocument`.
/// * [orchestrate] — the agent splits the work across child conversations. Read/research plus the five child tools (`spawn_agent`, `agent_send`, `agent_wait`, `agent_list`, `agent_stop`); it follows its children and reports, and never edits the worktree itself (sandbox is plan-equivalent).
enum Mode {
  /// Default conversation mode (no extra constraints).
  chat,

  /// Read-only PR review mode.
  review,

  /// Plan-authoring mode — fully read-only worktree.
  plan,

  /// Splits the work across child conversations and follows them.
  orchestrate;

  /// Parses the database serialization. Unknown / null → [chat].
  static Mode fromDbValue(String? raw) {
    for (final m in values) {
      if (m.name == raw) {
        return m;
      }
    }
    return chat;
  }

  /// Serializes for the `conversations.mode` column.
  String toDbValue() => name;
}
