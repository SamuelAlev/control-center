import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_host/cc_host.dart' show WorkspaceExistsChecker;
import 'package:cc_persistence/cc_persistence.dart' show PairedDevicesTableData;
import 'package:cc_persistence/database/daos/paired_device_dao.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_server_core/src/identity/server_identity_store.dart';
import 'package:cc_server_core/src/local_rpc_server.dart';
import 'package:cc_server_core/src/paired_device_secrets_port.dart';
import 'package:test/test.dart';

/// `POST /api/webhooks/tickets/<vendor>?ws=<id>` is unauthenticated: the
/// workspace id is whatever the caller wrote. The handler's config read opens
/// that workspace's database, and opening creates the file, so the route
/// refuses a workspace the registry does not know before the handler runs.
void main() {
  late Directory tmp;
  late List<String?> handled;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('ticket_webhook_route_');
    handled = [];
  });
  tearDown(() async => tmp.delete(recursive: true));

  Future<LocalRpcServer> boot({WorkspaceExistsChecker? exists}) async {
    final server = LocalRpcServer(
      identity: await ServerIdentityStore.load(tmp.path),
      dispatcher: _UnusedDispatcher(),
      devicesDao: _NoDevices(),
      secrets: _NoSecrets(),
      eventBus: DomainEventBus(),
      workspaceResolver: (_) async => const [],
      workspaceExists: exists,
      ticketWebhookHandler:
          ({
            required String vendor,
            required String? workspaceId,
            required Map<String, String> headers,
            required String body,
          }) async {
            handled.add(workspaceId);
            return (status: 202, body: 'accepted');
          },
      address: InternetAddress.loopbackIPv4,
      port: 0,
    );
    await server.start();
    addTearDown(server.stop);
    return server;
  }

  Future<({int status, String body})> post(
    LocalRpcServer server,
    String query,
  ) async {
    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    final request = await client.postUrl(
      Uri.parse(
        'http://127.0.0.1:${server.boundPort}/api/webhooks/tickets/linear$query',
      ),
    );
    request.write('{}');
    final response = await request.close();
    final body = await utf8.decodeStream(response);
    return (status: response.statusCode, body: body);
  }

  test(
    'an unregistered workspace is refused before the handler runs',
    () async {
      final server = await boot(exists: (id) async => id == 'ws-live');
      final result = await post(server, '?ws=ws-ghost');
      expect(result.status, HttpStatus.notFound);
      expect(result.body, 'no sync config');
      expect(handled, isEmpty);
    },
  );

  test('a registered workspace reaches the handler', () async {
    final server = await boot(exists: (id) async => id == 'ws-live');
    final result = await post(server, '?ws=ws-live');
    expect(result.status, 202);
    expect(handled, ['ws-live']);
  });

  test('a missing workspace is still the handler\'s refusal', () async {
    final server = await boot(exists: (id) async => id == 'ws-live');
    await post(server, '');
    expect(handled, [null]);
  });

  test(
    'a host without the registry gate refuses every named workspace',
    () async {
      final server = await boot();
      final result = await post(server, '?ws=ws-live');
      expect(result.status, HttpStatus.notFound);
      expect(handled, isEmpty);
    },
  );
}

class _UnusedDispatcher implements RpcDispatcher {
  @override
  Future<Map<String, dynamic>> handleRequest(JsonRpcRequest request) async =>
      const {};
}

class _NoDevices implements PairedDeviceDao {
  @override
  Stream<List<PairedDevicesTableData>> watchAll() => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoSecrets implements PairedDeviceSecretsPort {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
