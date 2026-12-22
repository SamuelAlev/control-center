import 'dart:convert';

import 'package:cc_domain/core/domain/entities/agent_working_memory.dart';
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_mcp/src/tools/record_observation_tool.dart';
import 'package:test/test.dart';

class FakeAgentWorkingMemoryRepository implements AgentWorkingMemoryRepository {
  final Map<String, AgentWorkingMemory> _store = {};

  String _key(String wsId, String conversationId) => '$wsId:$conversationId';

  @override
  Future<AgentWorkingMemory?> getByConversation(
    String workspaceId,
    String conversationId,
  ) async => _store[_key(workspaceId, conversationId)];

  @override
  Future<void> upsert(AgentWorkingMemory memory) async {
    _store[_key(memory.workspaceId, memory.conversationId)] = memory;
  }

  @override
  Stream<AgentWorkingMemory?> watchByConversation(
    String workspaceId,
    String conversationId,
  ) => Stream.value(_store[_key(workspaceId, conversationId)]);

  @override
  Stream<List<AgentWorkingMemory>> watchByWorkspace(String workspaceId) =>
      Stream.value(
        _store.values.where((m) => m.workspaceId == workspaceId).toList(),
      );
}

void main() {
  group('RecordObservationTool', () {
    late FakeAgentWorkingMemoryRepository fakeRepo;
    late RecordObservationTool tool;

    setUp(() {
      fakeRepo = FakeAgentWorkingMemoryRepository();
      tool = RecordObservationTool(repository: fakeRepo);
    });

    // -- existing tests --------------------------------------------------

    test('name is record_observation', () {
      expect(tool.name, 'record_observation');
    });

    test('records an observation', () async {
      final result = await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': 'Test observation',
      });

      expect(result.isError, isFalse);
      final memory = fakeRepo._store['ws-1:a-1'];
      expect(memory, isNotNull);
      expect(memory!.content, contains('Test observation'));
    });

    test('appends to existing notes', () async {
      fakeRepo._store['ws-1:a-1'] = AgentWorkingMemory(
        id: 'm-1',
        workspaceId: 'ws-1',
        conversationId: 'a-1',
        content: '- Existing note',
        updatedAt: DateTime.now(),
      );

      await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': 'New observation',
      });

      final content = fakeRepo._store['ws-1:a-1']!.content;
      expect(content, contains('Existing note'));
      expect(content, contains('New observation'));
    });

    test('returns error for missing workspace_id', () async {
      final result = await tool.run({
        'caller_conversation_id': 'a-1',
        'content': 'test',
      });
      expect(result.isError, isTrue);
    });

    test('returns error for missing conversation', () async {
      final result = await tool.run({
        'workspace_id': 'ws-1',
        'content': 'test',
      });
      expect(result.isError, isTrue);
    });

    test('returns error for missing content', () async {
      final result = await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
      });
      expect(result.isError, isTrue);
    });

    // -- new tests -------------------------------------------------------

    test('inputSchema has type=object and required includes all fields', () {
      final schema = tool.inputSchema;
      expect(schema['type'], 'object');
      expect(schema['required'], containsAll(['workspace_id', 'content']));
    });

    test('description is non-empty', () {
      expect(tool.description, isNotEmpty);
      expect(tool.description, isA<String>());
    });

    test('workspace_id as int returns error', () async {
      final result = await tool.run({
        'workspace_id': 42,
        'caller_conversation_id': 'a-1',
        'content': 'test',
      });
      expect(result.isError, isTrue);
      expect(result.content.first.text, contains('workspace_id'));
    });

    test('conversation as int returns error', () async {
      final result = await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 99,
        'content': 'test',
      });
      expect(result.isError, isTrue);
      expect(result.content.first.text, contains('agent run'));
    });

    test('content as int returns error', () async {
      final result = await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': 123,
      });
      expect(result.isError, isTrue);
      expect(result.content.first.text, contains('content'));
    });

    test('workspace_id as null returns error', () async {
      final result = await tool.run({
        'workspace_id': null,
        'caller_conversation_id': 'a-1',
        'content': 'test',
      });
      expect(result.isError, isTrue);
    });

    test('conversation as null returns error', () async {
      final result = await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': null,
        'content': 'test',
      });
      expect(result.isError, isTrue);
    });

    test('content as null returns error', () async {
      final result = await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': null,
      });
      expect(result.isError, isTrue);
    });

    test('first observation creates bullet-point format', () async {
      await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': 'First observation',
      });

      final content = fakeRepo._store['ws-1:a-1']!.content;
      expect(content, startsWith('- '));
      expect(content, endsWith('First observation'));
    });

    test('empty observation string records empty bullet', () async {
      final result = await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': '',
      });

      expect(result.isError, isFalse);
      final content = fakeRepo._store['ws-1:a-1']!.content;
      expect(content, '- ');
    });

    test('very long observation (500+ chars) records successfully', () async {
      final longText = 'A' * 600;

      final result = await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': longText,
      });

      expect(result.isError, isFalse);
      final content = fakeRepo._store['ws-1:a-1']!.content;
      expect(content, contains(longText));
      expect(content.length, greaterThan(600));
    });

    test('multiple successive observations accumulate properly', () async {
      await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': 'first',
      });
      await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': 'second',
      });
      await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': 'third',
      });

      final content = fakeRepo._store['ws-1:a-1']!.content;
      expect(content, '- first\n- second\n- third');
    });

    test('different conversations create separate memory entries', () async {
      await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'agent-alpha',
        'content': 'Alpha observation',
      });
      await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'agent-beta',
        'content': 'Beta observation',
      });

      final alphaContent = fakeRepo._store['ws-1:agent-alpha']!.content;
      final betaContent = fakeRepo._store['ws-1:agent-beta']!.content;
      expect(alphaContent, contains('Alpha observation'));
      expect(alphaContent, isNot(contains('Beta observation')));
      expect(betaContent, contains('Beta observation'));
      expect(betaContent, isNot(contains('Alpha observation')));
    });

    test(
      'response JSON has status recorded, conversation, observation_length',
      () async {
        final result = await tool.run({
          'workspace_id': 'ws-1',
          'caller_conversation_id': 'a-1',
          'content': 'Hello world',
        });

        expect(result.isError, isFalse);
        final json =
            jsonDecode(result.content.first.text) as Map<String, dynamic>;
        expect(json['status'], 'recorded');
        expect(json['conversation_id'], 'a-1');
        expect(json.containsKey('observation_length'), isTrue);
      },
    );

    test('observation_length matches actual input length', () async {
      const observation = 'This string is exactly 37 chars long!';
      expect(observation.length, 37);

      final result = await tool.run({
        'workspace_id': 'ws-1',
        'caller_conversation_id': 'a-1',
        'content': observation,
      });

      final json =
          jsonDecode(result.content.first.text) as Map<String, dynamic>;
      expect(json['observation_length'], 37);
    });
  });
}
