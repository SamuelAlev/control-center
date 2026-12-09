import 'dart:async';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:control_center/bootstrap/server_backend.dart';
import 'package:flutter_test/flutter_test.dart';

/// A backend that only records being torn down.
class _Backend extends ServerBackend {
  _Backend._(ServerConnectionSupervisor supervisor)
    : super(client: ResilientRpcClient(supervisor), supervisor: supervisor);

  factory _Backend() => _Backend._(
    ServerConnectionSupervisor(
      descriptor: ConnectionDescriptor(
        serverId: 'srv',
        serverName: 'Server',
        fingerprint: 'fp',
        paths: const [LanPath(host: '192.168.1.10', port: 9030, tls: false)],
      ),
      deviceId: 'dev-1',
      psk: 'psk',
    ),
  );

  int disposed = 0;

  @override
  Future<void> dispose() async => disposed++;
}

/// The setup screen can produce two backends: an SSO pair link that lands
/// while "Run locally" is still starting finishes too. Only the first one
/// becomes the session; the other must be torn down, not leaked (and not
/// complete the setup future a second time).
void main() {
  test('the first backend is adopted and a later one is disposed', () async {
    final completer = Completer<ServerBackend>();
    final resolve = completeWithFirstBackend(completer);
    final first = _Backend();
    final second = _Backend();

    resolve(first);
    resolve(second);

    expect(await completer.future, same(first));
    expect(first.disposed, 0);
    expect(second.disposed, 1);
  });
}
