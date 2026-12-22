import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document_repository.dart';
import 'package:cc_mcp/src/tools/submit_plan_tool.dart';
import 'package:test/test.dart';

void main() {
  late SubmitPlanTool tool;

  setUp(() {
    tool = SubmitPlanTool(
      runLogRepository: _FakeRunLogs(),
      planDocuments: _FakePlans(),
    );
  });

  test('missing workspace_id is refused', () async {
    final result = await tool.run({
      'caller_conversation_id': 'conv-1',
      'goal': 'Ship it',
      'nodes': <Map<String, dynamic>>[
        {'key': 'a', 'title': 'Do the work'},
      ],
    });
    expect(result.isError, isTrue);
    expect(result.content.first.text, contains('workspace_id'));
  });

  test('no active run is refused', () async {
    final result = await tool.run({
      'workspace_id': 'ws-1',
      'caller_conversation_id': 'conv-1',
      'goal': 'Ship it',
      'nodes': <Map<String, dynamic>>[
        {'key': 'a', 'title': 'Do the work'},
      ],
    });
    expect(result.isError, isTrue);
    expect(result.content.first.text, contains('No active run'));
  });
}

class _FakeRunLogs implements AgentRunLogRepository {
  @override
  Future<AgentRunLog?> activeRunFor({
    required String workspaceId,
    required String conversationId,
    RunRole role = RunRole.agent,
  }) async => null;

  @override
  dynamic noSuchMethod(Invocation invocation) {}
}

class _FakePlans implements PlanDocumentRepository {
  @override
  Future<PlanDocument?> latestForConversation(
    String workspaceId,
    String conversationId,
  ) async => null;

  @override
  dynamic noSuchMethod(Invocation invocation) {}
}
