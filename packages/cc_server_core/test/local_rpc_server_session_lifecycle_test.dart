import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_persistence/cc_persistence.dart' show PairedDevicesTableData;
import 'package:cc_persistence/database/daos/paired_device_dao.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_server_core/src/identity/server_identity_store.dart';
import 'package:cc_server_core/src/local_rpc_server.dart';
import 'package:cc_server_core/src/paired_device_secrets_port.dart';
import 'package:test/test.dart';

const _deviceId = 'device-a';
final _psk = base64Url.encode(List<int>.generate(32, (i) => i + 7));

/// A direct WebSocket session is registered before its setup finishes. A
/// step of that setup failing must neither strand the client without an
/// answer nor leave the session behind once the socket closes.
void main() {
  late Directory tmp;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('local_rpc_session_');
  });
  tearDown(() async => tmp.delete(recursive: true));

  test('a failing last-seen write neither refuses the session nor leaks '
      'it after the socket closes', () async {
    final server = LocalRpcServer(
      identity: await ServerIdentityStore.load(tmp.path),
      dispatcher: _StubDispatcher(),
      devicesDao: _Devices(markSeenFails: true),
      secrets: _Secrets(),
      eventBus: DomainEventBus(),
      workspaceResolver: (_) async => const [],
      address: InternetAddress.loopbackIPv4,
      port: 0,
    );
    await server.start();
    addTearDown(server.stop);

    final channel = await WsClientChannel.connect(
      Uri.parse('ws://127.0.0.1:${server.boundPort}/rpc'),
      insecureAllowed: true,
    );
    final auth = await authenticateRemoteClient(
      channel: channel,
      deviceId: _deviceId,
      psk: _psk,
      timeout: const Duration(seconds: 5),
    );
    expect(server.liveSessionCount, 1);

    await auth.client.close();
    await channel.close();
    final deadline = DateTime.now().add(const Duration(seconds: 5));
    while (server.liveSessionCount > 0 && DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(server.liveSessionCount, 0);
  });
}

class _StubDispatcher implements RpcDispatcher {
  @override
  Future<Map<String, dynamic>> handleRequest(JsonRpcRequest request) async =>
      request.id == null
      ? const {}
      : {'jsonrpc': '2.0', 'id': request.id, 'result': <String, dynamic>{}};
}

class _Devices implements PairedDeviceDao {
  _Devices({required this.markSeenFails});

  final bool markSeenFails;

  @override
  Stream<List<PairedDevicesTableData>> watchAll() => const Stream.empty();

  @override
  Future<PairedDevicesTableData?> getById(String id) async => id == _deviceId
      ? PairedDevicesTableData(
          id: id,
          userId: 'user-a',
          label: 'Test',
          pskRef: 'paired_device_psk_$id',
          status: PairedDeviceStatus.active,
          expiresAt: DateTime.now().add(const Duration(hours: 1)),
          pairedAt: DateTime.now(),
          platform: 'web',
        )
      : null;

  @override
  Future<int> markSeen(String id, DateTime at) async {
    if (markSeenFails) {
      throw StateError('database is locked');
    }
    return 1;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Secrets implements PairedDeviceSecretsPort {
  @override
  Future<String?> readPsk(String deviceId) async =>
      deviceId == _deviceId ? _psk : null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
