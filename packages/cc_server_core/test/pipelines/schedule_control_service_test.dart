import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        NotFoundException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake_rule.dart';
import 'package:cc_domain/features/dispatch/domain/ports/schedule_control_port.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/wake_rule_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_values.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_trigger.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_infra/cc_infra.dart' show WakeRuleRequest, WakeRuleService;
import 'package:cc_server_core/src/pipelines/schedule_control_service.dart';
import 'package:test/test.dart';

final _t0 = DateTime.utc(2026, 12, 1);

WakeRule _rule(String id, {String space = 'sp-open', String ws = 'ws-1'}) =>
    WakeRule(
      id: id,
      workspaceId: ws,
      spaceId: space,
      conversationId: 'conv-$space',
      agentId: 'agent-1',
      trigger: Every(const Duration(minutes: 30)),
      note: 'Check the deploy.',
      costCapMicros: 50000000,
      expiresAt: _t0.add(const Duration(days: 30)),
      origin: WakeRuleOrigin.person,
      requestedByUserId: 'bob',
      createdByUserId: 'bob',
      createdAt: _t0,
      updatedAt: _t0,
    );

ScheduleDraft _draft({
  String conversation = 'conv-sp-open',
  int? costCapMicros,
  bool fireNow = false,
}) => ScheduleDraft(
  conversationId: conversation,
  agentId: 'agent-1',
  note: 'Look at the nightly build.',
  when: 'every:1h',
  maxRuns: 5,
  costCapMicros: costCapMicros,
  fireNow: fireNow,
);

void main() {
  late _Rules rules;
  late _Service wakeRules;
  late _RunLogs runLogs;
  late ScheduleControlService service;

  setUp(() {
    rules = _Rules()
      ..rows.addAll({
        'open': _rule('open'),
        'closed': _rule('closed', space: 'sp-closed'),
        'foreign': _rule('foreign', ws: 'ws-2'),
      });
    wakeRules = _Service();
    runLogs = _RunLogs();
    service = ScheduleControlService(
      rules: () => wakeRules,
      repository: rules,
      conversations: _Conversations(),
      requireSpace: (workspaceId, userId, spaceId) async {
        if (spaceId == 'sp-closed') {
          throw const AuthException('You cannot read this space');
        }
      },
      roleOf: (workspaceId, userId) async => switch (userId) {
        'alice' => WorkspaceRole.member,
        'viewer' => WorkspaceRole.viewer,
        _ => null,
      },
      runLogs: runLogs,
    );
  });

  test('lists only rules in spaces the person may read', () async {
    final listed = await service.listRules(
      workspaceId: 'ws-1',
      userId: 'alice',
    );
    expect(listed.map((r) => r.id), ['open']);
  });

  test(
    'a hidden, foreign or missing rule reads as missing to a tool',
    () async {
      for (final id in ['closed', 'foreign', 'nope']) {
        await expectLater(
          service.pauseRule(workspaceId: 'ws-1', userId: 'alice', ruleId: id),
          throwsA(isA<NotFoundException>()),
          reason: id,
        );
      }
      expect(wakeRules.calls, isEmpty);
    },
  );

  test("a person's own client keeps the space gate's reason", () async {
    await expectLater(
      service.readableRule(
        workspaceId: 'ws-1',
        userId: 'alice',
        ruleId: 'closed',
        gated: const GatedRole(WorkspaceRole.member),
      ),
      throwsA(isA<AuthException>()),
    );
  });

  test('pauses and deletes as the person', () async {
    expect(
      await service.pauseRule(
        workspaceId: 'ws-1',
        userId: 'alice',
        ruleId: 'open',
      ),
      isTrue,
    );
    expect(
      await service.deleteRule(
        workspaceId: 'ws-1',
        userId: 'alice',
        ruleId: 'open',
      ),
      isTrue,
    );
    expect(wakeRules.calls, ['pause open by alice', 'delete open']);
  });

  test('a viewer reads and changes nothing; nor does a non-member', () async {
    // Every `wakeRules.*` op is a member's, a read included.
    await expectLater(
      service.listRules(workspaceId: 'ws-1', userId: 'viewer'),
      throwsA(isA<AuthException>()),
    );
    await expectLater(
      service.readableRule(
        workspaceId: 'ws-1',
        userId: 'viewer',
        ruleId: 'open',
      ),
      throwsA(isA<AuthException>()),
    );
    await expectLater(
      service.pauseRule(workspaceId: 'ws-1', userId: 'viewer', ruleId: 'open'),
      throwsA(isA<AuthException>()),
    );
    await expectLater(
      service.listRules(workspaceId: 'ws-1', userId: 'stranger'),
      throwsA(isA<AuthException>()),
    );
    expect(wakeRules.calls, isEmpty);
  });

  group('an agent-made rule', () {
    test(
      'is the agent\'s, for the person, in the lineage of its run',
      () async {
        runLogs.rows['log-1'] = AgentRunLog(
          id: 'log-1',
          agentId: 'agent-1',
          workspaceId: 'ws-1',
          startedAt: _t0,
          status: RunStatus.running,
        );
        await service.createRule(
          workspaceId: 'ws-1',
          userId: 'alice',
          draft: _draft(),
          origin: WakeRuleOrigin.agent,
          callerRunLogId: 'log-1',
        );
        final request = wakeRules.requests.single;
        expect(request.origin, WakeRuleOrigin.agent);
        expect(request.createdByRunId, 'log-1');
        expect(request.createdByUserId, isNull);
        expect(request.requestedByUserId, 'alice');
        expect(request.costCapMicros, isNull);
        expect(request.fireNow, isFalse);
      },
    );

    test('sets no cost cap and does not fire at once', () async {
      for (final draft in [_draft(costCapMicros: 1), _draft(fireNow: true)]) {
        await expectLater(
          service.createRule(
            workspaceId: 'ws-1',
            userId: 'alice',
            draft: draft,
            origin: WakeRuleOrigin.agent,
          ),
          throwsA(isA<ValidationException>()),
        );
      }
      expect(wakeRules.requests, isEmpty);
    });

    test('only lands in a conversation the person may read', () async {
      for (final conversation in ['conv-sp-closed', 'conv-elsewhere']) {
        await expectLater(
          service.createRule(
            workspaceId: 'ws-1',
            userId: 'alice',
            draft: _draft(conversation: conversation),
            origin: WakeRuleOrigin.agent,
          ),
          throwsA(isA<WorkspaceMismatchException>()),
          reason: conversation,
        );
      }
      expect(wakeRules.requests, isEmpty);
    });
  });
}

class _Rules implements WakeRuleRepository {
  final rows = <String, WakeRule>{};

  @override
  Future<WakeRule?> getById(String workspaceId, String id) async =>
      rows[id]?.workspaceId == workspaceId ? rows[id] : null;

  @override
  Stream<List<WakeRule>> watchForWorkspace(String workspaceId) => Stream.value([
    for (final r in rows.values)
      if (r.workspaceId == workspaceId) r,
  ]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Service implements WakeRuleService {
  final calls = <String>[];
  final requests = <WakeRuleRequest>[];

  @override
  Future<WakeRule> create(WakeRuleRequest request) async {
    requests.add(request);
    return _rule('new');
  }

  @override
  Future<bool> pause(
    String workspaceId,
    String id, {
    required String? pausedBy,
  }) async {
    calls.add('pause $id by $pausedBy');
    return true;
  }

  @override
  Future<bool> delete(String workspaceId, String id) async {
    calls.add('delete $id');
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Conversations implements ConversationRepository {
  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async => switch (conversationId) {
    'conv-sp-open' ||
    'conv-sp-closed' when workspaceId == 'ws-1' => Conversation(
      id: conversationId,
      workspaceId: workspaceId,
      spaceId: conversationId.substring('conv-'.length),
      title: 't',
      createdAt: _t0,
      updatedAt: _t0,
    ),
    _ => null,
  };

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RunLogs implements AgentRunLogRepository {
  final rows = <String, AgentRunLog>{};

  @override
  Future<AgentRunLog?> getById(String workspaceId, String id) async =>
      rows[id]?.workspaceId == workspaceId ? rows[id] : null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
