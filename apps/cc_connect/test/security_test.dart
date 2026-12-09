import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_connect/cc_connect.dart';
import 'package:cc_connect_core/cc_connect_core.dart';
import 'package:test/test.dart';

import 'support/harness.dart';

const String _dsn = 'https://pubkey123@sentry.example/42';
const String _envelopeUrl = 'https://sentry.example/api/42/envelope/';

List<Map<String, Object?>> _lines(List<String> logs, [String? event]) => [
  for (final line in logs)
    if (jsonDecode(line) case final Map<String, Object?> decoded
        when event == null || decoded['event'] == event)
      decoded,
];

List<Map<String, Object?>> _security(List<String> logs) => [
  for (final line in _lines(logs))
    if ('${line['event']}'.startsWith('security.')) line,
];

Future<void> _eventually(bool Function() check) async {
  for (var i = 0; i < 100 && !check(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// The event (third line) of each Sentry envelope sent.
List<Map<String, Object?>> _sentryEvents(FakeUpstream upstream) => [
  for (final call in upstream.callsTo('POST', _envelopeUrl))
    jsonDecode(
          const LineSplitter().convert(utf8.decode(call.request.body!)).last,
        )
        as Map<String, Object?>,
];

/// A [BindingStore] whose sightings can be made to fail.
final class _FlakySightings implements BindingStore {
  _FlakySightings(this._inner);

  final BindingStore _inner;
  bool failSight = false;
  int sights = 0;

  @override
  Future<Sighting> sight(String digest) {
    sights++;
    if (failSight) {
      throw const BindingStoreUnavailable('test');
    }
    return _inner.sight(digest);
  }

  @override
  Future<SlackTeamBinding?> slack(String teamId, {bool fresh = false}) =>
      _inner.slack(teamId, fresh: fresh);

  @override
  Future<SlackTeamBinding> bindSlack(SlackTeamBinding binding) =>
      _inner.bindSlack(binding);

  @override
  Future<bool> releaseSlack(String teamId, {String? installId}) =>
      _inner.releaseSlack(teamId, installId: installId);

  @override
  Future<List<String>> slackTeamsOf(String installId) =>
      _inner.slackTeamsOf(installId);

  @override
  Future<bool> isRetired(String installId) => _inner.isRetired(installId);

  @override
  Future<bool> retireInstall(String installId) =>
      _inner.retireInstall(installId);

  @override
  Future<void> probe() => _inner.probe();

  @override
  Future<void> close() => _inner.close();
}

final class _FixedTokens implements GcpTokenSource {
  @override
  Future<String> token() async => 'ya29.metadata';
}

String _digest(int n) => n.toRadixString(16).padLeft(32, '0');

void main() {
  late ConnectInstallIdentity a;
  late ConnectInstallIdentity b;

  setUpAll(() async {
    a = await ConnectInstallIdentity.derive(
      masterSeed: seed(1),
      connectUrl: testPublicUrl,
    );
    b = await ConnectInstallIdentity.derive(
      masterSeed: seed(2),
      connectUrl: testPublicUrl,
    );
  });

  group('SecurityWatch', () {
    late List<String> logs;
    late DateTime now;
    late ConnectLog log;

    setUp(() {
      logs = [];
      now = DateTime.utc(2026, 12, 9, 10);
      log = ConnectLog(sink: logs.add, clock: () => now);
      log.observer = SecurityWatch(log, clock: () => now).observe;
    });

    void refuse(String reason, {String ip = '203.0.113.0/24'}) => log.sampled(
      'auth.refused',
      '$reason/$ip',
      {'reason': reason, 'ip': ip},
    );

    test('nothing below the threshold, one error line at it', () {
      refuse('replay');
      refuse('replay');
      expect(_security(logs), isEmpty);
      refuse('replay');
      final signal = _security(logs).single;
      expect(signal['event'], 'security.refusals');
      expect(signal['level'], 'error');
      expect(signal['source_event'], 'auth.refused');
      expect(signal['reason'], 'replay');
      expect(signal['count'], 3);
      // What happened, never who.
      expect(signal.containsKey('ip'), isFalse);
      expect(signal.containsKey('install'), isFalse);
    });

    test('counts every refusal, also the ones sampling holds back', () {
      for (var i = 0; i < 20; i++) {
        refuse('signature');
      }
      // One address, one minute: sampling wrote a single line.
      expect(_lines(logs, 'auth.refused'), hasLength(1));
      expect(_security(logs).single['count'], 20);
    });

    test('says again at ten and a hundred times the threshold', () {
      for (var i = 0; i < 300; i++) {
        refuse('replay', ip: '198.51.$i.0/24');
      }
      expect([for (final line in _security(logs)) line['count']], [3, 30, 300]);
    });

    test('a new window starts the count again', () {
      for (var i = 0; i < 2; i++) {
        refuse('replay');
      }
      now = now.add(const Duration(minutes: 10));
      refuse('replay');
      refuse('replay');
      expect(_security(logs), isEmpty);
      refuse('replay');
      expect(_security(logs).single['count'], 3);
    });

    test('a refusal with no innocent cause signals at once, hourly', () {
      refuse('retired');
      expect(_security(logs).single['reason'], 'retired');
      // A server that keeps calling: nothing more until 10 of them.
      for (var i = 0; i < 5; i++) {
        now = now.add(const Duration(minutes: 9));
        refuse('retired');
      }
      expect(_security(logs), hasLength(1));
      now = now.add(const Duration(minutes: 16));
      refuse('retired');
      expect(_security(logs), hasLength(2));
    });

    test('a shared budget signals at once; any other needs a burst, each '
        'on its own count', () {
      void hit(String bucket) =>
          log.sampled('ratelimit.hit', bucket, {'bucket': bucket});
      hit('global');
      expect(_security(logs).single['bucket'], 'global');
      expect(_security(logs).single.containsKey('reason'), isFalse);
      for (var i = 0; i < 49; i++) {
        hit('ip');
        hit('install');
      }
      expect(_security(logs), hasLength(1));
      hit('ip');
      expect(_security(logs).last['bucket'], 'ip');
      expect(_security(logs).last['count'], 50);
      expect(_security(logs), hasLength(2));
    });

    test('an event without a reason counts on its own', () {
      log.sampled('github.token_cap', '7', {'github_user_id': 7, 'count': 11});
      final signal = _security(logs).single;
      expect(signal['source_event'], 'github.token_cap');
      expect(signal['count'], 1);
      expect(signal.containsKey('github_user_id'), isFalse);
    });

    test('ordinary lines and unlisted reasons are never signals', () {
      log.event('http.request', {'status': 200});
      log.event('http.refused', {
        'error': 'invalid_request',
      }, ConnectLogLevel.warn);
      for (var i = 0; i < 500; i++) {
        log.sampled('seal.refused', 'github/retired_app', {
          'provider': 'github',
          'reason': 'retired_app',
        });
        log.sampled('slack.signature_refused', 'headers/x', {
          'reason': 'headers',
        });
      }
      expect(_security(logs), isEmpty);
    });

    test('a signal never counts itself, and the counters are bounded', () {
      final watch = SecurityWatch(
        log,
        clock: () => now,
        rules: const [SecurityRule('ratelimit.hit', '*', threshold: 1)],
      );
      log.observer = watch.observe;
      for (var i = 0; i < SecurityWatch.maxCounters + 50; i++) {
        log.sampled('ratelimit.hit', 'b$i', {'bucket': 'b$i'});
      }
      // One signal per counted bucket, none for the ones past the cap, and
      // none about `security.refusals` itself.
      expect(_security(logs), hasLength(SecurityWatch.maxCounters));
      expect(_security(logs).map((l) => l['source_event']).toSet(), {
        'ratelimit.hit',
      });
    });

    test('every rule names an event and a reason the code writes', () {
      final source = [
        for (final file
            in Directory('lib')
                .listSync(recursive: true)
                .whereType<File>()
                .where((f) => f.path.endsWith('.dart')))
          if (!file.path.endsWith('security_watch.dart'))
            file.readAsStringSync(),
      ].join('\n');
      for (final rule in securityRules) {
        expect(source, contains("'${rule.event}'"), reason: rule.event);
        final value = rule.discriminator;
        if (value.isEmpty || value == '*') {
          continue;
        }
        // `refused(error.failure.name)` writes the enum's names.
        final written =
            source.contains("'$value'") ||
            ConnectSignatureFailure.values.any((f) => f.name == value);
        expect(written, isTrue, reason: '${rule.event}/$value');
      }
    });
  });

  group('the reporter and security signals', () {
    test('a signal is reported at its own level with its kind only', () {
      final failures = <ConnectFailure>[];
      final log = ConnectLog(sink: (_) {})..reporter = failures.add;
      log.event('security.install_first_seen', {
        'install': 'abcdef0123456789',
        'provider': 'github',
      }, ConnectLogLevel.warn);
      log.event('security.refusals', {
        'source_event': 'auth.refused',
        'reason': 'replay',
        'count': 3,
        'ip': '203.0.113.0/24',
        'github_user_id': 7,
      }, ConnectLogLevel.error);
      log.event('meh', {'reason': 'x'}, ConnectLogLevel.warn);
      expect(failures.map((f) => f.type), [
        'security.install_first_seen',
        'security.refusals',
      ]);
      expect(failures.first.level, ConnectLogLevel.warn);
      expect(failures.first.signal, {'provider': 'github'});
      expect(failures.last.signal, {
        'source_event': 'auth.refused',
        'reason': 'replay',
        'count': 3,
      });
    });

    test('an error line that is not a signal carries no signal fields', () {
      final failures = <ConnectFailure>[];
      final log = ConnectLog(sink: (_) {})..reporter = failures.add;
      log.event('state.full', {
        'backend': 'memory',
        'reason': 'x',
      }, ConnectLogLevel.error);
      expect(failures.single.signal, isEmpty);
      expect(failures.single.isSecuritySignal, isFalse);
    });

    test(
      'one report a minute per kind of signal, whatever the route',
      () async {
        final upstream = FakeUpstream()
          ..json('POST', _envelopeUrl, 200, {'id': 'x'});
        final log = ConnectLog(sink: (_) {});
        log.reporter = SentryReporter(
          dsn: SentryDsn.tryParse(_dsn)!,
          http: upstream,
          log: log,
          release: '0.0.1',
          environment: 'hosted',
        ).report;
        void signal(String reason, int count) => log.event(
          'security.refusals',
          {'source_event': 'auth.refused', 'reason': reason, 'count': count},
          ConnectLogLevel.error,
        );
        signal('replay', 3);
        signal('replay', 30);
        signal('signature', 20);
        await _eventually(() => upstream.calls.length >= 2);
        await Future<void>.delayed(const Duration(milliseconds: 50));
        final events = _sentryEvents(upstream);
        expect(events, hasLength(2));
        expect(events.first['fingerprint'], [
          'security.refusals',
          'auth.refused',
          'replay',
        ]);
        expect(events.first['tags'], {
          'source_event': 'auth.refused',
          'reason': 'replay',
          'count': '3',
        });
        final exception =
            ((events.first['exception']! as Map)['values']! as List).single
                as Map;
        expect(exception, {
          'type': 'security.refusals',
          'value': 'auth.refused replay x3',
        });
        expect(events.last['fingerprint'], [
          'security.refusals',
          'auth.refused',
          'signature',
        ]);
      },
    );
  });

  group('refusals over a running Connect', () {
    test('three replays of one signed request reach Sentry as an error, '
        'without the install or the address', () async {
      final upstream = FakeUpstream()
        ..json('POST', _envelopeUrl, 200, {'id': 'x'});
      final harness = await Harness.start(
        allowed: [a],
        upstream: upstream,
        env: {'CONNECT_SENTRY_DSN': _dsn},
      );
      addTearDown(harness.close);
      final nonce = b64url(randomBytes(16));
      expect(
        (await harness.call(a, 'GET', '/v1/config', nonce: nonce)).status,
        200,
      );
      for (var i = 0; i < 2; i++) {
        await harness.call(a, 'GET', '/v1/config', nonce: nonce);
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(_security(harness.logs), isEmpty);
      expect(_sentryEvents(upstream), isEmpty);

      final third = await harness.call(a, 'GET', '/v1/config', nonce: nonce);
      expect(third.json, {'error': 'stale_request'});
      final signal = _security(harness.logs).single;
      expect(signal['event'], 'security.refusals');
      expect(signal['reason'], 'replay');
      expect(signal['count'], 3);
      expect(signal['request_id'], third.header('x-request-id'));

      await _eventually(() => _sentryEvents(upstream).isNotEmpty);
      final sent = upstream.callsTo('POST', _envelopeUrl).single;
      final body = utf8.decode(sent.request.body!);
      final tag = _lines(harness.logs, 'auth.refused').first['install']!;
      expect(body, isNot(contains('$tag')));
      expect(body, isNot(contains(a.installId)));
      expect(body, isNot(contains('127.0.0')));
      final event = _sentryEvents(upstream).single;
      expect(event['level'], 'error');
      expect(event.keys.toSet(), {
        'event_id',
        'timestamp',
        'level',
        'logger',
        'release',
        'environment',
        'tags',
        'fingerprint',
        'exception',
      });
      expect(event['tags'], {
        'route': '/v1/config',
        'request_id': third.header('x-request-id'),
        'source_event': 'auth.refused',
        'reason': 'replay',
        'count': '3',
      });
    });

    test('a single refusal is still never reported', () async {
      final upstream = FakeUpstream()
        ..json('POST', _envelopeUrl, 200, {'id': 'x'});
      final harness = await Harness.start(
        allowed: [a],
        upstream: upstream,
        env: {'CONNECT_SENTRY_DSN': _dsn},
      );
      addTearDown(harness.close);
      final unsigned = await harness.raw('GET', '/v1/config');
      expect(unsigned.status, 403);
      expect(_lines(harness.logs, 'auth.refused'), hasLength(1));
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(_security(harness.logs), isEmpty);
      expect(_sentryEvents(upstream), isEmpty);
    });

    test('a server that is not allowed signals on its first call', () async {
      final harness = await Harness.start(allowed: [a]);
      addTearDown(harness.close);
      expect((await harness.call(b, 'GET', '/v1/config')).json, {
        'error': 'install_blocked',
      });
      final signal = _security(harness.logs).single;
      expect(signal['reason'], 'blocked');
      expect(signal['count'], 1);
      // A second call inside the hour adds no second signal.
      await harness.call(b, 'GET', '/v1/config');
      expect(_security(harness.logs), hasLength(1));
    });
  });

  group('first sign-ins', () {
    late Harness harness;
    late FakeGitHub github;
    late _FlakySightings bindings;
    late Directory dir;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('cc_sightings');
      bindings = _FlakySightings(await FileBindingStore.open(dir.path));
      final upstream = FakeUpstream()
        ..json('POST', _envelopeUrl, 200, {'id': 'x'});
      github = FakeGitHub(upstream);
      harness = await Harness.start(
        allowed: [a, b],
        upstream: upstream,
        bindings: bindings,
        env: {'CONNECT_SENTRY_DSN': _dsn},
      );
    });
    tearDown(() async {
      await harness.close();
      await bindings.close();
      await dir.delete(recursive: true);
    });

    Future<TestResponse> refresh(ConnectInstallIdentity who, String seal) =>
        harness.call(
          who,
          'POST',
          '/v1/github/refresh',
          body: SealRequest(seal: seal, workspaceId: 'ws1').toJson(),
        );

    test("a server's first sign-in is a warning, once", () async {
      await signInGitHub(harness, a);
      final seen = _security(harness.logs).single;
      expect(seen['event'], 'security.install_first_seen');
      expect(seen['level'], 'warn');
      expect(seen['provider'], 'github');
      expect(seen['install'], matches(RegExp(r'^[0-9a-f]{16}$')));
      expect(seen['route'], '/v1/oauth/github/claim');

      await _eventually(() => _sentryEvents(harness.upstream).isNotEmpty);
      final event = _sentryEvents(harness.upstream).single;
      expect(event['level'], 'warning');
      expect(event['fingerprint'], ['security.install_first_seen', 'github']);
      final body = utf8.decode(
        harness.upstream.callsTo('POST', _envelopeUrl).single.request.body!,
      );
      expect(body, isNot(contains('${seen['install']}')));
      expect(body, isNot(contains('1001')));

      // The same person again, and somebody else, on the same server.
      await signInGitHub(harness, a);
      github
        ..userId = 2002
        ..login = 'hubot';
      await signInGitHub(harness, a);
      expect(_security(harness.logs), hasLength(1));
    });

    test('an account signed in on a second server is an error', () async {
      await signInGitHub(harness, a);
      await signInGitHub(harness, b);
      final lines = _security(harness.logs);
      expect(lines.map((l) => l['event']), [
        'security.install_first_seen',
        'security.install_first_seen',
        'security.account_new_install',
      ]);
      final moved = lines.last;
      expect(moved['level'], 'error');
      expect(moved['provider'], 'github');
      expect(moved['github_user_id'], 1001);
      expect(moved['install'], lines[1]['install']);
      expect(moved['install'], isNot(lines[0]['install']));

      // Signing in there again is not new any more.
      await signInGitHub(harness, b);
      expect(_security(harness.logs), hasLength(3));

      await _eventually(() => _sentryEvents(harness.upstream).length >= 2);
      final bodies = [
        for (final call in harness.upstream.callsTo('POST', _envelopeUrl))
          utf8.decode(call.request.body!),
      ].join();
      expect(bodies, contains('security.account_new_install'));
      expect(bodies, isNot(contains('1001')));
      expect(bodies, isNot(contains('${moved['install']}')));
    });

    test('two people on two servers are nobody new', () async {
      await signInGitHub(harness, a);
      github
        ..userId = 2002
        ..login = 'hubot';
      await signInGitHub(harness, b);
      expect(
        _security(harness.logs).map((l) => l['event']),
        everyElement('security.install_first_seen'),
      );
    });

    test('what is kept is digests: no install id, no account id', () async {
      await signInGitHub(harness, a);
      final kept = File('${dir.path}/sightings.txt').readAsStringSync();
      expect(const LineSplitter().convert(kept), hasLength(3));
      expect(kept, matches(RegExp(r'^([0-9a-f]{32}\n){3}$')));
      expect(kept, isNot(contains(a.installId)));
      expect(kept, isNot(contains('1001')));
      expect(kept, contains(SignInSightings.digest('install', [a.installId])));
    });

    test('a store that fails never fails the sign-in or the refresh', () async {
      bindings.failSight = true;
      final grant = await signInGitHub(harness, a);
      expect(grant.accountId, '1001');
      final unrecorded = _security(harness.logs).single;
      expect(unrecorded['event'], 'security.sightings_unrecorded');
      expect(unrecorded['level'], 'warn');
      expect(unrecorded['reason'], 'store_unavailable');
      expect((await refresh(a, grant.seal)).status, 200);
    });

    test('a grant from before sightings were kept becomes known at its '
        'refresh, without a line', () async {
      bindings.failSight = true;
      final old = await signInGitHub(harness, a);
      harness.logs.clear();
      bindings.failSight = false;

      expect((await refresh(a, old.seal)).status, 200);
      expect(_security(harness.logs), isEmpty);
      expect(
        File('${dir.path}/sightings.txt').readAsStringSync(),
        contains(
          SignInSightings.digest('pair', ['github', '1001', a.installId]),
        ),
      );

      // So the same person on another server is seen as that.
      await signInGitHub(harness, b);
      expect(_security(harness.logs).map((l) => l['event']), [
        'security.install_first_seen',
        'security.account_new_install',
      ]);
    });
  });

  group('FileBindingStore sightings', () {
    late Directory dir;
    setUp(() async => dir = await Directory.systemTemp.createTemp('cc_sight'));
    tearDown(() => dir.delete(recursive: true));

    File file() => File('${dir.path}/sightings.txt');

    test(
      'first once, known afterwards and after a reopen, privately',
      () async {
        final store = await FileBindingStore.open(dir.path);
        expect(await store.sight(_digest(1)), Sighting.first);
        expect(await store.sight(_digest(1)), Sighting.known);
        expect(await store.sight(_digest(2)), Sighting.first);
        await store.close();
        if (!Platform.isWindows) {
          expect(file().statSync().mode & 0x3f, 0, reason: 'owner only');
        }
        final reopened = await FileBindingStore.open(dir.path);
        expect(await reopened.sight(_digest(1)), Sighting.known);
        expect(await reopened.sight(_digest(2)), Sighting.known);
        expect(await reopened.sight(_digest(3)), Sighting.first);
        await reopened.close();
        // The bindings file keeps its two keys.
        expect(File('${dir.path}/bindings.json').existsSync(), isFalse);
      },
    );

    test('of two concurrent sightings exactly one is first', () async {
      final store = await FileBindingStore.open(dir.path);
      final both = await Future.wait([
        store.sight(_digest(7)),
        store.sight(_digest(7)),
      ]);
      expect(both..sort((x, y) => x.index - y.index), [
        Sighting.first,
        Sighting.known,
      ]);
      expect(file().readAsStringSync(), '${_digest(7)}\n');
      await store.close();
    });

    test('a bindings file from before sightings opens as it is', () async {
      File('${dir.path}/bindings.json').writeAsStringSync(
        jsonEncode({
          'slack': <String, Object?>{},
          'retired': ['install-old'],
        }),
      );
      final store = await FileBindingStore.open(dir.path);
      expect(await store.isRetired('install-old'), isTrue);
      expect(await store.sight(_digest(1)), Sighting.first);
      await store.close();
      expect(
        (jsonDecode(File('${dir.path}/bindings.json').readAsStringSync())
                as Map)
            .keys,
        ['slack', 'retired'],
      );
    });

    test('a write cut short is dropped and the file repaired', () async {
      file().writeAsStringSync(
        '${_digest(1)}\nnot a digest\n${_digest(2)}\n00ff',
      );
      final store = await FileBindingStore.open(dir.path);
      expect(file().readAsStringSync(), '${_digest(1)}\n${_digest(2)}\n');
      expect(await store.sight(_digest(1)), Sighting.known);
      expect(await store.sight(_digest(3)), Sighting.first);
      expect(
        file().readAsStringSync(),
        '${_digest(1)}\n${_digest(2)}\n${_digest(3)}\n',
      );
      await store.close();
    });

    test(
      'a full store records nothing more and still knows the rest',
      () async {
        file().writeAsStringSync(
          [for (var i = 0; i < maxSightings; i++) '${_digest(i)}\n'].join(),
        );
        final store = await FileBindingStore.open(dir.path);
        expect(await store.sight(_digest(maxSightings)), Sighting.full);
        expect(await store.sight(_digest(5)), Sighting.known);
        await store.close();
      },
    );

    test('anything but a digest is refused', () async {
      final store = await FileBindingStore.open(dir.path);
      for (final bad in ['', 'install-a', '${_digest(1)}\n', 'G' * 32]) {
        await expectLater(store.sight(bad), throwsArgumentError);
      }
      await store.close();
    });

    test('a full store is an error line, and no first sighting', () async {
      final logs = <String>[];
      file().writeAsStringSync(
        [for (var i = 0; i < maxSightings; i++) '${_digest(i)}\n'].join(),
      );
      final store = await FileBindingStore.open(dir.path);
      final log = ConnectLog(sink: logs.add);
      await SignInSightings(store, log).signedIn(
        installId: a.installId,
        provider: ConnectProvider.github,
        accountId: '1001',
      );
      final line = _security(logs).single;
      expect(line['event'], 'security.sightings_unrecorded');
      expect(line['level'], 'error');
      expect(line['reason'], 'full');
      await store.close();
    });
  });

  group('sightings on the remote stores', () {
    const docs =
        'https://firestore.googleapis.com/v1/projects/cc-prod/databases/(default)/documents';

    FirestoreBindingStore firestore(FakeUpstream upstream) =>
        FirestoreBindingStore(
          project: 'cc-prod',
          database: '(default)',
          http: upstream,
          tokens: _FixedTokens(),
        );

    test('Firestore creates the document only when it is absent', () async {
      final upstream = FakeUpstream()..json('POST', '$docs:commit', 200, {});
      expect(await firestore(upstream).sight(_digest(9)), Sighting.first);
      final commit = jsonEncode(upstream.calls.single.json);
      expect(commit, contains('cc_connect_sightings/${_digest(9)}'));
      expect(commit, contains('"exists":false'));
      expect(commit, contains('seen_at'));
    });

    test(
      'a document already there is known; an outage is unavailable',
      () async {
        final taken = FakeUpstream()
          ..json('POST', '$docs:commit', 409, {
            'error': {'status': 'ALREADY_EXISTS'},
          });
        expect(await firestore(taken).sight(_digest(9)), Sighting.known);
        final down = FakeUpstream()..json('POST', '$docs:commit', 503, {});
        await expectLater(
          firestore(down).sight(_digest(9)),
          throwsA(isA<BindingStoreUnavailable>()),
        );
        await expectLater(
          firestore(taken).sight('install-a'),
          throwsArgumentError,
        );
      },
    );

    test('the cache asks the backend once per digest', () async {
      final dir = await Directory.systemTemp.createTemp('cc_sight_cache');
      addTearDown(() => dir.delete(recursive: true));
      final inner = _FlakySightings(await FileBindingStore.open(dir.path));
      final cached = CachedBindingStore(inner);
      expect(await cached.sight(_digest(1)), Sighting.first);
      expect(await cached.sight(_digest(1)), Sighting.known);
      expect(await cached.sight(_digest(1)), Sighting.known);
      expect(inner.sights, 1);
      await cached.close();
    });
  });
}
