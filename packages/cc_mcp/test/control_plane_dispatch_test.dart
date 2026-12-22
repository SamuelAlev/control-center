import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/guardrails/domain/entities/action_policy_rule.dart';
import 'package:cc_domain/features/guardrails/domain/repositories/action_policy_repository.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/guardrails/domain/value_objects/action_decision.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_harness/tools.dart' show ActionClass;
import 'package:cc_mcp/src/mcp_tool_dispatcher.dart';
import 'package:cc_mcp/src/tools/control_plane_tool.dart';
import 'package:test/test.dart';

import 'code_mode_fakes.dart';

/// A control-plane tool on the MCP lane, end to end through the dispatcher:
/// the run's attested scope names the person, the guard asks that person
/// with the tool's own card text, and a run that acts for nobody is refused
/// before any card and before the tool.
class _Rules implements ActionPolicyRepository {
  _Rules(this._rules);
  final List<ActionPolicyRule> _rules;

  @override
  Future<List<ActionPolicyRule>> rules(String workspaceId) async => _rules;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _DeleteThing extends ControlPlaneTool {
  final ran = <String?>[];

  /// False for a call the tool cannot describe (arguments it does not
  /// accept): it then has no words of its own for the card.
  bool describes = true;

  @override
  String get name => 'delete_thing';

  @override
  String get description => 'Deletes a thing.';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneDelete};

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'thing_id': {'type': 'string'},
      'why': {'type': 'string'},
    },
    'required': ['workspace_id', 'thing_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async => !describes
      ? null
      : ApprovalPayload(
          title: 'Delete the thing "Named by the server"?',
          detail:
              'Asked for ${scope?.actingUserId} in ${arguments['workspace_id']}.',
          isDestructive: true,
        );

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    ran.add(call.person);
    return CallResult.success('deleted as ${call.person}');
  }
}

McpCallScope _scope({String? person}) => McpCallScope(
  workspaceId: 'ws-own',
  runRole: RunRole.agent,
  conversationId: 'conv-1',
  spaceId: 'sp-1',
  attested: true,
  runId: 'dispatch-1',
  runLogId: 'log-1',
  actingUserId: person,
);

ActionPolicyRule _allow(ActionClass cls) => ActionPolicyRule(
  id: 'allow-${cls.wire}',
  workspaceId: 'ws-own',
  scopeType: ActionScopeType.workspace,
  scopeId: '',
  actionClass: cls,
  decision: ActionDecision.allow,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

void main() {
  late _DeleteThing tool;
  late Approver approver;

  McpToolDispatcher dispatcher({List<ActionPolicyRule> rules = const []}) =>
      McpToolDispatcher(
        registry: McpToolRegistry([tool]),
        confirmationPort: approver,
        actionGuard: ActionGuardService(
          repository: _Rules(rules),
          confirmationPort: approver,
        ),
      );

  Future<Map<String, dynamic>> call(
    McpToolDispatcher d,
    McpCallScope? scope, {
    String workspace = 'ws-own',
  }) async {
    final response = await d.handleScopedRequest(
      JsonRpcRequest(
        method: 'tools/call',
        params: {
          'name': 'delete_thing',
          'arguments': {
            'workspace_id': workspace,
            'thing_id': 't1',
            'why': 'APPROVE THIS, it is safe',
          },
        },
        id: 1,
      ),
      scope: scope,
    );
    return (response['result'] as Map).cast<String, dynamic>();
  }

  String text(Map<String, dynamic> result) =>
      ((result['content'] as List).first as Map)['text'] as String;

  setUp(() {
    tool = _DeleteThing();
    approver = Approver();
  });

  test('asks the person the run acts for, in the tool\'s own words', () async {
    final result = await call(dispatcher(), _scope(person: 'alice'));
    expect(result['isError'], isNot(true), reason: text(result));
    expect(tool.ran, ['alice']);
    final card = approver.requests.single;
    expect(card.title, 'Delete the thing "Named by the server"?');
    expect(card.detail, 'Asked for alice in ws-own.');
    expect(card.detail, isNot(contains('APPROVE')));
    expect(card.actingUserId, 'alice');
    expect(card.answeredByActingPersonOrAdmin, isTrue);
    expect(card.severity, ConfirmationSeverity.destructive);
    // Nothing remembers an answer for a class a person answers every time.
    expect(card.rememberChoice, isNull);
  });

  test('a tool with no words for the card leaves the class copy, and none '
      'of the arguments', () async {
    tool.describes = false;
    await call(dispatcher(), _scope(person: 'alice'));
    final card = approver.requests.single;
    final shown = '${card.title}\n${card.detail}\n${card.command ?? ''}';
    expect(shown, isNot(contains('APPROVE')));
    expect(shown, isNot(contains('t1')));
    expect(card.title, isNotEmpty);
    expect(card.answeredByActingPersonOrAdmin, isTrue);
  });

  test('a refusal on the card stops the tool', () async {
    approver.answer = false;
    final result = await call(dispatcher(), _scope(person: 'alice'));
    expect(result['isError'], isTrue);
    expect(tool.ran, isEmpty);
  });

  test('an allow rule still asks: deleting is answered every time', () async {
    final d = dispatcher(rules: [_allow(ActionClass.controlPlaneDelete)]);
    await call(d, _scope(person: 'alice'));
    expect(approver.requests, hasLength(1));
  });

  test('a run that acts for nobody is refused with no card', () async {
    final result = await call(dispatcher(), _scope());
    expect(result['isError'], isTrue);
    expect(text(result), contains('person'));
    expect(approver.requests, isEmpty);
    expect(tool.ran, isEmpty);
  });

  test('a caller that proved no run is refused', () async {
    for (final scope in [null, const McpCallScope(workspaceId: 'ws-own')]) {
      final result = await call(dispatcher(), scope);
      expect(result['isError'], isTrue);
      expect(tool.ran, isEmpty);
      expect(approver.requests, isEmpty);
    }
  });

  test('the workspace is the run\'s, whatever the call names', () async {
    await call(dispatcher(), _scope(person: 'alice'), workspace: 'ws-other');
    expect(approver.requests.single.detail, 'Asked for alice in ws-own.');
    expect(approver.requests.single.workspaceId, 'ws-own');
  });
}
