import 'dart:ui';

import 'package:control_center/features/documents/presentation/editor/canvas/canvas_theme.dart';
import 'package:control_center/features/documents/presentation/editor/canvas_dark_mapping.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('dark board colours', () {
    String dark(int argb) => canvasDarkColor(
      Color(argb),
    ).toARGB32().toRadixString(16).padLeft(8, '0');

    test('ink turns light and paper turns dark', () {
      expect(dark(0xFF1E1E1E), 'ffd3d3d3');
      expect(dark(0xFFFFFFFF), 'ff121212');
      expect(dark(0xFF000000), 'ffededed');
    });

    test('a hue stays the hue it was', () {
      final red = canvasDarkColor(const Color(0xFFE03131));
      expect(red.r, greaterThan(red.g));
      expect(red.r, greaterThan(red.b));
      final blue = canvasDarkColor(const Color(0xFF228BE6));
      expect(blue.b, greaterThan(blue.r));
    });

    test('alpha survives', () {
      expect(dark(0x80FFFFFF), '80121212');
      expect(dark(0x00FFFFFF).substring(0, 2), '00');
    });

    test('the filter and the function are the same mapping', () {
      expect(
        canvasDarkFilter,
        const ColorFilter.matrix([
          0.49364, -1.2298, -0.12384, 0, 0.93 * 255, //
          -0.36636, -0.3698, -0.12384, 0, 0.93 * 255, //
          -0.36636, -1.2298, 0.73616, 0, 0.93 * 255, //
          0, 0, 0, 1, 0, //
        ]),
      );
    });

    testWidgets('a stored board picture puts its white on the card when dark', (
      tester,
    ) async {
      const paper = Color(0xFF1A1917);
      final pixels = await tester.runAsync(() async {
        final recorder = PictureRecorder();
        final canvas = Canvas(recorder);
        final filtered = Paint()..colorFilter = canvasPictureDarkFilter(paper);
        canvas
          ..saveLayer(null, filtered)
          ..drawRect(
            const Rect.fromLTWH(0, 0, 1, 1),
            Paint()..color = const Color(0xFFFFFFFF),
          )
          ..drawRect(
            const Rect.fromLTWH(1, 0, 1, 1),
            Paint()..color = const Color(0xFF000000),
          )
          ..restore();
        final image = await recorder.endRecording().toImage(2, 1);
        final data = await image.toByteData();
        return data!.buffer.asUint8List();
      });
      // The board's white is the card's own surface; ink stays as light as
      // the editor shows it.
      expect(pixels!.sublist(0, 4), [0x1A, 0x19, 0x17, 0xFF]);
      for (final channel in pixels.sublist(4, 7)) {
        expect(channel, closeTo(0xED, 1));
      }
    });

    test('a default white board takes the theme canvas only when dark', () {
      const white = Color(0xFFFFFFFF);
      const theme = Color(0xFF1A1917);
      expect(canvasBoardColor(white, dark: false, themeCanvas: theme), white);
      expect(canvasBoardColor(white, dark: true, themeCanvas: theme), theme);
      final tinted = canvasBoardColor(
        const Color(0xFFFFFCE8),
        dark: true,
        themeCanvas: theme,
      );
      expect(tinted, isNot(theme));
      expect(tinted.computeLuminance(), lessThan(0.5));
    });
  });
}
