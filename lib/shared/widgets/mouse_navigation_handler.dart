import 'dart:async';

import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/widgets/middle_click_auto_scroll.dart';
import 'package:control_center/shared/widgets/navigation_history_stack.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/gestures.dart';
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

/// The routed page's side of history: it knows what the page looks like and
/// where it is scrolled, which the history keeps for the way back.
abstract interface class NavigationHistoryPane {
  /// What the page on screen leaves behind, taken just before it is left.
  NavigationPageMemento? capture();

  /// The router landed on [entry]. With [restore] it was reached by Back or
  /// Forward and gets its scroll offsets back.
  void arrived(NavigationEntry entry, {required bool restore});
}

/// Controller that tracks browser-style navigation history: the title-bar
/// arrows, the mouse's back/forward buttons and the two-finger swipe.
class NavigationHistoryController extends Notifier<NavigationHistoryState> {
  VoidCallback? _onGoBack;
  VoidCallback? _onGoForward;
  void Function(String location)? _onReplace;
  NavigationHistoryStack? _stack;
  NavigationHistoryPane? _pane;

  /// The page Back lands on, when there is one.
  NavigationEntry? get backTarget => _stack?.backTarget;

  /// The page Forward lands on, when there is one.
  NavigationEntry? get forwardTarget => _stack?.forwardTarget;

  /// Registers the routed page's pane.
  // A method, not a setter: it pairs with [detachPane].
  // ignore: use_setters_to_change_properties
  void attachPane(NavigationHistoryPane pane) => _pane = pane;

  /// Drops [pane] when it is still the registered one.
  void detachPane(NavigationHistoryPane pane) {
    if (identical(_pane, pane)) {
      _pane = null;
    }
  }

  /// What the page on screen leaves behind, for the entry being left.
  NavigationPageMemento? captureLeaving() => _pane?.capture();

  /// Tells the pane the router landed on [entry].
  void announceArrival(NavigationEntry entry, {required bool restore}) =>
      _pane?.arrived(entry, restore: restore);

  /// Frees every kept picture: the pane changed theme.
  void dropPictures() => _stack?.dropPictures();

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
    _stack = null;
  }

  /// Updates the navigation state and callbacks.
  void update({
    required bool canBack,
    required bool canForward,
    VoidCallback? onGoBack,
    VoidCallback? onGoForward,
    void Function(String location)? onReplace,
    NavigationHistoryStack? stack,
  }) {
    _stack = stack;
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

/// Tracks the shell's back/forward history for a [NavigationHistoryController]
/// and steps it on mouse buttons 4/5. Also hosts [MiddleClickAutoScroll].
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
  final NavigationHistoryStack _stack = NavigationHistoryStack();
  String? _currentRoute;
  bool _navigating = false;
  bool _stepping = false;
  String? _replacing;

  @override
  void initState() {
    super.initState();
    _syncController();
  }

  @override
  void dispose() {
    widget.historyController?.detach(_goBack);
    _stack.dispose();
    super.dispose();
  }

  /// Keeps the page on screen's picture and scroll offsets on its entry.
  /// Runs before the page is replaced, while it is still what was painted.
  void _rememberLeaving() {
    final memento = widget.historyController?.captureLeaving();
    if (memento == null) {
      return;
    }
    final leaving = _stack.current;
    if (leaving == null) {
      memento.picture?.image.dispose();
    } else {
      leaving.remember(memento);
    }
  }

  void _syncController() {
    widget.historyController?.update(
      canBack: _stack.canGoBack,
      canForward: _stack.canGoForward,
      onGoBack: _goBack,
      onGoForward: _goForward,
      onReplace: _replace,
      stack: _stack,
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
      final stepped = _navigating && _stepping;
      if (!_navigating) {
        if (_currentRoute != null) {
          _rememberLeaving();
        }
        _stack.visit(location);
      } else {
        _stack.land(location, replaced: _replacing != null);
      }
      _currentRoute = location;
      _navigating = false;
      _stepping = false;
      _replacing = null;
      final landed = _stack.current;
      if (landed != null) {
        widget.historyController?.announceArrival(landed, restore: stepped);
      }
    }
    _syncController();

    return Listener(
      onPointerDown: _onPointerDown,
      behavior: HitTestBehavior.translucent,
      child: MiddleClickAutoScroll(child: widget.child),
    );
  }

  void _onPointerDown(PointerDownEvent event) {
    // On the web the browser natively handles the mouse back/forward buttons as
    // history navigation. Intercepting them here too double-navigates: the
    // browser steps back while this handler also navigates from the new
    // position — which shows up as a flash of the previous page that snaps back
    // to the current one. Let the browser own them on web; the in-app history
    // stack (and the title-bar back/forward buttons it powers) still work.
    if (kIsWeb) {
      return;
    }
    if (event.buttons & kBackMouseButton != 0) {
      _goBack();
    } else if (event.buttons & kForwardMouseButton != 0) {
      _goForward();
    }
  }

  void _goBack() {
    if (!mounted) {
      return;
    }
    final router = GoRouter.of(context);
    if (_stack.canGoBack) {
      _rememberLeaving();
      final target = _stack.stepBack()!;
      _navigating = true;
      _stepping = true;
      router.go(target.location);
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
    if (_stack.canGoForward) {
      final router = GoRouter.of(context);
      _rememberLeaving();
      final target = _stack.stepForward()!;
      _navigating = true;
      _stepping = true;
      router.go(target.location);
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
}
