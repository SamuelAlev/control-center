import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_infra/src/dap/dap_client.dart';
import 'package:cc_infra/src/jsonrpc_process/framed_process_channel.dart';
import 'package:cc_infra/src/jsonrpc_process/jsonrpc_process_client.dart';
import 'package:cc_infra/src/sandboxing/tool_process_launcher.dart';
import 'package:test/test.dart';

/// The framing every spawned tool server speaks, and what the two protocols
/// above it do with frames whose shape they did not expect. A language server
/// or debug adapter runs inside the run's sandbox: what it writes is
/// untrusted, and a wrong shape must fail the request it answers, not leave it
/// waiting out its timeout.
void main() {
  group('FramedProcessChannel', () {
    test('a message survives any chunking', () async {
      // (chunk size, text length): a large body in pipe-sized chunks, a
      // medium one dribbled in, and a small one byte by byte.
      for (final (chunkSize, textLength) in [
        (1 << 16, 300 * 1024),
        (7, 20 * 1024),
        (1, 64),
      ]) {
        final process = _FakeProcess();
        final channel = await FramedProcessChannel.start(
          launcher: _FakeLauncher(process),
          command: 'server',
          args: const [],
          workingDirectory: '.',
        );
        final first = channel.messages.first;
        final text = 'x' * textLength;
        final payload = _frame({'id': 1, 'text': text});
        for (var i = 0; i < payload.length; i += chunkSize) {
          process.out.add(
            payload.sublist(i, (i + chunkSize).clamp(0, payload.length)),
          );
        }
        final message = await first.timeout(const Duration(seconds: 10));
        expect(message['id'], 1);
        expect(message['text'], text);
        await channel.close();
      }
    });

    test('two messages in one chunk both arrive, in order', () async {
      final process = _FakeProcess();
      final channel = await FramedProcessChannel.start(
        launcher: _FakeLauncher(process),
        command: 'server',
        args: const [],
        workingDirectory: '.',
      );
      final received = channel.messages.take(2).toList();
      process.out.add([
        ..._frame({'id': 1}),
        ..._frame({'id': 2}),
      ]);
      expect(
        (await received.timeout(
          const Duration(seconds: 5),
        )).map((m) => m['id']),
        [1, 2],
      );
      await channel.close();
    });

    test('a banner before the first frame is skipped', () async {
      final process = _FakeProcess();
      final channel = await FramedProcessChannel.start(
        launcher: _FakeLauncher(process),
        command: 'server',
        args: const [],
        workingDirectory: '.',
      );
      final first = channel.messages.first;
      process.out.add([
        ...utf8.encode('hello\r\n\r\n'),
        ..._frame({'id': 3}),
      ]);
      expect((await first.timeout(const Duration(seconds: 5)))['id'], 3);
      await channel.close();
    });
  });

  group('JsonRpcProcessClient with malformed frames', () {
    test('an error whose message is not text still fails the request '
        'promptly', () async {
      final process = _FakeProcess();
      final client = await JsonRpcProcessClient.start(
        launcher: _FakeLauncher(process),
        command: 'server',
        args: const [],
        workingDirectory: '.',
      );
      final pending = client.request('initialize', const {});
      process.out.add(
        _frame({
          'jsonrpc': '2.0',
          'id': 1,
          'error': {'code': -32000, 'message': 42},
        }),
      );
      await expectLater(
        pending.timeout(const Duration(seconds: 5)),
        throwsA(isA<JsonRpcException>()),
      );
      await client.close();
    });

    test('an error code past every number still fails the request '
        'promptly', () async {
      final process = _FakeProcess();
      final client = await JsonRpcProcessClient.start(
        launcher: _FakeLauncher(process),
        command: 'server',
        args: const [],
        workingDirectory: '.',
      );
      final pending = client.request('initialize', const {});
      // jsonEncode can't write it: 1e400 decodes to infinity.
      final body = utf8.encode(
        '{"jsonrpc":"2.0","id":1,"error":{"code":1e400,"message":"x"}}',
      );
      process.out.add([
        ...utf8.encode('Content-Length: ${body.length}\r\n\r\n'),
        ...body,
      ]);
      await expectLater(
        pending.timeout(const Duration(seconds: 5)),
        throwsA(isA<JsonRpcException>().having((e) => e.code, 'code', -1)),
      );
      await client.close();
    });

    test(
      'positional params reach the inbound stream as empty params',
      () async {
        final process = _FakeProcess();
        final client = await JsonRpcProcessClient.start(
          launcher: _FakeLauncher(process),
          command: 'server',
          args: const [],
          workingDirectory: '.',
        );
        final inbound = client.inbound.first;
        process.out.add(
          _frame({
            'jsonrpc': '2.0',
            'method': 'window/logMessage',
            'params': [1, 2],
          }),
        );
        final message = await inbound.timeout(const Duration(seconds: 5));
        expect(message.method, 'window/logMessage');
        expect(message.params, isEmpty);
        await client.close();
      },
    );
  });

  group('DapClient with malformed frames', () {
    test(
      'a success whose body is not an object answers with an empty body',
      () async {
        final process = _FakeProcess();
        final client = await DapClient.start(
          launcher: _FakeLauncher(process),
          command: 'adapter',
          args: const [],
          workingDirectory: '.',
        );
        final pending = client.request('threads');
        process.out.add(
          _frame({
            'seq': 1,
            'type': 'response',
            'request_seq': 1,
            'success': true,
            'command': 'threads',
            'body': [1, 2],
          }),
        );
        expect(await pending.timeout(const Duration(seconds: 5)), isEmpty);
        await client.close();
      },
    );

    test('a failure with a non-text command still fails promptly', () async {
      final process = _FakeProcess();
      final client = await DapClient.start(
        launcher: _FakeLauncher(process),
        command: 'adapter',
        args: const [],
        workingDirectory: '.',
      );
      final pending = client.request('launch');
      process.out.add(
        _frame({
          'seq': 1,
          'type': 'response',
          'request_seq': 1,
          'success': false,
          'command': 7,
          'message': 'no',
        }),
      );
      await expectLater(
        pending.timeout(const Duration(seconds: 5)),
        throwsA(isA<DapException>()),
      );
      await client.close();
    });
  });
}

List<int> _frame(Map<String, Object?> message) {
  final body = utf8.encode(jsonEncode(message));
  return [...utf8.encode('Content-Length: ${body.length}\r\n\r\n'), ...body];
}

final class _FakeLauncher implements ToolProcessLauncher {
  _FakeLauncher(this._process);

  final _FakeProcess _process;

  @override
  bool get confined => false;

  @override
  Future<void> release() async {}

  @override
  Future<Process> start(
    String executable,
    List<String> args, {
    required String workingDirectory,
    Map<String, String>? environment,
  }) async => _process;
}

class _FakeProcess implements Process {
  _FakeProcess() {
    _in.stream.listen((_) {});
  }

  final out = StreamController<List<int>>();
  final _err = StreamController<List<int>>();
  final _exit = Completer<int>();
  final _in = StreamController<List<int>>();
  late final IOSink _stdin = IOSink(_in.sink);

  @override
  Stream<List<int>> get stdout => out.stream;

  @override
  Stream<List<int>> get stderr => _err.stream;

  @override
  IOSink get stdin => _stdin;

  @override
  Future<int> get exitCode => _exit.future;

  @override
  int get pid => 4242;

  @override
  bool kill([ProcessSignal signal = ProcessSignal.sigterm]) {
    if (!_exit.isCompleted) {
      _exit.complete(-15);
      unawaited(out.close());
      unawaited(_err.close());
      unawaited(_stdin.close());
      unawaited(_in.close());
    }
    return true;
  }
}
