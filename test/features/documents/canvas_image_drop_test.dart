import 'dart:convert';

import 'package:control_center/features/documents/presentation/editor/document_canvas_io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:markdraw/markdraw.dart' hide TextAlign;

import '../../helpers/test_wrap.dart';

// A 2x2 PNG.
final Uint8List _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAIAAAACCAYAAABytg0kAAAAEUlEQVR4nGP4z8DwH4QZYAwA'
  'R8oH+WdZbrcAAAAASUVORK5CYII=',
);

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

  Future<MarkdrawController> pumpBoard(
    WidgetTester tester, {
    bool enabled = true,
  }) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final controller = MarkdrawController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      testWrap(
        Center(
          child: SizedBox(
            width: 400,
            height: 300,
            child: CanvasImageDropTarget(
              controller: controller,
              enabled: enabled,
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
    return controller;
  }

  List<ImageElement> images(MarkdrawController controller) => controller
      .editorState
      .scene
      .activeElements
      .whereType<ImageElement>()
      .toList();

  testWidgets('a dropped picture lands where it was let go', (tester) async {
    final controller = await pumpBoard(tester);
    final origin = tester.getTopLeft(find.byType(CanvasImageDropTarget));

    await drop(tester, origin + const Offset(120, 80), images: [_png]);

    final placed = images(controller).single;
    expect(placed.x + placed.width / 2, 120);
    expect(placed.y + placed.height / 2, 80);
  });

  testWidgets('several pictures fan out and other files are left out', (
    tester,
  ) async {
    final controller = await pumpBoard(tester);
    final origin = tester.getTopLeft(find.byType(CanvasImageDropTarget));

    await drop(
      tester,
      origin + const Offset(100, 100),
      images: [_png, _png],
      paths: const ['/nowhere/notes.pdf'],
    );

    final placed = images(controller);
    expect(placed, hasLength(2));
    expect(placed[1].x - placed[0].x, 24);
    expect(placed[1].y - placed[0].y, 24);
  });

  testWidgets('a reader\'s board takes no drop', (tester) async {
    final controller = await pumpBoard(tester, enabled: false);

    await drop(
      tester,
      tester.getCenter(find.byType(CanvasImageDropTarget)),
      images: [_png],
    );

    expect(images(controller), isEmpty);
  });
}
