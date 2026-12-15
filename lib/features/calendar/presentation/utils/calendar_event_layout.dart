import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:kalender/kalender.dart' as k;

/// Overlapping events from real time ranges (not inflated rendered heights):
/// side by side when they start together, the later one laid over the earlier
/// one when it starts further down. Tiles paint in start order, so the later
/// event is always on top.
///
/// kalender `overlap` stacks titles unreadable; `sideBySide` inflates to
/// `minimumTileHeight` before grouping (false conflicts) and when sizing
/// (overruns next event). Group on true ranges; grow short tiles toward
/// `minimumTileHeight` only into empty space.
class CalendarEventLayoutStrategy extends k.EventLayoutStrategy {
  /// Creates a [CalendarEventLayoutStrategy].
  const CalendarEventLayoutStrategy();

  /// How far apart, in rendered height, two overlapping events must start for
  /// the later one to be laid over the earlier one instead of beside it:
  /// room for the earlier tile's title and time.
  static const double stackThreshold = 30;

  /// How far a stacked tile steps in from the one under it.
  static const double stackIndent = 8;

  @override
  k.EventLayoutDelegate createDelegate({
    required Iterable<k.KalenderEvent> events,
    required k.FloatingDateTime date,
    required k.KalenderTimeRange timeOfDayRange,
    required double heightPerMinute,
    required double? minimumTileHeight,
    required k.EventLayoutDelegateCache? cache,
    required k.Location? location,
  }) {
    return _CalendarEventLayoutDelegate(
      events: events,
      date: date,
      timeOfDayRange: timeOfDayRange,
      heightPerMinute: heightPerMinute,
      minimumTileHeight: minimumTileHeight,
      layoutCache: cache ?? k.EventLayoutDelegateCache(),
      location: location,
    );
  }

  @override
  bool operator ==(Object other) => other.runtimeType == runtimeType;

  @override
  int get hashCode => (CalendarEventLayoutStrategy).hashCode;
}

class _CalendarEventLayoutDelegate extends k.EventLayoutDelegate {
  _CalendarEventLayoutDelegate({
    required super.events,
    required super.date,
    required super.timeOfDayRange,
    required super.heightPerMinute,
    required super.minimumTileHeight,
    required super.layoutCache,
    required super.location,
  });

  /// Earliest first, longer first on ties — a stable order so the leftmost
  /// column holds the earliest (and, on a tie, the longest) event.
  @override
  List<k.KalenderEvent> sortEvents(Iterable<k.KalenderEvent> events) {
    return events.toList()..sort((a, b) {
      final byStart = a.start.compareTo(b.start);
      return byStart != 0 ? byStart : b.duration.compareTo(a.duration);
    });
  }

  @override
  List<k.VerticalLayoutData> sortVerticalLayoutData(
    List<k.VerticalLayoutData> layoutData,
  ) => layoutData;

  /// Vertical extents from the events' real durations, ignoring
  /// `minimumTileHeight`. Used to detect genuine time conflicts and as the basis
  /// for the rendered extents (which only grow short tiles into empty space).
  List<k.VerticalLayoutData> _realVerticalData() {
    final dayStart = timeOfDayRange.start.toFloatingDateTime(date);
    return [
      for (var i = 0; i < events.length; i++)
        () {
          final event = events.elementAt(i);
          // The event's start on [date] (clipped to the day for one that began
          // earlier), measured from the top of the visible day.
          final start =
              event
                  .floatingRange(location: location)
                  .rangeOnDate(date)
                  ?.start ??
              date.startOfDay;
          final top =
              start.difference(dayStart).inSeconds * heightPerMinute / 60;
          final height = event.duration.inSeconds * heightPerMinute / 60;
          return k.VerticalLayoutData(id: i, top: top, bottom: top + height);
        }(),
    ];
  }

  @override
  void performLayout(Size size) {
    final real = _realVerticalData();

    // The top of the nearest event that starts at or after each event ends —
    // the point past which growing a short tile would run it into its
    // neighbour (which then paints on top, hiding the spill underneath). The
    // legibility floor is capped here so a tile never overlaps the next event.
    final nextStart = <int, double>{};
    for (final a in real) {
      var cap = double.infinity;
      for (final b in real) {
        if (b.id != a.id && b.top >= a.bottom && b.top < cap) {
          cap = b.top;
        }
      }
      nextStart[a.id] = cap;
    }

    final floor = minimumTileHeight ?? 0;

    // Rendered extents: the real duration, grown toward [floor] for short tiles
    // but never past the next event's start. A 15-minute event (≥ floor) renders
    // at its exact height; a shorter, isolated one fills up to the floor.
    final render = <int, k.VerticalLayoutData>{
      for (final datum in real)
        datum.id: k.VerticalLayoutData(
          id: datum.id,
          top: datum.top,
          bottom: math.max(
            datum.bottom,
            math.min(datum.top + floor, nextStart[datum.id]!),
          ),
        ),
    };

    // Group by genuine time overlap (real ranges, no minimum-height inflation).
    final groups = groupVerticalLayoutData(real);

    for (final group in groups) {
      // Order members top-to-bottom (taller first on ties) so columns fill from
      // the left in a stable, readable order. Mirrors kalender's side-by-side
      // delegate — we run it on the real ranges, not the inflated ones.
      final members = group.verticalLayoutData
        ..sort(
          (a, b) => a.top.compareTo(b.top) == 0
              ? b.bottom.compareTo(a.bottom)
              : a.top.compareTo(b.top),
        );

      // Two overlapping events share the width only when they start close
      // together, where one would otherwise cover the other's title. An event
      // that starts further down is laid over the earlier one instead: both
      // keep (almost) the full width, the earlier one keeps its title, and the
      // later one covers only its tail.
      final placedClusters =
          <({List<k.VerticalLayoutData> members, int depth})>[];
      for (final cluster in _startClusters(members)) {
        // One step in for each layer of earlier events this one is laid over.
        var depth = 0;
        for (final earlier in placedClusters) {
          if (earlier.members.any((e) => cluster.any(e.overlaps))) {
            depth = math.max(depth, earlier.depth + 1);
          }
        }
        placedClusters.add((members: cluster, depth: depth));
        _layoutColumns(
          cluster,
          render,
          left: math.min(
            depth * CalendarEventLayoutStrategy.stackIndent,
            size.width * _maxStackIndentFraction,
          ),
          right: size.width,
        );
      }
    }
  }

  static const double _maxStackIndentFraction = 0.4;

  /// [members] (sorted top-to-bottom) split into runs that share the width:
  /// an event joins a run when it overlaps one of its members and starts
  /// within [CalendarEventLayoutStrategy.stackThreshold] of it.
  static List<List<k.VerticalLayoutData>> _startClusters(
    List<k.VerticalLayoutData> members,
  ) {
    final clusters = <List<k.VerticalLayoutData>>[];
    for (final member in members) {
      List<k.VerticalLayoutData>? home;
      for (final cluster in clusters.reversed) {
        if (cluster.any(
          (e) =>
              e.overlaps(member) &&
              member.top - e.top < CalendarEventLayoutStrategy.stackThreshold,
        )) {
          home = cluster;
          break;
        }
      }
      if (home == null) {
        clusters.add([member]);
      } else {
        home.add(member);
      }
    }
    return clusters;
  }

  /// Lays [members] out in side-by-side columns between [left] and [right].
  void _layoutColumns(
    List<k.VerticalLayoutData> members,
    Map<int, k.VerticalLayoutData> render, {
    required double left,
    required double right,
  }) {
    // Column count = the most events that are ever live at the same instant
    // (the longest chain of mutual overlaps). A lone event is a chain of one
    // and so spans the full width.
    final columns = _longestChain(members);
    final columnWidth = (right - left) / columns;

    // x-offset and width of each tile already placed, so a later tile can butt
    // against its nearest left neighbour's right edge.
    final placed = <int, ({double x, double width})>{};

    for (var i = 0; i < members.length; i++) {
      final member = members[i];

      // Earlier-placed tiles that overlap this one sit to its left: start just
      // past the nearest one's right edge, or — if none — at the column its
      // count of left-overlaps implies.
      final leftOverlaps = members
          .take(i)
          .where((e) => e.overlaps(member))
          .toList();
      final lastLeft = leftOverlaps.isEmpty ? null : leftOverlaps.last;
      final xOffset = lastLeft == null
          ? left + columnWidth * leftOverlaps.length
          : placed[lastLeft.id]!.x + placed[lastLeft.id]!.width;

      // A tile with no later-sorted overlap to its right stretches to fill the
      // remaining width; otherwise it keeps a single column's width.
      final hasRightOverlap = members
          .skip(i + 1)
          .any((e) => e.overlaps(member));
      final width = hasRightOverlap ? columnWidth : right - xOffset;

      final datum = render[member.id]!;
      // kalender builds a CustomMultiChildLayout child only for the
      // on-screen (visible-index) events, yet passes *every* event to this
      // delegate so overlap math stays correct when a partner is culled.
      // Lay out / position a child only when it was actually built; the
      // x-offset + width bookkeeping below still runs for every event so
      // on-screen tiles stay aligned with off-screen overlapping partners.
      // Mirrors kalender's own SideBySideLayoutDelegate.
      if (hasChild(datum.id)) {
        layoutChild(
          datum.id,
          BoxConstraints.tightFor(width: width, height: datum.height),
        );
        positionChild(datum.id, Offset(xOffset, datum.top));
      }
      placed[member.id] = (x: xOffset, width: width);
    }
  }

  /// The length of the longest chain of overlapping entries in [data] — a
  /// depth-first search over the overlap graph, memoised per start entry.
  ///
  /// kalender's `EventLayoutDelegate.findLongestChain`, which it deprecated
  /// (its own side-by-side layout counts columns differently now); kept here so
  /// the column count this layout produces doesn't change.
  static int _longestChain(List<k.VerticalLayoutData> data) {
    if (data.isEmpty) {
      return 0;
    }
    final memo = <int, int>{};

    int depthFirstSearch(int current, Set<int> visited) {
      final known = memo[current];
      if (known != null) {
        return known;
      }
      var longest = 1;
      for (var i = 0; i < data.length; i++) {
        if (i != current &&
            !visited.contains(i) &&
            data[current].overlaps(data[i])) {
          longest = math.max(longest, 1 + depthFirstSearch(i, {...visited, i}));
        }
      }
      memo[current] = longest;
      return longest;
    }

    var longest = 1;
    for (var i = 0; i < data.length; i++) {
      longest = math.max(longest, depthFirstSearch(i, {i}));
    }
    return longest;
  }
}
