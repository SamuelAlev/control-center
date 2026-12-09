import 'package:control_center/features/calendar/presentation/calendar_view_mode.dart';
import 'package:control_center/features/calendar/presentation/providers/calendar_ui_providers.dart';
import 'package:control_center/features/calendar/presentation/utils/calendar_format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('visibleRangeFor', () {
    final selected = DateTime(2026, 6, 17); // a Wednesday

    test('month spans the full 6-week grid from a Monday', () {
      final range = visibleRangeFor(CalendarViewMode.month, selected);
      expect(range.start, startOfMonthGrid(selected));
      expect(range.start.weekday, DateTime.monday);
      expect(range.duration.inDays, 42);
    });

    test('week spans the Monday-started 7-day window', () {
      final range = visibleRangeFor(CalendarViewMode.week, selected);
      expect(range.start, startOfWeek(selected));
      expect(range.start.weekday, DateTime.monday);
      expect(range.duration.inDays, 7);
    });

    test('day spans the single selected day', () {
      final range = visibleRangeFor(CalendarViewMode.day, selected);
      expect(range.start, dayKey(selected));
      expect(range.duration.inDays, 1);
    });

    test('agenda spans the next 30 days from the selected day', () {
      final range = visibleRangeFor(CalendarViewMode.agenda, selected);
      expect(range.start, dayKey(selected));
      expect(range.duration.inDays, 30);
    });

    // Calendar arithmetic, not elapsed time: in a zone with daylight saving a
    // range that crosses the change must still end on a midnight. October
    // 2026 holds the EU (Oct 25) and US (Nov 1) fall-back days; March 2026
    // holds the EU spring-forward (Mar 29).
    group('across a daylight-saving change', () {
      final october = DateTime(2026, 10, 14);
      final march = DateTime(2026, 3, 18);

      // Only a zone with a change between [from] and [to] can catch elapsed
      // day arithmetic; the assertions hold in every zone.
      void needsDstBetween(DateTime from, DateTime to) {
        if (from.timeZoneOffset == to.timeZoneOffset) {
          markTestSkipped('needs a DST zone, e.g. TZ=Europe/Berlin');
        }
      }

      test('month ends at midnight 42 grid days on', () {
        needsDstBetween(DateTime(2026, 9, 28), DateTime(2026, 11, 9));
        final range = visibleRangeFor(CalendarViewMode.month, october);
        expect(range.start, DateTime(2026, 9, 28));
        expect(range.end, DateTime(2026, 11, 9));
      });

      test('week ends at midnight on the next Monday', () {
        needsDstBetween(DateTime(2026, 10, 19), DateTime(2026, 10, 26));
        final range = visibleRangeFor(
          CalendarViewMode.week,
          DateTime(2026, 10, 21),
        );
        expect(range.start, DateTime(2026, 10, 19));
        expect(range.end, DateTime(2026, 10, 26));
      });

      test('day ends at the next midnight', () {
        needsDstBetween(DateTime(2026, 10, 25), DateTime(2026, 10, 26));
        final range = visibleRangeFor(
          CalendarViewMode.day,
          DateTime(2026, 10, 25),
        );
        expect(range.end, DateTime(2026, 10, 26));
      });

      test('agenda ends at midnight 30 days on', () {
        needsDstBetween(DateTime(2026, 3, 18), DateTime(2026, 4, 17));
        final range = visibleRangeFor(CalendarViewMode.agenda, march);
        expect(range.end, DateTime(2026, 4, 17));
      });
    });
  });
}
