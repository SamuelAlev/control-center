import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

/// Visual and interactive extent of the gutter add-comment affordance.
const double kGutterAddPillSize = 20;

/// The pointers that can press and drag the pill: everything but a trackpad's
/// scroll gesture.
const Set<PointerDeviceKind> _dragDevices = {
  PointerDeviceKind.mouse,
  PointerDeviceKind.touch,
  PointerDeviceKind.stylus,
  PointerDeviceKind.invertedStylus,
};

/// The circular "+" affordance painted in the gutter rail on row hover. Tapping
/// starts a single-line comment; dragging vertically selects a row range. The
/// cursor reads as an open hand (grab) on hover and a closed hand (grabbing)
/// while a range drag is in progress.
class GutterAddPill extends StatelessWidget {
  /// Creates a [GutterAddPill].
  const GutterAddPill({
    super.key,
    required this.dragging,
    required this.onTap,
    required this.onDragStart,
    required this.onDragUpdate,
    required this.onDragEnd,
    required this.scroll,
  });

  /// Whether a range drag is in progress.
  final bool dragging;

  /// Starts a single-line comment at this row.
  final VoidCallback onTap;

  /// Begins a vertical range drag.
  final VoidCallback onDragStart;

  /// Reports pointer Y as the drag moves.
  final ValueChanged<double> onDragUpdate;

  /// Completes the range drag.
  final VoidCallback onDragEnd;

  /// Scrolls the diff for a trackpad or wheel scroll that starts over the pill.
  final DiffScrollForwarder scroll;

  @override
  Widget build(BuildContext context) {
    final tokens = context.ds;
    // a11y: fill with the accessible solid brand token (not `textPrimary`,
    // which flips to near-white in dark mode and rendered the white "+" glyph
    // invisible — 1.0:1). `bgBrandSolid` carries white in both themes (>=5:1)
    // and reads as an on-brand "add comment" affordance against either gutter.
    final primary = tokens.bgBrandSolid;
    // Pointer-only: each diff line's semantics node already carries a
    // "comment" custom action (unified_diff_sliver_semantics.dart), so a node
    // here would be a second, hover-only target for the same thing.
    return ExcludeSemantics(
      child: MouseRegion(
        cursor: dragging
            ? SystemMouseCursors.grabbing
            : SystemMouseCursors.grab,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          // No trackpad: a two-finger scroll arrives as a pan from the
          // pointer's position, so one that starts over the pill would be
          // claimed as a range drag instead of scrolling the diff. A trackpad
          // click-drag still works; it arrives as a mouse.
          supportedDevices: _dragDevices,
          onTap: onTap,
          onVerticalDragStart: (_) => onDragStart(),
          onVerticalDragUpdate: (d) => onDragUpdate(d.globalPosition.dy),
          onVerticalDragEnd: (_) => onDragEnd(),
          // The pill is opaque in the root overlay, so the diff's scrollable
          // beneath it is not on the hit path: scrolls are handed to it here.
          child: Listener(
            onPointerPanZoomStart: scroll.panStart,
            onPointerPanZoomUpdate: scroll.panUpdate,
            onPointerPanZoomEnd: scroll.panEnd,
            onPointerSignal: scroll.signal,
            child: Container(
              width: kGutterAddPillSize,
              height: kGutterAddPillSize,
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.circular(6),
                boxShadow: AppShadows.soft,
              ),
              child: Icon(AppIcons.plus, size: 14, color: tokens.textWhite),
            ),
          ),
        ),
      ),
    );
  }
}

/// Hands a scroll that starts over an opaque overlay affordance to the diff's
/// vertical scrollable, which is beneath the overlay and so never sees it.
///
/// A trackpad scroll becomes a drag on the scroll position, so it tracks the
/// fingers and flings on release exactly as it does over the diff itself. Owned
/// by the diff view rather than the affordance: the affordance moves or leaves
/// as the rows scroll under the pointer, while the gesture keeps delivering.
class DiffScrollForwarder {
  /// Creates a forwarder that scrolls the position [position] returns.
  DiffScrollForwarder(ScrollPosition? Function() position)
    : _position = position;

  final ScrollPosition? Function() _position;
  Drag? _drag;
  VelocityTracker? _velocity;

  /// Starts a trackpad scroll.
  void panStart(PointerPanZoomStartEvent event) {
    _drag?.cancel();
    _velocity = VelocityTracker.withKind(PointerDeviceKind.trackpad);
    _drag = _position()?.drag(
      DragStartDetails(
        sourceTimeStamp: event.timeStamp,
        globalPosition: event.position,
        localPosition: event.localPosition,
        kind: PointerDeviceKind.trackpad,
      ),
      () => _drag = null,
    );
  }

  /// Moves the diff with the fingers.
  void panUpdate(PointerPanZoomUpdateEvent event) {
    _velocity?.addPosition(event.timeStamp, event.pan);
    final dy = event.panDelta.dy;
    if (dy == 0) {
      return;
    }
    _drag?.update(
      DragUpdateDetails(
        sourceTimeStamp: event.timeStamp,
        globalPosition: event.position + event.pan,
        delta: Offset(0, dy),
        primaryDelta: dy,
      ),
    );
  }

  /// Releases the scroll with the fingers' velocity.
  void panEnd(PointerPanZoomEndEvent event) {
    final dy = _velocity?.getVelocity().pixelsPerSecond.dy ?? 0;
    _velocity = null;
    _drag?.end(
      DragEndDetails(
        velocity: Velocity(pixelsPerSecond: Offset(0, dy)),
        primaryVelocity: dy,
      ),
    );
    _drag = null;
  }

  /// Scrolls for a mouse wheel.
  void signal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent || event.scrollDelta.dy == 0) {
      return;
    }
    final position = _position();
    if (position == null) {
      return;
    }
    GestureBinding.instance.pointerSignalResolver.register(event, (_) {
      position.pointerScroll(event.scrollDelta.dy);
    });
  }

  /// Drops any scroll in flight.
  void dispose() {
    _drag?.cancel();
    _drag = null;
    _velocity = null;
  }
}

/// Clips to a fixed rect expressed in the clipped widget's own coordinate
/// space — here the diff column's visible area in root-overlay (= screen)
/// coordinates, so overlay affordances cut at the same edges as the sliver's
/// text.
class FixedRectClipper extends CustomClipper<Rect> {
  /// Creates a clipper for [rect].
  const FixedRectClipper(this.rect);

  /// The visible area to clip to.
  final Rect rect;

  @override
  Rect getClip(Size size) => rect;

  @override
  bool shouldReclip(FixedRectClipper oldClipper) => oldClipper.rect != rect;
}
