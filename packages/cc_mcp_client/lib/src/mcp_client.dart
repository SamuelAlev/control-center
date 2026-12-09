import 'dart:async';

import 'package:cc_mcp_client/src/config/mcp_client_models.dart';
import 'package:cc_mcp_client/src/protocol.dart';
import 'package:cc_mcp_client/src/transports/mcp_transport.dart';

/// A JSON-RPC error returned by an MCP server.
class McpRpcException implements Exception {
  /// Creates an [McpRpcException].
  const McpRpcException(this.code, this.message, {this.data});

  /// JSON-RPC error code.
  final int code;

  /// Error message.
  final String message;

  /// Optional structured error data.
  final Object? data;

  @override
  String toString() => 'McpRpcException($code): $message';
}

/// The protocol layer over a [McpTransport]: request/response correlation,
/// the `initialize` handshake, capability negotiation and the typed
/// list/call/read RPCs. One [McpClient] wraps one server connection.
///
/// This is transport-agnostic: it is handed an already-constructed transport
/// and never knows whether bytes flow over stdio, HTTP, or SSE.
class McpClient {
  /// Creates an [McpClient] over [transport].
  McpClient(this.transport);

  /// The underlying frame pipe.
  final McpTransport transport;

  var _nextId = 0;
  final _pending = <int, Completer<Map<String, dynamic>>>{};
  StreamSubscription<Map<String, dynamic>>? _sub;

  final _notifications = StreamController<McpNotification>.broadcast();
  McpServerCapabilities _capabilities = const McpServerCapabilities();
  String? _serverName;
  String? _instructions;
  bool _closed = false;

  /// Server→client notifications (tool/resource/prompt list-changed, etc.).
  Stream<McpNotification> get notifications => _notifications.stream;

  /// Capabilities the server advertised on `initialize`.
  McpServerCapabilities get capabilities => _capabilities;

  /// The server's self-reported name, if any.
  String? get serverName => _serverName;

  /// The server's `instructions` string, if any.
  String? get instructions => _instructions;

  /// Completes when the underlying transport closes.
  Future<void> get done => transport.done;

  /// Opens the transport, wires up frame routing, performs the `initialize`
  /// handshake and sends `notifications/initialized`. Returns the negotiated
  /// capabilities.
  Future<McpServerCapabilities> initialize({Duration? timeout}) async {
    await transport.start();
    _sub = transport.incoming.listen(_onFrame, onError: (_) {});
    unawaited(transport.done.then((_) => _onTransportClosed()));

    final result = await _request(McpProtocol.initialize, {
      'protocolVersion': McpProtocol.version,
      'capabilities': {
        'tools': <String, dynamic>{},
        'resources': <String, dynamic>{},
        'prompts': <String, dynamic>{},
      },
      'clientInfo': {
        'name': McpProtocol.clientName,
        'version': McpProtocol.clientVersion,
      },
    }, timeout: timeout);

    // The server is untrusted: a field of the wrong type reads as absent.
    final capabilities = result['capabilities'];
    _capabilities = McpServerCapabilities.fromJson(
      capabilities is Map ? capabilities.cast<String, dynamic>() : const {},
    );
    final serverInfo = result['serverInfo'];
    final serverName = serverInfo is Map ? serverInfo['name'] : null;
    if (serverName is String) {
      _serverName = serverName;
    }
    final instructions = result['instructions'];
    _instructions = instructions is String ? instructions : null;

    // Fire-and-forget the initialized notification.
    await _notify(McpProtocol.initialized, const {});
    return _capabilities;
  }

  /// The most pages one list call follows. A server that keeps answering
  /// with a fresh `nextCursor` must not keep the client listing forever; past
  /// this the list is cut short and the method lands in [truncatedLists].
  static const int maxListPages = 100;

  final Set<String> _truncatedLists = <String>{};

  /// The list methods (`tools/list`, ...) whose last call stopped at
  /// [maxListPages] with pages left, so the caller can say the list is
  /// incomplete.
  Set<String> get truncatedLists => Set.unmodifiable(_truncatedLists);

  /// Lists the server's tools, following `nextCursor` pagination to exhaustion.
  /// An entry with no name is skipped.
  Future<List<McpRemoteTool>> listTools({Duration? timeout}) async {
    if (!_capabilities.tools) {
      return const [];
    }
    return _listAll(McpProtocol.toolsList, 'tools', (json) {
      final tool = McpRemoteTool.fromJson(json);
      return tool.name.isEmpty ? null : tool;
    }, timeout);
  }

  /// Calls a tool by its server-local [name] with [arguments]. Returns the raw
  /// MCP `tools/call` result (`{content: [...], isError?}`).
  Future<Map<String, dynamic>> callTool(
    String name,
    Map<String, dynamic> arguments, {
    Duration? timeout,
  }) {
    return _request(McpProtocol.toolsCall, {
      'name': name,
      'arguments': arguments,
    }, timeout: timeout);
  }

  /// Lists the server's resources (paginated). An entry with no URI is
  /// skipped.
  Future<List<McpRemoteResource>> listResources({Duration? timeout}) async {
    if (!_capabilities.resources) {
      return const [];
    }
    return _listAll(McpProtocol.resourcesList, 'resources', (json) {
      final resource = McpRemoteResource.fromJson(json);
      return resource.uri.isEmpty ? null : resource;
    }, timeout);
  }

  /// Lists the server's prompts (paginated). An entry with no name is skipped.
  Future<List<McpRemotePrompt>> listPrompts({Duration? timeout}) async {
    if (!_capabilities.prompts) {
      return const [];
    }
    return _listAll(McpProtocol.promptsList, 'prompts', (json) {
      final prompt = McpRemotePrompt.fromJson(json);
      return prompt.name.isEmpty ? null : prompt;
    }, timeout);
  }

  /// Follows [method]'s `nextCursor` pagination, collecting the entries under
  /// [key] that [parse] accepts. A cursor that repeats is a loop and fails
  /// with an [McpRpcException]. A list longer than [maxListPages] pages is a
  /// large server, not a broken one: it is cut short there and recorded in
  /// [truncatedLists].
  Future<List<T>> _listAll<T>(
    String method,
    String key,
    T? Function(Map<String, dynamic> json) parse,
    Duration? timeout,
  ) async {
    _truncatedLists.remove(method);
    final items = <T>[];
    final seen = <String>{};
    String? cursor;
    for (var page = 0; page < maxListPages; page++) {
      final result = await _request(
        method,
        cursor == null ? const {} : {'cursor': cursor},
        timeout: timeout,
      );
      final entries = result[key];
      if (entries is List) {
        for (final entry in entries) {
          if (entry is Map) {
            final item = parse(entry.cast<String, dynamic>());
            if (item != null) {
              items.add(item);
            }
          }
        }
      }
      final next = result['nextCursor'];
      if (next is! String || next.isEmpty) {
        return items;
      }
      if (!seen.add(next)) {
        throw McpRpcException(-32603, '"$method" repeated a page cursor');
      }
      cursor = next;
    }
    _truncatedLists.add(method);
    return items;
  }

  Future<Map<String, dynamic>> _request(
    String method,
    Map<String, dynamic> params, {
    Duration? timeout,
  }) async {
    if (_closed) {
      throw const McpTransportException('client is closed');
    }
    final id = _nextId++;
    final completer = Completer<Map<String, dynamic>>();
    _pending[id] = completer;
    try {
      await transport.send({
        'jsonrpc': '2.0',
        'id': id,
        'method': method,
        'params': params,
      });
    } on Object {
      // The frame never left — don't orphan the completer in `_pending`.
      _pending.remove(id);
      rethrow;
    }
    // A non-positive timeout used to mean INFINITE, so a `Duration.zero` config
    // typo hung every call to that server forever. Treat it as "use the
    // default" instead: an MCP call always has a deadline.
    final configured = timeout ?? const Duration(seconds: 30);
    final effective = configured.inMilliseconds <= 0
        ? const Duration(seconds: 30)
        : configured;
    return completer.future.timeout(
      effective,
      onTimeout: () {
        _pending.remove(id);
        throw McpRpcException(-32000, 'request "$method" timed out');
      },
    );
  }

  Future<void> _notify(String method, Map<String, dynamic> params) {
    return transport.send({
      'jsonrpc': '2.0',
      'method': method,
      'params': params,
    });
  }

  void _onFrame(Map<String, dynamic> frame) {
    final id = frame['id'];
    if (frame.containsKey('method')) {
      // Server → client request or notification. The server is untrusted: a
      // field of the wrong type is never cast, it is read as absent.
      final rawMethod = frame['method'];
      final method = rawMethod is String ? rawMethod : '';
      if (id == null) {
        final params = frame['params'];
        if (rawMethod is String) {
          _notifications.add(
            McpNotification(
              method,
              params is Map ? params.cast<String, dynamic>() : const {},
            ),
          );
        }
      }
      // Server→client *requests* (sampling/elicitation) are not supported.
      // Silence is the wrong answer: JSON-RPC requires a response, and a server
      // that waits for one blocks its own turn until its timeout. Answer with
      // `-32601 Method not found`, which is exactly "capability absent".
      if (id != null) {
        unawaited(
          transport
              .send({
                'jsonrpc': '2.0',
                'id': id,
                'error': {
                  'code': -32601,
                  'message': 'method not found: $method '
                      '(this client serves no server→client requests)',
                },
              })
              .catchError((Object _) {
                // The link is gone; the server will notice by other means.
              }),
        );
      }
      return;
    }
    // Response to one of our requests.
    if (id is! int) {
      return;
    }
    final completer = _pending.remove(id);
    if (completer == null || completer.isCompleted) {
      return;
    }
    final error = frame['error'];
    if (error is Map) {
      final code = error['code'];
      final message = error['message'];
      completer.completeError(
        McpRpcException(
          code is num && code.isFinite ? code.toInt() : -32000,
          message is String ? message : 'unknown error',
          data: error['data'],
        ),
      );
      return;
    }
    final result = frame['result'];
    if (error != null || (result != null && result is! Map)) {
      // Fail the call now: waiting would only end in its timeout.
      completer.completeError(
        const McpRpcException(-32603, 'malformed response from the server'),
      );
      return;
    }
    completer.complete(
      result is Map ? result.cast<String, dynamic>() : const {},
    );
  }

  void _onTransportClosed() {
    if (_closed) {
      return;
    }
    for (final completer in _pending.values) {
      if (!completer.isCompleted) {
        completer.completeError(
          const McpTransportException('transport closed before response'),
        );
      }
    }
    _pending.clear();
  }

  /// Closes the client and its transport. Idempotent.
  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    await _sub?.cancel();
    _sub = null;
    _onTransportClosed();
    await transport.close();
    if (!_notifications.isClosed) {
      await _notifications.close();
    }
  }
}

/// A server→client notification (method + params).
class McpNotification {
  /// Creates an [McpNotification].
  const McpNotification(this.method, this.params);

  /// Notification method (e.g. `notifications/tools/list_changed`).
  final String method;

  /// Notification parameters.
  final Map<String, dynamic> params;
}
