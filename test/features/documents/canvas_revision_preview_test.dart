import 'package:control_center/features/documents/presentation/editor/canvas/canvas_revision_preview.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:markdraw/markdraw.dart' show StaticCanvasPainter;

import '../../helpers/test_wrap.dart';

// One stroke spanning 1000 x 500 scene units.
const _board =
    '```markdraw\n'
    'freedraw id=freedraw1 points=[0,0 500,250 1000,500]\n'
    '```\n';

void main() {
  Future<void> show(WidgetTester tester, String source) => tester.pumpWidget(
    testWrap(
      Center(
        child: SizedBox(
          width: 300,
          height: 400,
          child: CanvasRevisionPreview(
            source: source,
            semanticLabel: 'Revision 4',
          ),
        ),
      ),
    ),
  );

  StaticCanvasPainter painter(WidgetTester tester) =>
      tester
              .widget<CustomPaint>(
                find.descendant(
                  of: find.byType(CanvasRevisionPreview),
                  matching: find.byWidgetPredicate(
                    (w) => w is CustomPaint && w.painter is StaticCanvasPainter,
                  ),
                ),
              )
              .painter!
          as StaticCanvasPainter;

  testWidgets('draws the board fitted to the box, not its source', (
    tester,
  ) async {
    await show(tester, _board);

    expect(find.textContaining('freedraw'), findsNothing);
    final p = painter(tester);
    expect(p.scene.activeElements, hasLength(1));
    // The whole stroke is on screen, inside the padding.
    final a = p.viewport.sceneToScreen(Offset.zero);
    final b = p.viewport.sceneToScreen(const Offset(1000, 500));
    expect(p.viewport.zoom, lessThan(0.3));
    expect(a.dx, greaterThanOrEqualTo(0));
    expect(b.dx, lessThanOrEqualTo(300));
    expect(a.dy, greaterThanOrEqualTo(0));
    expect(b.dy, lessThanOrEqualTo(400));
  });

  testWidgets('a small drawing is centred at its drawn size', (tester) async {
    await show(
      tester,
      '```markdraw\nfreedraw id=f points=[0,0 20,10 40,20]\n```\n',
    );

    final p = painter(tester);
    expect(p.viewport.zoom, 1);
    expect(
      p.viewport.sceneToScreen(const Offset(20, 10)),
      const Offset(150, 200),
    );
  });

  testWidgets('dragging pans, the wheel zooms and a double tap fits again', (
    tester,
  ) async {
    await show(tester, _board);
    final fitted = painter(tester).viewport;
    final center = tester.getCenter(find.byType(CanvasRevisionPreview));

    await tester.dragFrom(center, const Offset(40, 0));
    await tester.pump();
    final panned = painter(tester).viewport;
    expect(panned.zoom, fitted.zoom);
    expect(panned.offset.dx, lessThan(fitted.offset.dx));

    final pointer = TestPointer(1, PointerDeviceKind.mouse)..hover(center);
    await tester.sendEventToBinding(pointer.scroll(const Offset(0, -20)));
    await tester.pump();
    expect(painter(tester).viewport.zoom, greaterThan(fitted.zoom));

    await tester.tapAt(center);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tapAt(center);
    await tester.pumpAndSettle();
    expect(painter(tester).viewport, fitted);
  });

  testWidgets('another revision replaces the drawing and the view', (
    tester,
  ) async {
    await show(tester, _board);
    await tester.dragFrom(
      tester.getCenter(find.byType(CanvasRevisionPreview)),
      const Offset(40, 0),
    );
    // The double tap recognizer's own short timer, started by the press.
    await tester.pump(const Duration(milliseconds: 50));
    await show(tester, '```markdraw\n```\n');

    final p = painter(tester);
    expect(p.scene.activeElements, isEmpty);
    expect(p.viewport.offset, Offset.zero);
  });
}
