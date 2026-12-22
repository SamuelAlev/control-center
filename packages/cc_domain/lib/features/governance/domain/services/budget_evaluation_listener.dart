import 'dart:async';

import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart'
    show DeletedWorkspaceException;
import 'package:cc_domain/core/logging/cc_domain_log.dart';
import 'package:cc_domain/features/governance/domain/services/budget_governance_service.dart';

/// Evaluates the workspace budget the moment one of its runs settles.
///
/// On [AgentRunSettled] it asks the [BudgetGovernanceService] to evaluate the
/// run's workspace: a spend that crosses the soft threshold records a warning
/// incident, and a spend that exhausts the budget records a hard incident
/// (wakes and spawns are refused from then on by
/// [BudgetGovernanceService.blockFor]). The event is published after the
/// run's terminal write, so the evaluation sees the up-to-date monthly spend.
class BudgetEvaluationListener {
  /// Creates a [BudgetEvaluationListener].
  BudgetEvaluationListener({required this.eventBus, required this.governance});

  /// Bus carrying [AgentRunSettled].
  final DomainEventBus eventBus;

  /// Performs the spend evaluation + hard-stop / warning bookkeeping.
  final BudgetGovernanceService governance;

  StreamSubscription<AgentRunSettled>? _sub;

  /// Starts listening.
  void start() {
    _sub = eventBus.on<AgentRunSettled>().listen(_onEvent);
  }

  Future<void> _onEvent(AgentRunSettled event) async {
    final workspaceId = event.workspaceId;
    try {
      await governance.evaluate(workspaceId);
    } on DeletedWorkspaceException {
      // The run outlived its workspace: there is no budget left to evaluate.
    } on Object catch (e, st) {
      CcDomainLog.error(
        'BudgetEvaluationListener: budget evaluation failed',
        e,
        st,
      );
    }
  }

  /// Stops listening.
  void dispose() {
    _sub?.cancel();
  }
}
