import 'dart:async';
import 'dart:math';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Middle-click autoscroll: a click of the wheel over a scrollable pins an
/// origin, and the scrollable then follows the pointer's distance from it
/// until the next click.
class MiddleClickAutoScroll extends StatefulWidget {
  /// Adds autoscroll to [child].
  const MiddleClickAutoScroll({super.key, required this.child});

  /// The subtree whose scrollables can be autoscrolled.
  final Widget child;

  @override
  State<MiddleClickAutoScroll> createState() => _MiddleClickAutoScrollState();
}

class _MiddleClickAutoScrollState extends State<MiddleClickAutoScroll> {
  bool _autoScrolling = false;
  Offset? _autoScrollOrigin;
  Offset? _currentMousePosition;
  ScrollableState? _autoScrollState;
  Timer? _autoScrollTimer;
  OverlayEntry? _overlayEntry;

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
    _overlayEntry?.remove();
    _overlayEntry = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: _onPointerDown,
    onPointerMove: _onPointerMove,
    behavior: HitTestBehavior.translucent,
    child: widget.child,
  );

  void _onPointerDown(PointerDownEvent event) {
    if (_autoScrolling &&
        (event.buttons & kPrimaryMouseButton != 0 ||
            event.buttons & kSecondaryMouseButton != 0)) {
      _stopAutoScroll();
      return;
    }
    if (event.buttons & kTertiaryButton != 0) {
      if (_autoScrolling) {
        _stopAutoScroll();
      } else {
        _startAutoScroll(event.position);
      }
    }
  }

  void _onPointerMove(PointerMoveEvent event) {
    if (_autoScrolling) {
      _currentMousePosition = event.position;
    }
  }

  void _startAutoScroll(Offset position) {
    final state = _findScrollableAtPosition(position, View.of(context).viewId);
    if (state == null) {
      return;
    }

    _autoScrolling = true;
    _autoScrollOrigin = position;
    _currentMousePosition = position;
    _autoScrollState = state;

    _showOverlay(position);
    _autoScrollTimer = Timer.periodic(
      const Duration(milliseconds: 16),
      (_) => _applyAutoScroll(),
    );
  }

  void _stopAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
    _hideOverlay();
    if (mounted) {
      setState(() {
        _autoScrolling = false;
        _autoScrollOrigin = null;
        _currentMousePosition = null;
        _autoScrollState = null;
      });
    }
  }

  void _showOverlay(Offset position) {
    final tokens = context.designSystem;
    final entry = OverlayEntry(
      builder: (_) => IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              left: position.dx - 16,
              top: position.dy - 16,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (tokens?.fg ?? const Color(0xFF1F1F1F)).withValues(
                    alpha: 0.5,
                  ),
                  border: Border.all(
                    color: tokens?.accent ?? const Color(0xFFFFFFFF),
                    width: 2,
                  ),
                ),
                child: const Icon(
                  AppIcons.move,
                  color: Color(0xFFFFFFFF),
                  size: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
    _overlayEntry = entry;
    Overlay.of(context).insert(entry);
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _applyAutoScroll() {
    if (_autoScrollOrigin == null ||
        _currentMousePosition == null ||
        _autoScrollState == null ||
        !_autoScrollState!.mounted) {
      _stopAutoScroll();
      return;
    }

    final dx = _currentMousePosition!.dx - _autoScrollOrigin!.dx;
    final dy = _currentMousePosition!.dy - _autoScrollOrigin!.dy;
    final distance = sqrt(dx * dx + dy * dy);

    if (distance < 10) {
      return;
    }

    final speed = distance * 0.15;
    final position = _autoScrollState!.position;

    if (!_autoScrollState!.position.hasContentDimensions) {
      return;
    }

    final axis = _autoScrollState!.position.axis;
    final delta = axis == Axis.horizontal
        ? (dx / distance) * speed
        : (dy / distance) * speed;

    final target = (position.pixels + delta).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    position.jumpTo(target);
  }

  ScrollableState? _findScrollableAtPosition(Offset position, int viewId) {
    final hitTestResult = HitTestResult();
    GestureBinding.instance.hitTestInView(hitTestResult, position, viewId);

    RenderBox? hitBox;
    for (final entry in hitTestResult.path.toList().reversed) {
      if (entry.target is RenderBox) {
        hitBox = entry.target as RenderBox;
        break;
      }
    }
    if (hitBox == null) {
      return null;
    }

    RenderObject? viewportRender;
    RenderObject? render = hitBox;
    while (render != null) {
      if (render is RenderAbstractViewport) {
        viewportRender = render;
        break;
      }
      render = render.parent;
    }
    if (viewportRender == null) {
      return null;
    }

    final rootContext = rootNavigatorKey.currentContext;
    if (rootContext == null) {
      return null;
    }

    Element? viewportElement;
    void search(Element element) {
      if (viewportElement != null) {
        return;
      }
      if (element is RenderObjectElement &&
          element.renderObject == viewportRender) {
        viewportElement = element;
        return;
      }
      element.visitChildren(search);
    }

    (rootContext as Element).visitChildren(search);
    if (viewportElement == null) {
      return null;
    }

    ScrollableState? result;
    viewportElement!.visitAncestorElements((element) {
      if (element.widget is Scrollable) {
        result = (element as StatefulElement).state as ScrollableState;
        return false;
      }
      return true;
    });
    return result;
  }
}
