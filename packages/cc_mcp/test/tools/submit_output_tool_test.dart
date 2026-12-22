import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_output_port.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_mcp/src/tools/submit_output_tool.dart';
import 'package:test/test.dart';

void main() {
  late SubmitOutputTool tool;

  setUp(() {
    tool = SubmitOutputTool(
      runLogRepository: _FakeRunLogs(),
      runOutputs: _FakeOutputs(),
    );
  });

  test('missing workspace_id is refused', () async {
    final result = await tool.run({
      'caller_conversation_id': 'conv-1',
    });
    expect(result.isError, isTrue);
    expect(result.content.first.text, contains('workspace_id'));
  });

  test('no active run is refused', () async {
    final result = await tool.run({
      'workspace_id': 'ws-1',
      'caller_conversation_id': 'conv-1',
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

class _FakeOutputs implements AgentRunOutputPort {
  @override
  dynamic noSuchMethod(Invocation invocation) {}
}
