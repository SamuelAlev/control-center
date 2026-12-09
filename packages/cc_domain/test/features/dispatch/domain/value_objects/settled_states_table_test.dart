import 'package:cc_domain/features/dispatch/domain/value_objects/agent_goal_status.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:test/test.dart';

/// Pins which states count as finished. A settled wake may be deleted by the
/// retention sweep and a terminal goal never runs again, so a new state must
/// be placed on purpose.
void main() {
  test('WakeState.isSettled for every state', () {
    const expected = <WakeState, bool>{
      WakeState.pending: false,
      WakeState.held: false,
      WakeState.claimed: false,
      WakeState.delivered: true,
      WakeState.skipped: true,
      WakeState.expired: true,
      WakeState.cancelled: true,
    };
    expect(expected.keys.toSet(), WakeState.values.toSet());
    for (final state in WakeState.values) {
      expect(state.isSettled, expected[state], reason: state.name);
    }
  });

  test('AgentGoalStatus.isTerminal for every status', () {
    const expected = <AgentGoalStatus, bool>{
      AgentGoalStatus.active: false,
      AgentGoalStatus.paused: false,
      AgentGoalStatus.completed: true,
      AgentGoalStatus.failed: true,
      AgentGoalStatus.cancelled: true,
      AgentGoalStatus.budgetExhausted: true,
    };
    expect(expected.keys.toSet(), AgentGoalStatus.values.toSet());
    for (final status in AgentGoalStatus.values) {
      expect(status.isTerminal, expected[status], reason: status.name);
    }
  });
}
