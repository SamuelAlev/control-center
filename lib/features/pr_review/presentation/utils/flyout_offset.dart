import 'package:flutter/widgets.dart';

/// Where a [width]-wide flyout opens under [button], in [overlay]'s
/// coordinates: its inline-end edge on the button's inline-end edge, [gap]
/// below it, clamped inside the overlay.
///
/// Anchoring the end edge makes a flyout opened from the PR rail grow toward
/// the page in both directions: leftwards from a trailing rail, and (under
/// RTL, where the rail leads) rightwards.
Offset flyoutOffsetBelow({
  required RenderBox button,
  required RenderBox overlay,
  required double width,
  required TextDirection textDirection,
  double gap = 8,
}) {
  // Physical overlay coordinates: the end edge is mirrored by hand under RTL.
  final rtl = textDirection == TextDirection.rtl;
  final corner = button.localToGlobal(
    Offset(rtl ? 0 : button.size.width, button.size.height),
    ancestor: overlay,
  );
  final maxLeft = (overlay.size.width - width).clamp(0.0, double.infinity);
  final left = (rtl ? corner.dx : corner.dx - width).clamp(0.0, maxLeft);
  return Offset(left, corner.dy + gap);
}
