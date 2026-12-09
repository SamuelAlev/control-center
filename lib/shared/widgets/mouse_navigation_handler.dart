import 'dart:async';
import 'dart:math';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Immutable snapshot of the navigation history state.
class NavigationHistoryState {
  /// Creates a [NavigationHistoryState].
  const NavigationHistoryState({
    this.canGoBack = false,
    this.canGoForward = false,
  });

  /// Whether backward navigation is available.
  final bool canGoBack;

  /// Whether forward navigation is available.
  final bool canGoForward;
}

/// Controller that tracks browser-style navigation history for mouse buttons.
class NavigationHistoryController extends Notifier<NavigationHistoryState> {
  VoidCallback? _onGoBack;
  VoidCallback? _onGoForward;
  void Function(String location)? _onReplace;

  @override
  NavigationHistoryState build() => const NavigationHistoryState();

  /// Triggers the registered back-navigation callback.
  void goBack() => _onGoBack?.call();

  /// Triggers the registered forward-navigation callback.
  void goForward() => _onGoForward?.call();

  /// Moves to [location] in place of the current entry, so Back skips the page
  /// being left: `/new` becoming the id it was saved under. Returns whether a
  /// mounted [MouseNavigationHandler] handled the replacement.
  bool replace(String location) {
    final handler = _onReplace;
    if (handler == null) {
      return false;
    }
    handler(location);
    return true;
  }

  /// Steps back out of a page opened from [parent]: to wherever it was reached
  /// from, or to [parent] when nothing came before it (a restored or linked
  /// URL).
  void backOr(String parent) => state.canGoBack ? goBack() : replace(parent);

  /// Drops the callbacks a handler registered through [update], when they
  /// are still its own: a handler that replaced it has registered its own
  /// before this one is disposed, and those must stay.
  ///
  /// Without this the controller keeps calling into a disposed handler:
  /// [replace] reports a handler attached that cannot navigate.
  void detach(VoidCallback onGoBack) {
    if (_onGoBack != onGoBack) {
      return;
    }
    _onGoBack = null;
    _onGoForward = null;
    _onReplace = null;
  }

  /// Updates the navigation state and callbacks.
  void update({
    required bool canBack,
    required bool canForward,
    VoidCallback? onGoBack,
    VoidCallback? onGoForward,
    void Function(String location)? onReplace,
  }) {
    _onGoBack = onGoBack;
    _onGoForward = onGoForward;
    _onReplace = onReplace;
    if (state.canGoBack != canBack || state.canGoForward != canForward) {
      Future.microtask(() {
        state = NavigationHistoryState(
          canGoBack: canBack,
          canGoForward: canForward,
        );
      });
    }
  }
}

/// Riverpod provider for the [NavigationHistoryController].
final navigationHistoryProvider =
    NotifierProvider<NavigationHistoryController, NavigationHistoryState>(
      NavigationHistoryController.new,
    );

/// Listens to mouse button 4/5 (back/forward) events and delegates them to a [NavigationHistoryController].
class MouseNavigationHandler extends StatefulWidget {
  /// Creates a [MouseNavigationHandler].
  const MouseNavigationHandler({
    super.key,
    required this.child,
    this.historyController,
  });

  /// The child widget to wrap with mouse navigation handling.
  final Widget child;

  /// Optional external controller for navigation history state.
  final NavigationHistoryController? historyController;

  @override
  State<MouseNavigationHandler> createState() => _MouseNavigationHandlerState();
}

class _MouseNavigationHandlerState extends State<MouseNavigationHandler> {
  /// How many entries Back can reach. The stack grew with every navigation of
  /// a session that never restarts (a desktop app left open for days).
  static const int _maxBackEntries = 200;

  final List<String> _backStack = [];
  final List<String> _forwardStack = [];
  String? _currentRoute;
  bool _navigating = false;
  String? _replacing;

  bool _autoScrolling = false;
  Offset? _autoScrollOrigin;
  Offset? _currentMousePosition;
  ScrollableState? _autoScrollState;
  Timer? _autoScrollTimer;
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    _syncController();
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
    _overlayEntry?.remove();
    _overlayEntry = null;
    widget.historyController?.detach(_goBack);
    super.dispose();
  }

  void _pushBack(String location) {
    _backStack.add(location);
    if (_backStack.length > _maxBackEntries) {
      _backStack.removeAt(0);
    }
  }

  void _syncController() {
    widget.historyController?.update(
      canBack: _backStack.isNotEmpty,
      canForward: _forwardStack.isNotEmpty,
      onGoBack: _goBack,
      onGoForward: _goForward,
      onReplace: _replace,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Track the full URI (path + query), not matchedLocation: query-driven
    // state — a `?tab=` editor-tab switch on the space / PR detail pages,
    // a `?m=` permalink — is a real navigation the back/forward stack must
    // see. matchedLocation strips the query and would skip those entries.
    final location = GoRouterState.of(context).uri.toString();
    if (location != _currentRoute) {
      if (!_navigating) {
        if (_currentRoute != null) {
          _pushBack(_currentRoute!);
        }
        _forwardStack.clear();
      } else if (_replacing != null &&
          _backStack.isNotEmpty &&
          _backStack.last == location) {
        _backStack.removeLast();
      }
      _currentRoute = location;
      _navigating = false;
      _replacing = null;
    }
    _syncController();

    return Listener(
      onPointerDown: _onPointerDown,
      onPointerMove: _onPointerMove,
      behavior: HitTestBehavior.translucent,
      child: widget.child,
    );
  }

  void _onPointerDown(PointerDownEvent event) {
    if (_autoScrolling &&
        (event.buttons & kPrimaryMouseButton != 0 ||
            event.buttons & kSecondaryMouseButton != 0)) {
      _stopAutoScroll();
      return;
    }

    // On the web the browser natively handles the mouse back/forward buttons as
    // history navigation. Intercepting them here too double-navigates: the
    // browser steps back while this handler also navigates from the new
    // position — which shows up as a flash of the previous page that snaps back
    // to the current one. Let the browser own them on web; the in-app history
    // stack (and the title-bar back/forward buttons it powers) still work.
    if (event.buttons & kBackMouseButton != 0) {
      if (!kIsWeb) {
        _goBack();
      }
    } else if (event.buttons & kForwardMouseButton != 0) {
      if (!kIsWeb) {
        _goForward();
      }
    } else if (event.buttons & kTertiaryButton != 0) {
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

  void _goBack() {
    if (!mounted) {
      return;
    }
    final router = GoRouter.of(context);
    if (_backStack.isNotEmpty) {
      _forwardStack.add(_currentRoute!);
      final target = _backStack.removeLast();
      _navigating = true;
      router.go(target);
    } else if (router.canPop()) {
      _navigating = true;
      router.pop();
    } else {
      // Fall back to the active workspace's inbox (the in-shell home).
      final wsId = GoRouterState.of(context).pathParameters['workspaceId'];
      final home = wsId == null ? workspaceListRoute : inboxRoute(wsId);
      if (_currentRoute != home) {
        _navigating = true;
        router.go(home);
      }
    }
  }

  void _goForward() {
    if (!mounted) {
      return;
    }
    if (_forwardStack.isNotEmpty) {
      final router = GoRouter.of(context);
      _pushBack(_currentRoute!);
      final target = _forwardStack.removeLast();
      _navigating = true;
      router.go(target);
    }
  }

  void _replace(String location) {
    if (!mounted || location == _currentRoute || location == _replacing) {
      return;
    }
    final router = GoRouter.of(context);
    _replacing = location;
    _navigating = true;
    // Neglected so the browser's own history drops the entry too.
    Router.neglect(context, () => router.go(location));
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
