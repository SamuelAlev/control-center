import 'dart:ui' show PointerDeviceKind;

import 'package:cc_ui/src/components/cc_menu.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../cc_test_app.dart';

/// Export's flyout is tall on purpose: reaching its last rows from the Export
/// row means crossing Import (a sibling submenu) and Rename (a sibling leaf).
List<CcMenuItem> _items({bool disabledC = false}) => [
  CcMenuItem.submenu(
    label: 'Export',
    children: [
      for (final label in ['A', 'B', 'C', 'D'])
        CcMenuItem(
          label: label,
          enabled: !(disabledC && label == 'C'),
          onSelected: () {},
        ),
    ],
  ),
  CcMenuItem.submenu(
    label: 'Import',
    children: [CcMenuItem(label: 'X', onSelected: () {})],
  ),
  CcMenuItem(label: 'Rename', onSelected: () {}),
];

Widget _dropdown(TextDirection direction, {bool disabledC = false}) =>
    ccTestApp(
      Center(
        child: CcMenu(
          target: const Text('Menu'),
          items: _items(disabledC: disabledC),
        ),
      ),
      textDirection: direction,
    );

Widget _contextMenu({bool disabledC = false}) => ccTestApp(
  Center(
    child: Builder(
      builder: (context) => GestureDetector(
        onTap: () => showCcMenuAt(
          context: context,
          position: const Offset(100, 100),
          items: _items(disabledC: disabledC),
        ),
        child: const Text('Menu'),
      ),
    ),
  ),
);

/// A few frames without reaching the dwell: the hover pick runs on a frame,
/// and `pumpAndSettle` would run the clock past the delay under test.
Future<void> _frames(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

Future<TestGesture> _openOnExport(WidgetTester tester) async {
  await tester.tap(find.text('Menu'));
  await tester.pumpAndSettle();
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer(location: Offset.zero);
  addTearDown(mouse.removePointer);
  await mouse.moveTo(tester.getCenter(find.text('Export')));
  await tester.pumpAndSettle();
  expect(find.text('A'), findsOneWidget);
  return mouse;
}

/// The point on the Import row that lies on the straight line from the Export
/// row to the flyout's near edge at child C: inside the safety triangle.
Offset _onTheWayToC(WidgetTester tester) {
  final from = tester.getCenter(find.text('Export'));
  final c = tester.getRect(find.text('C'));
  // The flyout's near edge: its rows pad their label by 12.
  final edge = c.center.dx > from.dx ? c.left - 12 : c.right + 12;
  final to = Offset(edge, c.center.dy);
  final y = tester.getCenter(find.text('Import')).dy;
  final t = (y - from.dy) / (to.dy - from.dy);
  expect(t, inExclusiveRange(0, 1));
  return Offset(from.dx + (to.dx - from.dx) * t, y);
}

void main() {
  for (final direction in TextDirection.values) {
    group('CcMenu safety triangle (${direction.name})', () {
      testWidgets('a diagonal across a sibling submenu row keeps the flyout '
          'the pointer is heading for', (tester) async {
        await tester.pumpWidget(_dropdown(direction));
        final mouse = await _openOnExport(tester);

        await mouse.moveTo(_onTheWayToC(tester));
        await _frames(tester);
        expect(
          find.text('A'),
          findsOneWidget,
          reason:
              'Crossing Import on the way to C used to swap the flyout for '
              "Import's own before the pointer arrived.",
        );
        expect(find.text('X'), findsNothing);

        await mouse.moveTo(tester.getCenter(find.text('C')));
        await tester.pumpAndSettle();
        expect(find.text('C'), findsOneWidget);
        expect(find.text('X'), findsNothing);
      });

      testWidgets('arriving on a disabled child keeps the flyout, however '
          'long the pointer rests there', (tester) async {
        await tester.pumpWidget(_dropdown(direction, disabledC: true));
        final mouse = await _openOnExport(tester);

        await mouse.moveTo(_onTheWayToC(tester));
        await _frames(tester);
        // A disabled row reports no hover, so the flyout itself has to know
        // the pointer arrived.
        await mouse.moveTo(tester.getCenter(find.text('C')));
        await tester.pump(const Duration(milliseconds: 400));
        await tester.pumpAndSettle();
        expect(find.text('A'), findsOneWidget);
        expect(find.text('X'), findsNothing);
      });

      testWidgets('resting on the sibling inside the triangle gives it the '
          'flyout after the delay', (tester) async {
        await tester.pumpWidget(_dropdown(direction));
        final mouse = await _openOnExport(tester);

        await mouse.moveTo(_onTheWayToC(tester));
        await _frames(tester);
        expect(find.text('X'), findsNothing);

        await tester.pump(const Duration(milliseconds: 320));
        await tester.pumpAndSettle();
        expect(find.text('X'), findsOneWidget);
        expect(find.text('A'), findsNothing);
      });

      testWidgets('a move straight down to a sibling switches without a '
          'wait', (tester) async {
        await tester.pumpWidget(_dropdown(direction));
        final mouse = await _openOnExport(tester);

        await mouse.moveTo(tester.getCenter(find.text('Import')));
        await _frames(tester);
        expect(find.text('X'), findsOneWidget);
        expect(find.text('A'), findsNothing);
      });

      testWidgets('turning away from the flyout mid-travel lets go at once', (
        tester,
      ) async {
        await tester.pumpWidget(_dropdown(direction));
        final mouse = await _openOnExport(tester);

        final onTheWay = _onTheWayToC(tester);
        await mouse.moveTo(onTheWay);
        await _frames(tester);
        expect(find.text('A'), findsOneWidget);

        // Back toward the label, still on the Import row.
        await mouse.moveTo(tester.getCenter(find.text('Import')));
        await _frames(tester);
        expect(find.text('X'), findsOneWidget);
        expect(find.text('A'), findsNothing);
      });

      testWidgets('a sibling leaf closes the flyout as soon as the pointer '
          'is not heading there', (tester) async {
        await tester.pumpWidget(_dropdown(direction));
        final mouse = await _openOnExport(tester);

        await mouse.moveTo(tester.getCenter(find.text('Rename')));
        await _frames(tester);
        expect(find.text('A'), findsNothing);
      });
    });
  }

  group('showCcMenuAt safety triangle', () {
    testWidgets('a diagonal across a sibling submenu row keeps the flyout, '
        'and resting there hands it over', (tester) async {
      await tester.pumpWidget(_contextMenu());
      final mouse = await _openOnExport(tester);

      await mouse.moveTo(_onTheWayToC(tester));
      await _frames(tester);
      expect(find.text('A'), findsOneWidget);
      expect(find.text('X'), findsNothing);

      await tester.pump(const Duration(milliseconds: 320));
      await tester.pumpAndSettle();
      expect(find.text('X'), findsOneWidget);
      expect(find.text('A'), findsNothing);
    });

    testWidgets('arriving on a disabled child keeps the flyout, however long '
        'the pointer rests there', (tester) async {
      await tester.pumpWidget(_contextMenu(disabledC: true));
      final mouse = await _openOnExport(tester);

      await mouse.moveTo(_onTheWayToC(tester));
      await _frames(tester);
      await mouse.moveTo(tester.getCenter(find.text('C')));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      expect(find.text('A'), findsOneWidget);
      expect(find.text('X'), findsNothing);
    });

    testWidgets('a move straight down to a sibling switches without a wait', (
      tester,
    ) async {
      await tester.pumpWidget(_contextMenu());
      final mouse = await _openOnExport(tester);

      await mouse.moveTo(tester.getCenter(find.text('Import')));
      await _frames(tester);
      expect(find.text('X'), findsOneWidget);
      expect(find.text('A'), findsNothing);
    });
  });
}
