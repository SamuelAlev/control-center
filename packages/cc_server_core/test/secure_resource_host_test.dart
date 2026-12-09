import 'dart:async';
import 'dart:io';

import 'package:cc_host/cc_host.dart' show CcHostLog, CcHostLogLevel;
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_server_core/src/secure_resource_host.dart';
import 'package:test/test.dart';

Future<RemoteResourceClient> _connect(
  SecureResourceHost host,
  String deviceId,
  String userId,
) async {
  final (serverWire, clientWire) = InProcessRpcChannel.pair();
  final psk = RemoteControlCrypto.generatePsk();
  final seed = await ServerIdentityCrypto.generateSeed();
  final accepting = acceptSecureChannel(
    channel: serverWire,
    readPsk: (id) async => id == deviceId ? psk : null,
    serverPublicKey: await ServerIdentityCrypto.publicKeyFromSeed(seed),
    signIdentity: (nonce) =>
        ServerIdentityCrypto.signChallenge(seedB64: seed, nonce: nonce),
  );
  final connection = await connectSecureChannel(
    channel: clientWire,
    deviceId: deviceId,
    psk: psk,
  );
  final server = await accepting;
  host.attach(
    server.channel,
    deviceId: deviceId,
    userId: userId,
    expiresAt: null,
  );
  final client = RemoteResourceClient(connection.channel);
  addTearDown(() async {
    await client.close();
    await connection.channel.close();
  });
  return client;
}

void main() {
  group('ResourceSocketWriter', () {
    test('a close during a send waits for the send', () async {
      final sending = Completer<void>();
      final closes = <int?>[];
      final writer = ResourceSocketWriter(
        send: (_) => sending.future,
        close: ([code, reason]) async {
          // A dart:io WebSocket throws here while addStream holds the sink.
          if (!sending.isCompleted) {
            throw StateError('StreamSink is bound to a stream');
          }
          closes.add(code);
        },
      );
      final sent = writer.send('frame');
      final closed = writer.close(WebSocketStatus.goingAway);
      final again = writer.close(WebSocketStatus.normalClosure);
      await Future<void>.delayed(Duration.zero);
      expect(closes, isEmpty);
      await expectLater(writer.send('late'), throwsStateError);
      sending.complete();
      await sent;
      await closed;
      await again;
      expect(closes, [WebSocketStatus.goingAway]);
    });

    test('a failed send does not block or fail the close', () async {
      var closed = false;
      final writer = ResourceSocketWriter(
        send: (_) => Future<void>.error(const SocketException('reset')),
        close: ([code, reason]) async => closed = true,
      );
      await expectLater(writer.send('frame'), throwsA(isA<SocketException>()));
      await writer.close();
      expect(closed, isTrue);
    });

    test('a stalled send delays the close only up to the timeout', () async {
      var closed = false;
      final writer = ResourceSocketWriter(
        send: (_) => Completer<void>().future,
        close: ([code, reason]) async => closed = true,
        drainTimeout: const Duration(milliseconds: 20),
      );
      unawaited(writer.send('frame'));
      await writer.close();
      expect(closed, isTrue);
    });
  });

  test(
    'canceled tunnel IDs cannot bypass actual handler capacity across devices',
    () async {
      final release = Completer<void>();
      final unwound = Completer<void>();
      var held = 0;
      var finished = 0;
      final host = await SecureResourceHost.start(
        handleRequest: (request, principal, transfer) async {
          final response = request.response;
          // Deliberately emulate work that cannot be interrupted mid-transaction.
          // The network response may be canceled, but its admission stays held.
          unawaited(response.done.then<void>((_) {}, onError: (Object _) {}));
          response.bufferOutput = false;
          response.write('accepted');
          if (principal.userId == 'bounded-user' && !release.isCompleted) {
            held++;
            await release.future;
            finished++;
            if (finished == 32) {
              unwound.complete();
            }
          }
          try {
            await response.close();
          } on HttpException {
            // The consumer intentionally disconnected while work was held.
          }
        },
        handleEditorBridge: (_, _, _) => throw StateError('Unexpected bridge'),
      );
      addTearDown(() async {
        if (!release.isCompleted) {
          release.complete();
        }
        await host.close();
      });
      final first = await _connect(host, 'device-one', 'bounded-user');
      final second = await _connect(host, 'device-two', 'bounded-user');
      final otherUser = await _connect(host, 'other-device', 'other-user');
      for (var i = 0; i < 32; i++) {
        final client = i.isEven ? first : second;
        final response = await client.request('GET', Uri.parse('/proxy/media'));
        expect(response.statusCode, HttpStatus.ok);
        await response.close();
      }
      expect(held, 32);
      await expectLater(
        second.request('GET', Uri.parse('/proxy/media')),
        throwsStateError,
      );
      expect(held, 32);
      final independent = await otherUser.request(
        'GET',
        Uri.parse('/proxy/media'),
      );
      expect(
        await independent.body.expand((bytes) => bytes).toList(),
        'accepted'.codeUnits,
      );
      release.complete();
      await unwound.future.timeout(const Duration(seconds: 5));
      // Closing responses and releasing the host's finally blocks is asynchronous.
      for (var i = 0; i < 4; i++) {
        await Future<void>.delayed(Duration.zero);
      }
      final recovered = await first.request('GET', Uri.parse('/proxy/media'));
      expect(
        await recovered.body.expand((bytes) => bytes).toList(),
        'accepted'.codeUnits,
      );
    },
  );

  test('a failing resource handler answers 502 and is logged', () async {
    final logged = <(CcHostLogLevel, String)>[];
    final previous = CcHostLog.sink;
    CcHostLog.sink = (level, message, [error, stackTrace]) =>
        logged.add((level, message));
    addTearDown(() => CcHostLog.sink = previous);
    final host = await SecureResourceHost.start(
      handleRequest: (_, _, _) async => throw StateError('handler bug'),
      handleEditorBridge: (_, _, _) => throw StateError('Unexpected bridge'),
    );
    addTearDown(host.close);
    final client = await _connect(host, 'device-one', 'user-one');

    final response = await client.request('GET', Uri.parse('/proxy/media'));
    await response.close();

    expect(response.statusCode, HttpStatus.badGateway);
    expect(
      logged,
      contains(
        isA<(CcHostLogLevel, String)>()
            .having((r) => r.$1, 'level', CcHostLogLevel.warning)
            .having((r) => r.$2, 'message', contains('StateError')),
      ),
    );
  });
}
