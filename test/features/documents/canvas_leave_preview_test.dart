import 'dart:typed_data';

import 'package:cc_domain/features/documents/domain/canvas/canvas_codec.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_preview.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  CanvasBoard board([
    String body =
        '{"nodes":[{"id":"a","type":"text","text":"",'
        '"x":0,"y":0,"width":40,"height":30}],"edges":[]}',
  ]) => CanvasBoard(document: CanvasCodec.parse(body).document);

  testWidgets('a board left right after a stroke files its picture under the '
      'revision the last save made', (tester) async {
    final uploads = <Uint8List>[];
    final filed = <(String, String)>[];
    String? head;
    await tester.runAsync(
      () => leaveCanvasWithPreview(
        board: board(),
        // The save lands after the editor is gone.
        saved: Future<void>.delayed(
          const Duration(milliseconds: 20),
          () => head = 'rev-2',
        ),
        headRevisionId: () => head,
        uploadPreviewBytes: (bytes, name, mime) async {
          uploads.add(bytes);
          return 'blob:sha256:abc';
        },
        onPreviewReady: (blobRef, revisionId) async =>
            filed.add((blobRef, revisionId)),
      ),
    );
    expect(uploads, hasLength(1));
    // PNG signature.
    expect(uploads.single.sublist(0, 4), [0x89, 0x50, 0x4E, 0x47]);
    expect(filed, [('blob:sha256:abc', 'rev-2')]);
  });

  testWidgets('a failed last save files no picture', (tester) async {
    var uploads = 0;
    await tester.runAsync(
      () => leaveCanvasWithPreview(
        board: board(),
        saved: Future<void>.value(),
        headRevisionId: () => null,
        uploadPreviewBytes: (bytes, name, mime) async {
          uploads++;
          return 'blob:sha256:abc';
        },
        onPreviewReady: (blobRef, revisionId) async {},
      ),
    );
    expect(uploads, 0);
  });

  testWidgets('an empty board has no picture to file', (tester) async {
    var uploads = 0;
    await tester.runAsync(
      () => leaveCanvasWithPreview(
        board: board(CanvasCodec.emptyBody),
        saved: Future<void>.value(),
        headRevisionId: () => 'rev-1',
        uploadPreviewBytes: (bytes, name, mime) async {
          uploads++;
          return 'blob:sha256:abc';
        },
        onPreviewReady: (blobRef, revisionId) async {},
      ),
    );
    expect(uploads, 0);
  });

  testWidgets('a board with nothing to picture only closes', (tester) async {
    await tester.runAsync(
      () => leaveCanvasWithPreview(
        board: board(),
        saved: Future<void>.value(),
        headRevisionId: () => 'rev-1',
        uploadPreviewBytes: null,
        onPreviewReady: null,
      ),
    );
  });
}
