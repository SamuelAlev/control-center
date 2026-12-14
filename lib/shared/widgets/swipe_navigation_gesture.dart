import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Keeps a two-finger swipe over [child] from stepping through history.
///
/// For surfaces that use horizontal trackpad movement themselves without
/// being a [Scrollable]: pannable canvases, a diff's code column, a terminal,
/// a guest machine's screen. Scrollables need no marker; a swipe over one
/// navigates only once it cannot scroll further that way.
class SwipeNavigationExclusion extends StatelessWidget {
  /// Excludes [child].
  const SwipeNavigationExclusion({super.key, required this.child});

  /// The surface that keeps its horizontal swipes.
  final Widget child;

  static const Object _marker = _ExclusionMarker();

  /// Whether [target] is this marker's render object.
  static bool marks(HitTestTarget target) =>
      target is RenderMetaData && target.metaData == _marker;

  @override
  Widget build(BuildContext context) => MetaData(
    metaData: _marker,
    behavior: HitTestBehavior.translucent,
    child: child,
  );
}

class _ExclusionMarker {
  const _ExclusionMarker();
}

/// Whether something under the pointer keeps a horizontal pan of [dx]
/// (positive: content moves right) for itself.
///
/// [targets] is the pointer's hit-test path under [root]. Three things keep
/// the pan:
/// - a [SwipeNavigationExclusion];
/// - a horizontal [Scrollable] that can still scroll that way. One at the end
///   of its travel lets the swipe through, the way a browser does;
/// - a gesture detector that drags horizontally (a slider, a scrubber, a
///   splitter).
bool swipeBelongsUnderPointer(
  Element root,
  Set<HitTestTarget> targets,
  double dx,
) {
  if (targets.any(SwipeNavigationExclusion.marks)) {
    return true;
  }
  var scrolls = false;
  // A scrollable's own detector drags too; it is judged by its position, not
  // by being a detector.
  final scrollDetectors = <RenderObject>{};
  void walk(Element element) {
    if (element is StatefulElement && element.state is ScrollableState) {
      final listener = element.findRenderObject();
      if (targets.contains(listener)) {
        // Scrollable → its signal listener → its detector's listener → the
        // detector's semantics handler.
        RenderObject? below = listener;
        for (var hop = 0; hop < 3 && below is RenderProxyBox; hop++) {
          below = below.child;
          if (below is RenderSemanticsGestureHandler) {
            scrollDetectors.add(below);
            break;
          }
        }
        final position = (element.state as ScrollableState).position;
        if (axisDirectionToAxis(position.axisDirection) == Axis.horizontal &&
            position.hasContentDimensions) {
          // A pan to the right pulls earlier content in: before the offset
          // in a left-to-right scrollable, after it in a right-to-left one.
          final towardStart =
              (dx > 0) == (position.axisDirection == AxisDirection.right);
          final room = towardStart
              ? position.extentBefore
              : position.extentAfter;
          scrolls = scrolls || room > 0.5;
        }
      }
    }
    element.visitChildren(walk);
  }

  root.visitChildren(walk);
  return scrolls ||
      targets.any(
        (target) =>
            target is RenderSemanticsGestureHandler &&
            target.onHorizontalDragUpdate != null &&
            !scrollDetectors.contains(target),
      );
}

/// Recognizes a horizontal two-finger trackpad swipe that nothing under the
/// pointer wants.
///
/// It joins the gesture arena with the page's scrollables and decides early,
/// at [slop], before a drag recognizer's own slop: [onDecide] says whether
/// this swipe is ours, and a refusal leaves the arena to the others. A
/// vertical scroll that starts first wins the arena and ends the attempt.
///
/// Recognizers hear an event innermost first, so a fast flick that crosses
/// both slops in one event would go to a row under the pointer even at the
/// end of its travel. The owner therefore also passes each update to
/// [preview] from a [Listener], which hears it before any recognizer does.
class SwipeNavigationRecognizer extends OneSequenceGestureRecognizer {
  /// Creates the recognizer. Only trackpad pan gestures are tracked.
  SwipeNavigationRecognizer({super.debugOwner})
    : super(supportedDevices: const {PointerDeviceKind.trackpad});

  /// Horizontal travel that makes the swipe a candidate; under a scrollable's
  /// drag slop ([kTouchSlop]) so the decision is taken first.
  static const double slop = 12;

  /// How much wider than tall the movement must be at [slop].
  static const double dominance = 2;

  /// Whether a swipe from a position, having moved by `dx`, should navigate.
  bool Function(Offset position, double dx)? onDecide;

  /// The swipe is ours.
  VoidCallback? onStart;

  /// Horizontal travel since [onStart], in logical pixels.
  ValueChanged<double>? onUpdate;

  /// The fingers lifted, at this many logical pixels a second.
  ValueChanged<double>? onEnd;

  /// The swipe was taken away.
  VoidCallback? onCancel;

  int? _pointer;
  Offset _origin = Offset.zero;
  double _startDx = 0;
  bool _wonArena = false;
  bool _claiming = false;
  bool _engaged = false;
  bool _refused = false;
  VelocityTracker? _velocity;

  @override
  bool isPointerAllowed(PointerDownEvent event) => false;

  @override
  void addAllowedPointerPanZoom(PointerPanZoomStartEvent event) {
    super.addAllowedPointerPanZoom(event);
    _pointer = event.pointer;
    _origin = event.position;
    _startDx = 0;
    _wonArena = false;
    _claiming = false;
    _engaged = false;
    _refused = false;
    _velocity = VelocityTracker.withKind(PointerDeviceKind.trackpad);
    startTrackingPointer(event.pointer, event.transform);
  }

  /// Takes the decision for [event] ahead of the recognizers under the
  /// pointer. See the class comment.
  void preview(PointerPanZoomUpdateEvent event) {
    if (event.pointer == _pointer && !_engaged && !_refused && !_claiming) {
      _consider(event);
    }
  }

  @override
  void handleEvent(PointerEvent event) {
    if (event is PointerPanZoomUpdateEvent) {
      _velocity?.addPosition(event.timeStamp, event.pan);
      if (_engaged) {
        onUpdate?.call(event.pan.dx - _startDx);
      } else if (!_refused && !_claiming) {
        _consider(event);
      }
    } else if (event is PointerPanZoomEndEvent) {
      final engaged = _engaged;
      final velocity = _velocity?.getVelocity().pixelsPerSecond.dx ?? 0;
      _engaged = false;
      if (engaged) {
        onEnd?.call(velocity);
      } else {
        resolve(GestureDisposition.rejected);
      }
      stopTrackingPointer(event.pointer);
    }
  }

  void _consider(PointerPanZoomUpdateEvent event) {
    final pan = event.pan;
    final pinching = (event.scale - 1).abs() > 0.05 || event.rotation != 0;
    if (pinching || pan.dy.abs() > kTouchSlop) {
      _refuse();
      return;
    }
    if (pan.dx.abs() < slop) {
      return;
    }
    if (pan.dx.abs() < pan.dy.abs() * dominance ||
        !(onDecide?.call(_origin, pan.dx) ?? false)) {
      _refuse();
      return;
    }
    _startDx = pan.dx;
    if (_wonArena) {
      _engage();
    } else {
      _claiming = true;
      resolve(GestureDisposition.accepted);
    }
  }

  void _refuse() {
    _refused = true;
    resolve(GestureDisposition.rejected);
  }

  void _engage() {
    _claiming = false;
    _engaged = true;
    onStart?.call();
  }

  @override
  void acceptGesture(int pointer) {
    // With nothing else in the arena it is won before the swipe is decided.
    _wonArena = true;
    if (_claiming) {
      _engage();
    }
  }

  @override
  void rejectGesture(int pointer) {
    final engaged = _engaged;
    _engaged = false;
    _claiming = false;
    _refused = true;
    if (engaged) {
      onCancel?.call();
    }
  }

  @override
  void didStopTrackingLastPointer(int pointer) => _pointer = null;

  @override
  String get debugDescription => 'swipe navigation';
}
