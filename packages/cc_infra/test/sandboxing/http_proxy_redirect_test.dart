import 'dart:io';

import 'package:cc_domain/features/sandboxing/domain/sandbox_config.dart';
import 'package:cc_infra/src/sandboxing/http_proxy.dart';
import 'package:test/test.dart';

/// The allowlist judges the host a sandboxed request names. A redirect the
/// proxy followed on its own would reach a host nobody judged: any open
/// redirector on an allowed domain would open every other host, the server's
/// own loopback ports included.
void main() {
  late HttpServer allowed;
  late HttpServer forbidden;
  late SandboxHttpProxy proxy;
  late HttpClient client;
  var forbiddenHits = 0;

  setUp(() async {
    forbiddenHits = 0;
    forbidden = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    forbidden.listen((request) async {
      forbiddenHits++;
      request.response.write('reached');
      await request.response.close();
    });
    allowed = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    allowed.listen((request) async {
      // `localhost` is not on the allowlist; `127.0.0.1` is.
      await request.response.redirect(
        Uri.parse('http://localhost:${forbidden.port}/secret'),
      );
    });
    proxy = await SandboxHttpProxy.start(
      network: const NetworkConfig(
        allowAll: false,
        allowedDomains: ['127.0.0.1'],
      ),
    );
    client = HttpClient()..findProxy = (_) => 'PROXY 127.0.0.1:${proxy.port}';
  });

  tearDown(() async {
    client.close(force: true);
    await proxy.close();
    await allowed.close(force: true);
    await forbidden.close(force: true);
  });

  test('a redirect is handed to the client, never followed', () async {
    final request = await client.getUrl(
      Uri.parse('http://127.0.0.1:${allowed.port}/'),
    );
    request.followRedirects = false;
    final response = await request.close();
    await response.drain<void>();

    expect(response.statusCode, HttpStatus.movedTemporarily);
    expect(
      response.headers.value(HttpHeaders.locationHeader),
      'http://localhost:${forbidden.port}/secret',
    );
    expect(forbiddenHits, 0);
  });

  test('following it goes back through the allowlist', () async {
    final request = await client.getUrl(
      Uri.parse('http://127.0.0.1:${allowed.port}/'),
    );
    final response = await request.close();
    await response.drain<void>();

    expect(response.statusCode, HttpStatus.forbidden);
    expect(forbiddenHits, 0);
  });
}
