import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/ports/mode_resolver.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/mcp/domain/services/mode_tool_guard.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_agent_run_log_repository.dart';

/// The workspace every fixture below operates in.
const _wsId = 'ws-1';

/// Resolves one mode and only inside the workspace that owns the conversation.
///
/// A conversation id from another workspace lives in another database file, so
/// it resolves to the safe default ([Mode.chat]) rather than this workspace's
/// mode — the guard must not be escapable by naming a foreign space.
class _FakeResolver implements ModeResolver {
  _FakeResolver(this._mode);
  final Mode _mode;

  @override
  Future<Mode> resolveForConversation(
    String workspaceId,
    String? conversationId,
  ) async {
    if (conversationId == null || workspaceId != _wsId) {
      return Mode.chat;
    }
    return _mode;
  }
}

void main() {
  group('ModeToolGuard', () {
    final guard = ModeToolGuard(_FakeResolver(Mode.chat));

    test('chat mode lets all tools through', () {
      expect(guard.isAllowed('create_workspace', Mode.chat), isTrue);
      expect(guard.isAllowed('add_review_node', Mode.chat), isTrue);
    });

    test('review mode lets review-safe tools through', () {
      expect(guard.isAllowed('add_review_node', Mode.review), isTrue);
      expect(guard.isAllowed('finalize_review', Mode.review), isTrue);
      expect(guard.isAllowed('create_ticket', Mode.review), isTrue);
    });

    test('review mode allows ticket completion and memory writes', () {
      // Pipeline agents run in review mode and must close out their tickets.
      expect(guard.isAllowed('close_ticket', Mode.review), isTrue);
      expect(guard.isAllowed('submit_output', Mode.review), isTrue);
      expect(guard.isAllowed('fail_ticket', Mode.review), isTrue);
      // Knowledge contribution is never blocked by mode.
      expect(guard.isAllowed('propose_fact', Mode.review), isTrue);
      expect(guard.isAllowed('propose_policy', Mode.review), isTrue);
    });

    test('run-mechanics tools work in every non-chat mode', () {
      // search_tool_bm25 is read-only catalogue discovery and todo_write is
      // how agents plan multi-step work — blocking them in review/plan mode
      // broke pipeline agents (librarian) and planning agents outright.
      for (final mode in [Mode.review, Mode.plan, Mode.orchestrate]) {
        expect(
          guard.isAllowed('search_tool_bm25', mode),
          isTrue,
          reason: 'search_tool_bm25 in $mode',
        );
        // The authoritative "what can I call" introspection is read-only and
        // must never be gated — it is how an agent learns its restrictions.
        expect(
          guard.isAllowed('list_my_tools', mode),
          isTrue,
          reason: 'list_my_tools in $mode',
        );
        expect(
          guard.isAllowed('todo_write', mode),
          isTrue,
          reason: 'todo_write in $mode',
        );
      }
    });

    test('the typed ticket-edit tool is allowed in review and plan, blocked in '
        'orchestrate', () {
      for (final mode in [Mode.review, Mode.plan]) {
        expect(
          guard.isAllowed('update_ticket', mode),
          isTrue,
          reason: 'update_ticket in $mode',
        );
      }
      expect(
        guard.isAllowed('update_ticket', Mode.orchestrate),
        isFalse,
        reason: 'orchestrators propose; ticket mutations happen post-approval',
      );
    });

    test('review mode blocks mutating tools', () {
      expect(guard.isAllowed('create_workspace', Mode.review), isFalse);
      expect(
        guard.refusalMessage('create_workspace', Mode.review),
        contains('review-mode'),
      );
    });

    test('plan mode allows read + comms + memory, blocks ticket creation', () {
      expect(guard.isAllowed('send_message', Mode.plan), isTrue);
      expect(guard.isAllowed('search_memory', Mode.plan), isTrue);
      expect(guard.isAllowed('propose_fact', Mode.plan), isTrue);
      expect(guard.isAllowed('create_ticket', Mode.plan), isFalse);
      expect(
        guard.refusalMessage('create_ticket', Mode.plan),
        contains('plan-mode'),
      );
    });

    test('no conversation and no agent bypasses guard', () async {
      final review = ModeToolGuard(_FakeResolver(Mode.review));
      expect(await review.resolveMode(workspaceId: _wsId), isNull);
    });

    test(
      'omitting the conversation does NOT escape mode — resolves via agent run',
      () async {
        final runLogs = FakeAgentRunLogRepository()
          ..seed(
            AgentRunLog(
              id: 'run-1',
              agentId: 'agent-1',
              workspaceId: _wsId,
              conversationId: 'ch-review',
              startedAt: DateTime(2026),
              status: RunStatus.running,
            ),
          );
        final review = ModeToolGuard(
          _FakeResolver(Mode.review),
          runLogs: runLogs,
        );
        expect(
          await review.resolveMode(workspaceId: _wsId, agentId: 'agent-1'),
          Mode.review,
        );
      },
    );

    test('an agent run in another workspace resolves no mode', () async {
      // The run exists, but in a different workspace's database file, so the
      // agent id supplies no conversation to scope to here.
      final runLogs = FakeAgentRunLogRepository()
        ..seed(
          AgentRunLog(
            id: 'run-1',
            agentId: 'agent-1',
            workspaceId: 'ws-2',
            conversationId: 'ch-review',
            startedAt: DateTime(2026),
            status: RunStatus.running,
          ),
        );
      final guard = ModeToolGuard(_FakeResolver(Mode.review), runLogs: runLogs);
      expect(
        await guard.resolveMode(workspaceId: _wsId, agentId: 'agent-1'),
        isNull,
      );
    });

    test(
      "a foreign conversation id does not carry its workspace's mode",
      () async {
        // The resolver only knows ws-1's spaces; asking for ws-2 falls back to
        // the safe default rather than leaking ws-1's restriction (or exemption).
        final guard = ModeToolGuard(_FakeResolver(Mode.review));
        expect(
          await guard.resolveMode(
            workspaceId: 'ws-2',
            conversationId: 'ch-review',
          ),
          Mode.chat,
        );
      },
    );
  });
}
