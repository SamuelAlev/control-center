import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// What an event is to the person looking at the calendar, which decides how
/// its tile is drawn.
enum CalendarTileState {
  /// On the calendar: accepted, or the user's own event.
  confirmed,

  /// An invitation the user has not answered.
  unanswered,

  /// An invitation the user answered "no" to.
  declined,

  /// Tentative for everyone (the organizer's status).
  tentative,

  /// Cancelled by the organizer.
  cancelled,
}

/// The colors of one event tile.
///
/// The state drives the treatment so the calendar reports real state rather
/// than painting every block the same: a soft fill in the calendar's color
/// when confirmed, a dashed outline for an unanswered invitation, the same
/// outline struck through for a declined one, a thin outline when tentative,
/// a neutral strikethrough when cancelled.
///
/// The open ("active") event is stronger: an unanswered invitation gets the
/// soft fill inside its dashes, and anything already answered becomes a solid
/// block in a darker shade of the calendar's color ([strongOf]).
class CalendarTilePalette {
  /// Resolves the palette for [state] in [calendarColor].
  factory CalendarTilePalette({
    required DesignSystemTokens tokens,
    required Color calendarColor,
    required CalendarTileState state,
    required bool active,
    required bool past,
  }) {
    final t = tokens;
    final c = calendarColor;
    Color wash(double alpha) =>
        Color.alphaBlend(c.withValues(alpha: alpha), t.bgPrimary);
    const none = Color(0x00000000);

    CalendarTilePalette raw;
    if (state == CalendarTileState.cancelled) {
      raw = CalendarTilePalette._(
        fill: active ? t.bgSecondaryHover : t.bgSecondary,
        hoverFill: t.bgSecondaryHover,
        accentBar: t.borderSecondary,
        title: t.textTertiary,
        time: t.textTertiary,
        struck: true,
      );
    } else if (active && state != CalendarTileState.unanswered) {
      // Answered and open: one solid block with white text.
      final strong = strongOf(c);
      const on = Color(0xFFFFFFFF);
      raw = CalendarTilePalette._(
        fill: strong,
        hoverFill: strong,
        accentBar: strong,
        title: on,
        time: on,
        struck: state == CalendarTileState.declined,
      );
    } else {
      // Fills are the page color or a tint blended over it, never
      // transparent: a tile laid over an earlier overlapping event must cover
      // what is under it, and a tint must read the same over the hour lines.
      final ink = Color.alphaBlend(c.withValues(alpha: 0.75), t.textSecondary);
      raw = switch (state) {
        CalendarTileState.unanswered => CalendarTilePalette._(
          fill: active ? wash(0.16) : t.bgPrimary,
          hoverFill: wash(active ? 0.24 : 0.10),
          // The dashed outline carries the calendar color instead.
          accentBar: none,
          title: active ? ink : t.textSecondary,
          time: active ? ink : t.textSecondary,
          dash: c,
        ),
        // Dashed like a pending invitation, but struck through and in the
        // calendar's color, so "no" never reads as a block of busy time.
        CalendarTileState.declined => CalendarTilePalette._(
          fill: t.bgPrimary,
          hoverFill: wash(0.10),
          accentBar: none,
          title: ink,
          time: ink,
          dash: c,
          struck: true,
        ),
        CalendarTileState.tentative => CalendarTilePalette._(
          fill: t.bgPrimary,
          hoverFill: wash(0.10),
          accentBar: c,
          title: t.textSecondary,
          time: t.textSecondary,
          outline: c.withValues(alpha: 0.6),
        ),
        _ => CalendarTilePalette._(
          fill: wash(0.16),
          hoverFill: wash(0.30),
          accentBar: c,
          title: t.textPrimary,
          time: t.textSecondary,
        ),
      };
    }
    return past ? raw._dimmed() : raw;
  }

  const CalendarTilePalette._({
    required this.fill,
    required this.hoverFill,
    required this.accentBar,
    required this.title,
    required this.time,
    this.outline,
    this.dash,
    this.struck = false,
  });

  /// The resting fill.
  final Color fill;

  /// The fill under the pointer.
  final Color hoverFill;

  /// The bar on the leading edge.
  final Color accentBar;

  /// The title color.
  final Color title;

  /// The time label color.
  final Color time;

  /// A solid outline, or null.
  final Color? outline;

  /// A dashed outline, or null.
  final Color? dash;

  /// Whether the title is struck through.
  final bool struck;

  /// A darker, fuller shade of [color] for a solid block: the same hue,
  /// darkened until white text reads on it (4.5:1), so a pastel calendar
  /// color and a saturated one both come out as a strong fill. Hues differ in
  /// brightness at the same lightness (a teal needs to go darker than a
  /// blue), which is why this is measured and not a fixed lightness.
  static Color strongOf(Color color) {
    final hsl = HSLColor.fromColor(color.withValues(alpha: 1));
    // A grey calendar stays grey; a faint tint is filled out.
    final base = hsl.withSaturation(
      hsl.saturation < 0.08 ? hsl.saturation : hsl.saturation.clamp(0.5, 1),
    );
    var lightness = hsl.lightness.clamp(0.0, 0.46);
    var strong = base.withLightness(lightness).toColor();
    while (lightness > 0.1 && _contrastWithWhite(strong) < 4.5) {
      lightness -= 0.02;
      strong = base.withLightness(lightness).toColor();
    }
    return strong;
  }

  static double _contrastWithWhite(Color color) =>
      1.05 / (color.computeLuminance() + 0.05);

  // Past tiles used to be wrapped in Opacity(0.5), which saveLayers every
  // event on every frame the calendar paints. The same 50% folded into the
  // tile's own colors keeps the dim and lets the grid scroll without an
  // offscreen buffer per event.
  CalendarTilePalette _dimmed() {
    Color dim(Color color) =>
        color.withValues(alpha: (color.a * 0.5).clamp(0.0, 1.0));
    return CalendarTilePalette._(
      fill: dim(fill),
      hoverFill: dim(hoverFill),
      accentBar: dim(accentBar),
      title: dim(title),
      time: dim(time),
      outline: outline == null ? null : dim(outline!),
      dash: dash == null ? null : dim(dash!),
      struck: struck,
    );
  }
}
