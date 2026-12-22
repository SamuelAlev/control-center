/// The run an Agents panel row points at, plus enough shape for the host to
/// decide what "open" means.
///
/// The conversation's own agent IS the conversation, so opening it brings
/// the chat forward. Anything else (a lane's own subagent run, a checker,
/// the agent's raw timeline from the row menu) opens the run-activity tab.
///
/// Its own file so `ide_sidebar → general_panel → agents_section` stays acyclic.
typedef AgentRunTarget = ({
  /// The run being opened; empty when the target is the conversation itself.
  String runId,

  /// The row's label: the conversation's title, or a nested run's summary.
  /// Shown on the tab before any data lands and after a restore even if the
  /// run row is gone.
  String label,

  /// Whether the run opens in its own activity tab rather than the chat.
  bool isSubAgent,
});
