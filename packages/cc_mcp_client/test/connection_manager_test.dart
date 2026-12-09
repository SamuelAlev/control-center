import 'dart:async';

import 'package:cc_mcp_client/cc_mcp_client.dart';
import 'package:test/test.dart';

/// An in-memory transport emulating an MCP server: responds to initialize /
/// tools/list / tools/call and can push notifications + simulate a drop.
class FakeServerTransport implements McpTransport {
  FakeServerTransport({
    this.tools = const ['echo'],
    this.failInitialize = false,
    this.resources = false,
  });

  List<String> tools;
  final bool failInitialize;

  /// Advertises resources (with `listChanged`) when true.
  final bool resources;

  /// Answers `resources/list` with a JSON-RPC error when true.
  bool failResourceList = false;

  /// Answers every `tools/list` page with one tool and a fresh cursor.
  bool endlessToolPages = false;
  int _toolPage = 0;

  final _incoming = StreamController<Map<String, dynamic>>.broadcast();
  final _done = Completer<void>();
  bool started = false;
  int closeCount = 0;

  @override
  Stream<Map<String, dynamic>> get incoming => _incoming.stream;

  @override
  Future<void> get done => _done.future;

  @override
  Future<void> start() async {
    started = true;
    if (failInitialize) {
      throw const McpTransportException('boom');
    }
  }

  @override
  Future<void> send(Map<String, dynamic> message) async {
    final id = message['id'];
    final method = message['method'];
    scheduleMicrotask(() {
      switch (method) {
        case 'initialize':
          _reply(id, {
            'protocolVersion': '2025-06-18',
            'serverInfo': {'name': 'fake'},
            'capabilities': {
              'tools': {'listChanged': true},
              if (resources) 'resources': {'listChanged': true},
            },
          });
        case 'resources/list':
          if (failResourceList) {
            _incoming.add({
              'jsonrpc': '2.0',
              'id': id,
              'error': {'code': -32000, 'message': 'listing broke'},
            });
          } else {
            _reply(id, {'resources': <Object?>[]});
          }
        case 'notifications/initialized':
          break;
        case 'tools/list' when endlessToolPages:
          final page = _toolPage++;
          _reply(id, {
            'tools': [
              {
                'name': 'tool$page',
                'inputSchema': {'type': 'object'},
              },
            ],
            'nextCursor': 'c$page',
          });
        case 'tools/list':
          _reply(id, {
            'tools': [
              for (final t in tools)
                {
                  'name': t,
                  'description': 'tool $t',
                  'inputSchema': {
                    'type': 'object',
                    'properties': <String, dynamic>{},
                  },
                },
            ],
          });
        case 'tools/call':
          _reply(id, {
            'content': [
              {
                'type': 'text',
                'text': 'called ${(message['params'] as Map)['name']}',
              },
            ],
            'isError': false,
          });
      }
    });
  }

  void _reply(Object? id, Map<String, dynamic> result) {
    if (!_incoming.isClosed) {
      _incoming.add({'jsonrpc': '2.0', 'id': id, 'result': result});
    }
  }

  /// Pushes a tools/list_changed notification (for hot-reload tests).
  void pushToolListChanged() {
    _incoming.add({
      'jsonrpc': '2.0',
      'method': 'notifications/tools/list_changed',
      'params': <String, dynamic>{},
    });
  }

  /// Pushes a resources/list_changed notification.
  void pushResourceListChanged() {
    _incoming.add({
      'jsonrpc': '2.0',
      'method': 'notifications/resources/list_changed',
      'params': <String, dynamic>{},
    });
  }

  /// Simulates the space dropping.
  void drop() {
    if (!_done.isCompleted) {
      _done.complete();
    }
  }

  @override
  Future<void> close() async {
    closeCount++;
    if (!_done.isCompleted) {
      _done.complete();
    }
    if (!_incoming.isClosed) {
      await _incoming.close();
    }
  }
}

void main() {
  test('connects, bridges tools and reports status', () async {
    final transport = FakeServerTransport(tools: ['echo', 'add']);
    final manager = ConnectionManager(transportFactory: (_) async => transport);
    addTearDown(manager.shutdown);

    await manager.connectAll([
      McpServerConfig.stdio(name: 'srv', command: 'noop'),
    ]);

    expect(manager.statuses.single.lifecycle, McpServerLifecycle.connected);
    expect(manager.tools.map((t) => t.name), [
      'mcp__srv__add',
      'mcp__srv__echo',
    ]);

    final result = await manager.tools.first.call({});
    expect(result.content.first.text, contains('called add'));
  });

  test('disabled server is tracked but not dialled', () async {
    var built = 0;
    final manager = ConnectionManager(
      transportFactory: (_) async {
        built++;
        return FakeServerTransport();
      },
    );
    addTearDown(manager.shutdown);

    await manager.connectAll([
      McpServerConfig.stdio(name: 'srv', command: 'noop', enabled: false),
    ]);

    expect(built, 0);
    expect(manager.statuses.single.lifecycle, McpServerLifecycle.disabled);
    expect(manager.tools, isEmpty);
  });

  test('failed initialize → failed lifecycle', () async {
    final transport = FakeServerTransport(failInitialize: true);
    final manager = ConnectionManager(transportFactory: (_) async => transport);
    addTearDown(manager.shutdown);

    await manager.connectAll([
      McpServerConfig.stdio(name: 'srv', command: 'noop'),
    ]);

    expect(manager.statuses.single.lifecycle, McpServerLifecycle.failed);
    expect(
      transport.closeCount,
      1,
      reason: 'a dial that fails still closes the transport it started',
    );
  });

  test('a server listing more pages than the cap still connects, with the '
      'capped list and a warning', () async {
    final logs = <String>[];
    final transport = FakeServerTransport()..endlessToolPages = true;
    final manager = ConnectionManager(
      transportFactory: (_) async => transport,
      log: (level, message, {error}) => logs.add('$level $message'),
    );
    addTearDown(manager.shutdown);
    await manager.connectAll([
      McpServerConfig.stdio(name: 'srv', command: 'noop'),
    ]);

    expect(manager.statuses.single.lifecycle, McpServerLifecycle.connected);
    expect(manager.tools, hasLength(McpClient.maxListPages));
    expect(
      logs.where((l) => l.startsWith('warn') && l.contains('tools/list')),
      hasLength(1),
    );
  });

  test('a failed resource refresh is logged, not thrown', () async {
    final logs = <String>[];
    final transport = FakeServerTransport(resources: true);
    final manager = ConnectionManager(
      transportFactory: (_) async => transport,
      log: (level, message, {error}) => logs.add('$level $message'),
    );
    addTearDown(manager.shutdown);
    await manager.connectAll([
      McpServerConfig.stdio(name: 'srv', command: 'noop'),
    ]);
    expect(manager.statuses.single.lifecycle, McpServerLifecycle.connected);

    transport.failResourceList = true;
    transport.pushResourceListChanged();
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(logs, contains(contains('resource refresh failed for "srv"')));
    expect(manager.statuses.single.lifecycle, McpServerLifecycle.connected);
  });

  test('hot-reload re-lists tools on tools/list_changed', () async {
    final transport = FakeServerTransport(tools: ['echo']);
    final manager = ConnectionManager(transportFactory: (_) async => transport);
    addTearDown(manager.shutdown);
    await manager.connectAll([
      McpServerConfig.stdio(name: 'srv', command: 'noop'),
    ]);
    expect(manager.tools.length, 1);

    final changed = manager.toolsChanged.first;
    transport.tools = ['echo', 'add', 'remove'];
    transport.pushToolListChanged();
    await changed;
    // allow the re-list round trip
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(manager.tools.length, 3);
  });

  test('reconnects and restores tools after an unexpected drop', () async {
    var built = 0;
    late FakeServerTransport current;
    final manager = ConnectionManager(
      reconnectBackoff: const [Duration(milliseconds: 1)],
      transportFactory: (_) async {
        built++;
        return current = FakeServerTransport(tools: ['echo']);
      },
    );
    addTearDown(manager.shutdown);

    await manager.connectAll([
      McpServerConfig.stdio(name: 'srv', command: 'noop'),
    ]);
    expect(manager.statuses.single.lifecycle, McpServerLifecycle.connected);
    expect(built, 1);

    // Drop the live space → the manager should dial a fresh transport on
    // backoff and come back online with its tools intact.
    current.drop();
    await Future<void>.delayed(const Duration(milliseconds: 100));

    expect(built, greaterThanOrEqualTo(2));
    expect(manager.statuses.single.lifecycle, McpServerLifecycle.connected);
    expect(manager.tools.map((t) => t.name), ['mcp__srv__echo']);
  });

  test('manual reconnect recovers after the breaker opens', () async {
    var flapping = true;
    final manager = ConnectionManager(
      reconnectBurstLimit: 2,
      reconnectBurstWindow: const Duration(seconds: 30),
      reconnectBackoff: const [Duration(milliseconds: 1)],
      transportFactory: (_) async {
        final t = FakeServerTransport(tools: ['echo']);
        if (flapping) {
          scheduleMicrotask(() async {
            await Future<void>.delayed(const Duration(milliseconds: 3));
            t.drop();
          });
        }
        return t;
      },
    );
    addTearDown(manager.shutdown);

    await manager.connectAll([
      McpServerConfig.stdio(name: 'srv', command: 'noop'),
    ]);
    // Let the flap loop trip the breaker.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(manager.statuses.single.lifecycle, McpServerLifecycle.circuitOpen);

    // Stop flapping and manually reconnect → the breaker window resets and the
    // connection re-establishes.
    flapping = false;
    await manager.reconnect('srv', manual: true);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(manager.statuses.single.lifecycle, McpServerLifecycle.connected);
    expect(manager.tools.map((t) => t.name), ['mcp__srv__echo']);
  });

  test('circuit breaker opens after burst of reconnects', () async {
    var attempts = 0;
    final manager = ConnectionManager(
      reconnectBurstLimit: 3,
      reconnectBurstWindow: const Duration(seconds: 30),
      reconnectBackoff: const [Duration(milliseconds: 1)],
      transportFactory: (_) async {
        attempts++;
        // Always connects, then immediately drops → triggers reconnect loop.
        final t = FakeServerTransport();
        scheduleMicrotask(() async {
          await Future<void>.delayed(const Duration(milliseconds: 5));
          t.drop();
        });
        return t;
      },
    );
    addTearDown(manager.shutdown);

    await manager.connectAll([
      McpServerConfig.stdio(name: 'flap', command: 'noop'),
    ]);

    // Wait for the flap loop to exhaust the breaker.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(manager.statuses.single.lifecycle, McpServerLifecycle.circuitOpen);
    // The breaker stopped the loop rather than reconnecting forever.
    expect(attempts, lessThan(20));
  });
}
