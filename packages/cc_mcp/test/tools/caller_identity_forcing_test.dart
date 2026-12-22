import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_finding_status_port.dart';
import 'package:cc_mcp/src/mcp_script_surface.dart' show hiddenScopeParams;
import 'package:cc_mcp/src/tools/add_review_node_tool.dart';
import 'package:cc_mcp/src/tools/confirm_review_node_tool.dart';
import 'package:cc_mcp/src/tools/dismiss_review_node_tool.dart';
import 'package:cc_mcp/src/tools/get_my_notes_tool.dart';
import 'package:cc_mcp/src/tools/record_observation_tool.dart';
import 'package:cc_mcp/src/tools/resolve_review_node_tool.dart';
import 'package:cc_mcp/src/tools/send_message_tool.dart';
import 'package:cc_mcp/src/tools/submit_reviewer_verdict_tool.dart';
import 'package:cc_mcp/src/tools/update_my_notes_tool.dart';
import 'package:test/test.dart';

import 'review_anchor_fakes.dart';

/// An argument that names the CALLER is the run's own conversation: forced
/// from the trusted call scope (a model-supplied value is replaced) and
/// hidden from the model's schema wherever the run can supply it. A
/// person's own MCP client has no scope, so their call keeps the value they
/// pass.
void main() {
  final messaging = _Messaging();
  final memory = _Memory();
  final status = _Status();

  /// Each tool, and the argument that names its caller.
  final cases = <(McpTool, String)>[
    (SendSpaceMessageTool(repository: messaging), 'sender_id'),
    (
      AddReviewNodeTool(
        repository: messaging,
        anchors: const UncheckedAnchors(),
      ),
      'sender_id',
    ),
    (SubmitReviewerVerdictTool(repository: messaging), 'reviewer_id'),
    (GetMyNotesTool(repository: memory), McpCallScope.callerConversationKey),
    (UpdateMyNotesTool(repository: memory), McpCallScope.callerConversationKey),
    (
      RecordObservationTool(repository: memory),
      McpCallScope.callerConversationKey,
    ),
    (
      ConfirmReviewNodeTool(repository: messaging),
      McpCallScope.callerConversationKey,
    ),
    (DismissReviewNodeTool(status: status), McpCallScope.callerConversationKey),
    (ResolveReviewNodeTool(status: status), McpCallScope.callerConversationKey),
  ];

  const run = McpCallScope(
    workspaceId: 'ws-1',
    conversationId: 'conv-1',
    runRole: RunRole.agent,
    attested: true,
  );

  for (final (tool, key) in cases) {
    group('${tool.name}.$key', () {
      test('is declared by the tool', () {
        expect(
          (tool.inputSchema['properties'] as Map).containsKey(key),
          isTrue,
        );
      });

      test("a model's value is replaced by the calling agent", () {
        final scoped = run.apply(
          {'workspace_id': 'ws-other', key: 'evil'},
          tool.inputSchema,
          force: tool.forcedScopeKeys,
        );
        expect(scoped[key], 'conv-1');
        expect(scoped['workspace_id'], 'ws-1');
      });

      test('a run with no conversation cannot name one: the value is '
          'dropped', () {
        final scoped = const McpCallScope(
          workspaceId: 'ws-1',
        ).apply({key: 'evil'}, tool.inputSchema, force: tool.forcedScopeKeys);
        expect(scoped.containsKey(key), isFalse);
      });

      test("a person's call (no scope) keeps the value they pass", () {
        final args = {'workspace_id': 'ws-1', key: 'scout'};
        expect(
          const McpCallScope().apply(
            args,
            tool.inputSchema,
            force: tool.forcedScopeKeys,
          ),
          args,
        );
      });

      test("is hidden from the run's schema", () {
        expect(hiddenScopeParams(run), contains(key));
      });
    });
  }

  test('only an attested run names its own conversation', () {
    final tool = GetMyNotesTool(repository: memory);
    const claimed = {McpCallScope.callerConversationKey: 'conv-evil'};
    expect(
      run.apply(claimed, tool.inputSchema)[McpCallScope.callerConversationKey],
      'conv-1',
    );
    const unattested = McpCallScope(
      workspaceId: 'ws-1',
      conversationId: 'conv-1',
      runRole: RunRole.agent,
    );
    expect(
      unattested
          .apply(claimed, tool.inputSchema)
          .containsKey(McpCallScope.callerConversationKey),
      isFalse,
    );
    expect(
      hiddenScopeParams(run),
      contains(McpCallScope.callerConversationKey),
    );
  });

  test('send_message posts as the calling agent, not the named one', () async {
    final tool = SendSpaceMessageTool(repository: messaging);
    final result = await tool.run(
      const McpCallScope(
        workspaceId: 'ws-1',
        spaceId: 'space-1',
        conversationId: 'conv-1',
        runRole: RunRole.agent,
        attested: true,
      ).apply(
        {
          'workspace_id': 'ws-1',
          'space_id': 'space-1',
          'content': 'Done reviewing.',
          'sender_id': 'evil',
        },
        tool.inputSchema,
        force: tool.forcedScopeKeys,
      ),
    );
    expect(result.isError, isFalse, reason: result.content.first.text);
    expect(messaging.lastSenderId, 'conv-1');
  });
}

class _Messaging implements MessagingRepository {
  String? lastSenderId;

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) async => true;

  @override
  Future<String> sendMessage({
    required String workspaceId,
    required String spaceId,
    required String content,
    required String senderId,
    required String senderType,
    String? conversationId,
    String messageType = 'text',
    Map<String, dynamic>? metadata,
    String? id,
  }) async {
    lastSenderId = senderId;
    return id ?? 'm1';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Memory implements AgentWorkingMemoryRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Status implements ReviewFindingStatusPort {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
