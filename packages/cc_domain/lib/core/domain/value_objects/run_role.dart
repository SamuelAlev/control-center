/// What a run does in its conversation.
///
/// It is not an identity: who runs is the conversation. [agent] is the
/// conversation's own agent; [checker] is a read-only run that checks a goal
/// or the space's work in that conversation, on the checker's run settings
/// and with a fresh history.
enum RunRole {
  /// The conversation's own agent.
  agent('agent'),

  /// A read-only check of the conversation's work.
  checker('checker');

  const RunRole(this.wire);

  /// The stored/wire value (`agent` | `checker`).
  final String wire;

  /// Parses a stored/wire value; null for anything else.
  static RunRole? tryParse(String? value) {
    for (final role in RunRole.values) {
      if (role.wire == value) {
        return role;
      }
    }
    return null;
  }

  /// Parses a stored/wire value; an unknown or missing value reads as
  /// [agent].
  static RunRole fromWire(String? value) => tryParse(value) ?? RunRole.agent;
}
