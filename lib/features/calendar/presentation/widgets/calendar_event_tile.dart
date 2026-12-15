import 'package:cc_domain/features/calendar/domain/entities/calendar_event.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/calendar/presentation/providers/calendar_ui_providers.dart'
    show calendarKey;
import 'package:control_center/features/calendar/presentation/widgets/calendar_tile_body.dart';
import 'package:control_center/features/calendar/presentation/widgets/calendar_tile_palette.dart';
import 'package:control_center/features/calendar/presentation/widgets/calendar_tile_parts.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:kalender/kalender.dart' as k;

/// One event on the month / week / day grid, drawn by its state (see
/// [CalendarTilePalette]). Past events are dimmed; the open one is stronger.
class CalendarEventTile extends StatelessWidget {
  /// Creates a [CalendarEventTile].
  const CalendarEventTile({
    super.key,
    required this.event,
    required this.now,
    required this.calendarColors,
    required this.dense,
    this.tileRange,
    this.lifted = false,
    this.active = false,
  });

  /// The event, or null for a bare span.
  final CalendarEvent? event;

  /// The reference "now": tiles that ended before it are dimmed.
  final DateTime now;

  /// Per-calendar accent colors, keyed by [calendarKey].
  final Map<String, Color> calendarColors;

  /// One line (month cells, the all-day strip) instead of title and times.
  final bool dense;

  /// The part of the event this bar covers on the page, for dense bars.
  final k.KalenderDateTimeRange? tileRange;

  /// Whether the tile is being dragged or drawn, so it floats over the grid.
  final bool lifted;

  /// Whether this is the open event (its detail is showing).
  final bool active;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final domain = event;
    final isPast = domain != null && domain.endTime.toLocal().isBefore(now);
    final status = domain?.status ?? CalendarEventStatus.confirmed;
    final CalendarTileState state;
    if (status == CalendarEventStatus.cancelled) {
      state = CalendarTileState.cancelled;
    } else if (domain?.isUnansweredInvitation ?? false) {
      state = CalendarTileState.unanswered;
    } else if (domain?.isDeclinedInvitation ?? false) {
      // It stays on the grid (the meeting still happens), drawn as what it
      // is: not attended.
      state = CalendarTileState.declined;
    } else if (status == CalendarEventStatus.tentative) {
      state = CalendarTileState.tentative;
    } else {
      state = CalendarTileState.confirmed;
    }
    final palette = CalendarTilePalette(
      tokens: t,
      calendarColor:
          (domain == null
              ? null
              : calendarColors[calendarKey(
                  domain.accountId,
                  domain.calendarId,
                )]) ??
          t.accent,
      state: state,
      active: active,
      past: isPast,
    );
    final titleColor = palette.title;
    final struck = palette.struck;
    final outline = palette.outline;
    final dash = palette.dash;

    final title = Text(
      domain?.title ?? '',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 11,
        height: 1.2,
        fontWeight: FontWeight.w500,
        color: titleColor,
        decoration: struck ? TextDecoration.lineThrough : null,
        decorationColor: titleColor,
      ),
    );

    // Dense (month / all-day header) tiles only have room for a compact start
    // time; the timed body tiles show the full start–end range (24h), matching
    // the timeline they sit on.
    final localStart = (domain == null || domain.isAllDay)
        ? null
        : domain.startTime.toLocal();
    // A dense tile is one bar across every day of the event that falls in view,
    // clipped at the edges of the page. When the event began before this page,
    // that bar starts on a day the event did not — so its start time would read
    // as "midnight on Monday" for something that started the previous Thursday.
    // The bar carries no time at all in that case; the page it starts on shows
    // it. (Nothing to suppress for the timed body: an event there is on its own
    // day by definition.)
    final range = tileRange;
    final continues =
        dense &&
        localStart != null &&
        range != null &&
        localStart.isBefore(range.start);
    final startLabel = (localStart == null || continues)
        ? null
        : DateFormat.Hm().format(localStart);
    final rangeLabel = localStart == null
        ? null
        : '$startLabel–${DateFormat.Hm().format(domain!.endTime.toLocal())}';

    final Widget content = dense
        // Short events give the tile less height than its content needs;
        // OverflowBox lets the content lay out at its natural size (no
        // RenderFlex overflow) while the parent Container clips the excess.
        ? ClipRect(
            child: OverflowBox(
              alignment: AlignmentDirectional.topStart,
              minHeight: 0,
              maxHeight: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                child: Row(
                  children: [
                    if (startLabel != null) ...[
                      Text(
                        startLabel,
                        style: TextStyle(fontSize: 11, color: palette.time),
                      ),
                      const SizedBox(width: 4),
                    ],
                    Expanded(child: title),
                  ],
                ),
              ),
            ),
          )
        : CalendarTimedTileBody(
            title: domain?.title ?? '',
            timeLabel: rangeLabel,
            titleColor: titleColor,
            timeColor: palette.time,
            strikethrough: struck,
          );

    Widget box = CalendarHoverFillBox(
      fill: palette.fill,
      hoverFill: palette.hoverFill,
      border: outline == null ? null : Border.all(color: outline, width: 1),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(width: 2.5, color: palette.accentBar),
          Expanded(child: content),
        ],
      ),
    );

    if (dash != null) {
      // BoxDecoration has no dashed border, so paint one over the (transparent)
      // box. Drawn as a foreground painter so it sits above the clipped content.
      box = CustomPaint(
        foregroundPainter: CalendarDashedRRectPainter(
          color: dash,
          radius: AppRadii.sm,
        ),
        child: box,
      );
    }

    // Outer inset (was the Container's margin) so the dashed painter aligns with
    // the box's rounded rect. The horizontal half-gap also opens a visible seam
    // between adjacent side-by-side columns so overlapping events read as
    // distinct tiles rather than one block.
    // The inset is painted in the page color, so a tile laid over an earlier
    // overlapping event is cut out of it by a thin seam.
    final tile = DecoratedBox(
      decoration: BoxDecoration(
        color: t.bgPrimary,
        borderRadius: AppRadii.brSm,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 1.5, vertical: 1),
        child: box,
      ),
    );

    if (!lifted) {
      return tile;
    }
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: AppRadii.brSm,
        boxShadow: CcElevation.raised,
      ),
      child: tile,
    );
  }
}
