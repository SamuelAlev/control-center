import 'package:control_center/features/calendar/presentation/widgets/calendar_mini_month.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_wrap.dart';

void main() {
  // A month far from today, so "today" never takes the Tab stop.
  final selected = DateTime(2031, 3, 12);

  Future<List<DateTime>> pumpGrid(
    WidgetTester tester, {
    TextDirection direction = TextDirection.ltr,
  }) async {
    final picked = <DateTime>[];
    await tester.pumpWidget(
      testWrap(
        Scaffold(
          body: Directionality(
            textDirection: direction,
            child: SizedBox(
              width: 280,
              child: CalendarMonthGrid(
                selected: selected,
                onSelect: picked.add,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return picked;
  }

  FocusNode dayNode(WidgetTester tester, int day) =>
      Focus.of(tester.element(find.text('$day').first));

  testWidgets('the grid is one Tab stop, on the selected day', (tester) async {
    await pumpGrid(tester);
    final stops = [
      for (var day = 1; day <= 31; day++)
        if (!dayNode(tester, day).skipTraversal) day,
    ];
    expect(stops, [12]);
  });

  testWidgets('arrows move between days and Enter selects', (tester) async {
    final picked = await pumpGrid(tester);
    dayNode(tester, 12).requestFocus();
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(dayNode(tester, 13).hasPrimaryFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(dayNode(tester, 20).hasPrimaryFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(picked, [DateTime(2031, 3, 20)]);
  });

  testWidgets('Right moves back a day in RTL', (tester) async {
    await pumpGrid(tester, direction: TextDirection.rtl);
    dayNode(tester, 12).requestFocus();
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(dayNode(tester, 11).hasPrimaryFocus, isTrue);
  });

  testWidgets('a day is a selectable button named by its date', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpGrid(tester);
    expect(
      tester.getSemantics(find.text('12').first),
      isSemantics(
        isButton: true,
        isSelected: true,
        hasSelectedState: true,
        label: 'Wednesday, March 12, 2031',
      ),
    );
    handle.dispose();
  });

  testWidgets('every cell is its own day across a daylight-saving change', (
    tester,
  ) async {
    // October 2031 holds the EU fall-back day (Oct 26), so stepping the grid
    // by 24-hour durations would land every later cell on 23:00 the day
    // before: two cells read 26 and none reads 27. Only a zone with a change
    // in the grid can catch that; the assertions below hold in every zone.
    if (DateTime(2031, 9, 29).timeZoneOffset ==
        DateTime(2031, 11, 10).timeZoneOffset) {
      markTestSkipped('needs a DST zone, e.g. TZ=Europe/Berlin');
    }
    final picked = <DateTime>[];
    await tester.pumpWidget(
      testWrap(
        Scaffold(
          body: SizedBox(
            width: 280,
            child: CalendarMonthGrid(
              selected: DateTime(2031, 10, 15),
              onSelect: picked.add,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('26'), findsOneWidget);
    expect(find.text('27'), findsOneWidget);
    await tester.tap(find.text('27'));
    await tester.pump();
    expect(picked, [DateTime(2031, 10, 27)]);
  });
}
