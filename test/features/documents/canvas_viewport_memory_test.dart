import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_viewport_memory.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:markdraw/markdraw.dart'
    show MarkdrawController, UpdateViewportResult, ViewportState;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const size = Size(800, 600);
  late MarkdrawController controller;
  late List<CanvasViewport> reported;

  CanvasViewportMemory memory([CanvasViewport? initial]) =>
      CanvasViewportMemory(
        controller: controller,
        initial: initial,
        onChanged: reported.add,
      );

  void moveTo(Offset offset, [double zoom = 1]) => controller.applyResult(
    UpdateViewportResult(ViewportState(offset: offset, zoom: zoom)),
  );

  setUp(() {
    controller = MarkdrawController();
    reported = [];
  });
  tearDown(() => controller.dispose());

  test('restores the remembered middle of the view for this board size', () {
    memory(CanvasViewport(centerX: 1000, centerY: 500, zoom: 2))
      ..layout(size)
      ..dispose();

    final viewport = controller.editorState.viewport;
    expect(viewport.zoom, 2);
    expect(viewport.offset, const Offset(800, 350));
    expect(reported, isEmpty, reason: 'restoring is not moving');
  });

  test('a zoom the board cannot show is brought into its range', () {
    memory(CanvasViewport(centerX: 0, centerY: 0, zoom: 500))
      ..layout(size)
      ..dispose();

    expect(controller.editorState.viewport.zoom, controller.config.maxZoom);
  });

  test('reports once the view settles, as its middle', () {
    fakeAsync((async) {
      final m = memory()..layout(size);
      moveTo(const Offset(100, 100));
      async.elapse(const Duration(milliseconds: 500));
      moveTo(const Offset(200, 100), 2);
      async.elapse(const Duration(milliseconds: 1400));
      expect(reported, isEmpty);

      async.elapse(const Duration(milliseconds: 200));
      expect(reported, [CanvasViewport(centerX: 400, centerY: 250, zoom: 2)]);

      // Nothing more until it moves again.
      async.elapse(const Duration(seconds: 5));
      m.dispose();
      expect(reported, hasLength(1));
    });
  });

  test('leaving reports a move that has not settled yet', () {
    final m = memory()..layout(size);
    moveTo(const Offset(-400, -300));
    m.dispose();

    expect(reported, [CanvasViewport(centerX: 0, centerY: 0, zoom: 1)]);
  });

  test('a view that comes back to where it was is not reported', () {
    fakeAsync((async) {
      final m = memory()..layout(size);
      moveTo(const Offset(50, 50));
      moveTo(Offset.zero);
      async.elapse(const Duration(seconds: 5));
      m.dispose();
      expect(reported, isEmpty);
    });
  });

  test('a resize alone is not a move, and later reports use the new size', () {
    final m = memory()
      ..layout(size)
      ..layout(const Size(400, 200));
    m.flush();
    expect(reported, isEmpty);

    moveTo(const Offset(10, 10));
    m.dispose();
    expect(reported, [CanvasViewport(centerX: 210, centerY: 110, zoom: 1)]);
  });

  test('nothing is restored or reported before the board has a size', () {
    final m = memory(CanvasViewport(centerX: 1000, centerY: 500, zoom: 2))
      ..layout(Size.zero);
    moveTo(const Offset(10, 10));
    m.dispose();

    expect(reported, isEmpty);
  });
}
