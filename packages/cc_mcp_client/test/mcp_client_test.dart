import 'dart:async';

import 'package:cc_mcp_client/cc_mcp_client.dart';
import 'package:test/test.dart';

/// An in-memory transport whose answers a test scripts per method: the
/// server on the other end is untrusted, so the answers can be any shape.
class ScriptedTransport implements McpTransport {
  ScriptedTransport(this.answer);

  /// Returns the whole response frame (minus `jsonrpc`/`id`) for a request,
  /// or null to stay silent.
  final Map<String, Object?>? Function(String method, Map<String, dynamic>)
  answer;

  final _incoming = StreamController<Map<String, dynamic>>.broadcast();
  final _done = Completer<void>();
  final requests = <String>[];

  @override
  Stream<Map<String, dynamic>> get incoming => _incoming.stream;

  @override
  Future<void> get done => _done.future;

  @override
  Future<void> start() async {}

  @override
  Future<void> send(Map<String, dynamic> message) async {
    final id = message['id'];
    final method = message['method'];
    if (id == null || method is! String) {
      return;
    }
    requests.add(method);
    final params =
        (message['params'] as Map?)?.cast<String, dynamic>() ?? const {};
    final frame = answer(method, params);
    if (frame == null) {
      return;
    }
    // A timer, not a microtask: a client that pages forever must still let
    // the test's timeout fire.
    Timer.run(() {
      if (!_incoming.isClosed) {
        _incoming.add({'jsonrpc': '2.0', 'id': id, ...frame});
      }
    });
  }

  /// Pushes a raw frame as if the server sent it.
  void push(Map<String, dynamic> frame) => _incoming.add(frame);

  @override
  Future<void> close() async {
    if (!_done.isCompleted) {
      _done.complete();
    }
    if (!_incoming.isClosed) {
      await _incoming.close();
    }
  }
}

Map<String, Object?> _initialized([Map<String, Object?> extra = const {}]) => {
  'result': {
    'protocolVersion': '2025-06-18',
    'capabilities': {
      'tools': {'listChanged': true},
      'resources': <String, Object?>{},
      'prompts': <String, Object?>{},
    },
    ...extra,
  },
};

Future<McpClient> _connect(
  Map<String, Object?>? Function(String method, Map<String, dynamic> params)
  answer,
) async {
  final transport = ScriptedTransport(
    (method, params) =>
        method == 'initialize' ? _initialized() : answer(method, params),
  );
  final client = McpClient(transport);
  addTearDown(client.close);
  await client.initialize(timeout: const Duration(seconds: 2));
  return client;
}

void main() {
  group('a malformed answer from the server', () {
    test('a result that is not an object fails the call at once', () async {
      final client = await _connect((_, _) => {'result': 'nope'});
      await expectLater(
        client.callTool('x', const {}, timeout: const Duration(seconds: 5)),
        throwsA(isA<McpRpcException>().having((e) => e.code, 'code', -32603)),
      );
    });

    test('an error that is not an object fails the call at once', () async {
      final client = await _connect((_, _) => {'error': 'broken'});
      await expectLater(
        client.callTool('x', const {}, timeout: const Duration(seconds: 5)),
        throwsA(isA<McpRpcException>().having((e) => e.code, 'code', -32603)),
      );
    });

    test('an error with mistyped fields still reads as an RPC error', () async {
      final client = await _connect(
        (_, _) => {
          'error': {'code': 'teapot', 'message': 418},
        },
      );
      await expectLater(
        client.callTool('x', const {}, timeout: const Duration(seconds: 5)),
        throwsA(
          isA<McpRpcException>()
              .having((e) => e.code, 'code', -32000)
              .having((e) => e.message, 'message', 'unknown error'),
        ),
      );
    });

    test('a notification with mistyped params arrives with none', () async {
      final transport = ScriptedTransport(
        (method, _) => method == 'initialize' ? _initialized() : null,
      );
      final client = McpClient(transport);
      addTearDown(client.close);
      await client.initialize();
      final next = client.notifications.first;
      transport.push({
        'jsonrpc': '2.0',
        'method': 'notifications/tools/list_changed',
        'params': 'not an object',
      });
      final notification = await next;
      expect(notification.method, 'notifications/tools/list_changed');
      expect(notification.params, isEmpty);
    });

    test('mistyped initialize fields read as absent', () async {
      final transport = ScriptedTransport(
        (method, _) => method == 'initialize'
            ? {
                'result': {
                  'capabilities': 'all of them',
                  'serverInfo': 'fake',
                  'instructions': 7,
                },
              }
            : null,
      );
      final client = McpClient(transport);
      addTearDown(client.close);
      await client.initialize();
      expect(client.capabilities.tools, isFalse);
      expect(client.serverName, isNull);
      expect(client.instructions, isNull);
    });

    test(
      'list entries with mistyped fields are skipped or defaulted',
      () async {
        final client = await _connect(
          (method, _) => switch (method) {
            'tools/list' => {
              'result': {
                'tools': [
                  {'name': 42},
                  {
                    'name': 'ok',
                    'description': ['x'],
                    'inputSchema': 'nope',
                  },
                  'not an object',
                ],
                'nextCursor': 9,
              },
            },
            'resources/list' => {
              'result': {
                'resources': [
                  {'uri': 'file:///a', 'name': 1, 'mimeType': false},
                  {'name': 'no uri'},
                ],
              },
            },
            'prompts/list' => {
              'result': {
                'prompts': [
                  {
                    'name': 'p',
                    'title': 3,
                    'arguments': [
                      {'name': 'a', 'required': 'yes'},
                    ],
                  },
                ],
              },
            },
            _ => null,
          },
        );
        final tools = await client.listTools();
        expect(tools.map((t) => t.name), ['ok']);
        expect(tools.single.description, '');
        expect(tools.single.inputSchema['type'], 'object');

        final resources = await client.listResources();
        expect(resources.map((r) => r.uri), ['file:///a']);
        expect(resources.single.name, '');
        expect(resources.single.mimeType, isNull);

        final prompts = await client.listPrompts();
        expect(prompts.single.title, isNull);
        expect(prompts.single.arguments.single.required, isFalse);
      },
    );
  });

  group('pagination', () {
    test(
      'a cursor the server repeats ends the listing with an error',
      () async {
        final client = await _connect(
          (_, _) => {
            'result': {
              'tools': [
                {'name': 't'},
              ],
              'nextCursor': 'same',
            },
          },
        );
        await expectLater(
          client.listTools(),
          throwsA(isA<McpRpcException>().having((e) => e.code, 'code', -32603)),
        );
      },
    );

    test('a server that never stops paging is cut off at the page cap, '
        'keeping what it listed', () async {
      var page = 0;
      final client = await _connect(
        (_, _) => {
          'result': {
            'tools': [
              {'name': 't${page++}'},
            ],
            'nextCursor': 'c$page',
          },
        },
      );
      final tools = await client.listTools();
      expect(tools, hasLength(McpClient.maxListPages));
      expect(page, McpClient.maxListPages);
    });

    test('pages are followed until the cursor runs out', () async {
      final client = await _connect(
        (_, params) => switch (params['cursor']) {
          null => {
            'result': {
              'tools': [
                {'name': 'a'},
              ],
              'nextCursor': 'two',
            },
          },
          'two' => {
            'result': {
              'tools': [
                {'name': 'b'},
              ],
              'nextCursor': '',
            },
          },
          _ => null,
        },
      );
      final tools = await client.listTools();
      expect(tools.map((t) => t.name), ['a', 'b']);
    });
  });
}
