import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_goal_run.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake_rule.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/wake_repository.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/wake_rule_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_values.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_trigger.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';

/// The ids of the tickets delegated from a conversation that are not
/// finished yet (`tickets.delegated_from_conversation_id`).
typedef OpenDelegations =
    Future<List<String>> Function(
      String workspaceId, {
      required String conversationId,
    });

/// What the goal's agent is owed in the goal's conversation, read from
/// rows
/// (plan section 8, "What happens when a segment ends"): when anything is,
/// a segment that ended normally waits (`hold: waiting`) for the first wake
/// instead of starting the next segment at once.
class GoalOwed {
  /// Creates the reading.
  GoalOwed({
    required List<Wake> wakes,
    required List<WakeRule> rules,
    required List<String> children,
    required List<String> delegations,
  }) : wakes = List.unmodifiable(wakes),
       rules = List.unmodifiable(rules),
       children = List.unmodifiable(children),
       delegations = List.unmodifiable(delegations);

  /// Pending one-off wakes for the agent in the conversation: not the
  /// goal's own, not a repeating or self-paced rule's, and not held (nothing
  /// delivers a held wake until a person releases it).
  final List<Wake> wakes;

  /// Active one-off and event rules of the agent in the conversation (a
  /// note for a time, a watch). A repeating or self-paced rule is not owed
  /// work: it fires whether or not the goal moves.
  final List<WakeRule> rules;

  /// The ids of the child conversations the goal's conversation started
  /// that still work: running, or queued for a slot to start.
  final List<String> children;

  /// The ids of the tickets the agent delegated from the conversation that
  /// are still open.
  final List<String> delegations;

  /// Whether anything is owed.
  bool get isOwed =>
      wakes.isNotEmpty ||
      rules.isNotEmpty ||
      children.isNotEmpty ||
      delegations.isNotEmpty;

  /// What the goal's agent set up and still waits on, one id per piece of
  /// work, sorted: a wake rule (`rule:`), a child conversation it started
  /// (`child:`), a ticket it delegated (`ticket:`). A pending wake that
  /// delivers one of these (a rule's wake, a child's report, a ticket's
  /// completion) is that work's id, so its answer arriving adds nothing
  /// new. Any other pending wake (an agent's message, an assignment)
  /// arrived on its own: the agent
  /// did not set it up, so it is not here. An id here that the last wait
  /// did not have is work set up since (`GoalProgressMarks.isFresh`).
  List<String> get setUp {
    final ids = <String>{
      for (final w in wakes) ?_setUpBy(w),
      for (final r in rules) 'rule:${r.id}',
      for (final c in children) 'child:$c',
      for (final t in delegations) 'ticket:$t',
    };
    return ids.toList()..sort();
  }

  /// The work [wake] delivers, when the agent set it up; null for a wake
  /// that arrived on its own.
  static String? _setUpBy(Wake wake) {
    final detail = wake.detail;
    final rule = detail.ruleId;
    if (rule != null && rule.isNotEmpty) {
      return 'rule:$rule';
    }
    return switch (wake.reason) {
      WakeReason.childCompleted when detail.ticketId != null =>
        'ticket:${detail.ticketId}',
      WakeReason.childCompleted when detail.sourceConversationId != null =>
        'child:${detail.sourceConversationId}',
      _ => null,
    };
  }

  /// One line for the conversation: what the goal waits for.
  String describe() => [
    if (wakes.isNotEmpty) '${wakes.length} pending wake(s)',
    if (rules.isNotEmpty) '${rules.length} active wake rule(s)',
    if (children.isNotEmpty)
      '${children.length} working child conversation(s)',
    if (delegations.isNotEmpty)
      '${delegations.length} open delegated ticket(s)',
  ].join(', ');
}

/// Whether a rule with [trigger] fires again and again (`Every`, `Cron`,
/// `SelfPaced`) rather than once or on an event (`OnceAt`, `OnEvent`).
bool triggerRepeats(WakeTrigger trigger) => switch (trigger) {
  Every() || Cron() || SelfPaced() => true,
  OnceAt() || OnEvent() => false,
};

/// Reads what a goal's agent is owed in the goal's conversation. A producer
/// whose rows it reads (the wake queue, wake rules, the child conversations,
/// delegated tickets) needs nothing else to be counted: its rows are the signal. A
/// source that is not wired (null) counts nothing.
class GoalOwedWork {
  /// Creates the reader.
  const GoalOwedWork({
    required this.wakes,
    required this.rules,
    required this.conversations,
    required this.openDelegations,
  });

  /// The wake rows.
  final WakeRepository wakes;

  /// The wake rules; null where none are kept.
  final WakeRuleRepository? rules;

  /// The conversations, for the goal conversation's children; null where
  /// none are kept.
  final ConversationRepository? conversations;

  /// The delegated tickets; null where none are kept.
  final OpenDelegations? openDelegations;

  /// What [goal]'s agent is owed in [goal]'s conversation, workspace-scoped.
  Future<GoalOwed> of(AgentGoalRun goal) async {
    final ws = goal.workspaceId;
    final conversation = goal.conversationId;
    final pending = await wakes.listForConversation(
      ws,
      conversation,
      states: const {WakeState.pending},
    );
    final activeRules =
        await rules?.listForConversation(
          ws,
          conversation,
          statuses: const {WakeRuleStatus.active},
        ) ??
        const <WakeRule>[];
    final children =
        await conversations?.childrenOf(
          workspaceId: ws,
          parentConversationId: conversation,
        ) ??
        const [];
    final delegations =
        await openDelegations?.call(ws, conversationId: conversation) ??
        const <String>[];
    final repeating = {
      for (final rule in activeRules)
        if (triggerRepeats(rule.trigger)) rule.id,
    };
    return GoalOwed(
      wakes: [
        for (final wake in pending)
          if (wake.runRole == RunRole.agent &&
              wake.detail.goalId != goal.id &&
              !repeating.contains(wake.detail.ruleId))
            wake,
      ],
      rules: [
        for (final rule in activeRules)
          if (!triggerRepeats(rule.trigger)) rule,
      ],
      children: [
        for (final child in children)
          if (child.subAgentState == SubAgentState.running ||
              child.subAgentState == SubAgentState.queued)
            child.id,
      ],
      delegations: delegations,
    );
  }
}
