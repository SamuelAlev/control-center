import 'dart:math' as math;

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/calendar/presentation/widgets/calendar_tile_parts.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The week/day header band: the day labels and the all-day strip.
///
/// It takes [restingHeight] from the layout and paints at [height], so a busy
/// strip hangs over the timed grid instead of pushing it down. The one place
/// that cannot work is the start of the day: scrolled to the top, the grid has
/// nowhere further to go, and whatever the band hangs over would be out of
/// reach for good (at 00:16 that is the now line itself). So the band takes the
/// part of the overhang the grid has not been scrolled past yet from the
/// layout too — at the top of the day the grid starts under the band, and
/// slides beneath it as it scrolls.
class CalendarAllDayBand extends StatelessWidget {
  /// Creates a [CalendarAllDayBand].
  const CalendarAllDayBand({
    super.key,
    required this.height,
    required this.restingHeight,
    required this.bodyOffset,
    required this.child,
  });

  /// More than the band ever hangs over the grid: scroll offsets past this
  /// all read the same to it, so they are tracked as this one value and a
  /// scroll further down the day rebuilds nothing.
  static const double trackedExtent = 160;

  /// The value to keep in [bodyOffset] for a timed body scrolled to [pixels].
  static double trackedOffset(double pixels) =>
      clampDouble(pixels, 0, trackedExtent);

  /// The height the band paints at.
  final double height;

  /// The height the band takes from the layout once the grid has been scrolled
  /// out from under it.
  final double restingHeight;

  /// How far the timed body is scrolled from the start of the day (see
  /// [trackedOffset]).
  final ValueListenable<double> bodyOffset;

  /// The header content.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final reducedMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: height, end: height),
      duration: reducedMotion
          ? Duration.zero
          : const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      builder: (context, height, child) => ValueListenableBuilder<double>(
        valueListenable: bodyOffset,
        builder: (context, offset, child) {
          // The reservation rides the animation while the band is still
          // shorter than it — a strip appearing in a week that had none slides
          // the grid down with it instead of opening a blank gap under the
          // band first.
          final resting = math.min(height, restingHeight);
          final reserved = math.max(resting, height - math.max(offset, 0));
          return CalendarFloatingBand(
            reservedHeight: reserved,
            child: DecoratedBox(
              decoration: BoxDecoration(
                // Opaque, because the grid runs underneath it: a translucent
                // band would put hour lines through the event titles.
                color: t.bgPrimary,
                border: Border(bottom: BorderSide(color: t.borderSecondary)),
                // Lifted only while it is actually hanging over the grid.
                // Flush in the layout, a shadow would be a shadow on nothing.
                boxShadow: height > reserved + 0.5 ? CcElevation.raised : null,
              ),
              child: CalendarClippedBand(
                height: height,
                alignment: Alignment.topCenter,
                child: child!,
              ),
            ),
          );
        },
        child: child,
      ),
      child: child,
    );
  }
}
