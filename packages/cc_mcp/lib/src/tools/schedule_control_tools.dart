import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show AppException;
import 'package:cc_domain/features/dispatch/domain/entities/wake_rule.dart';
import 'package:cc_domain/features/dispatch/domain/ports/schedule_control_port.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_when.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_values.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/control_plane_tool.dart';

const Map<String, dynamic> _ruleIdProperty = {
  'type': 'string',
  'description': 'The schedule, by id (see list_schedules).',
};

String? _iso(DateTime? at) => at?.toUtc().toIso8601String();

Map<String, dynamic> _ruleJson(WakeRule rule, DateTime? nextFire) => {
  'id': rule.id,
  'conversation_id': rule.conversationId,
  'agent_id': rule.agentId,
  'when': formatWakeWhen(rule.trigger),
  'tz': ?formatWakeZone(rule.trigger),
  'note': rule.note,
  'origin': rule.origin.wire,
  'status': rule.status.name,
  'deliver': rule.deliver.wire,
  'when_busy': rule.whenBusy.wire,
  'next_fire_at': ?_iso(nextFire),
  'expires_at': _iso(rule.expiresAt),
  'run_count': rule.runCount,
  'max_runs': ?rule.maxRuns,
  'cost_micros': rule.costMicros,
  'cost_cap_micros': rule.costCapMicros,
};

const String _ruleNote =
    '{id, conversation_id, agent_id, when, tz, note, origin (agent or '
    'person), status (active, paused, ended), deliver, when_busy, '
    'next_fire_at, expires_at, run_count, max_runs, cost_micros, '
    'cost_cap_micros}';

/// Runs [body] for schedule [id]: missing, of another workspace and in a
/// space the person may not read answer alike.
Future<CallResult> _orUnknownRule(
  ControlPlaneTool tool,
  String id,
  Future<CallResult> Function() body,
) => tool.orUnknown('schedule', id, body);

/// Lists the schedules (wake rules) of the workspace.
class ListSchedulesTool extends ControlPlaneTool {
  /// Creates a [ListSchedulesTool].
  ListSchedulesTool({required this._schedules});

  final ScheduleControlPort _schedules;

  @override
  String get name => 'list_schedules';

  @override
  String get description =>
      'Lists the schedules, loops and watches (wake rules) of the workspace '
      'in spaces the person this run acts for may read, or of one '
      'conversation: when each wakes which agent, with what note, and how '
      'many runs and how much cost it has used.';

  @override
  String get resultNote => 'JSON {schedules: [$_ruleNote]}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'target_conversation_id': {
        'type': 'string',
        'description': 'Only the schedules of this conversation.',
      },
      'include_ended': {
        'type': 'boolean',
        'description': 'True to include schedules that have ended.',
      },
    },
    'required': ['workspace_id'],
  };

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final conversationId = call.string('target_conversation_id');
    Future<CallResult> list() async {
      final rules = await _schedules.listRules(
        workspaceId: call.workspaceId,
        userId: call.person!,
        conversationId: conversationId,
        includeEnded: call.arguments['include_ended'] == true,
      );
      return CallResult.success(
        jsonEncode({
          'schedules': [
            for (final r in rules) _ruleJson(r, _schedules.nextFireOf(r)),
          ],
        }),
      );
    }

    return conversationId == null
        ? list()
        : orUnknown('conversation', conversationId, list);
  }
}

/// Creates a schedule that wakes an agent in a conversation.
class SaveScheduleTool extends ControlPlaneTool {
  /// Creates a [SaveScheduleTool].
  SaveScheduleTool({required this._schedules});

  final ScheduleControlPort _schedules;

  @override
  String get name => 'save_schedule';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.automationChange};

  /// What wakes an agent unattended is a person's decision, each time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Creates a schedule, loop or watch that wakes an agent in a '
      'conversation (any conversation the person this run acts for may '
      'read; for your own, wake_me is simpler). It runs as that person and '
      "keeps every limit of an agent's schedule: a repeating one needs "
      'max_runs or expires_in, it ends within 30 days, it runs under the '
      "workspace's default cost cap, and it shares the end, runs and cost "
      'of the schedule that started this run. Changing, resuming or raising '
      'the limits of a schedule stays with its person in the Schedules '
      'screen. The person is asked to approve. $wakeWhenGrammar';

  @override
  String get resultNote => 'JSON {schedule: $_ruleNote}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'target_conversation_id': {
        'type': 'string',
        'description': 'The conversation the schedule wakes.',
      },
      'target_agent_id': {
        'type': 'string',
        'description':
            'The agent it wakes there. Defaults to the agent of this run.',
      },
      'when': {'type': 'string', 'description': 'When it fires; see above.'},
      'tz': {
        'type': 'string',
        'description': "A cron's IANA zone; defaults to the workspace's.",
      },
      'note': {
        'type': 'string',
        'description': 'What each run it starts is about, in your words.',
      },
      'max_runs': {'type': 'integer', 'description': 'At most this many runs.'},
      'expires_in': {
        'type': 'string',
        'description': 'It ends after this long (30d at most), e.g. 7d.',
      },
      'when_busy': {
        'type': 'string',
        'enum': WakeWhenBusyWire.wireNames,
        'description': 'When the agent is still working: skip or queue.',
      },
      'deliver': {
        'type': 'string',
        'enum': WakeDeliverWire.wireNames,
        'description':
            'run (default) starts a run; notify only posts the note.',
      },
    },
    'required': ['workspace_id', 'target_conversation_id', 'when', 'note'],
  };

  /// The draft the call describes, or the refusal of its arguments.
  ({ScheduleDraft? draft, String? error}) _draft(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) {
    String? text(String key) => switch (arguments[key]) {
      final String v when v.trim().isNotEmpty => v.trim(),
      _ => null,
    };
    final conversationId = text('target_conversation_id');
    final agentId = text('target_agent_id') ?? scope?.agentId;
    final when = text('when');
    final note = text('note');
    for (final (key, value) in [
      ('target_conversation_id', conversationId),
      ('target_agent_id', agentId),
      ('when', when),
      ('note', note),
    ]) {
      if (value == null) {
        return (draft: null, error: McpTool.missingArgument(key));
      }
    }
    final expiresRaw = text('expires_in');
    final expiresIn = expiresRaw == null ? null : parseWakeDuration(expiresRaw);
    if (expiresRaw != null && expiresIn == null) {
      return (
        draft: null,
        error: 'expires_in "$expiresRaw" is not a duration (30d, 12h).',
      );
    }
    final maxRuns = arguments['max_runs'];
    if (maxRuns != null && maxRuns is! int) {
      return (draft: null, error: McpTool.missingArgument('max_runs'));
    }
    final whenBusyRaw = text('when_busy');
    final whenBusy = whenBusyRaw == null
        ? null
        : WakeWhenBusyWire.tryParse(whenBusyRaw);
    if (whenBusyRaw != null && whenBusy == null) {
      return (draft: null, error: McpTool.missingArgument('when_busy'));
    }
    final deliverRaw = text('deliver');
    final deliver = deliverRaw == null
        ? WakeDeliver.run
        : WakeDeliverWire.tryParse(deliverRaw);
    if (deliver == null) {
      return (draft: null, error: McpTool.missingArgument('deliver'));
    }
    return (
      draft: ScheduleDraft(
        conversationId: conversationId!,
        agentId: agentId!,
        note: note!,
        when: when,
        timeZone: text('tz'),
        maxRuns: maxRuns as int?,
        expiresIn: expiresIn,
        whenBusy: whenBusy,
        deliver: deliver,
      ),
      error: null,
    );
  }

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final draft = _draft(arguments, scope).draft;
    if (draft == null) {
      return null;
    }
    final note = draft.note.length > 200
        ? '${draft.note.substring(0, 200)}…'
        : draft.note;
    return ApprovalPayload(
      title: 'Schedule an agent to wake: ${draft.when}?',
      detail: [
        'It wakes agent ${draft.agentId}',
        'in conversation ${draft.conversationId},',
        'as you, with the note "$note".',
        if (draft.maxRuns != null) 'At most ${draft.maxRuns} runs.',
        if (draft.expiresIn != null)
          'It ends after ${formatWakeDuration(draft.expiresIn!)}.',
        "It runs under the workspace's default cost cap.",
      ].join(' '),
    );
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final parsed = _draft(call.arguments, call.scope);
    final draft = parsed.draft;
    if (draft == null) {
      return CallResult.error(parsed.error!);
    }
    return orUnknown('conversation', draft.conversationId, () async {
      final rule = await _schedules.createRule(
        workspaceId: call.workspaceId,
        userId: call.person!,
        draft: draft,
        origin: WakeRuleOrigin.agent,
        callerRunLogId: call.scope?.runLogId,
      );
      return CallResult.success(
        jsonEncode({'schedule': _ruleJson(rule, _schedules.nextFireOf(rule))}),
      );
    });
  }
}

/// Pauses or deletes a schedule.
abstract class _ScheduleActionTool extends ControlPlaneTool {
  _ScheduleActionTool(this._schedules);

  final ScheduleControlPort _schedules;

  /// The card's title for [rule].
  String titleFor(WakeRule rule);

  /// The card's detail for [rule].
  String detailFor(WakeRule rule);

  bool get destructive => false;

  /// The action; whether it changed anything.
  Future<bool> act(ControlPlaneCall call, String id);

  /// The result's key for [act]'s answer.
  String get resultKey;

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'rule_id': _ruleIdProperty,
    },
    'required': ['workspace_id', 'rule_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final workspaceId = arguments['workspace_id'];
    final id = arguments['rule_id'];
    final person = scope?.actingUserId;
    if (workspaceId is! String || id is! String || person == null) {
      return null;
    }
    try {
      final rule = await _schedules.readableRule(
        workspaceId: workspaceId,
        userId: person,
        ruleId: id,
      );
      return ApprovalPayload(
        title: titleFor(rule),
        detail: detailFor(rule),
        isDestructive: destructive,
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final id = call.string('rule_id');
    if (id == null) {
      return CallResult.error(McpTool.missingArgument('rule_id'));
    }
    return _orUnknownRule(this, id, () async {
      final changed = await act(call, id);
      return CallResult.success(
        jsonEncode({'rule_id': id, resultKey: changed}),
      );
    });
  }
}

/// Pauses a schedule.
class PauseScheduleTool extends _ScheduleActionTool {
  /// Creates a [PauseScheduleTool].
  PauseScheduleTool({required ScheduleControlPort schedules})
    : super(schedules);

  @override
  String get name => 'pause_schedule';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      'Pauses a schedule in a space the person this run acts for may read: '
      'it wakes nothing until its person resumes it in the Schedules screen '
      '(an agent does not resume one). Pausing someone else\'s schedule '
      'tells them. The person is asked to approve.';

  @override
  String get resultNote =>
      'JSON {rule_id, paused (false when it was not active)}.';

  @override
  String get resultKey => 'paused';

  @override
  String titleFor(WakeRule rule) =>
      'Pause the schedule "${formatWakeWhen(rule.trigger)}"?';

  @override
  String detailFor(WakeRule rule) =>
      'It stops waking agent ${rule.agentId} until its person resumes it.';

  @override
  Future<bool> act(ControlPlaneCall call, String id) => _schedules.pauseRule(
    workspaceId: call.workspaceId,
    userId: call.person!,
    ruleId: id,
  );
}

/// Deletes a schedule.
class DeleteScheduleTool extends _ScheduleActionTool {
  /// Creates a [DeleteScheduleTool].
  DeleteScheduleTool({required ScheduleControlPort schedules})
    : super(schedules);

  @override
  String get name => 'delete_schedule';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneDelete};

  /// Not for scripts: a deletion is decided one at a time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Deletes a schedule in a space the person this run acts for may read: '
      'it never wakes anything again. Runs it already started continue. The '
      'person is asked to approve.';

  @override
  String get resultNote => 'JSON {rule_id, deleted (true or false)}.';

  @override
  String get resultKey => 'deleted';

  @override
  bool get destructive => true;

  @override
  String titleFor(WakeRule rule) =>
      'Delete the schedule "${formatWakeWhen(rule.trigger)}"?';

  @override
  String detailFor(WakeRule rule) =>
      'It never wakes agent ${rule.agentId} again; it has run '
      '${rule.runCount} time${rule.runCount == 1 ? '' : 's'}.';

  @override
  Future<bool> act(ControlPlaneCall call, String id) => _schedules.deleteRule(
    workspaceId: call.workspaceId,
    userId: call.person!,
    ruleId: id,
  );
}
