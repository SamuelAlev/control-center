import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake_rule.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_values.dart';

/// What a new schedule (a wake rule) asks for.
final class ScheduleDraft {
  /// Creates a [ScheduleDraft].
  const ScheduleDraft({
    required this.conversationId,
    required this.agentId,
    required this.note,
    this.when,
    this.clock,
    this.timeZone,
    this.maxRuns,
    this.expiresIn,
    this.costCapMicros,
    this.whenBusy,
    this.deliver = WakeDeliver.run,
    this.fireNow = false,
  });

  /// The conversation the rule wakes.
  final String conversationId;

  /// The agent it wakes there.
  final String agentId;

  /// What its runs start from.
  final String note;

  /// The `when` grammar (`in:20m`, `every:30m`, `cron:…`, `on:…`); null only
  /// with [clock].
  final String? when;

  /// A wall-clock time (`/schedule at HH:MM`).
  final ({int hour, int minute})? clock;

  /// A cron's IANA zone; null is the workspace's.
  final String? timeZone;

  /// The run cap asked for.
  final int? maxRuns;

  /// How long the rule lives.
  final Duration? expiresIn;

  /// The cost cap asked for, in micro-dollars: a person's only.
  final int? costCapMicros;

  /// What a fire that finds the agent busy does; null is the default.
  final WakeWhenBusy? whenBusy;

  /// Start a run or only notify.
  final WakeDeliver deliver;

  /// Fire the first run at once: a person's only.
  final bool fireNow;
}

/// Schedules, loops and watches (wake rules) beyond a run's own
/// conversation, as one person.
///
/// The one implementation behind the `wakeRules.*` writes and the agent
/// tools: a rule is reached through its space's read gate for `userId`, and
/// a rule or conversation the person may not read answers as a missing one.
/// A rule an agent makes ([WakeRuleOrigin.agent], from the run
/// `callerRunLogId`) keeps every limit an agent's rule has: a run cap or an
/// expiry when it repeats, the 30-day limit, the default cost cap (an agent
/// sets none) and the lineage of the run that made it. Pausing and deleting
/// are open to anyone who may read the space; resuming and changing a rule
/// stay with its person and are not here.
///
/// `gated` is the role the RPC dispatcher already resolved for a person's own
/// call; an agent tool passes none and the person's membership is read at
/// the call.
abstract interface class ScheduleControlPort {
  /// The rules of the workspace (or of [conversationId]) in spaces the person
  /// may read, newest first; ended ones only with [includeEnded].
  Future<List<WakeRule>> listRules({
    required String workspaceId,
    required String userId,
    String? conversationId,
    bool includeEnded = false,
    GatedRole? gated,
  });

  /// The rule, after its space's read gate.
  Future<WakeRule> readableRule({
    required String workspaceId,
    required String userId,
    required String ruleId,
    GatedRole? gated,
  });

  /// Creates a rule acting for [userId]. [origin] is who makes it: an
  /// agent's rule (with [callerRunLogId], the run that asked) gets an
  /// agent's limits and may not set a cost cap or fire at once.
  Future<WakeRule> createRule({
    required String workspaceId,
    required String userId,
    required ScheduleDraft draft,
    required WakeRuleOrigin origin,
    String? callerRunLogId,
    GatedRole? gated,
  });

  /// Pauses a rule. Returns whether it was active.
  Future<bool> pauseRule({
    required String workspaceId,
    required String userId,
    required String ruleId,
    GatedRole? gated,
  });

  /// Deletes a rule. Returns whether a row went.
  Future<bool> deleteRule({
    required String workspaceId,
    required String userId,
    required String ruleId,
    GatedRole? gated,
  });

  /// When [rule] fires next; null for a watch or a rule with no slot.
  DateTime? nextFireOf(WakeRule rule);
}
