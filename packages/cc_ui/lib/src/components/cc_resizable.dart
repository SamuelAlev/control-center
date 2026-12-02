import 'dart:async';

import 'package:cc_ui/src/foundation/cc_motion.dart';
import 'package:cc_ui/src/primitives/focus_modality.dart';
import 'package:cc_ui/src/theme/cc_theme.dart';
import 'package:cc_ui/src/tokens/design_system_tokens.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Configuration for a single region of a [CcResizable].
///
/// A region is a plain config object (not a widget): it carries its sizing
/// constraints and a [builder] for its content and is laid out by the parent
/// [CcResizable] at the extent currently held by the [CcResizableController].
@immutable
class CcResizableRegion {
  /// Creates a [CcResizableRegion] from a [builder].
  const CcResizableRegion({
    required this.initialExtent,
    required this.builder,
    this.minExtent = 0,
    this.maxExtent,
  }) : assert(initialExtent >= 0, 'initialExtent must be non-negative'),
       assert(minExtent >= 0, 'minExtent must be non-negative'),
       assert(
         maxExtent == null || maxExtent >= minExtent,
         'maxExtent must be >= minExtent',
       );

  /// Creates a [CcResizableRegion] that renders a fixed [child].
  CcResizableRegion.child({
    required Widget child,
    required double initialExtent,
    double minExtent = 0,
    double? maxExtent,
  }) : this(
         initialExtent: initialExtent,
         minExtent: minExtent,
         maxExtent: maxExtent,
         builder: (BuildContext _) => child,
       );

  /// The extent (width for [Axis.horizontal], height for [Axis.vertical]) the
  /// region starts at, before any drag.
  final double initialExtent;

  /// The smallest extent a drag may shrink this region to.
  final double minExtent;

  /// The largest extent a drag may grow this region to, or null for unbounded.
  final double? maxExtent;

  /// Builds the region's content.
  final Widget Function(BuildContext context) builder;
}

/// Holds and mutates the per-region extents of a [CcResizable].
///
/// Each region's extent is clamped to its `[minExtent, maxExtent]` and the
/// total of all extents is kept equal to the available space. Dragging a
/// divider transfers extent between the two regions it separates via
/// [resizeBy]; the controller notifies listeners so the [CcResizable] relays
/// out. Persistence of the resulting [extents] is the caller's responsibility.
class CcResizableController extends ChangeNotifier {
  /// Creates a [CcResizableController] for the given [regions].
  CcResizableController(List<CcResizableRegion> regions)
    : _mins = [for (final r in regions) r.minExtent],
      _maxs = [for (final r in regions) r.maxExtent],
      _extents = [for (final r in regions) r.initialExtent];

  final List<double> _mins;
  final List<double?> _maxs;
  List<double> _extents;
  double? _available;
  bool _disposed = false;

  /// Whether [dispose] has run. A pointer's hit-test path is captured at
  /// pointer-down and keeps routing moves to render objects that have since
  /// been disposed, so a drag can outlive the tree that owns this controller —
  /// every mutator below is a no-op once that happens rather than an assertion.
  bool get isDisposed => _disposed;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// The current extent of every region, in order.
  List<double> get extents => List<double>.unmodifiable(_extents);

  /// The number of regions.
  int get length => _extents.length;

  /// The total available extent along the resize axis, or null until the first
  /// layout pass has reported it.
  double? get available => _available;

  double _clampExtent(int index, double value) {
    final min = _mins[index];
    final max = _maxs[index];
    var clamped = value < min ? min : value;
    if (max != null && clamped > max) {
      clamped = max;
    }
    return clamped;
  }

  /// Records the [available] extent reported by layout and rescales the
  /// extents to fill it. Returns true when the extents changed.
  bool setAvailable(double available) {
    if (_disposed || _available == available) {
      return false;
    }
    _available = available;
    return _normalize(notify: true);
  }

  /// Drags the divider after region [index] by [delta] logical pixels (positive
  /// grows region [index] and shrinks region `index + 1`). The applied delta is
  /// clamped so neither region violates its bounds; the pair's combined extent
  /// is preserved. Returns true when extents changed.
  bool resizeBy(int index, double delta) {
    if (_disposed || index < 0 || index + 1 >= _extents.length || delta == 0) {
      return false;
    }
    final before = _extents[index];
    final after = _extents[index + 1];

    final newBefore = _clampExtent(index, before + delta);
    final appliedByBefore = newBefore - before;

    final newAfter = _clampExtent(index + 1, after - appliedByBefore);
    final appliedByAfter = after - newAfter;

    // The transferable amount is the smaller of what each region can absorb so
    // the pair's combined extent is preserved exactly.
    final applied = appliedByBefore.abs() < appliedByAfter.abs()
        ? appliedByBefore
        : appliedByAfter;
    if (applied == 0) {
      return false;
    }

    _extents[index] = before + applied;
    _extents[index + 1] = after - applied;
    notifyListeners();
    return true;
  }

  /// Replaces the extents wholesale (e.g. restoring persisted sizes), clamping
  /// each and re-fitting to the available space.
  void setExtents(List<double> extents) {
    if (_disposed) {
      return;
    }
    assert(
      extents.length == _extents.length,
      'extents length must match region count',
    );
    _extents = [
      for (var i = 0; i < extents.length; i++) _clampExtent(i, extents[i]),
    ];
    _normalize(notify: true);
  }

  // Fits the extents to [_available] without breaking per-region bounds.
  //
  // Slack goes to UNBOUNDED regions first (no [maxExtent]) — last unbounded
  // wins, matching "the leftover pane". A capped rail (Overview sidebar,
  // pipeline inspector) must not grow or shrink when the window jitters;
  // dumping leftover on the last region made those rails breathe on every
  // parent-width flicker.
  bool _normalize({required bool notify}) {
    final available = _available;
    if (available == null || _extents.isEmpty) {
      return false;
    }
    final next = [
      for (var i = 0; i < _extents.length; i++) _clampExtent(i, _extents[i]),
    ];
    var slack = available - next.fold<double>(0, (sum, e) => sum + e);
    if (slack != 0) {
      slack = _applySlack(next, slack, unboundedOnly: true);
      if (slack != 0) {
        _applySlack(next, slack, unboundedOnly: false);
      }
    }
    final changed = !_listEquals(next, _extents);
    _extents = next;
    if (changed && notify) {
      notifyListeners();
    }
    return changed;
  }

  /// Walks regions last-to-first so a trailing flex pane still absorbs when
  /// every region is unbounded (diff tree + leftover, compose overlay).
  double _applySlack(
    List<double> next,
    double slack, {
    required bool unboundedOnly,
  }) {
    for (var i = next.length - 1; i >= 0 && slack != 0; i--) {
      if (unboundedOnly && _maxs[i] != null) {
        continue;
      }
      final target = next[i] + slack;
      final clamped = _clampExtent(i, target);
      slack = target - clamped;
      next[i] = clamped;
    }
    return slack;
  }

  static bool _listEquals(List<double> a, List<double> b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }
}

/// A row or column of [regions] separated by draggable dividers.
///
/// Each region is laid out at the extent held by [controller] (an internal one
/// is created from the regions when none is supplied). Dragging a divider
/// transfers extent between its two adjacent regions, clamped to each region's
/// `[minExtent, maxExtent]` and reports the new extents via [onResize].
///
/// The visible divider is a [dividerThickness] hairline in
/// [DesignSystemTokens.lineStrong]; it sits inside a wider invisible hit area
/// that shows a resize cursor, matching DESIGN.md's flat, hairline chrome. The
/// hit area lies almost wholly over the region after the seam (see
/// [CcResizableDivider.startOverlap]), so the scrollbar at the trailing edge of
/// the region before it stays reachable.
class CcResizable extends StatefulWidget {
  /// Creates a [CcResizable].
  const CcResizable({
    super.key,
    required this.axis,
    required this.regions,
    this.controller,
    this.dividerThickness = 1,
    this.dividerHitSize = 8,
    this.dividerColor,
    this.onResize,
  }) : assert(regions.length > 0, 'regions must not be empty'),
       assert(dividerThickness >= 0, 'dividerThickness must be non-negative'),
       assert(
         dividerHitSize >= dividerThickness,
         'dividerHitSize must be >= dividerThickness',
       );

  /// Whether regions are laid out left-to-right ([Axis.horizontal]) or
  /// top-to-bottom ([Axis.vertical]).
  final Axis axis;

  /// The regions, in display order.
  final List<CcResizableRegion> regions;

  /// Drives the region extents. When null, an internal controller is created
  /// from [regions]' initial/min/max extents.
  final CcResizableController? controller;

  /// Thickness of the visible divider line.
  final double dividerThickness;

  /// Size of the invisible pointer hit area on each divider.
  final double dividerHitSize;

  /// Color of the visible divider; defaults to [DesignSystemTokens.lineStrong].
  final Color? dividerColor;

  /// Called with the full extent list whenever a drag changes it.
  final ValueChanged<List<double>>? onResize;

  @override
  State<CcResizable> createState() => _CcResizableState();
}

class _CcResizableState extends State<CcResizable> {
  CcResizableController? _internalController;

  CcResizableController get _controller =>
      widget.controller ??
      (_internalController ??= CcResizableController(widget.regions));

  @override
  void didUpdateWidget(CcResizable oldWidget) {
    super.didUpdateWidget(oldWidget);
    // If the regions changed under an internal controller, rebuild it.
    if (widget.controller == null &&
        widget.regions.length != _controller.length) {
      _internalController?.dispose();
      _internalController = CcResizableController(widget.regions);
    }
  }

  @override
  void dispose() {
    _internalController?.dispose();
    super.dispose();
  }

  void _onDrag(int dividerIndex, double delta) {
    // A pointer that went down on a divider keeps delivering moves through the
    // hit-test path captured at pointer-down, even after this element is gone
    // (the pane closed, the tab switched) — touching the controller then would
    // resurrect a disposed one, and `_controller` would happily hand back the
    // disposed internal instance.
    if (!mounted) {
      return;
    }
    final changed = _controller.resizeBy(dividerIndex, delta);
    if (changed) {
      widget.onResize?.call(_controller.extents);
    }
  }

  /// The share of the split an extent takes, as assistive tech reads a
  /// divider's position.
  String _percent(double extent) {
    final available = _controller.available;
    if (available == null || available <= 0) {
      return '0%';
    }
    return '${(extent / available * 100).clamp(0, 100).round()}%';
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final isHorizontal = widget.axis == Axis.horizontal;
    // Horizontal splits follow reading order: the first region sits at the
    // start edge, so RTL mirrors the layout and inverts the drag delta.
    final isRtl =
        isHorizontal && Directionality.of(context) == TextDirection.rtl;
    final controller = _controller;

    return LayoutBuilder(
      builder: (context, constraints) {
        final total = isHorizontal
            ? constraints.maxWidth
            : constraints.maxHeight;
        if (total.isFinite) {
          // The divider handles float on top of the seams (below) rather than
          // consuming main-axis space, so the regions share the whole extent.
          // Apply during layout; ChangeNotifier rebuilds via ListenableBuilder.
          controller.setAvailable(total < 0 ? 0 : total);
        }

        return ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final extents = controller.extents;
            final children = <Widget>[];

            // Regions are positioned flush, edge-to-edge: one pane's trailing
            // edge meets the next pane's leading edge with no gap, so neither
            // pane's background shows through between them.
            var offset = 0.0;
            for (var i = 0; i < widget.regions.length; i++) {
              final extent = extents[i];
              children.add(
                Positioned(
                  left: isHorizontal ? (isRtl ? null : offset) : 0,
                  right: isHorizontal ? (isRtl ? offset : null) : 0,
                  top: isHorizontal ? 0 : offset,
                  bottom: isHorizontal ? 0 : null,
                  width: isHorizontal ? extent : null,
                  height: isHorizontal ? null : extent,
                  // Tab finishes a pane before it moves on to the next one.
                  child: FocusTraversalGroup(
                    child: Builder(builder: widget.regions[i].builder),
                  ),
                ),
              );
              offset += extent;
            }

            // Divider handles overlay each seam, so dragging sits on top of the
            // panes rather than between them — it never pushes content. The
            // visible hairline lands on the seam; the hit area reaches only
            // [startOverlap] back over the region before it, whose trailing
            // edge is where that region's scrollbar lives.
            final startOverlap = CcResizableDivider.startOverlap(
              thickness: widget.dividerThickness,
              hitSize: widget.dividerHitSize,
            );
            offset = 0;
            for (var i = 0; i < widget.regions.length - 1; i++) {
              offset += extents[i];
              final start = offset - startOverlap;
              children.add(
                Positioned(
                  left: isHorizontal ? (isRtl ? null : start) : 0,
                  right: isHorizontal ? (isRtl ? start : null) : 0,
                  top: isHorizontal ? 0 : start,
                  bottom: isHorizontal ? 0 : null,
                  width: isHorizontal ? widget.dividerHitSize : null,
                  height: isHorizontal ? null : widget.dividerHitSize,
                  child: CcResizableDivider(
                    axis: widget.axis,
                    thickness: widget.dividerThickness,
                    hitSize: widget.dividerHitSize,
                    color: widget.dividerColor ?? t.lineStrong,
                    activeColor: t.fgBrandPrimary,
                    semanticValue: _percent(extents[i]),
                    semanticIncreasedValue: _percent(
                      extents[i] + CcResizableDivider.keyboardStep,
                    ),
                    semanticDecreasedValue: _percent(
                      extents[i] - CcResizableDivider.keyboardStep,
                    ),
                    // The pointer delta is physical; in a mirrored layout a
                    // leftward drag grows the (start-side) region before the
                    // divider, so the sign flips.
                    onDrag: (delta) => _onDrag(i, isRtl ? -delta : delta),
                  ),
                ),
              );
            }

            // All children are positioned, so the Stack adopts the incoming
            // (bounded) constraints — CcResizable is always laid out as a pane
            // splitter inside a sized parent.
            return Stack(clipBehavior: Clip.none, children: children);
          },
        );
      },
    );
  }
}

/// The draggable separator between two regions: a hairline inside a wider
/// invisible hit area that shows the axis-appropriate resize cursor.
///
/// The hairline is not centered in the hit area. It sits [startOverlap] in from
/// the hit area's start edge (top for a vertical split), so a parent that
/// places that edge [startOverlap] before the seam lands the line on the seam
/// and the rest of the hit area over the region after it. A scrollbar hugs the
/// trailing edge of the region before the seam; a centered hit area would cover
/// half of it with the resize cursor.
///
/// On a sustained hover (after a short intent delay so a casual cursor pass does
/// not trigger it) and while being dragged, the hairline animates thicker and
/// takes [activeColor] to signal it is grabbable. The animation collapses to an
/// instant change when motion is reduced (see [CcMotion.resolve]).
///
/// The divider is also one keyboard stop. The arrow keys along [axis] move it
/// by [keyboardStep] (Shift: [keyboardLargeStep]) in the arrow's on-screen
/// direction, and Home / End move it as far as it goes toward the start / end
/// edge; every move arrives through [onDrag] like a pointer drag. Keyboard
/// focus shows as the same thickened hairline as hover. Assistive tech sees an
/// adjustable control named `CcStrings.resize`.
class CcResizableDivider extends StatefulWidget {
  /// Creates a [CcResizableDivider].
  const CcResizableDivider({
    super.key,
    required this.axis,
    required this.thickness,
    required this.hitSize,
    required this.color,
    required this.activeColor,
    required this.onDrag,
    this.onDragStart,
    this.semanticValue,
    this.semanticIncreasedValue,
    this.semanticDecreasedValue,
  }) : assert(
         (semanticValue == null) == (semanticIncreasedValue == null) &&
             (semanticValue == null) == (semanticDecreasedValue == null),
         'Pass all three semantic values or none',
       );

  /// How far one arrow key moves the divider, in logical pixels.
  static const double keyboardStep = 16;

  /// How far Shift plus an arrow key moves the divider.
  static const double keyboardLargeStep = 64;

  /// How much the hairline grows while hovered, dragged or focused.
  static const double _activeGrowth = 2;

  static double _activeThickness(double thickness, double hitSize) =>
      (thickness + _activeGrowth).clamp(thickness, hitSize).toDouble();

  /// How far the hit area reaches back from the seam over the region before
  /// it: half the active hairline, so the thickened line is all grabbable and
  /// nothing more of that region's trailing edge is taken.
  ///
  /// Position the divider's start edge (top for a vertical split) this far
  /// before the seam.
  static double startOverlap({
    required double thickness,
    required double hitSize,
  }) => _activeThickness(thickness, hitSize) / 2;

  /// Whether the divider separates horizontally ([Axis.horizontal], vertical
  /// line) or vertically ([Axis.vertical], horizontal line).
  final Axis axis;

  /// Resting thickness of the visible hairline.
  final double thickness;

  /// Size of the invisible pointer hit area along [axis].
  final double hitSize;

  /// The resting hairline color.
  final Color color;

  /// The hairline color while hovered or dragged.
  final Color activeColor;

  /// Called with each pointer delta along [axis] while dragging.
  final ValueChanged<double> onDrag;

  /// Called once on pointer-down before drag deltas arrive, and before each
  /// keyboard move.
  final VoidCallback? onDragStart;

  /// The divider's position as assistive tech reads it (e.g. `40%`).
  final String? semanticValue;

  /// [semanticValue] after one [keyboardStep] toward the end edge.
  final String? semanticIncreasedValue;

  /// [semanticValue] after one [keyboardStep] toward the start edge.
  final String? semanticDecreasedValue;

  @override
  State<CcResizableDivider> createState() => _CcResizableDividerState();
}

class _CcResizableDividerState extends State<CcResizableDivider> {
  /// How long the pointer must rest on the divider before it highlights, so a
  /// cursor merely crossing the seam does not make it flash bold.
  static const Duration _hoverIntent = Duration(milliseconds: 250);

  /// A press far longer than any split, which the resize clamps to the
  /// region's minimum or maximum.
  static const double _toTheEdge = 1e6;

  final FocusNode _focusNode = FocusNode(debugLabel: 'CcResizableDivider');
  bool _hovered = false;
  bool _dragging = false;

  /// Focused from the keyboard: sampled when focus arrives, like [FocusRing].
  bool _keyboardFocused = false;
  Timer? _hoverTimer;

  bool get _active => _hovered || _dragging || _keyboardFocused;

  void _onFocusChange(bool focused) {
    final next = focused && FocusModality.instance.isKeyboard;
    if (next != _keyboardFocused && mounted) {
      setState(() => _keyboardFocused = next);
    }
  }

  /// Moves the divider by a physical (on-screen) [delta].
  void _move(double delta) {
    widget.onDragStart?.call();
    widget.onDrag(delta);
  }

  /// The physical delta that moves the divider [logical] pixels toward the
  /// end edge: a horizontal split's end is on the left under RTL.
  double _towardEnd(double logical) {
    final rtl =
        widget.axis == Axis.horizontal &&
        Directionality.of(context) == TextDirection.rtl;
    return rtl ? -logical : logical;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isControlPressed ||
        keyboard.isAltPressed ||
        keyboard.isMetaPressed) {
      return KeyEventResult.ignored;
    }
    final step = keyboard.isShiftPressed
        ? CcResizableDivider.keyboardLargeStep
        : CcResizableDivider.keyboardStep;
    final key = event.logicalKey;
    final horizontal = widget.axis == Axis.horizontal;
    final double? delta;
    if (horizontal && key == LogicalKeyboardKey.arrowLeft) {
      delta = -step;
    } else if (horizontal && key == LogicalKeyboardKey.arrowRight) {
      delta = step;
    } else if (!horizontal && key == LogicalKeyboardKey.arrowUp) {
      delta = -step;
    } else if (!horizontal && key == LogicalKeyboardKey.arrowDown) {
      delta = step;
    } else if (key == LogicalKeyboardKey.home) {
      delta = _towardEnd(-_toTheEdge);
    } else if (key == LogicalKeyboardKey.end) {
      delta = _towardEnd(_toTheEdge);
    } else {
      delta = null;
    }
    if (delta == null) {
      return KeyEventResult.ignored;
    }
    _move(delta);
    return KeyEventResult.handled;
  }

  void _onEnter() {
    _hoverTimer?.cancel();
    _hoverTimer = Timer(_hoverIntent, () {
      if (mounted) {
        setState(() => _hovered = true);
      }
    });
  }

  void _onExit() {
    _hoverTimer?.cancel();
    // MouseRegion reports an exit when the region is removed, and a pointer
    // route captured at pointer-down outlives its render object — both arrive
    // after this state is defunct, so every transition checks [mounted].
    if (_hovered && mounted) {
      setState(() => _hovered = false);
    }
  }

  void _setDragging(bool dragging) {
    if (_dragging != dragging && mounted) {
      setState(() => _dragging = dragging);
    }
  }

  @override
  void dispose() {
    _hoverTimer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isHorizontal = widget.axis == Axis.horizontal;
    final cursor = isHorizontal
        ? SystemMouseCursors.resizeColumn
        : SystemMouseCursors.resizeRow;

    // Grow the hairline by 2px when active, clamped so it never exceeds the hit
    // area. The visible line is [thickness] on the main axis and fills the cross
    // axis — the cross-axis dimension must be infinity (not null): wrapped in
    // [Center] it receives loose constraints, so a null extent would let the
    // childless box collapse to zero and the line would never paint.
    final activeThickness = CcResizableDivider._activeThickness(
      widget.thickness,
      widget.hitSize,
    );
    final lineThickness = _active ? activeThickness : widget.thickness;
    final lineColor = _active ? widget.activeColor : widget.color;

    final line = AnimatedContainer(
      duration: CcMotion.resolve(context, CcMotion.fast),
      curve: CcMotion.standard,
      width: isHorizontal ? lineThickness : double.infinity,
      height: isHorizontal ? double.infinity : lineThickness,
      color: lineColor,
    );

    // Touch the tracker so the first key press of a session is seen.
    // ignore: unnecessary_statements
    FocusModality.instance;
    final hasValue = widget.semanticValue != null;
    final Widget divider = MouseRegion(
      cursor: cursor,
      onEnter: (_) => _onEnter(),
      onExit: (_) => _onExit(),
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) {
          widget.onDragStart?.call();
          _setDragging(true);
        },
        onPointerUp: (_) => _setDragging(false),
        onPointerCancel: (_) => _setDragging(false),
        onPointerMove: (event) {
          final delta = isHorizontal ? event.delta.dx : event.delta.dy;
          if (delta != 0) {
            widget.onDrag(delta);
          }
        },
        child: SizedBox(
          width: isHorizontal ? widget.hitSize : null,
          height: isHorizontal ? null : widget.hitSize,
          // The line is centered in a slot as thick as the active line, pinned
          // to the start edge: its center is [startOverlap] in, on the seam.
          child: Align(
            alignment: isHorizontal
                ? AlignmentDirectional.centerStart
                : Alignment.topCenter,
            child: SizedBox(
              width: isHorizontal ? activeThickness : null,
              height: isHorizontal ? null : activeThickness,
              child: Center(child: line),
            ),
          ),
        ),
      ),
    );
    return Semantics(
      container: true,
      // The adjustable trait: assistive tech offers increase / decrease.
      slider: true,
      label: context.ccStrings.resize,
      value: widget.semanticValue,
      increasedValue: widget.semanticIncreasedValue,
      decreasedValue: widget.semanticDecreasedValue,
      onIncrease: hasValue
          ? () => _move(_towardEnd(CcResizableDivider.keyboardStep))
          : null,
      onDecrease: hasValue
          ? () => _move(_towardEnd(-CcResizableDivider.keyboardStep))
          : null,
      child: Focus(
        focusNode: _focusNode,
        onKeyEvent: _onKey,
        onFocusChange: _onFocusChange,
        child: divider,
      ),
    );
  }
}
