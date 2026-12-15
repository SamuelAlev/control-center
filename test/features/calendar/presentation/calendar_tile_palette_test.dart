import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/calendar/presentation/widgets/calendar_tile_palette.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  final tokens = DesignSystemTokens.light();
  const pastelTeal = Color(0xFFA8DDE3);

  CalendarTilePalette palette(
    CalendarTileState state, {
    bool active = false,
    bool past = false,
    Color color = pastelTeal,
  }) => CalendarTilePalette(
    tokens: tokens,
    calendarColor: color,
    state: state,
    active: active,
    past: past,
  );

  test('a declined invitation is dashed and struck, never a solid block', () {
    final p = palette(CalendarTileState.declined);
    expect(p.dash, pastelTeal);
    expect(p.struck, isTrue);
    expect(p.fill, tokens.bgPrimary);
  });

  test('every resting fill is opaque, so a stacked tile covers the one under '
      'it', () {
    for (final state in CalendarTileState.values) {
      expect(palette(state).fill.a, 1, reason: '$state');
    }
  });

  test('the open unanswered invitation is tinted inside its dashes', () {
    final p = palette(CalendarTileState.unanswered, active: true);
    expect(p.dash, pastelTeal);
    expect(p.fill, isNot(tokens.bgPrimary));
    expect(p.fill, palette(CalendarTileState.confirmed).fill);
  });

  test(
    'the open answered event is a solid darker block with readable text',
    () {
      for (final color in const [
        pastelTeal,
        Color(0xFFFFE08A),
        Color(0xFF1A73E8),
        Color(0xFF0B3D2E),
        Color(0xFF9E9E9E),
      ]) {
        for (final state in [
          CalendarTileState.confirmed,
          CalendarTileState.declined,
          CalendarTileState.tentative,
        ]) {
          final p = palette(state, active: true, color: color);
          expect(p.dash, isNull);
          expect(p.fill.a, 1);
          expect(
            _contrast(p.fill, p.title),
            greaterThan(4.5),
            reason: '$color $state',
          );
        }
        expect(
          CalendarTilePalette.strongOf(color).computeLuminance(),
          lessThanOrEqualTo(
            color.computeLuminance() > 0.2 ? color.computeLuminance() : 1,
          ),
        );
      }
      expect(palette(CalendarTileState.declined, active: true).struck, isTrue);
    },
  );

  test('a past tile keeps its treatment at half strength', () {
    final p = palette(CalendarTileState.declined, past: true);
    expect(p.dash!.a, closeTo(0.5, 0.01));
    expect(p.struck, isTrue);
  });
}
