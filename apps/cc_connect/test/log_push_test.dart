import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_connect/cc_connect.dart';
import 'package:cc_connect_core/cc_connect_core.dart';
import 'package:test/test.dart';

import 'support/harness.dart';

const String _pushUrl = 'https://logs.example/api/default/connect/_json';

List<Map<String, Object?>> _lines(List<String> logs, [String? event]) => [
  for (final line in logs)
    if (jsonDecode(line) case final Map<String, Object?> decoded
        when event == null || decoded['event'] == event)
      decoded,
];

void main() {
  late ConnectInstallIdentity a;

  setUpAll(() async {
    a = await ConnectInstallIdentity.derive(
      masterSeed: seed(1),
      connectUrl: testPublicUrl,
    );
  });

  group('LogPushTarget', () {
    test('https anywhere; plain http only where the internet cannot reach', () {
      for (final ok in [
        _pushUrl,
        'https://logs.example:8443/insert/jsonline?_stream_fields=event',
        'http://127.0.0.1:5080/api/default/connect/_json',
        'http://localhost:9428/insert/jsonline',
        'http://[::1]:5080/x',
        'http://logs.railway.internal:5080/api/default/connect/_json',
      ]) {
        expect(LogPushTarget.tryParse(ok)?.url, Uri.parse(ok), reason: ok);
      }
      for (final bad in [
        '',
        'logs.example/api',
        'http://logs.example/api',
        'http://internal.example/api',
        'https://user:pass@logs.example/api',
        'https://logs.example/api#frag',
        'ftp://logs.example/api',
        'https:///api',
      ]) {
        expect(LogPushTarget.tryParse(bad), isNull, reason: bad);
      }
      final private = LogPushTarget.tryParse('http://logs.internal:5080/x')!;
      expect((private.host, private.scheme), ('logs.internal', 'http'));
    });
  });

  group('LogPushSink', () {
    late FakeUpstream upstream;
    late List<String> logs;
    late ConnectLog log;
    late DateTime now;

    setUp(() {
      upstream = FakeUpstream();
      logs = [];
      now = DateTime.utc(2026, 12, 9, 10);
      log = ConnectLog(sink: logs.add, clock: () => now);
    });

    LogPushSink sink({
      LogPushFormat format = LogPushFormat.json,
      String? authorization,
      int maxBatchLines = 500,
      int maxBatchBytes = 512 * 1024,
      int maxQueued = 10000,
    }) {
      final push = LogPushSink(
        target: LogPushTarget.tryParse(_pushUrl)!,
        http: upstream,
        log: log,
        authorization: authorization == null
            ? null
            : SecretSource.value(
                'CONNECT_LOG_PUSH_AUTHORIZATION',
                authorization,
              ),
        format: format,
        clock: () => now,
        flushEvery: Duration.zero,
        maxBatchLines: maxBatchLines,
        maxBatchBytes: maxBatchBytes,
        maxQueued: maxQueued,
      );
      // As the service wires it: the sink's own lines are pushed too.
      log.pusher = push.add;
      return push;
    }

    List<RecordedCall> posts() => upstream.callsTo('POST', _pushUrl);

    test('posts the lines as one JSON array, with the authorization', () async {
      upstream.json('POST', _pushUrl, 200, {'code': 200});
      final push = sink(authorization: 'Basic dXNlcjpwYXNz');
      push
        ..add('{"event":"a","n":1}')
        ..add('{"event":"b","n":2}');
      expect(posts(), isEmpty, reason: 'nothing leaves before a flush');
      await push.flush();
      final call = posts().single;
      expect(call.request.headers['content-type'], 'application/json');
      expect(call.request.headers['authorization'], 'Basic dXNlcjpwYXNz');
      expect(jsonDecode(utf8.decode(call.request.body!)), [
        {'event': 'a', 'n': 1},
        {'event': 'b', 'n': 2},
      ]);
      expect(push.queued, 0);
      await push.flush();
      expect(posts(), hasLength(1), reason: 'an empty queue sends nothing');
    });

    test(
      'ndjson is one object per line, and no header without a secret',
      () async {
        upstream.json('POST', _pushUrl, 200, {});
        final push = sink(format: LogPushFormat.ndjson)
          ..add('{"event":"a"}')
          ..add('{"event":"b"}');
        await push.flush();
        final call = posts().single;
        expect(call.request.headers['content-type'], 'application/x-ndjson');
        expect(call.request.headers.containsKey('authorization'), isFalse);
        expect(
          utf8.decode(call.request.body!),
          '{"event":"a"}\n{"event":"b"}\n',
        );
      },
    );

    test('a batch holds at most so many lines and bytes', () async {
      upstream.json('POST', _pushUrl, 200, {});
      final byLines = sink(maxBatchLines: 2);
      for (var i = 0; i < 5; i++) {
        byLines.add('{"n":$i}');
      }
      await byLines.flush();
      await byLines.flush();
      await byLines.flush();
      expect(
        [
          for (final call in posts())
            (jsonDecode(utf8.decode(call.request.body!)) as List).length,
        ],
        [2, 2, 1],
      );

      upstream.calls.clear();
      final byBytes = sink(maxBatchBytes: 20)
        ..add('{"n":"${'x' * 40}"}')
        ..add('{"n":1}')
        ..add('{"n":2}');
      await byBytes.flush();
      await byBytes.flush();
      expect(
        [
          for (final call in posts())
            (jsonDecode(utf8.decode(call.request.body!)) as List).length,
        ],
        [1, 2],
        reason: 'an oversized line still goes, alone',
      );
    });

    test('a store that is down keeps the lines, in order, and waits '
        'longer each time', () async {
      upstream.on(
        'POST',
        _pushUrl,
        (_) => throw const UpstreamUnavailable('socket'),
      );
      final push = sink()
        ..add('{"n":1}')
        ..add('{"n":2}');
      await push.flush();
      expect(posts(), hasLength(1));
      final failed = _lines(logs, 'log.push_failed').single;
      expect(failed['level'], 'warn');
      expect(failed['reason'], 'unavailable');
      // The failure line itself is queued behind the two.
      expect(push.queued, 3);

      // Not before the wait is over.
      await push.flush();
      now = now.add(const Duration(seconds: 1));
      await push.flush();
      expect(posts(), hasLength(1));
      now = now.add(const Duration(seconds: 1));
      await push.flush();
      expect(posts(), hasLength(2));
      now = now.add(const Duration(seconds: 3));
      await push.flush();
      expect(posts(), hasLength(2), reason: 'the second wait is 4 s');

      upstream.json('POST', _pushUrl, 200, {});
      now = now.add(const Duration(seconds: 1));
      await push.flush();
      final sent = jsonDecode(utf8.decode(posts().last.request.body!)) as List;
      expect(sent.take(2), [
        {'n': 1},
        {'n': 2},
      ]);
      expect((sent[2] as Map)['event'], 'log.push_failed');
      expect(push.queued, 0);
      // Back to no wait after a success.
      push.add('{"n":3}');
      await push.flush();
      expect(posts(), hasLength(4));
    });

    test('a 5xx and a 429 are retried; a refused request is dropped', () async {
      for (final (status, kept) in [(503, 1), (429, 1), (401, 0), (400, 0)]) {
        upstream = FakeUpstream()..json('POST', _pushUrl, status, {});
        logs.clear();
        final push = sink()..add('{"n":1}');
        await push.flush();
        expect(
          _lines(logs, 'log.push_failed').single['reason'],
          'status_$status',
        );
        final dropped = _lines(logs, 'log.push_dropped');
        if (kept == 0) {
          expect(dropped.single['count'], 1, reason: '$status');
          expect(dropped.single['level'], 'warn');
        } else {
          expect(dropped, isEmpty, reason: '$status');
        }
        // What is left: the kept line plus the lines about the failure.
        expect(push.queued, kept + logs.length, reason: '$status');
        now = now.add(const Duration(minutes: 2));
      }
    });

    test('a slow store is given up on after the timeout', () async {
      final never = Completer<UpstreamResponse>();
      upstream.on('POST', _pushUrl, (_) => never.future);
      final push = LogPushSink(
        target: LogPushTarget.tryParse(_pushUrl)!,
        http: upstream,
        log: log,
        flushEvery: Duration.zero,
        timeout: const Duration(milliseconds: 30),
      )..add('{"n":1}');
      log.pusher = push.add;
      await push.flush();
      expect(_lines(logs, 'log.push_failed').single['reason'], 'timeout');
      expect(push.queued, 2);
    });

    test('a long outage drops the oldest lines and says how many', () async {
      upstream.on(
        'POST',
        _pushUrl,
        (_) => throw const UpstreamUnavailable('socket'),
      );
      final push = sink(maxQueued: 10);
      for (var i = 0; i < 25; i++) {
        push.add('{"n":$i}');
      }
      expect(push.queued, 10);
      await push.flush();
      final dropped = _lines(logs, 'log.push_dropped').single;
      expect(dropped['count'], greaterThanOrEqualTo(15));

      upstream = FakeUpstream();
      final healthy = sink(maxQueued: 10);
      for (var i = 0; i < 25; i++) {
        healthy.add('{"n":$i}');
      }
      upstream.json('POST', _pushUrl, 200, {});
      await healthy.flush();
      final sent =
          jsonDecode(utf8.decode(posts().single.request.body!)) as List;
      expect(sent.first, {'n': 15});
      expect(sent.last, {'n': 24});
    });

    test('one request at a time', () async {
      final gate = Completer<UpstreamResponse>();
      upstream.on('POST', _pushUrl, (_) => gate.future);
      final push = sink()..add('{"n":1}');
      final first = push.flush();
      push.add('{"n":2}');
      final second = push.flush();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(posts(), hasLength(1));
      gate.complete(UpstreamResponse.json(200, {}));
      await Future.wait([first, second]);
      expect(push.queued, 1);
    });

    test('close sends what is queued and takes nothing afterwards', () async {
      upstream.json('POST', _pushUrl, 200, {});
      final push = sink(maxBatchLines: 2);
      for (var i = 0; i < 5; i++) {
        push.add('{"n":$i}');
      }
      await push.close();
      expect(posts(), hasLength(3));
      expect(push.queued, 0);
      push.add('{"n":9}');
      expect(push.queued, 0);
    });

    test('close does not wait for a store that is down', () async {
      upstream.on(
        'POST',
        _pushUrl,
        (_) => throw const UpstreamUnavailable('socket'),
      );
      final push = sink()..add('{"n":1}');
      final watch = Stopwatch()..start();
      await push.close();
      expect(watch.elapsed, lessThan(const Duration(seconds: 2)));
      expect(posts(), hasLength(1));
    });

    test('the timer flushes on its own', () async {
      upstream.json('POST', _pushUrl, 200, {});
      final push = LogPushSink(
        target: LogPushTarget.tryParse(_pushUrl)!,
        http: upstream,
        log: log,
        flushEvery: const Duration(milliseconds: 20),
      )..add('{"n":1}');
      addTearDown(push.close);
      for (var i = 0; i < 100 && posts().isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(posts(), hasLength(1));
    });

    test('the logger hands every written line over, as written', () async {
      upstream.json('POST', _pushUrl, 200, {});
      final push = sink();
      log.pusher = push.add;
      log.event('github.signed_in', {'github_user_id': 7});
      log.event('http.refused', {'error': 'x'}, ConnectLogLevel.warn);
      for (var i = 0; i < 3; i++) {
        log.sampled('auth.refused', 'k', {'reason': 'signature'});
      }
      await push.flush();
      final sent = utf8.decode(posts().single.request.body!);
      expect(sent, '[${logs.join(',')}]');
      // Sampling applies to the push too: it is the same lines.
      expect(_lines(logs, 'auth.refused'), hasLength(1));
    });
  });

  group('configuration', () {
    Map<String, String> env(Map<String, String> extra) => {
      ...Harness.defaultEnv([a], 'data'),
      ...extra,
    };

    void refuses(Map<String, String> extra, String needle, {String? never}) {
      expect(
        () => ConnectServiceConfig.fromEnvironment(env(extra)),
        throwsA(
          isA<ConnectConfigException>().having(
            (e) => e.message,
            'message',
            allOf(contains(needle), isNot(contains(never ?? '\u0000'))),
          ),
        ),
      );
    }

    test('nothing is pushed unless a URL is set', () {
      final config = ConnectServiceConfig.fromEnvironment(env(const {}));
      expect(config.logPushTarget, isNull);
      expect(config.logPushAuthorization, isNull);
    });

    test('reads the URL, the secret and the format', () {
      final config = ConnectServiceConfig.fromEnvironment(
        env({
          'CONNECT_LOG_PUSH_URL': _pushUrl,
          'CONNECT_LOG_PUSH_AUTHORIZATION': 'Basic dXNlcjpwYXNz',
          'CONNECT_LOG_PUSH_FORMAT': 'NDJSON',
        }),
      );
      expect(config.logPushTarget!.url, Uri.parse(_pushUrl));
      expect(config.logPushAuthorization!.value, 'Basic dXNlcjpwYXNz');
      expect(config.logPushFormat, LogPushFormat.ndjson);
      expect(
        ConnectServiceConfig.fromEnvironment(
          env({'CONNECT_LOG_PUSH_URL': _pushUrl}),
        ).logPushFormat,
        LogPushFormat.json,
      );
    });

    test('refuses a URL off https, credentials in it and unknown formats', () {
      refuses({
        'CONNECT_LOG_PUSH_URL': 'http://logs.example/x',
      }, 'CONNECT_LOG_PUSH_URL');
      refuses(
        {'CONNECT_LOG_PUSH_URL': 'https://user:hunter2@logs.example/x'},
        'CONNECT_LOG_PUSH_URL',
        never: 'hunter2',
      );
      refuses({
        'CONNECT_LOG_PUSH_URL': _pushUrl,
        'CONNECT_LOG_PUSH_FORMAT': 'loki',
      }, 'CONNECT_LOG_PUSH_FORMAT');
    });

    test('refuses an authorization without a URL, or one that is not one '
        'header value, without printing it', () {
      refuses(
        {'CONNECT_LOG_PUSH_AUTHORIZATION': 'Bearer hunter2'},
        'CONNECT_LOG_PUSH_URL',
        never: 'hunter2',
      );
      refuses(
        {
          'CONNECT_LOG_PUSH_URL': _pushUrl,
          'CONNECT_LOG_PUSH_AUTHORIZATION': 'Bearer hunter2\r\nx-evil: 1',
        },
        'CONNECT_LOG_PUSH_AUTHORIZATION',
        never: 'hunter2',
      );
    });

    test('the authorization may come from a file', () {
      final config = ConnectServiceConfig.fromEnvironment(
        env({
          'CONNECT_LOG_PUSH_URL': _pushUrl,
          'CONNECT_LOG_PUSH_AUTHORIZATION_FILE': '/run/secrets/push',
        }),
        readFile: (path) => path == '/run/secrets/push' ? 'Bearer abc\n' : '',
      );
      expect(config.logPushAuthorization!.value, 'Bearer abc');
    });
  });

  group('a running Connect', () {
    test('pushes its own lines, the audit trail included', () async {
      final upstream = FakeUpstream()..json('POST', _pushUrl, 200, {});
      final harness = await Harness.start(
        allowed: [a],
        upstream: upstream,
        env: {
          'CONNECT_LOG_PUSH_URL': _pushUrl,
          'CONNECT_LOG_PUSH_AUTHORIZATION': 'Bearer abc',
        },
      );
      addTearDown(harness.close);
      FakeGitHub(upstream);
      await signInGitHub(harness, a);
      await harness.raw('GET', '/v1/config');
      // `http.request` is written once the response is sent.
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await harness.service.logPush!.flush();
      final calls = upstream.callsTo('POST', _pushUrl);
      expect(calls, isNotEmpty);
      expect(calls.first.request.headers['authorization'], 'Bearer abc');
      final pushed = [
        for (final call in calls)
          for (final line
              in jsonDecode(utf8.decode(call.request.body!)) as List)
            (line as Map)['event'],
      ];
      expect(
        pushed,
        containsAll([
          'connect.started',
          'github.signed_in',
          'oauth.claimed',
          'security.install_first_seen',
          'auth.refused',
          'http.request',
        ]),
      );
      expect(pushed, hasLength(harness.logs.length));
    });

    test('without a URL there is no sink', () async {
      final harness = await Harness.start(allowed: [a]);
      addTearDown(harness.close);
      expect(harness.service.logPush, isNull);
    });

    test('the real client reaches the store and only it', () async {
      final received = <String>[];
      final store = await HttpServer.bind('127.0.0.1', 0);
      addTearDown(() => store.close(force: true));
      store.listen((request) async {
        received.add(
          '${request.headers.value('authorization')} '
          '${await utf8.decodeStream(request)}',
        );
        request.response.statusCode = 200;
        await request.response.close();
      });
      final dir = await Directory.systemTemp.createTemp('cc_push');
      addTearDown(() => dir.delete(recursive: true));
      final service = await ConnectService.start(
        ConnectServiceConfig.fromEnvironment({
          ...Harness.defaultEnv([a], dir.path),
          'CONNECT_LOG_PUSH_URL': 'http://127.0.0.1:${store.port}/ingest',
          'CONNECT_LOG_PUSH_AUTHORIZATION': 'Bearer abc',
        }),
        logSink: (_) {},
      );
      // Closing sends what the boot wrote.
      await service.close();
      expect(received.single, startsWith('Bearer abc [{'));
      expect(received.single, contains('"event":"connect.started"'));
    });

    test('a boot that is refused leaves no timer behind', () async {
      final dir = await Directory.systemTemp.createTemp('cc_push_refused');
      addTearDown(() => dir.delete(recursive: true));
      final state = FlakyStateStore()..failProbe = true;
      await expectLater(
        ConnectService.start(
          ConnectServiceConfig.fromEnvironment({
            ...Harness.defaultEnv([a], dir.path),
            'CONNECT_LOG_PUSH_URL': _pushUrl,
          }),
          upstream: FakeUpstream(),
          state: state,
          logSink: (_) {},
        ),
        throwsA(isA<ConnectConfigException>()),
      );
      // The test would hang on a live periodic timer; reaching here is the
      // check.
      await state.close();
    });
  });
}
