import 'package:cc_rpc/cc_rpc.dart' show RemoteControlCrypto;
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_blob_images.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_images.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // The connection's local prefix is part of the path and must survive.
  final proxy = MediaProxyConfig(
    httpBase: Uri.parse('http://127.0.0.1:9030/cap-7f3a'),
    deviceId: 'device-1',
    psk: 'psk-1',
  );
  final hash = 'c' * 64;
  final blob = 'blob:sha256:$hash';

  Future<CanvasImages> bound(WidgetTester tester) async {
    final images = CanvasImages();
    addTearDown(images.dispose);
    await tester.pumpWidget(
      MediaProxyScope(
        config: proxy,
        child: Builder(
          builder: (context) {
            bindCanvasMedia(context, 'ws-1', images);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    return images;
  }

  testWidgets('a PDF page is asked from the blob route, under the blob\'s own '
      'signature, with the page and the size beside it', (tester) async {
    final images = await bound(tester);

    final page = Uri.parse(images.pageUrlOf!(blob, 3, 1024)!);
    expect(page.path, '/cap-7f3a/blob');
    expect(page.queryParameters, {
      'w': 'ws-1',
      'h': hash,
      'd': 'device-1',
      // What `/blob` verifies before it renders anything: the signature of
      // the blob itself, the same one that fetches the whole file.
      's': RemoteControlCrypto.signProxyTarget('blob:ws-1:$hash', 'psk-1'),
      'page': '3',
      'px': '1024',
    });
    expect(
      Uri.parse(images.fileUrlOf!(blob)!).queryParameters.keys,
      isNot(contains('page')),
    );
  });

  testWidgets('only a workspace blob has pages; an address or a path has '
      'none', (tester) async {
    final images = await bound(tester);
    for (final file in [
      'https://example.com/spec.pdf',
      'docs/spec.pdf',
      'blob:sha256:${'c' * 63}',
      '../$blob',
    ]) {
      expect(images.pageUrlOf!(file, 1, 512), isNull, reason: file);
    }
    // An address goes through the media proxy instead, never direct.
    final proxied = Uri.parse(images.fileUrlOf!('https://example.com/a.mp4')!);
    expect(proxied.path, '/cap-7f3a/proxy/media');
    expect(images.fileUrlOf!('docs/a.mp4'), isNull);
    expect(images.fileUrlOf!('file:///etc/passwd'), isNull);
  });
}
