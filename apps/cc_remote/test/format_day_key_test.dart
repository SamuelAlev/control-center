import 'package:cc_remote/format.dart';
import 'package:flutter_test/flutter_test.dart';

// The DST cases only bite in a zone with daylight saving time: run this file
// under one, e.g. `TZ=Europe/London fvm flutter test test/format_day_key_test.dart`.
// In the GMT → BST change, local midnight moves from 00:00 UTC to 23:00 UTC
// the day before, which used to fold the Sunday and Monday around the change
// onto one day. In a zone without DST those cases skip instead of passing.

/// Skips the running test unless the local zone changes its offset between
/// [before] and [after]; returns whether it did.
bool _skipWithoutDstChange(DateTime before, DateTime after) {
  if (before.timeZoneOffset == after.timeZoneOffset) {
    markTestSkipped('needs a DST zone, e.g. TZ=Europe/London');
    return true;
  }
  return false;
}

void main() {
  test('every day of the year has its own key, shared by all its hours', () {
    // Meaningful in any zone; in a DST zone it also crosses both changes.
    for (var d = 1; d <= 366; d++) {
      final noon = DateTime(2026, 1, d, 12);
      expect(
        sameDay(noon, DateTime(2026, 1, d + 1, 12)),
        isFalse,
        reason: '$noon vs the next day',
      );
      expect(sameDay(noon, DateTime(2026, 1, d, 6)), isTrue, reason: '$noon');
      expect(sameDay(noon, DateTime(2026, 1, d, 20)), isTrue, reason: '$noon');
    }
  });

  test('days around the spring DST change stay distinct', () {
    // 2026-03-29 is the last Sunday of March: Europe/London enters BST.
    final saturday = DateTime(2026, 3, 28, 12);
    final sunday = DateTime(2026, 3, 29, 12);
    final monday = DateTime(2026, 3, 30, 12);
    if (_skipWithoutDstChange(saturday, monday)) {
      return;
    }
    expect(sameDay(saturday, sunday), isFalse);
    expect(sameDay(sunday, monday), isFalse);
    expect(sameDay(sunday, DateTime(2026, 3, 29, 23, 30)), isTrue);
  });

  test('days around the autumn DST change stay distinct', () {
    // 2026-10-25 is the last Sunday of October: Europe/London leaves BST.
    final saturday = DateTime(2026, 10, 24, 12);
    final sunday = DateTime(2026, 10, 25, 12);
    final monday = DateTime(2026, 10, 26, 12);
    if (_skipWithoutDstChange(saturday, monday)) {
      return;
    }
    expect(sameDay(saturday, sunday), isFalse);
    expect(sameDay(sunday, monday), isFalse);
    expect(sameDay(monday, DateTime(2026, 10, 26, 0, 30)), isTrue);
  });
}
