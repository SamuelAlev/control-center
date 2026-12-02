import 'dart:math' as math;

import 'package:cc_ui/src/foundation/cc_motion.dart';
import 'package:flutter/widgets.dart';

/// Lets a transient surface (a toast, an ambient banner) be thrown away with a
/// horizontal swipe, in either direction.
///
/// The [child] follows the pointer and fades as it travels. Released past a
/// third of its width, or flung, it leaves the way it was heading and
/// [onDismissed] fires once; released short of that it settles back. A touch
/// drag, a mouse drag and a two-finger trackpad swipe all count.
///
/// This is a shortcut, never the only way out: the surface keeps its own close
/// control for the keyboard and assistive technology.
///
/// After [onDismissed] the child stays where the swipe left it (off to the
/// side, transparent), so the owner can collapse the slot or drop the widget
/// without the card flashing back.
class CcSwipeToDismiss extends StatefulWidget {
  /// Creates a [CcSwipeToDismiss] around [child].
  const CcSwipeToDismiss({
    super.key,
    required this.onDismissed,
    required this.child,
    this.onDragChanged,
  });

  /// Called once, when a swipe carries the child away.
  final VoidCallback onDismissed;

  /// Reports a drag starting (true) and ending (false), so the owner can hold
  /// an auto-dismiss countdown while the surface is in hand.
  final ValueChanged<bool>? onDragChanged;

  /// The surface to swipe.
  final Widget child;

  @override
  State<CcSwipeToDismiss> createState() => _CcSwipeToDismissState();
}

class _CcSwipeToDismissState extends State<CcSwipeToDismiss>
    with SingleTickerProviderStateMixin {
  /// Share of the child's width a release must have covered to dismiss.
  static const double _distanceFraction = 1 / 3;

  /// Release speed (logical px/s) that dismisses regardless of distance.
  static const double _flingVelocity = 700;

  /// The child's horizontal displacement, in logical pixels. Viewport
  /// coordinates: the card tracks the pointer the same way under RTL.
  late final AnimationController _offset = AnimationController.unbounded(
    vsync: this,
  );

  double _extent = 1;
  bool _dragging = false;
  bool _dismissed = false;

  @override
  void dispose() {
    _offset.dispose();
    super.dispose();
  }

  void _setDragging(bool dragging) {
    if (_dragging == dragging) {
      return;
    }
    _dragging = dragging;
    widget.onDragChanged?.call(dragging);
  }

  void _onStart(DragStartDetails details) {
    if (_dismissed) {
      return;
    }
    _offset.stop();
    _extent = math.max(context.size?.width ?? 1, 1);
    _setDragging(true);
  }

  void _onUpdate(DragUpdateDetails details) {
    if (_dismissed) {
      return;
    }
    _offset.value += details.primaryDelta ?? 0;
  }

  void _onEnd(DragEndDetails details) {
    if (_dismissed) {
      return;
    }
    _setDragging(false);
    final dx = _offset.value;
    final velocity = details.primaryVelocity ?? 0;
    final flung = velocity.abs() >= _flingVelocity;
    // A fling decides the outcome: onward dismisses, back toward rest cancels.
    final flungBack = flung && dx != 0 && velocity.sign != dx.sign;
    final far = dx.abs() >= _extent * _distanceFraction;
    if (!flungBack && (flung || far)) {
      _flyOut(dx != 0 ? dx.sign : velocity.sign);
    } else {
      _settle();
    }
  }

  void _onCancel() {
    if (_dismissed) {
      return;
    }
    _setDragging(false);
    _settle();
  }

  void _settle() {
    _offset.animateTo(
      0,
      duration: CcMotion.resolve(context, CcMotion.moderate),
      curve: CcMotion.standard,
    );
  }

  void _flyOut(double direction) {
    _dismissed = true;
    if (CcMotion.reduced(context)) {
      widget.onDismissed();
      return;
    }
    _offset
        .animateTo(
          direction * _extent,
          duration: CcMotion.moderateExit,
          curve: CcMotion.standard,
        )
        .then((_) {
          if (mounted) {
            widget.onDismissed();
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragStart: _onStart,
      onHorizontalDragUpdate: _onUpdate,
      onHorizontalDragEnd: _onEnd,
      onHorizontalDragCancel: _onCancel,
      child: AnimatedBuilder(
        animation: _offset,
        builder: (context, child) {
          final dx = _offset.value;
          return Transform.translate(
            offset: Offset(dx, 0),
            child: Opacity(
              opacity: 1 - (dx.abs() / _extent).clamp(0.0, 1.0),
              child: child,
            ),
          );
        },
        child: widget.child,
      ),
    );
  }
}
