import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/fleet/domain/value_objects/lease_protocol.dart';
import 'package:cc_domain/features/fleet/domain/value_objects/worker_capabilities.dart';
import 'package:cc_worker/cc_worker.dart';
import 'package:test/test.dart';

/// [WorkerRunner] against a loopback server whose `fleet.workerPoll` is slow:
/// the 2 s poll timer must not stack a second poll on one still in flight.
void main() {
  late HttpServer server;
  late int pollsStarted;
  late int pollsInFlight;
  late int mostPollsInFlight;
  late List<WebSocket> sockets;

  setUp(() async {
    pollsStarted = 0;
    pollsInFlight = 0;
    mostPollsInFlight = 0;
    sockets = [];
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final socket = await WebSocketTransformer.upgrade(request);
      sockets.add(socket);
      socket.listen((raw) async {
        final frame = jsonDecode(raw as String) as Map<String, dynamic>;
        final id = frame['id'];
        if (id == null) {
          return;
        }
        Object? result;
        if (frame['method'] == 'initialize') {
          result = <String, dynamic>{};
        } else {
          final op = (frame['params'] as Map)['op'];
          if (op == 'fleet.workerPoll') {
            pollsStarted++;
            pollsInFlight++;
            if (pollsInFlight > mostPollsInFlight) {
              mostPollsInFlight = pollsInFlight;
            }
            await Future<void>.delayed(const Duration(seconds: 5));
            pollsInFlight--;
          }
          result = {
            'op': op,
            'data': switch (op) {
              'fleet.registerWorker' => {
                'workerId': 'worker-1',
                'serverProtocolVersion': kFleetProtocolVersion,
                'compatible': true,
              },
              'fleet.workerPoll' => {
                'leases': <Object?>[],
                'cancelledJobIds': <Object?>[],
              },
              _ => <String, dynamic>{},
            },
          };
        }
        if (socket.closeCode == null) {
          socket.add(
            jsonEncode({'jsonrpc': '2.0', 'id': id, 'result': result}),
          );
        }
      });
    });
  });

  tearDown(() async {
    for (final socket in sockets) {
      await socket.close();
    }
    await server.close(force: true);
  });

  test('a slow poll is not overlapped by the next tick', () async {
    final runner = WorkerRunner(
      WorkerConfig(
        serverUrl: 'ws://127.0.0.1:${server.port}/rpc',
        name: 'test',
        deviceId: 'device-1',
      ),
      capabilities: const WorkerCapabilities(
        os: 'linux',
        arch: 'x64',
        cores: 1,
        ramMb: 1024,
      ),
    );
    unawaited(runner.run());
    // Ticks at 2, 4 and 6 s; the first poll answers only at 7 s.
    await Future<void>.delayed(const Duration(milliseconds: 6500));
    await runner.stop();

    expect(pollsStarted, 1);
    expect(mostPollsInFlight, 1);
  });
}
