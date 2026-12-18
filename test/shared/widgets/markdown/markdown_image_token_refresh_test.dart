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

const _uuid = 'afc1ffe4-536f-444f-bc06-58aa9cd6bb6a';

/// A pre-signed attachment URL whose token expires [expiresIn] from now.
/// [salt] makes two tokens of the same lifetime distinct URLs.
Uri _signed(Duration expiresIn, {String salt = ''}) {
  final exp =
      DateTime.now().toUtc().add(expiresIn).millisecondsSinceEpoch ~/ 1000;
  final payload = base64Url
      .encode(utf8.encode(jsonEncode({'exp': exp, 'salt': salt})))
      .replaceAll('=', '');
  return Uri.parse(
    'https://private-user-images.githubusercontent.com/1/2-$_uuid.png'
    '?jwt=eyJhbGciOiJIUzI1NiJ9.$payload.sig',
  );
}

final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA'
  '60e6kgAAAABJRU5ErkJggg==',
);

/// One attachment reaches the image under several URLs: each `body_html`
/// fetch mints a new token. Opening a PR replays a saved snapshot (token dead
/// since the last visit), then the server's cached row (dead by minutes), then
/// the fresh fetch. The dead cached-row URL is fetched as the clock-skew
/// fallback, and the fresh URL arrives while that request is still out.
void main() {
  useRealHttpClient();
  setUp(MarkdownMediaMetrics.reset);

  testWidgets('a fresh URL is fetched even while a dead one is in flight', (
    tester,
  ) async {
    final asked = <String>[];
    late final HttpServer server;
    await tester.runAsync(() async {
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) async {
        final target = utf8.decode(
          base64Url.decode(request.uri.queryParameters['u']!),
        );
        asked.add(target);
        // Slow enough that the next URL lands before this one answers.
        await Future<void>.delayed(const Duration(milliseconds: 60));
        if (hasExpiredAttachmentJwt(Uri.parse(target))) {
          // What the media proxy answers for a token the forge refuses.
          request.response.statusCode = HttpStatus.badGateway;
        } else {
          request.response.headers.contentType = ContentType('image', 'png');
          request.response.add(_png);
        }
        await request.response.close();
      });
    });
    addTearDown(() => server.close(force: true));

    final config = MediaProxyConfig(
      httpBase: Uri.parse('http://127.0.0.1:${server.port}/_cc_resource/cap/'),
      deviceId: 'device-1',
      psk: 'test-pre-shared-key',
    ).forWorkspace('ws-1');

    var refreshes = 0;
    Widget app(Uri uri) => MaterialApp(
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: CcTheme(
        data: CcThemeData.light(),
        child: Scaffold(
          body: MediaProxyScope(
            config: config,
            child: MarkdownImage(
              uri: uri,
              alt: 'image',
              onAttachmentLoadFailed: () => refreshes++,
            ),
          ),
        ),
      ),
    );

    // The saved snapshot: holds its box and asks for a refresh, no request.
    await tester.pumpWidget(app(_signed(const Duration(hours: -13))));
    await tester.pump();
    expect(refreshes, 1);
    expect(asked, isEmpty);

    // The cached row: dead as well, so the server is left to judge it.
    await tester.pumpWidget(
      app(_signed(const Duration(minutes: -30), salt: 'cached')),
    );
    await tester.pump();

    // The fresh fetch, while that request is still out.
    final fresh = _signed(const Duration(minutes: 5), salt: 'fresh');
    await tester.pumpWidget(app(fresh));
    for (var i = 0; i < 40; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }

    expect(asked.last, fresh.toString());
    expect(find.byType(MarkdownAttachmentCard), findsNothing);
    expect(find.byType(RawImage), findsOneWidget);
    // The dead URL's failure was not this URL's: nothing more to refresh.
    expect(refreshes, 1);
  });
}
