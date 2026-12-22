import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_mcp/src/tools/caller_agent.dart';
import 'package:test/test.dart';

/// The schema of a tool that acts as its caller.
const Map<String, dynamic> _schema = {
  'type': 'object',
  'properties': {
    'workspace_id': {'type': 'string'},
    ...callerAgentProperties,
  },
};

const _attested = McpCallScope(
  workspaceId: 'ws1',
  conversationId: 'c1',
  runRole: RunRole.checker,
  attested: true,
);

void main() {
  test('an attested run names its conversation, and its scope its role', () {
    final applied = _attested.apply({
      'workspace_id': 'other',
      McpCallScope.callerConversationKey: 'c-other',
    }, _schema);
    expect(applied['workspace_id'], 'ws1');
    expect(callerAgentOf(applied), (conversationId: 'c1'));
    expect(_attested.firstMissing(callerAgentScopeKeys), isNull);
    expect(callerAgentOfScope(_attested), (
      conversationId: 'c1',
      role: RunRole.checker,
    ));
    expect(callerPrincipalId(callerAgentOf(applied)!.conversationId), 'c1');
  });

  test('a run without a role has no caller agent', () {
    const noRole = McpCallScope(
      workspaceId: 'ws1',
      conversationId: 'c1',
      attested: true,
    );
    expect(noRole.firstMissing(callerAgentScopeKeys), McpCallScope.runRoleKey);
    expect(callerAgentOfScope(noRole), isNull);
  });

  test('an external client names no caller conversation', () {
    const external = McpCallScope(
      workspaceId: 'ws1',
      conversationId: 'c1',
      runRole: RunRole.agent,
    );
    final applied = external.apply({
      McpCallScope.callerConversationKey: 'c1',
    }, _schema);
    expect(applied.containsKey(McpCallScope.callerConversationKey), isFalse);
    expect(callerAgentOf(applied), isNull);
    expect(callerAgentOfScope(external), isNull);
    expect(
      const McpCallScope(workspaceId: 'ws1').firstMissing(callerAgentScopeKeys),
      'conversation_id',
    );
  });

  test('the refusal names the tool', () {
    final refusal = callerAgentRefusal('remember');
    expect(refusal.isError, isTrue);
    expect(refusal.content.first.text, startsWith('remember acts as'));
  });
}
