import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Reports a right-click (secondary button press) on [child] and nothing else.
///
/// For content that must stay inert to the primary button: in the title bar a
/// `GestureDetector` or `Listener` counts as pressable, so `WindowDragArea`
/// stops moving the window from it, even when it only listens for the
/// secondary button. This region is neither, so the window still drags and
/// double-click zooms from the content it wraps.
///
/// Pointer only: it adds nothing to semantics, so offer the same action from
/// a control beside it.
class SecondaryPressRegion extends SingleChildRenderObjectWidget {
  /// Creates a [SecondaryPressRegion].
  const SecondaryPressRegion({
    super.key,
    required this.onSecondaryPress,
    super.child,
  });

  /// Called with the pointer's global position as the secondary button goes
  /// down over the region.
  final ValueChanged<Offset> onSecondaryPress;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderSecondaryPressRegion(onSecondaryPress);

  @override
  void updateRenderObject(
    BuildContext context,
    covariant RenderObject renderObject,
  ) {
    (renderObject as _RenderSecondaryPressRegion).onSecondaryPress =
        onSecondaryPress;
  }
}

class _RenderSecondaryPressRegion extends RenderProxyBoxWithHitTestBehavior {
  _RenderSecondaryPressRegion(this.onSecondaryPress)
    : super(behavior: HitTestBehavior.opaque);

  ValueChanged<Offset> onSecondaryPress;

  @override
  void handleEvent(PointerEvent event, covariant HitTestEntry entry) {
    if (event is PointerDownEvent && event.buttons == kSecondaryButton) {
      onSecondaryPress(event.position);
    }
  }
}
