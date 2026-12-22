import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:test/test.dart';

void main() {
  Map<String, dynamic> schemaOf(Iterable<String> keys) => {
    'type': 'object',
    'properties': {
      for (final k in keys) k: {'type': 'string'},
    },
  };

  group('McpCallScope', () {
    const scope = McpCallScope(
      workspaceId: 'ws',
      conversationId: 'c1',
      runRole: RunRole.checker,
      spaceId: 's1',
      attested: true,
    );

    test('firstMissing names the run role key when there is no role', () {
      const noRole = McpCallScope(workspaceId: 'ws', conversationId: 'c1');
      expect(
        noRole.firstMissing(['conversation_id', McpCallScope.runRoleKey]),
        McpCallScope.runRoleKey,
      );
      expect(
        scope.firstMissing(['conversation_id', McpCallScope.runRoleKey]),
        isNull,
      );
    });

    test('a scope with only a run role is not empty', () {
      expect(const McpCallScope(runRole: RunRole.agent).isEmpty, isFalse);
      expect(const McpCallScope().isEmpty, isTrue);
    });

    test('caller identity keys are forced to the conversation', () {
      final out = scope.apply({
        'sender_id': 'someone',
        'requester_id': 'other',
        'handle': 'other',
      }, schemaOf(['sender_id', 'requester_id', 'handle']));
      expect(out['sender_id'], 'c1');
      expect(out['requester_id'], 'c1');
      // An argument that is no caller identity is left alone.
      expect(out['handle'], 'other');
    });

    test('without a conversation the caller identity is dropped', () {
      const noConversation = McpCallScope(workspaceId: 'ws');
      final out = noConversation.apply({
        'sender_id': 'c9',
      }, schemaOf(['sender_id']));
      expect(out.containsKey('sender_id'), isFalse);
    });

    test('the caller conversation is named only by an attested scope', () {
      final attested = scope.apply({
        McpCallScope.callerConversationKey: 'c9',
      }, schemaOf([McpCallScope.callerConversationKey]));
      expect(attested[McpCallScope.callerConversationKey], 'c1');
      const headerOnly = McpCallScope(workspaceId: 'ws', conversationId: 'c1');
      final unattested = headerOnly.apply({
        McpCallScope.callerConversationKey: 'c9',
      }, schemaOf([McpCallScope.callerConversationKey]));
      expect(
        unattested.containsKey(McpCallScope.callerConversationKey),
        isFalse,
      );
    });

    test('equality covers the run role', () {
      expect(
        scope,
        const McpCallScope(
          workspaceId: 'ws',
          conversationId: 'c1',
          runRole: RunRole.checker,
          spaceId: 's1',
          attested: true,
        ),
      );
      expect(
        scope ==
            const McpCallScope(
              workspaceId: 'ws',
              conversationId: 'c1',
              runRole: RunRole.agent,
              spaceId: 's1',
              attested: true,
            ),
        isFalse,
      );
    });
  });
}
