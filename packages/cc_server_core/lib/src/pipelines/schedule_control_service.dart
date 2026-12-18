import 'package:cc_domain/cc_domain.dart'
    show
        AppException,
        NotFoundException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake_rule.dart';
import 'package:cc_domain/features/dispatch/domain/ports/schedule_control_port.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/wake_rule_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_limits.dart'
    show WakeRuleRefusals;
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_values.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_infra/cc_infra.dart' show WakeRuleRequest, WakeRuleService;
import 'package:cc_server_core/src/pipelines/control_plane_caller.dart';

/// Schedules (wake rules) as one person: the implementation of
/// [ScheduleControlPort] behind the `wakeRules.*` writes and the agent
/// tools. The space read gate ([_requireSpace]) is applied here to every
/// rule and conversation, so the op and the tool cannot differ; the limits
/// of a rule are [WakeRuleService]'s, which reads who made it from
/// [WakeRuleRequest.origin] and its lineage from the run that asked.
class ScheduleControlService implements ScheduleControlPort {
  /// Creates the service. `rules` is read at each call; `runLogs` finds the
  /// run an agent's rule was made in (its lineage), and `roleOf` the
  /// membership an agent tool's call is held to.
  ScheduleControlService({
    required this._rules,
    required this._repository,
    required this._conversations,
    required this._requireSpace,
    required this._roleOf,
    this._runLogs,
  });

  final WakeRuleService Function() _rules;
  final WakeRuleRepository _repository;
  final ConversationRepository _conversations;
  final Future<void> Function(String workspaceId, String userId, String spaceId)
  _requireSpace;
  final WorkspaceRoleOf _roleOf;
  final AgentRunLogRepository? _runLogs;

  /// Every schedule op, a read included, is a member's (the `wakeRules.*`
  /// ops' floor): a viewer's agent reads no more than the viewer's client.
  Future<void> _caller(String workspaceId, String userId, GatedRole? gated) =>
      controlPlaneRole(
        _roleOf,
        workspaceId: workspaceId,
        userId: userId,
        gated: gated,
        write: true,
      );

  /// The space gate for a call: an agent tool's call (no [gated]) reads a
  /// space hidden from the person as a missing target, so the difference
  /// confirms nothing; a person's own client keeps the gate's reason.
  Future<void> _gate(
    String workspaceId,
    String userId,
    String spaceId,
    GatedRole? gated,
    AppException missing,
  ) async {
    try {
      await _requireSpace(workspaceId, userId, spaceId);
    } on AppException {
      if (gated != null) {
        rethrow;
      }
      throw missing;
    }
  }

  /// The space of [conversationId] after its read gate for [userId]; a
  /// conversation of another workspace is a [WorkspaceMismatchException].
  Future<String> readableConversationSpace({
    required String workspaceId,
    required String userId,
    required Object? conversationId,
    GatedRole? gated,
  }) async {
    if (conversationId is! String || conversationId.isEmpty) {
      throw const ValidationException('Missing conversation_id');
    }
    final conversation = await _conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    if (conversation == null || conversation.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Conversation not found in this workspace',
      );
    }
    await _gate(
      workspaceId,
      userId,
      conversation.spaceId,
      gated,
      const WorkspaceMismatchException(
        'Conversation not found in this workspace',
      ),
    );
    return conversation.spaceId;
  }

  @override
  Future<WakeRule> readableRule({
    required String workspaceId,
    required String userId,
    required String ruleId,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated);
    if (ruleId.isEmpty) {
      throw const ValidationException('Missing rule_id');
    }
    final rule = await _repository.getById(workspaceId, ruleId);
    if (rule == null || rule.workspaceId != workspaceId) {
      throw const NotFoundException('Wake rule not found in this workspace');
    }
    await _gate(
      workspaceId,
      userId,
      rule.spaceId,
      gated,
      const NotFoundException('Wake rule not found in this workspace'),
    );
    return rule;
  }

  @override
  Future<List<WakeRule>> listRules({
    required String workspaceId,
    required String userId,
    String? conversationId,
    bool includeEnded = false,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated);
    final List<WakeRule> rows;
    if (conversationId != null) {
      await readableConversationSpace(
        workspaceId: workspaceId,
        userId: userId,
        conversationId: conversationId,
        gated: gated,
      );
      rows = await _repository.listForConversation(workspaceId, conversationId);
    } else {
      rows = await _repository.watchForWorkspace(workspaceId).first;
    }
    final readable = <String, bool>{};
    final out = <WakeRule>[];
    for (final rule in rows) {
      if (rule.workspaceId != workspaceId ||
          (!includeEnded && rule.status == WakeRuleStatus.ended)) {
        continue;
      }
      final ok = readable[rule.spaceId] ??= await () async {
        try {
          await _requireSpace(workspaceId, userId, rule.spaceId);
          return true;
        } on Object {
          return false;
        }
      }();
      if (ok) {
        out.add(rule);
      }
    }
    return out;
  }

  @override
  Future<WakeRule> createRule({
    required String workspaceId,
    required String userId,
    required ScheduleDraft draft,
    required WakeRuleOrigin origin,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated);
    await readableConversationSpace(
      workspaceId: workspaceId,
      userId: userId,
      conversationId: draft.conversationId,
      gated: gated,
    );
    final agentMade = origin == WakeRuleOrigin.agent;
    if (agentMade && (draft.costCapMicros != null || draft.fireNow)) {
      // Raising what a rule may spend, or skipping its first slot, is the
      // person's call in the Schedules screen.
      throw const ValidationException(
        "An agent's schedule runs under the workspace's default cost cap and "
        'first fires at its first slot.',
        code: WakeRuleRefusals.limitOutOfRange,
      );
    }
    // The run that asks: the rule joins the lineage of the rule that started
    // it, and shares its end, runs and cost.
    final run = agentMade && callerRunLogId != null
        ? await _runLogs?.getById(workspaceId, callerRunLogId)
        : null;
    return _rules().create(
      WakeRuleRequest(
        workspaceId: workspaceId,
        conversationId: draft.conversationId,
        agentId: draft.agentId,
        when: draft.clock == null ? draft.when : null,
        clock: draft.clock,
        timeZone: draft.timeZone,
        note: draft.note,
        origin: origin,
        maxRuns: draft.maxRuns,
        expiresIn: draft.expiresIn,
        costCapMicros: agentMade ? null : draft.costCapMicros,
        whenBusy: draft.whenBusy,
        deliver: draft.deliver,
        createdByRunId: run?.workspaceId == workspaceId ? run?.id : null,
        createdByUserId: agentMade ? null : userId,
        requestedByUserId: userId,
        fireNow: !agentMade && draft.fireNow,
      ),
    );
  }

  @override
  Future<bool> pauseRule({
    required String workspaceId,
    required String userId,
    required String ruleId,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated);
    final rule = await readableRule(
      workspaceId: workspaceId,
      userId: userId,
      ruleId: ruleId,
      gated: gated,
    );
    // Open to anyone who may read the space; a pause by anyone but the
    // rule's person posts a row naming them.
    return _rules().pause(workspaceId, rule.id, pausedBy: userId);
  }

  @override
  Future<bool> deleteRule({
    required String workspaceId,
    required String userId,
    required String ruleId,
    GatedRole? gated,
  }) async {
    await _caller(workspaceId, userId, gated);
    final rule = await readableRule(
      workspaceId: workspaceId,
      userId: userId,
      ruleId: ruleId,
      gated: gated,
    );
    return _rules().delete(workspaceId, rule.id);
  }

  @override
  DateTime? nextFireOf(WakeRule rule) => _rules().nextFireOf(rule);
}
