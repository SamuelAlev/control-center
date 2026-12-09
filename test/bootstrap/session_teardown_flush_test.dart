import 'dart:async';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:control_center/bootstrap/desktop_session.dart';
import 'package:control_center/bootstrap/server_backend.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/sandboxing/presentation/terminal_panel.dart';
import 'package:control_center/features/sandboxing/providers/terminal_registry_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// A remote server's channel whose sends land a beat later, as an encrypted
/// socket's do, and are dropped once it is closed. Answers the `terminal.*`
/// ops a kept shell drives; records the kills it received and its close.
class _SlowChannel implements RemoteRpcChannelPort {
  final _incoming = StreamController<Map<String, dynamic>>.broadcast();
  final _stateCtl = StreamController<RemoteChannelState>.broadcast();
  bool _open = true;
  int _spawned = 0;

  /// What reached the server, in order: `kill` per `terminal.kill`, `close`.
  final List<String> events = [];

  @override
  Stream<Map<String, dynamic>> get incoming => _incoming.stream;

  @override
  Stream<RemoteChannelState> get state => _stateCtl.stream;

  @override
  bool get isOpen => _open;

  @override
  Future<void> send(Map<String, dynamic> frame) async {
    await Future<void>.delayed(const Duration(milliseconds: 5));
    if (!_open) {
      return;
    }
    final id = frame['id'];
    void reply(Map<String, dynamic> result) =>
        _incoming.add({'jsonrpc': '2.0', 'id': id, 'result': result});
    switch (frame['method']) {
      case 'repo/call':
        final params = (frame['params'] as Map).cast<String, dynamic>();
        switch (params['op']) {
          case 'terminal.spawn':
            _spawned++;
            reply({
              'data': {'session_id': 'pty-$_spawned'},
            });
          case 'terminal.kill':
            events.add('kill');
            reply({'data': <String, dynamic>{}});
        }
      case 'sub/subscribe':
        reply({'subscriptionId': 'sub-${id ?? 0}'});
      case 'sub/unsubscribe':
        reply(<String, dynamic>{});
    }
  }

  @override
  Future<void> close() async {
    if (!_open) {
      return;
    }
    _open = false;
    events.add('close');
    _stateCtl.add(RemoteChannelState.closed);
    await _incoming.close();
    await _stateCtl.close();
  }
}

class _OneConnection extends ReachabilityResolver {
  _OneConnection(this._client);

  final RemoteRpcClient _client;

  @override
  Future<ResolvedConnection> connect(
    ConnectionDescriptor descriptor, {
    required String deviceId,
    required String psk,
    String? pinnedFingerprint,
  }) async => ResolvedConnection(
    client: _client,
    path: const LoopbackPath(port: 9030),
    latency: const Duration(milliseconds: 1),
    serverFingerprint: 'fp',
  );
}

void main() {
  test('leaving a remote server kills its kept terminals before the '
      'connection closes', () async {
    final channel = _SlowChannel();
    final inner = RemoteRpcClient(channel, timeout: const Duration(seconds: 5))
      ..start();
    final supervisor = ServerConnectionSupervisor(
      descriptor: ConnectionDescriptor(
        serverId: 'srv',
        serverName: 'Server',
        fingerprint: 'fp',
        paths: const [LoopbackPath(port: 9030)],
      ),
      deviceId: 'dev',
      psk: 'psk',
      resolver: _OneConnection(inner),
    );
    await supervisor.start();
    final backend = ServerBackend(
      client: ResilientRpcClient(supervisor),
      supervisor: supervisor,
    );
    final container = ProviderContainer(
      overrides: [rpcClientProvider.overrideWithValue(backend.client)],
    );
    await container
        .read(terminalRegistryProvider.notifier)
        .obtain(
          const TerminalSession(
            sessionId: 's1',
            spaceId: 'chan-1',
            workspaceId: 'ws-1',
          ),
        )
        .ensureBooted();
    final session = DesktopBackendSession.forTesting(backend, container);

    await session.dispose();
    // The client's close drops whatever it has not sent yet; closing the
    // channel afterwards shows whether the kill left before that.
    await channel.close();

    expect(channel.events, ['kill', 'close']);
  });
}
