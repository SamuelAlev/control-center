import 'dart:convert';

import 'package:cc_domain/cc_domain.dart'
    show NotFoundException, WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake_rule.dart';
import 'package:cc_domain/features/dispatch/domain/ports/schedule_control_port.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_values.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_trigger.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/schedule_control_tools.dart';
import 'package:test/test.dart';

final _t = DateTime.utc(2026, 12);

WakeRule _rule(String id) => WakeRule(
  id: id,
  workspaceId: 'ws1',
  spaceId: 's1',
  conversationId: 'c1',
  trigger: Every(const Duration(minutes: 30)),
  note: 'Check the deploy.',
  costCapMicros: 50000000,
  expiresAt: _t.add(const Duration(days: 30)),
  nextFireAt: _t.add(const Duration(minutes: 30)),
  runCount: 3,
  origin: WakeRuleOrigin.person,
  requestedByUserId: 'bob',
  createdAt: _t,
  updatedAt: _t,
);

/// Rules of ws1; anything else answers as the real service does for a
/// missing, foreign or hidden one.
class _Schedules implements ScheduleControlPort {
  final calls = <String>[];
  final drafts = <ScheduleDraft>[];
  final rules = {'r1': _rule('r1')};

  WakeRule _get(String ws, String id) {
    if (ws != 'ws1') {
      throw const NotFoundException('Wake rule not found');
    }
    return rules[id] ?? (throw const NotFoundException('missing'));
  }

  @override
  Future<List<WakeRule>> listRules({
    required String workspaceId,
    required String userId,
    String? conversationId,
    bool includeEnded = false,
    GatedRole? gated,
  }) async {
    if (conversationId != null && conversationId != 'c1') {
      throw const WorkspaceMismatchException('Conversation not found');
    }
    calls.add('list $conversationId $includeEnded by $userId');
    return rules.values.toList();
  }

  @override
  Future<WakeRule> readableRule({
    required String workspaceId,
    required String userId,
    required String ruleId,
    GatedRole? gated,
  }) async => _get(workspaceId, ruleId);

  @override
  Future<WakeRule> createRule({
    required String workspaceId,
    required String userId,
    required ScheduleDraft draft,
    required WakeRuleOrigin origin,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    if (draft.conversationId != 'c1' && draft.conversationId != 'c-own') {
      throw const WorkspaceMismatchException('Conversation not found');
    }
    drafts.add(draft);
    calls.add('create ${origin.wire} by $userId log=$callerRunLogId');
    return _rule('new');
  }

  @override
  Future<bool> pauseRule({
    required String workspaceId,
    required String userId,
    required String ruleId,
    GatedRole? gated,
  }) async {
    _get(workspaceId, ruleId);
    calls.add('pause $ruleId by $userId');
    return true;
  }

  @override
  Future<bool> deleteRule({
    required String workspaceId,
    required String userId,
    required String ruleId,
    GatedRole? gated,
  }) async {
    _get(workspaceId, ruleId);
    calls.add('delete $ruleId by $userId');
    return true;
  }

  @override
  DateTime? nextFireOf(WakeRule rule) => rule.nextFireAt;
}

const _alice = McpCallScope(
  workspaceId: 'ws1',
  runRole: RunRole.agent,
  conversationId: 'c-own',
  attested: true,
  actingUserId: 'alice',
  runLogId: 'log-1',
);
const _nobody = McpCallScope(
  workspaceId: 'ws1',
  runRole: RunRole.agent,
  attested: true,
);

Future<CallResult> _call(
  McpTool tool,
  Map<String, dynamic> args, {
  McpCallScope scope = _alice,
}) => tool.callForRun({'workspace_id': 'ws1', ...args}, scope);

String _text(CallResult result) => result.content.first.text;
Map<String, dynamic> _json(CallResult result) {
  expect(result.isError, isFalse, reason: _text(result));
  return jsonDecode(_text(result)) as Map<String, dynamic>;
}

void main() {
  late _Schedules schedules;
  late List<McpTool> all;
  setUp(() {
    schedules = _Schedules();
    all = [
      ListSchedulesTool(schedules: schedules),
      SaveScheduleTool(schedules: schedules),
      PauseScheduleTool(schedules: schedules),
      DeleteScheduleTool(schedules: schedules),
    ];
  });

  test('every tool declares its class and needs a run', () {
    expect(
      {for (final t in all) t.name: t.actionClasses},
      {
        'list_schedules': <ActionClass>{},
        'save_schedule': {ActionClass.automationChange},
        'pause_schedule': {ActionClass.controlPlaneWrite},
        'delete_schedule': {ActionClass.controlPlaneDelete},
      },
    );
    expect(
      {
        for (final t in all)
          if (!t.scriptCallable) t.name,
      },
      {'save_schedule', 'delete_schedule'},
    );
    for (final tool in all) {
      expect(tool.requiresRunGrant, isTrue, reason: tool.name);
      expect(tool.resultNote, isNotEmpty, reason: tool.name);
      // The caller's own conversation and agent are scope keys: a target
      // is named apart, so the scope never fills it in.
      final properties = tool.inputSchema['properties'] as Map;
      expect(properties.containsKey('conversation_id'), isFalse);
      expect(properties.containsKey('target_agent_id'), isFalse);
    }
  });

  test('a run that acts for nobody is refused, touching nothing', () async {
    for (final tool in all) {
      final result = await _call(tool, {
        'rule_id': 'r1',
        'target_conversation_id': 'c1',
        'when': 'every:1h',
        'note': 'x',
      }, scope: _nobody);
      expect(result.isError, isTrue, reason: tool.name);
      expect(_text(result), ActionGuardService.kRequesterRequiredReason);
    }
    expect(schedules.calls, isEmpty);
  });

  test('lists as the person', () async {
    final json = _json(
      await _call(ListSchedulesTool(schedules: schedules), {
        'target_conversation_id': 'c1',
      }),
    );
    final rule = (json['schedules'] as List).single as Map;
    expect(rule['when'], 'every:30m');
    expect(rule['run_count'], 3);
    expect(rule['next_fire_at'], isNotNull);
    expect(schedules.calls, ['list c1 false by alice']);
    final hidden = await _call(ListSchedulesTool(schedules: schedules), {
      'target_conversation_id': 'c-hidden',
    });
    expect(_text(hidden), 'No conversation "c-hidden" in this workspace.');
  });

  group('save_schedule', () {
    test("creates an agent's rule for the person, from this run", () async {
      _json(
        await _call(SaveScheduleTool(schedules: schedules), {
          'target_conversation_id': 'c1',
          'when': 'every:1h',
          'note': 'Look at the nightly build.',
          'max_runs': 5,
          'expires_in': '7d',
          'when_busy': 'skip',
        }),
      );
      expect(schedules.calls, ['create agent by alice log=log-1']);
      final draft = schedules.drafts.single;
      // A schedule wakes the conversation's agent.
      expect(draft.conversationId, 'c1');
      expect(draft.maxRuns, 5);
      expect(draft.expiresIn, const Duration(days: 7));
      expect(draft.whenBusy, WakeWhenBusy.skip);
      expect(draft.costCapMicros, isNull);
      expect(draft.fireNow, isFalse);
    });

    test('without a target it wakes the calling conversation', () async {
      _json(
        await _call(SaveScheduleTool(schedules: schedules), {
          'when': 'every:1h',
          'note': 'Check again.',
        }),
      );
      expect(schedules.drafts.single.conversationId, 'c-own');
    });

    test('a conversation the person cannot read reads as missing', () async {
      final result = await _call(SaveScheduleTool(schedules: schedules), {
        'target_conversation_id': 'c-hidden',
        'when': 'every:1h',
        'note': 'x',
        'max_runs': 2,
      });
      expect(_text(result), 'No conversation "c-hidden" in this workspace.');
    });

    test('refuses a bad expiry before calling', () async {
      final result = await _call(SaveScheduleTool(schedules: schedules), {
        'target_conversation_id': 'c1',
        'when': 'every:1h',
        'note': 'x',
        'expires_in': 'soon',
      });
      expect(result.isError, isTrue);
      expect(schedules.calls, isEmpty);
    });

    test('the card says who, where, as whom and the limits', () async {
      final card = await SaveScheduleTool(schedules: schedules)
          .describeForApproval({
            'workspace_id': 'ws1',
            'target_conversation_id': 'c1',
            'when': 'cron:0 9 * * 1-5',
            'note': 'Summarize the open reviews.',
            'max_runs': 10,
          }, _alice);
      expect(card!.title, 'Schedule an agent to wake: cron:0 9 * * 1-5?');
      expect(card.detail, contains('main agent of conversation c1'));
      expect(card.detail, contains('as you'));
      expect(card.detail, contains('At most 10 runs.'));
      expect(card.detail, contains('default cost cap'));
    });
  });

  group('pause_schedule and delete_schedule', () {
    test('act as the person', () async {
      _json(
        await _call(PauseScheduleTool(schedules: schedules), {'rule_id': 'r1'}),
      );
      _json(
        await _call(DeleteScheduleTool(schedules: schedules), {
          'rule_id': 'r1',
        }),
      );
      expect(schedules.calls, ['pause r1 by alice', 'delete r1 by alice']);
    });

    test('an unknown rule and a foreign one answer alike', () async {
      final tool = PauseScheduleTool(schedules: schedules);
      final missing = await _call(tool, {'rule_id': 'nope'});
      final foreign = await tool.callForRun(
        {'workspace_id': 'ws2', 'rule_id': 'nope'},
        const McpCallScope(
          workspaceId: 'ws2',
          attested: true,
          actingUserId: 'alice',
        ),
      );
      expect(_text(missing), 'No schedule "nope" in this workspace.');
      expect(_text(foreign), _text(missing));
      expect(schedules.calls, isEmpty);
    });

    test('the cards name the schedule', () async {
      final pause = await PauseScheduleTool(
        schedules: schedules,
      ).describeForApproval({'workspace_id': 'ws1', 'rule_id': 'r1'}, _alice);
      expect(pause!.title, 'Pause the schedule "every:30m"?');
      final delete = await DeleteScheduleTool(
        schedules: schedules,
      ).describeForApproval({'workspace_id': 'ws1', 'rule_id': 'r1'}, _alice);
      expect(delete!.isDestructive, isTrue);
      expect(delete.detail, contains('run 3 times'));
    });
  });
}
