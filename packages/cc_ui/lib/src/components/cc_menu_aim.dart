part of 'cc_menu.dart';

/// The safety triangle of a cascading menu.
///
/// A flyout hangs beside its parent row, so the shortest path from that row to
/// a child lower in the flyout is a diagonal across the parent's siblings.
/// Taken literally, each sibling crossed would close the flyout, or swap it
/// for its own, before the pointer arrives.
///
/// The triangle runs from where the pointer just was to the two corners of the
/// flyout's near edge. A pointer inside it is travelling toward the flyout, so
/// the row under it is held back; one outside it has turned elsewhere and the
/// row takes over at once. The apex follows the pointer, so the triangle is
/// rebuilt on every movement and a change of direction is seen as it happens.
///
/// Travelling is not the only reason to be inside the triangle: the sibling
/// may be the destination. A pointer that rests there for [dwell] gets that
/// row, so nothing the menu did before is lost, only delayed by a beat.
class _SubmenuAim {
  /// How long a pointer rests on a sibling, inside the triangle, before the
  /// sibling takes over.
  static const Duration dwell = Duration(milliseconds: 300);

  /// The apex is the newest earlier sample at least this far from the pointer.
  /// Two adjacent samples can be a pixel apart, where the direction between
  /// them is rounding noise.
  static const double _minTravel = 4;

  /// How far the triangle's base extends past the flyout's corners, so a path
  /// aimed at the first or last child is not lost to a pixel of wobble.
  static const double _slop = 8;

  static const int _trailLength = 8;

  final List<Offset> _trail = <Offset>[];
  Timer? _timer;
  VoidCallback? _pending;
  Rect? Function()? _target;

  /// Records a pointer position (global coordinates) over the column whose
  /// rows may be held, and re-decides a held row against it.
  void track(Offset position) {
    if (_record(position) && _pending != null) {
      _decide();
    }
  }

  /// Records a pointer position over the flyout itself: the pointer has
  /// arrived, so the held row is dropped. Any part of the flyout counts, since
  /// a disabled child, a heading or a divider reports no row hover.
  void arrive(Offset position) {
    _record(position);
    cancel();
  }

  bool _record(Offset position) {
    if (_trail.isNotEmpty && _trail.last == position) {
      return false;
    }
    _trail.add(position);
    if (_trail.length > _trailLength) {
      _trail.removeAt(0);
    }
    return true;
  }

  /// Runs [commit] (the hover of a row beside an open flyout) once the pointer
  /// is not travelling toward the flyout: now, on the movement that leaves the
  /// triangle, or after [dwell] at rest inside it.
  ///
  /// [target] reads the flyout's current global rect, or null while it has
  /// none. It is read again on each movement, because where a flyout lands
  /// (which side, clamped how) is only known from its layout.
  void hold({required Rect? Function() target, required VoidCallback commit}) {
    _pending = commit;
    _target = target;
    _decide();
  }

  /// Drops the held row without running it.
  void cancel() {
    _timer?.cancel();
    _timer = null;
    _pending = null;
    _target = null;
  }

  void dispose() => cancel();

  void _decide() {
    final rect = _target?.call();
    if (rect != null && _isAimingAt(rect)) {
      _timer?.cancel();
      _timer = Timer(dwell, _commit);
      return;
    }
    _commit();
  }

  void _commit() {
    final commit = _pending;
    cancel();
    commit?.call();
  }

  bool _isAimingAt(Rect flyout) {
    if (_trail.length < 2) {
      return false;
    }
    final pointer = _trail.last;
    var apex = _trail.first;
    for (var i = _trail.length - 2; i >= 0; i--) {
      if ((_trail[i] - pointer).distance >= _minTravel) {
        apex = _trail[i];
        break;
      }
    }
    // The near edge comes from the real rects: a flyout opens toward the end
    // side, but flips to the start side when it would overflow.
    final double edge;
    if (pointer.dx <= flyout.left) {
      edge = flyout.left;
    } else if (pointer.dx >= flyout.right) {
      edge = flyout.right;
    } else {
      return false;
    }
    return _inTriangle(
      pointer,
      apex,
      Offset(edge, flyout.top - _slop),
      Offset(edge, flyout.bottom + _slop),
    );
  }

  static double _cross(Offset o, Offset a, Offset b) =>
      (a.dx - o.dx) * (b.dy - o.dy) - (a.dy - o.dy) * (b.dx - o.dx);

  /// Whether [p] is strictly inside triangle [a]-[b]-[c]. A pointer that has
  /// not left the apex, or slides along an edge, is not travelling inward.
  static bool _inTriangle(Offset p, Offset a, Offset b, Offset c) {
    final d1 = _cross(a, b, p);
    final d2 = _cross(b, c, p);
    final d3 = _cross(c, a, p);
    return (d1 > 0 && d2 > 0 && d3 > 0) || (d1 < 0 && d2 < 0 && d3 < 0);
  }
}

/// Global rect of the render box behind [key], or null before its layout.
Rect? _globalRectOf(GlobalKey key) {
  final box = key.currentContext?.findRenderObject();
  if (box is! RenderBox || !box.hasSize) {
    return null;
  }
  return box.localToGlobal(Offset.zero) & box.size;
}
