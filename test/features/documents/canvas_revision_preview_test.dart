import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_overlay_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_revision_preview.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

String _one(double width, double height) =>
    '{"nodes":[{"id":"a","type":"text","text":"Plan",'
    '"x":0,"y":0,"width":$width,"height":$height}],"edges":[]}';

// One card spanning 1000 x 500 board pixels.
final _board = _one(1000, 500);

void main() {
  Future<void> show(WidgetTester tester, String source) => tester.pumpWidget(
    testWrap(
      Center(
        child: SizedBox(
          width: 300,
          height: 400,
          child: CanvasRevisionPreview(
            workspaceId: 'ws',
            source: source,
            semanticLabel: 'Revision 4',
          ),
        ),
      ),
    ),
  );

  CanvasBoardPainter painter(WidgetTester tester) =>
      tester
              .widget<CustomPaint>(
                find.descendant(
                  of: find.byType(CanvasRevisionPreview),
                  matching: find.byWidgetPredicate(
                    (w) => w is CustomPaint && w.painter is CanvasBoardPainter,
                  ),
                ),
              )
              .painter!
          as CanvasBoardPainter;

  CanvasView view(WidgetTester tester) => painter(tester).board.view;

  testWidgets('draws the board fitted to the box, not its source', (
    tester,
  ) async {
    await show(tester, _board);

    expect(find.textContaining('nodes'), findsNothing);
    expect(painter(tester).board.document.nodes, hasLength(1));
    // The whole card is on screen, inside the padding.
    final v = view(tester);
    final a = v.toScreen(CanvasPoint.zero);
    final b = v.toScreen(const CanvasPoint(1000, 500));
    expect(v.zoom, lessThan(0.3));
    expect(a.dx, greaterThanOrEqualTo(0));
    expect(b.dx, lessThanOrEqualTo(300));
    expect(a.dy, greaterThanOrEqualTo(0));
    expect(b.dy, lessThanOrEqualTo(400));
  });

  testWidgets('a small drawing is centred at its drawn size', (tester) async {
    await show(tester, _one(40, 20));

    final v = view(tester);
    expect(v.zoom, 1);
    expect(v.toScreen(const CanvasPoint(20, 10)), const Offset(150, 200));
  });

  testWidgets('dragging pans, the wheel zooms and a double tap fits again', (
    tester,
  ) async {
    await show(tester, _board);
    final fitted = view(tester);
    final center = tester.getCenter(find.byType(CanvasRevisionPreview));

    await tester.dragFrom(center, const Offset(40, 0));
    await tester.pump();
    final panned = view(tester);
    expect(panned.zoom, fitted.zoom);
    expect(panned.origin.x, lessThan(fitted.origin.x));

    final pointer = TestPointer(1, PointerDeviceKind.mouse)..hover(center);
    await tester.sendEventToBinding(pointer.scroll(const Offset(0, -20)));
    await tester.pump();
    expect(view(tester).zoom, greaterThan(fitted.zoom));

    await tester.tapAt(center);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tapAt(center);
    await tester.pumpAndSettle();
    expect(view(tester), fitted);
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
    await show(tester, '{"nodes":[],"edges":[]}');

    expect(painter(tester).board.document.nodes, isEmpty);
    expect(view(tester), const CanvasView());
  });

  testWidgets('a body that is no board is shown as its text', (tester) async {
    await show(tester, 'rectangle id=old x=0 y=0');

    expect(find.text('rectangle id=old x=0 y=0'), findsOneWidget);
  });

  testWidgets('a picture that names anything but a workspace blob is not '
      'fetched', (tester) async {
    await show(
      tester,
      '{"nodes":[{"id":"p","type":"file","file":"https://example.test/a.png",'
      '"x":0,"y":0,"width":40,"height":20}],"edges":[]}',
    );

    final images = painter(tester).board.images;
    expect(images.urlOf!('https://example.test/a.png'), isNull);
    expect(images.urlOf!('blob:sha256:nothex'), isNull);
    expect(images.of('https://example.test/a.png'), isNull);
  });
}
