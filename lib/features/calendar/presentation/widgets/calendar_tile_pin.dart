import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Keeps a timed tile's text in view while its tile is scrolled past the top
/// of the day grid.
///
/// The child lays out at its natural height from the tile's top edge. Once the
/// grid scrolls that edge out of view, the child is painted lower, at the top
/// of what is still visible, and stops at the tile's bottom edge, so a long
/// event keeps its title on screen for as long as any of it is. Outside a
/// vertical scrollable (a dragged tile, a test) the child stays at the top.
///
/// The move happens at paint time: scrolling rebuilds and lays out nothing,
/// and only a tile whose text actually moves repaints.
class CalendarTilePin extends SingleChildRenderObjectWidget {
  /// Creates a [CalendarTilePin].
  const CalendarTilePin({super.key, required this.scrollable, super.child});

  /// The vertical scrollable the tile scrolls in, or null to never pin.
  final ScrollableState? scrollable;

  @override
  RenderCalendarTilePin createRenderObject(BuildContext context) =>
      RenderCalendarTilePin(scrollable: scrollable);

  @override
  void updateRenderObject(
    BuildContext context,
    RenderCalendarTilePin renderObject,
  ) {
    renderObject.scrollable = scrollable;
  }
}

/// The render object of [CalendarTilePin].
class RenderCalendarTilePin extends RenderShiftedBox {
  /// Creates a [RenderCalendarTilePin].
  RenderCalendarTilePin({this._scrollable, RenderBox? child}) : super(child);

  ScrollableState? _scrollable;
  ScrollPosition? _position;

  // Where this box sat under the scrollable's top edge at the last paint, and
  // the scroll offset then. A scroll tick works out the new place from these
  // two instead of walking the transform chain again.
  double? _paintedTop;
  double _paintedPixels = 0;

  /// The vertical scrollable the tile scrolls in, or null to never pin.
  ScrollableState? get scrollable => _scrollable;
  set scrollable(ScrollableState? value) {
    if (identical(value, _scrollable) &&
        identical(value?.position, _position)) {
      return;
    }
    _scrollable = value;
    if (attached) {
      _listen();
    }
    markNeedsPaint();
  }

  void _listen() {
    final next = _scrollable?.position;
    if (identical(next, _position)) {
      return;
    }
    _position?.removeListener(_scrolled);
    _position = next;
    next?.addListener(_scrolled);
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _listen();
  }

  @override
  void detach() {
    _position?.removeListener(_scrolled);
    _position = null;
    _paintedTop = null;
    super.detach();
  }

  /// How far the child can move down before it would leave the tile.
  double get _slack {
    final box = child;
    if (box == null || !hasSize || !box.hasSize) {
      return 0;
    }
    final slack = size.height - box.size.height;
    return slack > 0 ? slack : 0;
  }

  double _shiftFor(double top) => (-top).clamp(0.0, _slack);

  void _scrolled() {
    final top = _paintedTop;
    final position = _position;
    final box = child;
    if (top == null || position == null || box == null || _slack == 0) {
      return;
    }
    final parentData = box.parentData! as BoxParentData;
    final now = top - (position.pixels - _paintedPixels);
    if (_shiftFor(now) != parentData.offset.dy) {
      markNeedsPaint();
    }
  }

  @override
  void performLayout() {
    final box = child;
    if (box == null) {
      size = constraints.smallest;
      return;
    }
    // The text takes the height it needs and the tile clips the rest, so a
    // tile too short for one line never overflows.
    box.layout(
      BoxConstraints(
        minWidth: constraints.minWidth,
        maxWidth: constraints.maxWidth,
      ),
      parentUsesSize: true,
    );
    size = constraints.constrain(
      Size(
        constraints.hasBoundedWidth ? constraints.maxWidth : box.size.width,
        constraints.hasBoundedHeight ? constraints.maxHeight : box.size.height,
      ),
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final box = child;
    if (box == null) {
      return;
    }
    final viewport = _scrollable?.context.findRenderObject();
    final position = _position;
    var shift = 0.0;
    _paintedTop = null;
    if (viewport is RenderBox &&
        viewport.attached &&
        position != null &&
        position.hasPixels) {
      // Only the vertical distance counts: the week pager between the grid's
      // scroll view and the tile moves it sideways.
      final top = localToGlobal(Offset.zero, ancestor: viewport).dy;
      _paintedTop = top;
      _paintedPixels = position.pixels;
      shift = _shiftFor(top);
    }
    (box.parentData! as BoxParentData).offset = Offset(0, shift);
    super.paint(context, offset);
  }
}
