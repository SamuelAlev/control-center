import 'dart:io';

import 'package:cc_domain/cc_domain.dart' show NetworkException;
import 'package:cc_infra/src/newsfeed/newsfeed_address_policy.dart';
import 'package:rhttp/rhttp.dart';
import 'package:test/test.dart';

/// [NewsfeedAddressPolicy]: the literal hosts it judges before a request and
/// the answers it lets the client dial for a name.
void main() {
  NewsfeedAddressPolicy answering(List<String> addresses) =>
      NewsfeedAddressPolicy(
        lookup: (_) async => [for (final a in addresses) InternetAddress(a)],
      );

  group('admit', () {
    final policy = answering(const ['93.184.216.34']);

    for (final url in [
      'https://example.com/feed',
      'http://93.184.216.34/feed',
      'https://[2606:2800:220:1:248:1893:25c8:1946]/feed',
      'https://news.example.co.uk/feed',
      'http://xn--bcher-kva.example/feed',
      'http://1.example/feed',
    ]) {
      test('lets $url through', () => policy.admit(Uri.parse(url)));
    }

    for (final url in [
      'ftp://example.com/feed',
      'file:///etc/passwd',
      'http://localhost/feed',
      'http://LOCALHOST./feed',
      'http://admin.localhost/feed',
      'http://127.0.0.1/feed',
      'http://0.0.0.0/feed',
      'http://10.1.2.3/feed',
      'http://169.254.169.254/latest/meta-data',
      'http://[::1]/feed',
      'http://[::ffff:127.0.0.1]/feed',
      'http://2130706433/feed',
      'http://0x7f.1/feed',
      'http://0177.0.0.1/feed',
      'http://127.1/feed',
      'http://017700000001/feed',
      // The client maps these to 127.0.0.1 (percent-decoding, then UTS-46)
      // and dials them without asking the resolver.
      'http://\uff11\uff12\uff17.\uff10.\uff10.\uff11/feed',
      'http://127.0.0.\uff11/feed',
      'http://127\u30020\u30020\u30021/feed',
      'http://127.0.0.%EF%BC%91/feed',
      'http://127.0.0.%31/feed',
      'http://%6Cocalhost/feed',
      'http://[fe80::1%25en0]/feed',
      // Not a plain ASCII hostname: refused rather than IDNA-mapped here.
      'http://b\u00fccher.example/feed',
      'http://my_host.example/feed',
      'http://example..com/feed',
    ]) {
      test('refuses $url', () {
        expect(
          () => policy.admit(Uri.parse(url)),
          throwsA(isA<NetworkException>()),
        );
      });
    }
  });

  group('clientSettings', () {
    test(
      'keeps the base client and turns off what would bypass the policy',
      () {
        final policy = answering(const ['93.184.216.34']);
        const base = ClientSettings(
          baseUrl: 'https://base.example',
          cookieSettings: CookieSettings(storeCookies: true),
          httpVersionPref: HttpVersionPref.http1_1,
          timeoutSettings: TimeoutSettings(timeout: Duration(seconds: 3)),
          throwOnStatusCode: false,
          proxySettings: ProxySettings.proxy('http://localhost:8080'),
          redirectSettings: RedirectSettings.limited(4),
          tlsSettings: TlsSettings(verifyCertificates: false),
          userAgent: 'agent',
        );
        final settings = policy.clientSettings(base);
        expect(settings.baseUrl, base.baseUrl);
        expect(settings.cookieSettings, same(base.cookieSettings));
        expect(settings.httpVersionPref, base.httpVersionPref);
        expect(settings.timeoutSettings, same(base.timeoutSettings));
        expect(settings.throwOnStatusCode, isFalse);
        expect(settings.tlsSettings, same(base.tlsSettings));
        expect(settings.userAgent, 'agent');
        // A proxy would resolve the target name itself, past [resolve]. rhttp
        // exports only the sealed bases, so the shapes are told by type.
        expect(
          settings.proxySettings.runtimeType,
          const ProxySettings.noProxy().runtimeType,
        );
        expect(
          settings.redirectSettings.runtimeType,
          const RedirectSettings.none().runtimeType,
        );
        expect(
          settings.dnsSettings.runtimeType,
          policy.dnsSettings.runtimeType,
        );
      },
    );
  });

  group('resolve', () {
    test('returns public answers as the addresses to dial', () async {
      expect(await answering(const ['93.184.216.34']).resolve('example.com'), [
        '93.184.216.34',
      ]);
    });

    test('a private answer refuses the name', () async {
      expect(await answering(const ['10.0.0.5']).resolve('intranet'), isEmpty);
    });

    test('one private answer among public ones refuses the name', () async {
      expect(
        await answering(const ['93.184.216.34', '127.0.0.1']).resolve('mixed'),
        isEmpty,
      );
    });

    test('a failed lookup answers nothing rather than throwing', () async {
      final policy = NewsfeedAddressPolicy(
        lookup: (host) async => throw SocketException('no such host: $host'),
      );
      expect(await policy.resolve('nowhere.example'), isEmpty);
    });
  });
}
