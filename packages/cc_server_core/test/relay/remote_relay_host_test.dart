import 'dart:async';
import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show JsonRpcRequest;
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_server_core/src/identity/server_identity_store.dart';
import 'package:cc_server_core/src/paired_device_secrets_port.dart';
import 'package:cc_server_core/src/relay/remote_relay_host.dart';
import 'package:cc_signaling_server/cc_signaling_server.dart';
import 'package:test/test.dart';

import '../helpers/seed_platform.dart';
import '../helpers/test_database.dart';

const _deviceId = 'relay-device';
final _psk = base64Url.encode(List<int>.generate(32, (i) => i + 3));

/// The relay host's connection lifecycle: it keeps reconnecting to the broker
/// whatever its teardown costs, and a relayed session torn down while it is
/// still being set up is not touched again afterwards.
void main() {
  late GlobalDatabase db;
  late ServerIdentity identity;

  setUp(() async {
    db = createTestGlobalDatabase();
    await seedUser(db, 'user-1');
    identity = await _identity();
  });
  tearDown(() async => db.close());

  Future<void> until(bool Function() done, Duration within) async {
    final deadline = DateTime.now().add(within);
    while (!done() && DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }

  test('a broker drop whose teardown outlasts the backoff still '
      'reconnects', () async {
    final channels = <_FakeSignaling>[
      // The first owner connection drops; tearing it down takes longer than
      // the first reconnect delay (500-900 ms).
      _FakeSignaling(cancelTakes: const Duration(seconds: 2)),
      _FakeSignaling(cancelTakes: Duration.zero),
    ];
    var joins = 0;
    final host = RemoteRelayHost(
      signalingUrl: 'ws://unused.invalid/signal',
      identity: identity,
      dispatcher: _UnusedDispatcher(),
      devicesDao: db.pairedDeviceDao,
      secrets: _Secrets(),
      eventBus: DomainEventBus(),
      workspaceResolver: (_) async => [],
      ownerJoin:
          ({
            required String room,
            required String ownerToken,
            required List<String> admit,
            String? peerId,
          }) async => channels[joins++],
    );
    await host.start();
    addTearDown(host.stop);
    expect(joins, 1);

    channels.first.drop();
    await until(() => joins == 2, const Duration(seconds: 8));
    expect(joins, 2);
  }, timeout: const Timeout(Duration(seconds: 30)));

  test('a session that ends while its last-seen write is pending is left '
      'alone', () async {
    await db.pairedDeviceDao.upsert(
      PairedDevicesTableCompanion(
        id: const Value(_deviceId),
        userId: const Value('user-1'),
        label: const Value('Relay client'),
        pskRef: const Value('file'),
        status: const Value(PairedDeviceStatus.active),
        pairedAt: Value(DateTime.now()),
        expiresAt: Value(DateTime.now().add(const Duration(hours: 1))),
      ),
    );
    final devices = _GatedDevices(db.pairedDeviceDao);
    final broker = await serveSignaling(host: 'localhost', port: 0);
    addTearDown(broker.close);
    final url = 'ws://localhost:${broker.port}/signal';
    final host = RemoteRelayHost(
      signalingUrl: url,
      identity: identity,
      dispatcher: _UnusedDispatcher(),
      devicesDao: devices,
      secrets: _Secrets(),
      eventBus: DomainEventBus(),
      workspaceResolver: (_) async => [],
    );
    await host.start();
    addTearDown(host.stop);

    final client = await RelayClientChannel.connect(
      signalingUrl: url,
      room: identity.relayRoom,
      deviceId: _deviceId,
      psk: _psk,
    );
    unawaited(
      authenticateRemoteChannel(
        channel: client,
        deviceId: _deviceId,
        psk: _psk,
        timeout: const Duration(seconds: 5),
      ).then<void>((_) {}, onError: (Object _) {}),
    );
    await devices.entered.future.timeout(const Duration(seconds: 10));
    expect(host.sessionCount, 1);

    // The client leaves while the server is still recording it as seen.
    await client.close();
    await until(() => host.sessionCount == 0, const Duration(seconds: 5));
    expect(host.sessionCount, 0);

    devices.release.complete();
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(host.sessionCount, 0);
  }, timeout: const Timeout(Duration(seconds: 30)));
}

Future<ServerIdentity> _identity() async {
  final seed = await ServerIdentityCrypto.generateSeed();
  final public = await ServerIdentityCrypto.publicKeyFromSeed(seed);
  return ServerIdentity(
    serverId: 'test-server',
    seedB64: seed,
    publicKeyB64: public,
    fingerprint: ServerIdentityCrypto.fingerprintOf(public),
    relayRoom: RemoteControlCrypto.generateRoomCode(),
    relayOwnerToken: RemoteControlCrypto.generatePsk(),
    serverName: 'Relay test',
  );
}

class _Secrets implements PairedDeviceSecretsPort {
  @override
  Future<String?> readPsk(String deviceId) async =>
      deviceId == _deviceId ? _psk : null;

  @override
  Future<bool> writePsk(String deviceId, String psk) async => false;

  @override
  Future<void> deletePsk(String deviceId) async {}
}

class _UnusedDispatcher implements RpcDispatcher {
  @override
  Future<Map<String, dynamic>> handleRequest(JsonRpcRequest request) async =>
      {};
}

/// The device table with a last-seen write that waits for [release].
class _GatedDevices implements PairedDeviceDao {
  _GatedDevices(this._inner);

  final PairedDeviceDao _inner;
  final entered = Completer<void>();
  final release = Completer<void>();

  @override
  Stream<List<PairedDevicesTableData>> watchAll() => _inner.watchAll();

  @override
  Future<List<PairedDevicesTableData>> getAll() => _inner.getAll();

  @override
  Future<PairedDevicesTableData?> getById(String id) => _inner.getById(id);

  @override
  Future<int> markSeen(String id, DateTime at) async {
    if (!entered.isCompleted) {
      entered.complete();
    }
    await release.future;
    return _inner.markSeen(id, at);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// An owner connection to the broker that drops on `drop` and whose
/// subscription takes `cancelTakes` to cancel.
class _FakeSignaling implements RelaySignalingChannel {
  _FakeSignaling({required Duration cancelTakes})
    : _incoming = _ManualStream(cancelTakes);

  final _ManualStream _incoming;

  void drop() => _incoming.finish();

  @override
  Stream<Map<String, dynamic>> get incoming => _incoming;

  @override
  bool get isOpen => true;

  @override
  void admit({List<String> add = const [], List<String> remove = const []}) {}

  @override
  Future<void> close() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ManualStream extends Stream<Map<String, dynamic>> {
  _ManualStream(this._cancelTakes);

  final Duration _cancelTakes;
  void Function()? _onDone;

  void finish() => _onDone?.call();

  @override
  StreamSubscription<Map<String, dynamic>> listen(
    void Function(Map<String, dynamic> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    _onDone = onDone;
    return _SlowSubscription(_cancelTakes);
  }
}

class _SlowSubscription implements StreamSubscription<Map<String, dynamic>> {
  _SlowSubscription(this._cancelTakes);

  final Duration _cancelTakes;

  @override
  Future<void> cancel() => Future<void>.delayed(_cancelTakes);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
