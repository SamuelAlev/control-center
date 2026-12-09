import 'package:cc_data/src/wire_dates.dart';
import 'package:test/test.dart';

void main() {
  final epoch = DateTime.fromMillisecondsSinceEpoch(0);
  const iso = '2026-07-25T11:30:00.000Z';

  test('wireDateOrEpoch: a date, the epoch when absent, a throw when bad', () {
    expect(wireDateOrEpoch(iso), DateTime.parse(iso));
    expect(wireDateOrEpoch(null), epoch);
    expect(wireDateOrEpoch(42), epoch);
    expect(() => wireDateOrEpoch('not a date'), throwsFormatException);
  });

  test('wireDateOrNull: a date, null when absent, a throw when bad', () {
    expect(wireDateOrNull(iso), DateTime.parse(iso));
    expect(wireDateOrNull(null), isNull);
    expect(wireDateOrNull(42), isNull);
    expect(() => wireDateOrNull('not a date'), throwsFormatException);
  });

  test('tryWireDate: a date, otherwise null', () {
    expect(tryWireDate(iso), DateTime.parse(iso));
    expect(tryWireDate(null), isNull);
    expect(tryWireDate(42), isNull);
    expect(tryWireDate('not a date'), isNull);
  });
}
