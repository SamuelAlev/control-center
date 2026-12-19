import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_overlay_painter.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_media.dart';
import 'package:control_center/shared/widgets/composer/attachments/composer_drop_target.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

// A 2x2 PNG.
final Uint8List _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAIAAAACCAYAAABytg0kAAAAEUlEQVR4nGP4z8DwH4QZYAwA'
  'R8oH+WdZbrcAAAAASUVORK5CYII=',
);

final String _ref = 'blob:sha256:${'ab' * 32}';

void main() {
  Future<void> drop(
    WidgetTester tester,
    Offset at, {
    List<Uint8List> images = const [],
    List<String> paths = const [],
  }) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'com.controlcenter/filedrop',
      const StandardMethodCodec().encodeMethodCall(
        MethodCall('drop', {
          'viewId': tester.view.viewId,
          'x': at.dx,
          'y': at.dy,
          'paths': paths,
          'images': images,
        }),
      ),
      (_) {},
    );
    // The drop's continuations run on the test's clock, the file reads and
    // the picture decoding off it: alternate until both have gone quiet.
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }
  }

  var uploads = 0;

  Future<CanvasBoard> pumpBoard(
    WidgetTester tester, {
    bool enabled = true,
    String? Function()? ref,
  }) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    uploads = 0;
    final board = CanvasBoard()..size = const Size(400, 300);
    addTearDown(board.dispose);
    await tester.pumpWidget(
      testWrap(
        Center(
          child: SizedBox(
            width: 400,
            height: 300,
            child: CanvasFileDropTarget(
              board: board,
              upload: enabled
                  ? (bytes, name, mime) async {
                      uploads++;
                      return ref == null ? _ref : ref();
                    }
                  : null,
              transport: null,
              builder: (_, _, _) => const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
    return board;
  }

  List<CanvasFileNode> images(CanvasBoard board) =>
      board.document.nodes.whereType<CanvasFileNode>().toList();

  testWidgets('a dropped picture lands where it was let go, as a file node '
      'naming its blob', (tester) async {
    final board = await pumpBoard(tester);
    final origin = tester.getTopLeft(find.byType(CanvasFileDropTarget));

    await drop(tester, origin + const Offset(120, 80), images: [_png]);

    final placed = images(board).single;
    expect(placed.file, _ref);
    expect(placed.rect.center.x, 120);
    expect(placed.rect.center.y, 80);
    expect(board.selection, {placed.id});
    expect(board.images.of(_ref), isNotNull, reason: 'shown from the bytes');
    expect(board.canUndo, isTrue);
  });

  testWidgets('several pictures fan out and other files are left out', (
    tester,
  ) async {
    final board = await pumpBoard(tester);
    final origin = tester.getTopLeft(find.byType(CanvasFileDropTarget));

    await drop(
      tester,
      origin + const Offset(100, 100),
      images: [_png, _png],
      paths: const ['/nowhere/notes.txt'],
    );

    final placed = images(board);
    expect(placed, hasLength(2));
    expect(uploads, 2);
    expect(placed[1].rect.x - placed[0].rect.x, 24);
    expect(placed[1].rect.y - placed[0].rect.y, 24);
  });

  testWidgets('an upload that was refused places nothing', (tester) async {
    final board = await pumpBoard(tester, ref: () => null);

    await drop(
      tester,
      tester.getCenter(find.byType(CanvasFileDropTarget)),
      images: [_png],
    );

    expect(uploads, 1);
    expect(images(board), isEmpty);
  });

  testWidgets('bytes that are no picture are never uploaded', (tester) async {
    final board = await pumpBoard(tester);

    await drop(
      tester,
      tester.getCenter(find.byType(CanvasFileDropTarget)),
      images: [Uint8List.fromList(utf8.encode('not a picture'))],
    );

    expect(uploads, 0);
    expect(images(board), isEmpty);
  });

  testWidgets('a dropped video and a dropped PDF become file nodes that keep '
      'their name and type, and are not fetched as pictures', (tester) async {
    final dir = await tester.runAsync(
      () => Directory.systemTemp.createTemp('canvas_drop'),
    );
    addTearDown(() => dir!.deleteSync(recursive: true));
    final video = File('${dir!.path}/Demo clip.mp4')
      ..writeAsBytesSync([0, 0, 0, 24, 102, 116, 121, 112]);
    final pdf = File('${dir.path}/Plan.pdf')
      ..writeAsBytesSync(utf8.encode('%PDF-1.7'));
    final board = await pumpBoard(tester);
    var fetched = 0;
    board.images.urlOf = (_) {
      fetched++;
      return null;
    };

    await drop(
      tester,
      tester.getCenter(find.byType(CanvasFileDropTarget)),
      paths: [video.path, pdf.path],
    );
    // Two files read from disk one after the other need more turns of the
    // real clock than one picture handed over as bytes.
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }

    final placed = images(board);
    expect(uploads, 2);
    expect(placed.map((n) => n.name), ['Demo clip.mp4', 'Plan.pdf']);
    expect(placed.map((n) => n.mime), ['video/mp4', 'application/pdf']);
    expect(placed.map((n) => n.kind), [
      CanvasMediaKind.video,
      CanvasMediaKind.pdf,
    ]);
    expect(placed.every((n) => n.file == _ref), isTrue);
    // Painting the board asks for no picture behind either card.
    await tester.pumpWidget(
      testWrap(
        CustomPaint(
          size: const Size(400, 300),
          painter: CanvasBoardPainter(board),
        ),
      ),
    );
    expect(fetched, 0);
  });

  test(
    'a file over the limit is named and left out, before it is read',
    () async {
      final board = CanvasBoard()..size = const Size(400, 300);
      addTearDown(board.dispose);
      var uploaded = 0;
      final refused = <String>[];
      await importDroppedCanvasFiles(
        board,
        const ComposerDrop(
          attachments: [
            ComposerAttachment(
              id: 'big',
              kind: 'file',
              label: 'Recording.mp4',
              path: '/nowhere/Recording.mp4',
              mimeType: 'video/mp4',
              sizeBytes: kCanvasMaxFileBytes + 1,
            ),
          ],
        ),
        upload: (_, _, _) async {
          uploaded++;
          return _ref;
        },
        onTooLarge: refused.add,
      );
      expect(refused, ['Recording.mp4']);
      expect(uploaded, 0);
      expect(board.document.nodes, isEmpty);
    },
  );

  testWidgets('a reader\'s board takes no drop', (tester) async {
    final board = await pumpBoard(tester, enabled: false);

    await drop(
      tester,
      tester.getCenter(find.byType(CanvasFileDropTarget)),
      images: [_png],
    );

    expect(images(board), isEmpty);
  });
}
