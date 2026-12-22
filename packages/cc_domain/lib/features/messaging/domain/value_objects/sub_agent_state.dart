/// Where a child conversation's agent stands (`conversations.sub_agent_state`).
///
/// Only a child conversation has one; a root conversation's is null. Every
/// write is a compare-and-set from the states it may leave, so a [stopped]
/// that landed first is never overwritten.
enum SubAgentState {
  /// Settled; waits for a message, a person or its parent.
  idle,

  /// Spawned while its parent already ran its maximum; starts when a slot
  /// frees.
  queued,

  /// A run of it is live.
  running,

  /// Closed for good by its parent or a person. Writing in it reopens it
  /// while the root has room for another child.
  stopped;

  /// The stored/wire value.
  String get wire => name;

  /// Parses a stored/wire value; null for anything else.
  static SubAgentState? tryParse(String? value) {
    for (final state in SubAgentState.values) {
      if (state.name == value) {
        return state;
      }
    }
    return null;
  }

  /// Whether it counts against the root's cap of children.
  bool get countsTowardCap => this != stopped;
}
