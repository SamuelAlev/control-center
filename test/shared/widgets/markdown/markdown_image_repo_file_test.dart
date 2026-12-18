import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/widgets/markdown/markdown_image.dart';
import 'package:control_center/shared/widgets/markdown/markdown_media_metrics.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/real_http_client.dart';

/// A screenshot committed to a private repository and embedded by its web URL
/// (`…/blob/<sha>/<path>?raw=true`) drew the failure card: that URL answers a
/// token with a 404 page, and `body_html` has no pre-signed form of it. The
/// image has to reach the media proxy as the raw content host's URL, with the
/// active workspace, so the server fetches it with the viewer's sign-in.
void main() {
  useRealHttpClient();
  setUp(MarkdownMediaMetrics.reset);

  testWidgets('a repository file is fetched from the raw content host', (
    tester,
  ) async {
    final asked = Completer<Uri>();
    late final HttpServer server;
    await tester.runAsync(() async {
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) async {
        if (!asked.isCompleted) {
          asked.complete(request.uri);
        }
        request.response.statusCode = HttpStatus.notFound;
        await request.response.close();
      });
    });
    addTearDown(() => server.close(force: true));

    final config = MediaProxyConfig(
      httpBase: Uri.parse('http://127.0.0.1:${server.port}/_cc_resource/cap/'),
      deviceId: 'device-1',
      psk: 'test-pre-shared-key',
    ).forWorkspace('ws-1');

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CcTheme(
          data: CcThemeData.light(),
          child: Scaffold(
            body: MediaProxyScope(
              config: config,
              child: MarkdownImage(
                uri: Uri.parse(
                  'https://github.com/acme/shop-ui/blob/19662e9b/shots/'
                  'card-errors.jpg?raw=true',
                ),
              ),
            ),
          ),
        ),
      ),
    );

    // The fetch starts inside the fake-async zone, so its continuations run
    // only on a pump while the socket itself needs real time.
    for (var i = 0; i < 100 && !asked.isCompleted; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }
    expect(asked.isCompleted, isTrue, reason: 'the proxy was never asked');
    final query = (await asked.future).queryParameters;
    expect(
      utf8.decode(base64Url.decode(query['u']!)),
      'https://raw.githubusercontent.com/acme/shop-ui/19662e9b/shots/'
      'card-errors.jpg',
    );
    expect(query['ws'], 'ws-1');
    await tester.pump();
  });
}
