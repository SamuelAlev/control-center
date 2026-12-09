import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/widgets/charts/activity_heatmap.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // The heatmap used to draw its own tooltip into a local Stack, so a cell in
  // the last columns pushed the panel past the right edge of the window. It
  // now uses [CcTooltip], which anchors into the app overlay and is clamped
  // to it.
  testWidgets('a cell tooltip near the right edge stays on screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final today = DateTime.now();
    final day = DateTime(today.year, today.month, today.day);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Align(
            alignment: Alignment.topRight,
            child: ActivityHeatmap(
              weeks: 52,
              data: {day: const ActivityCell(runsCompleted: 3)},
              tooltipBuilder: (date, cell) => 'cell ${cell.runsCompleted}',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);

    // Sweep the RIGHTMOST column — the cells whose tooltip used to run off
    // the right edge of the window.
    final rect = tester.getRect(find.byType(ActivityHeatmap));
    var found = false;
    for (var y = rect.top + 14; y < rect.bottom && !found; y += 4) {
      await gesture.moveTo(Offset(rect.right - 4, y));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));
      found = find.textContaining('cell ').evaluate().isNotEmpty;
    }
    expect(found, isTrue, reason: 'no cell tooltip appeared on hover');
    expect(rect.right, greaterThan(1150), reason: 'heatmap must hug the edge');

    // Whatever cell it was, the panel must be fully inside the window.
    final panel = tester.getRect(find.textContaining('cell ').first);
    expect(panel.right, lessThanOrEqualTo(1200));
    expect(panel.left, greaterThanOrEqualTo(0));
  });

  // Duration steps from a local midnight drift to 23:00 of the previous day
  // after a DST fall-back, which put the day before's data in every later
  // cell. That only shows in a zone with DST, so the transition case below
  // skips itself elsewhere (CI runs in UTC); run this file under a DST zone,
  // e.g. `TZ=Europe/Berlin`, to exercise it. A July end day spans the October
  // fall-back there, a December one the March spring-forward.
  void expectConsecutiveMidnights(DateTime endDay) {
    final first = activityHeatmapFirstCellDate(endDay, 52);
    expect(first.weekday, DateTime.monday);
    var previous = first;
    for (var i = 1; i < 52 * 7; i++) {
      final date = activityHeatmapCellDate(first, i);
      expect(date.hour, 0, reason: '$date');
      expect(
        DateTime.utc(date.year, date.month, date.day)
            .difference(
              DateTime.utc(previous.year, previous.month, previous.day),
            )
            .inDays,
        1,
        reason: '$previous -> $date',
      );
      previous = date;
    }
    // The last cell closes the week (a Sunday) that holds the end day.
    expect(previous.weekday, DateTime.sunday);
    expect(previous.difference(endDay).inDays, lessThan(7));
  }

  test('every cell is a local midnight, one calendar day after the last', () {
    expectConsecutiveMidnights(DateTime(2026, 7, 15));
  });

  for (final endDay in [DateTime(2026, 7, 15), DateTime(2026, 12, 8)]) {
    test('cells stay on local midnights across a DST transition '
        '(window ending ${endDay.month}/${endDay.year})', () {
      final first = activityHeatmapFirstCellDate(endDay, 52);
      final offsets = {
        for (var i = 0; i < 52 * 7; i += 7)
          DateTime(first.year, first.month, first.day + i).timeZoneOffset,
      };
      if (offsets.length < 2) {
        markTestSkipped('needs a DST zone, e.g. TZ=Europe/Berlin');
        return;
      }
      expectConsecutiveMidnights(endDay);
    });
  }

  testWidgets('axis labels follow the active locale', (tester) async {
    Widget app(Locale locale) => MaterialApp(
      localizationsDelegates: [
        ...appLocalizationsDelegates,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      home: const Scaffold(body: ActivityHeatmap(weeks: 52, data: {})),
    );

    await tester.pumpWidget(app(const Locale('en')));
    await tester.pumpAndSettle();
    expect(find.text('Mon'), findsOneWidget);

    // A runtime language switch: the labels must not stay in the first
    // language the process formatted them in.
    await tester.pumpWidget(app(const Locale('fr')));
    await tester.pumpAndSettle();
    expect(find.text('Mon'), findsNothing);
    expect(find.text('lun.'), findsOneWidget);
  });
}
