// ignore_for_file: avoid_dynamic_calls

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_mcp/src/mcp_tool_dispatcher.dart';
import 'package:test/test.dart';

/// Records the arguments it was called with; declares the scoped ids in its
/// schema so [McpCallScope.apply] targets them.
class _ScopeProbeTool extends McpTool {
  Map<String, dynamic>? lastArgs;

  @override
  String get name => 'scope_probe';

  @override
  String get description => 'Records scoped arguments';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string'},
      'conversation_id': {'type': 'string'},
      'space_id': {'type': 'string'},
    },
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    lastArgs = arguments;
    return CallResult.success('ok');
  }
}

/// Declares caller identities, as a tool that acts as its caller does.
class _CallerProbe extends _ScopeProbeTool {
  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string'},
      'requester_id': {'type': 'string'},
      'sender_id': {'type': 'string'},
    },
  };
}

class _ForcedScopeProbe extends _ScopeProbeTool {
  @override
  Set<String> get forcedScopeKeys => const {'space_id', 'conversation_id'};
}

class _EchoTool extends McpTool {
  @override
  String get name => 'echo';

  @override
  String get description => 'Echoes back the message';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'message': {'type': 'string'},
    },
  };

  @override
  Future<CallResult> call(
    Map<String, dynamic> arguments, {
    Future<void>? abandoned,
  }) async {
    final message = arguments['message'] as String? ?? '';
    return CallResult.success('echo: $message');
  }

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final message = arguments['message'] as String? ?? '';
    return CallResult.success('echo: $message');
  }
}

class _FailingTool extends McpTool {
  @override
  String get name => 'failing';

  @override
  String get description => 'Always fails';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': <String, Object?>{},
  };

  @override
  Future<CallResult> call(
    Map<String, dynamic> arguments, {
    Future<void>? abandoned,
  }) async {
    throw Exception('intentional failure');
  }

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    throw Exception('intentional failure');
  }
}

/// A workspace tool that writes, or only reads, and counts its runs.
class _WorkspaceTool extends _ScopeProbeTool {
  _WorkspaceTool(this.name, {required this.isMutating});

  @override
  final String name;

  @override
  final bool isMutating;

  int runs = 0;

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    runs++;
    return CallResult.success('ok');
  }
}

void main() {
  group('a read-only workspace', () {
    late _WorkspaceTool writer;
    late _WorkspaceTool reader;
    late McpToolDispatcher dispatcher;

    setUp(() {
      writer = _WorkspaceTool('write_thing', isMutating: true);
      reader = _WorkspaceTool('read_thing', isMutating: false);
      dispatcher = McpToolDispatcher(
        registry: McpToolRegistry([writer, reader]),
        isWorkspaceReadOnly: (id) => id == 'ws-damaged',
      );
    });

    Future<Map<String, dynamic>> callTool(String name, String ws) async {
      final response = await dispatcher.handleRequest(
        JsonRpcRequest(
          method: 'tools/call',
          params: {
            'name': name,
            'arguments': {'workspace_id': ws},
          },
          id: 1,
        ),
      );
      return response['result'] as Map<String, dynamic>;
    }

    test('refuses a mutating tool before it runs', () async {
      final result = await callTool('write_thing', 'ws-damaged');

      expect(result['isError'], isTrue);
      expect(
        (result['content'] as List).first['text'],
        startsWith('storage.read_only'),
      );
      expect(writer.runs, 0);
    });

    test('still runs a read tool there, and writes elsewhere', () async {
      expect((await callTool('read_thing', 'ws-damaged'))['isError'], isFalse);
      expect((await callTool('write_thing', 'ws-ok'))['isError'], isFalse);
      expect((reader.runs, writer.runs), (1, 1));
    });
  });

  group('McpToolDispatcher', () {
    late McpToolDispatcher dispatcher;

    setUp(() {
      final registry = McpToolRegistry([_EchoTool(), _FailingTool()]);
      dispatcher = McpToolDispatcher(registry: registry);
    });

    group('initialize', () {
      test('returns server capabilities', () async {
        final request = JsonRpcRequest(
          method: 'initialize',
          params: {
            'clientInfo': {'name': 'test-client'},
          },
          id: 1,
        );

        final result = await dispatcher.handleRequest(request);
        expect(result['id'], 1);
        expect(result['result']['protocolVersion'], '2024-11-05');
        expect(result['result']['serverInfo']['name'], 'control-center');
        expect(result['result']['capabilities']['tools'], isNotNull);
      });

      test('returns instructions for unknown client', () async {
        final request = JsonRpcRequest(method: 'initialize', params: {}, id: 2);

        final result = await dispatcher.handleRequest(request);
        expect(result['result']['instructions'], isNotEmpty);
      });
    });

    group('tools/list', () {
      test('returns all tool definitions', () async {
        final request = JsonRpcRequest(method: 'tools/list', params: {});

        final result = await dispatcher.handleRequest(request);
        final tools = result['result']['tools'] as List<dynamic>;
        expect(tools, hasLength(2));
        expect(tools[0]['name'], isA<String>());
        expect(tools[0]['inputSchema'], isA<Map<Object?, Object?>>());
      });
    });

    group('tools/call', () {
      test('calls a tool and returns result', () async {
        final request = JsonRpcRequest(
          method: 'tools/call',
          params: {
            'name': 'echo',
            'arguments': {'message': 'hello world'},
          },
          id: 3,
        );

        final result = await dispatcher.handleRequest(request);
        expect(result['id'], 3);
        final toolResult = result['result'] as Map<String, dynamic>;
        expect(toolResult['isError'], false);
        final content = toolResult['content'] as List<dynamic>;
        expect(content[0]['text'], 'echo: hello world');
      });

      test('returns error for unknown tool', () async {
        final request = JsonRpcRequest(
          method: 'tools/call',
          params: {'name': 'nonexistent', 'arguments': <String, Object?>{}},
          id: 4,
        );

        final result = await dispatcher.handleRequest(request);
        expect(result['error'], isNotNull);
        expect(result['error']['code'], -32602);
      });

      test('returns error when tool throws', () async {
        final request = JsonRpcRequest(
          method: 'tools/call',
          params: {'name': 'failing', 'arguments': <String, Object?>{}},
          id: 5,
        );

        final result = await dispatcher.handleRequest(request);
        final toolResult = result['result'] as Map<String, dynamic>;
        expect(toolResult['isError'], true);
        // Uncaught tool exceptions are sanitized — they can embed paths, SQL,
        // or auth detail and results serialize verbatim to remote callers.
        expect(
          toolResult['content'][0]['text'],
          'Internal error executing failing',
        );
        expect(
          toolResult['content'][0]['text'],
          isNot(contains('intentional failure')),
        );
      });

      test('returns error for missing tool name', () async {
        final request = JsonRpcRequest(
          method: 'tools/call',
          params: {'arguments': <String, Object?>{}},
          id: 6,
        );

        final result = await dispatcher.handleRequest(request);
        expect(result['error'], isNotNull);
        expect(result['error']['code'], -32602);
      });
    });

    group('scoped tools/call', () {
      test(
        'forces workspace_id and fills empty identity args from the scope',
        () async {
          final probe = _ScopeProbeTool();
          final scopedDispatcher = McpToolDispatcher(
            registry: McpToolRegistry([probe]),
          );

          await scopedDispatcher.handleScopedRequest(
            JsonRpcRequest(
              method: 'tools/call',
              params: {
                'name': 'scope_probe',
                'arguments': {
                  // A model-supplied FOREIGN workspace must be overridden —
                  // workspace_id is the isolation boundary.
                  'workspace_id': 'ws-foreign',
                  // An explicit conversation is preserved (fill only when
                  // empty): it names a target.
                  'conversation_id': 'conv-explicit',
                },
              },
              id: 1,
            ),
            scope: const McpCallScope(
              workspaceId: 'ws-own',
              runRole: RunRole.agent,
              conversationId: 'conv-1',
              spaceId: 'sp-1',
            ),
          );

          expect(probe.lastArgs!['workspace_id'], 'ws-own');
          expect(probe.lastArgs!['conversation_id'], 'conv-explicit');
          expect(probe.lastArgs!['space_id'], 'sp-1');
        },
      );

      test('forced scope keys overwrite a model-supplied target', () async {
        final probe = _ForcedScopeProbe();
        final scopedDispatcher = McpToolDispatcher(
          registry: McpToolRegistry([probe]),
        );

        await scopedDispatcher.handleScopedRequest(
          JsonRpcRequest(
            method: 'tools/call',
            params: {
              'name': 'scope_probe',
              'arguments': {
                'workspace_id': 'ws-foreign',
                'space_id': 'sp-other',
                'conversation_id': 'conv-other',
              },
            },
            id: 3,
          ),
          scope: const McpCallScope(
            workspaceId: 'ws-own',
            runRole: RunRole.agent,
            conversationId: 'conv-own',
            spaceId: 'sp-own',
          ),
        );

        expect(probe.lastArgs!['workspace_id'], 'ws-own');
        expect(probe.lastArgs!['space_id'], 'sp-own');
        expect(probe.lastArgs!['conversation_id'], 'conv-own');
      });

      test(
        'a forged caller identity is overridden by the caller',
        () async {
          final probe = _CallerProbe();
          final scopedDispatcher = McpToolDispatcher(
            registry: McpToolRegistry([probe]),
          );

          await scopedDispatcher.handleScopedRequest(
            JsonRpcRequest(
              method: 'tools/call',
              params: {
                'name': 'scope_probe',
                'arguments': {
                  'workspace_id': 'ws-own',
                  'requester_id': 'victim',
                  'sender_id': 'victim',
                },
              },
              id: 4,
            ),
            scope: const McpCallScope(
              workspaceId: 'ws-own',
              conversationId: 'conv-1',
              runRole: RunRole.agent,
            ),
          );

          expect(probe.lastArgs!['requester_id'], 'conv-1');
          expect(probe.lastArgs!['sender_id'], 'conv-1');
        },
      );

      test(
        'a caller identity without a trusted caller is dropped',
        () async {
          final probe = _CallerProbe();
          final scopedDispatcher = McpToolDispatcher(
            registry: McpToolRegistry([probe]),
          );

          await scopedDispatcher.handleScopedRequest(
            JsonRpcRequest(
              method: 'tools/call',
              params: {
                'name': 'scope_probe',
                'arguments': {
                  'workspace_id': 'ws-own',
                  'sender_id': 'victim',
                },
              },
              id: 5,
            ),
            scope: const McpCallScope(workspaceId: 'ws-own'),
          );

          expect(
            probe.lastArgs!.containsKey('sender_id'),
            isFalse,
          );
        },
      );

      test(
        'no scope means verbatim arguments (Inspector/user tooling path)',
        () async {
          final probe = _ScopeProbeTool();
          final scopedDispatcher = McpToolDispatcher(
            registry: McpToolRegistry([probe]),
          );

          await scopedDispatcher.handleRequest(
            JsonRpcRequest(
              method: 'tools/call',
              params: {
                'name': 'scope_probe',
                'arguments': {'workspace_id': 'ws-any'},
              },
              id: 2,
            ),
          );

          expect(probe.lastArgs!['workspace_id'], 'ws-any');
          expect(probe.lastArgs!.containsKey('conversation_id'), isFalse);
        },
      );
    });

    group('unknown method', () {
      test('returns method not found error', () async {
        final request = JsonRpcRequest(
          method: 'unknown/method',
          params: {},
          id: 7,
        );

        final result = await dispatcher.handleRequest(request);
        expect(result['error'], isNotNull);
        expect(result['error']['code'], -32601);
      });
    });

    group('notifications/initialized', () {
      test('returns empty result', () async {
        final request = JsonRpcRequest(
          method: 'notifications/initialized',
          params: {},
        );

        final result = await dispatcher.handleRequest(request);
        expect(result, isEmpty);
      });
    });
  });
}
