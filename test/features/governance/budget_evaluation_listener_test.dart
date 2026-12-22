import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/governance/domain/services/budget_evaluation_listener.dart';
import 'package:cc_domain/features/governance/domain/services/budget_governance_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// Records every [BudgetGovernanceService.evaluate] call; the listener under
/// test should drive it exactly once per settled run.
class _SpyGovernance implements BudgetGovernanceService {
  final List<String> calls = [];

  @override
  Future<BudgetDecision> evaluate(String workspaceId) async {
    calls.add(workspaceId);
    return const BudgetDecision(
      outcome: BudgetOutcome.ok,
      spentMicros: 0,
      budgetMicros: 0,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('_SpyGovernance.${invocation.memberName}');
}

Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  late DomainEventBus bus;
  late _SpyGovernance governance;

  setUp(() {
    bus = DomainEventBus();
    governance = _SpyGovernance();
    BudgetEvaluationListener(eventBus: bus, governance: governance).start();
  });

  tearDown(() => bus.dispose());

  test('evaluates the workspace when one of its runs settles', () async {
    bus.publish(
      AgentRunSettled(
        role: RunRole.agent,
        workspaceId: 'ws1',
        spaceId: null,
        conversationId: 'c1',
        runId: 'r1',
        status: RunStatus.completed,
        endReason: RunEndReason.completed,
        costMicros: 0,
        limitResetsAt: null,
        wakeIds: const [],
        requestedByUserId: null,
        wakeReason: null,
        occurredAt: DateTime.utc(2026, 6, 30),
      ),
    );
    await _settle();

    expect(governance.calls, ['ws1']);
  });

  test('ignores the pre-write completion event', () async {
    bus.publish(
      AgentRunCompleted(
        role: RunRole.agent,
        workspaceId: 'ws1',
        conversationId: 'c2',
        occurredAt: DateTime.utc(2026, 6, 30),
      ),
    );
    await _settle();

    expect(governance.calls, isEmpty);
  });
}
