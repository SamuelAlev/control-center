/// The role an agent played in a persisted run, for cost/usage attribution.
///
/// * [main] — a run of a root conversation's agent (a conversation a person,
///   a pipeline, a ticket or a bridge started).
/// * [sub] — a run of a child conversation's agent, or a subagent of a run's
///   own lane (its cost rolls up to the parent run via
///   `AgentRunLog.childCostMicros`).
enum AgentRunRole {
  /// A top-level driving agent run.
  main,

  /// A subagent run spawned by another agent.
  sub;

  /// Parses [value] (an [AgentRunRole] `.name`) into a role,
  /// defaulting to [main] for null/unknown values so a run log without a
  /// role attributes to the main agent.
  static AgentRunRole tryParse(String? value) {
    if (value == null) {
      return AgentRunRole.main;
    }
    return AgentRunRole.values
            .where((r) => r.name == value.toLowerCase())
            .firstOrNull ??
        AgentRunRole.main;
  }
}
