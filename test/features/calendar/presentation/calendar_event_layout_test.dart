import 'package:control_center/features/calendar/presentation/utils/calendar_event_layout.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kalender/kalender.dart' as k;

const _width = 200.0;
const _heightPerMinute = 1.2;

k.KalenderEvent _event(int h1, int m1, int h2, int m2) => k.KalenderEvent(
  start: DateTime(2026, 12, 15, h1, m1),
  end: DateTime(2026, 12, 15, h2, m2),
);

/// Lays [events] out for one day column and returns each tile's rect, in the
/// order given.
Future<List<Rect>> _layout(
  WidgetTester tester,
  List<k.KalenderEvent> events,
) async {
  final delegate = const CalendarEventLayoutStrategy().createDelegate(
    events: events,
    date: k.FloatingDateTime(2026, 12, 15),
    timeOfDayRange: k.KalenderTimeRange.allDay(),
    heightPerMinute: _heightPerMinute,
    minimumTileHeight: 18,
    cache: null,
    location: null,
  );
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: _width,
          height: 24 * 60 * _heightPerMinute,
          child: CustomMultiChildLayout(
            delegate: delegate,
            children: [
              for (var i = 0; i < events.length; i++)
                LayoutId(
                  id: i,
                  child: SizedBox.expand(key: ValueKey(i)),
                ),
            ],
          ),
        ),
      ),
    ),
  );
  return [
    for (var i = 0; i < events.length; i++)
      tester.getRect(find.byKey(ValueKey(i))),
  ];
}

void main() {
  testWidgets('a lone event spans the column', (tester) async {
    final rects = await _layout(tester, [_event(11, 0, 11, 50)]);
    expect(rects.single.left, 0);
    expect(rects.single.width, _width);
  });

  testWidgets('an event that starts well into another is laid over it', (
    tester,
  ) async {
    // 11:00–11:50 and 11:45–12:15: the second covers only the first's tail.
    final rects = await _layout(tester, [
      _event(11, 0, 11, 50),
      _event(11, 45, 12, 15),
    ]);
    expect(rects[0].left, 0);
    expect(rects[0].width, _width, reason: 'the earlier one keeps the width');
    expect(rects[1].left, CalendarEventLayoutStrategy.stackIndent);
    expect(rects[1].right, _width);
    expect(rects[1].top, lessThan(rects[0].bottom), reason: 'they overlap');
  });

  testWidgets('events that start together share the width', (tester) async {
    final rects = await _layout(tester, [
      _event(11, 0, 12, 0),
      _event(11, 10, 12, 0),
    ]);
    expect(rects[0], const Rect.fromLTWH(0, 792, 100, 72));
    expect(rects[1].left, 100);
    expect(rects[1].width, 100);
  });

  testWidgets('a pair laid over a long event splits what is left', (
    tester,
  ) async {
    final rects = await _layout(tester, [
      _event(9, 0, 12, 0),
      _event(10, 0, 11, 0),
      _event(10, 5, 11, 0),
    ]);
    const indent = CalendarEventLayoutStrategy.stackIndent;
    expect(rects[0].width, _width);
    expect(rects[1].left, indent);
    expect(rects[1].width, (_width - indent) / 2);
    expect(rects[2].left, indent + (_width - indent) / 2);
    expect(rects[2].right, _width);
  });

  testWidgets('each layer steps in once more', (tester) async {
    final rects = await _layout(tester, [
      _event(9, 0, 12, 0),
      _event(10, 0, 12, 0),
      _event(11, 0, 12, 0),
    ]);
    const indent = CalendarEventLayoutStrategy.stackIndent;
    expect([for (final r in rects) r.left], [0, indent, indent * 2]);
  });
}
