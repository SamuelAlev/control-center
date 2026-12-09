import 'dart:async';
import 'dart:convert';

import 'package:control_center/shared/widgets/attachments/attachment_preview_pane.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import '../../../helpers/test_wrap.dart';

void main() {
  testWidgets('a resolve that finishes after a swap does not replace the new '
      'attachment', (tester) async {
    final gate = Completer<void>();
    final client = MockClient((request) async {
      await gate.future;
      return http.Response('stale text from a', 200);
    });
    const a = ComposerAttachment(
      id: 'a',
      kind: 'file',
      label: 'a.txt',
      mimeType: 'text/plain',
      remoteUrl: 'http://host.test/a.txt',
    );
    final b = ComposerAttachment(
      id: 'b',
      kind: 'file',
      label: 'b.txt',
      mimeType: 'text/plain',
      bytes: utf8.encode('fresh text from b'),
    );

    await http.runWithClient(() async {
      await tester.pumpWidget(
        testWrap(const AttachmentPreviewBody(attachment: a)),
      );
      // Swap while a's fetch is still in flight; b resolves from its bytes.
      await tester.pumpWidget(testWrap(AttachmentPreviewBody(attachment: b)));
      await tester.pump();
      expect(
        find.textContaining('fresh text from b', findRichText: true),
        findsOneWidget,
      );

      // a's fetch lands late: it must not paint a's text over b.
      gate.complete();
      await tester.pump();
      await tester.pump();
    }, () => client);

    expect(
      find.textContaining('fresh text from b', findRichText: true),
      findsOneWidget,
    );
    expect(find.textContaining('stale text', findRichText: true), findsNothing);
  });

  testWidgets('an oversize text attachment is not downloaded whole', (
    tester,
  ) async {
    const chunk = 64 * 1024;
    const totalChunks = 48; // 3 MB, past the 2 MB preview cap.
    var pulled = 0;
    Stream<List<int>> body() async* {
      for (var i = 0; i < totalChunks; i++) {
        pulled++;
        yield List<int>.filled(chunk, 0x61);
      }
    }

    final client = MockClient.streaming(
      (request, _) async => http.StreamedResponse(body(), 200),
    );
    const big = ComposerAttachment(
      id: 'big',
      kind: 'file',
      label: 'big.log',
      mimeType: 'text/plain',
      remoteUrl: 'http://host.test/big.log',
    );

    await http.runWithClient(() async {
      await tester.pumpWidget(
        testWrap(const AttachmentPreviewBody(attachment: big)),
      );
      for (var i = 0; i < 10; i++) {
        await tester.pump();
      }
    }, () => client);

    expect(find.text('Too large to preview'), findsOneWidget);
    expect(pulled, lessThan(totalChunks));
  });
}
