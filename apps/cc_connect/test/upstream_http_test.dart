import 'dart:async';
import 'dart:io';

import 'package:cc_connect/src/upstream_http.dart';
import 'package:test/test.dart';

void main() {
  late HttpServer server;
  late IoUpstreamHttp http;

  setUp(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    http = IoUpstreamHttp(
      allowedHosts: const {'127.0.0.1': 'http'},
      timeout: const Duration(milliseconds: 200),
    );
  });

  tearDown(() async {
    http.close();
    await server.close(force: true);
  });

  Uri url(String path) => Uri.parse('http://127.0.0.1:${server.port}$path');

  test('a Link header of several entries is answered whole', () async {
    const link =
        '<https://api.github.com/repositories/1/pulls/2/reviews'
        '?per_page=1&page=2>; rel="next", '
        '<https://api.github.com/repositories/1/pulls/2/reviews'
        '?per_page=1&page=9>; rel="last"';
    server.listen((request) async {
      request.response.headers.set('link', link);
      request.response.write('[]');
      await request.response.close();
    });

    final response = await http.send(UpstreamRequest('GET', url('/reviews')));

    expect(response.status, 200);
    expect(response.headers['link'], link);
  });

  test("a request's own timeout replaces the default one", () async {
    server.listen((request) async {
      await Future<void>.delayed(const Duration(milliseconds: 600));
      request.response.write('{}');
      await request.response.close();
    });

    await expectLater(
      http.send(UpstreamRequest('GET', url('/slow'))),
      throwsA(isA<UpstreamUnavailable>()),
    );
    final response = await http.send(
      UpstreamRequest(
        'GET',
        url('/slow'),
        timeout: const Duration(seconds: 5),
      ),
    );
    expect(response.status, 200);
  });
}
