import 'package:cc_domain/features/documents/domain/canvas/canvas_address.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:test/test.dart';

void main() {
  test('an address of this device or its network is told from the web', () {
    bool local(String url) => canvasIsLocalAddress(Uri.parse(url));
    for (final url in [
      'http://localhost:3000/',
      'http://LOCALHOST./',
      'http://app.localhost/',
      'http://printer.local/',
      'http://build.internal/',
      'http://nas.lan/',
      'http://router/',
      'http://127.0.0.1:8080/',
      'http://127.1.2.3/',
      'http://0.0.0.0/',
      'http://10.0.0.5/',
      'http://172.16.0.1/',
      'http://172.31.255.255/',
      'http://192.168.1.1/admin',
      'http://169.254.169.254/latest/meta-data/',
      'http://100.100.100.100/',
      'http://2130706433/',
      'http://0x7f.0.0.1/',
      'http://0177.0.0.1/',
      'http://0x7f000001/',
      'http://127.0.0.1./',
      'http://localhost./',
      'http://127.1/',
      'http://example.0x10/',
      'http://[::1]/',
      'http://[::]/',
      'http://[fe80::1]/',
      'http://[fd12:3456::1]/',
      'http://[::ffff:127.0.0.1]/',
      'http://[::ffff:10.0.0.1]/',
    ]) {
      expect(local(url), isTrue, reason: url);
    }
    for (final url in [
      'https://example.com/',
      'https://docs.example.co.uk/a?b=c',
      'https://8.8.8.8/',
      'https://172.32.0.1/',
      'https://100.128.0.1/',
      'https://[2606:4700::1111]/',
      'https://[::ffff:8.8.8.8]/',
      'https://local.example.com/',
      // Names spelled only with hex letters are still names.
      'https://abc.de/',
      'https://bad.be/',
      'https://dax.de/',
      'https://face.cafe/',
      'https://1.example.com/',
    ]) {
      expect(local(url), isFalse, reason: url);
    }
  });

  test('an embedded address is a picture, a video, a PDF or a page by how '
      'its path ends', () {
    CanvasMediaKind? kind(String url) => CanvasLinkNode(
      id: 'a',
      rect: const CanvasRect(0, 0, 10, 10),
      url: url,
      embed: true,
    ).mediaKind;
    expect(kind('https://example.com/a/shot.PNG?v=2'), CanvasMediaKind.image);
    expect(kind('https://example.com/clip.mp4'), CanvasMediaKind.video);
    expect(kind('https://example.com/clip.webm#t=4'), CanvasMediaKind.video);
    expect(kind('https://example.com/spec.pdf#page=2'), CanvasMediaKind.pdf);
    expect(kind('https://example.com/pricing'), isNull);
    expect(kind('https://example.com/page?file=a.pdf'), isNull);
    expect(kind('https://example.com/archive.zip'), isNull);

    expect(canvasMediaKindOfName('Report.PDF'), CanvasMediaKind.pdf);
    expect(canvasMediaKindOfName('a.mov'), CanvasMediaKind.video);
    expect(canvasMediaKindOfName('a.jpeg'), CanvasMediaKind.image);
    expect(canvasMediaKindOfName('notes.txt'), isNull);
    expect(canvasMediaKindOfName('README'), isNull);
  });
}
