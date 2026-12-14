import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/shared/widgets/history_scroll_memory.dart';
import 'package:control_center/shared/widgets/mouse_navigation_handler.dart';
import 'package:control_center/shared/widgets/navigation_history_stack.dart';
import 'package:control_center/shared/widgets/swipe_between_pages_setting.dart';
import 'package:control_center/shared/widgets/swipe_navigation_gesture.dart';
import 'package:control_center/shared/widgets/swipe_navigation_layers.dart';
import 'package:control_center/shared/widgets/swipe_navigation_motion.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The routed page, with the browser's two-finger swipe: fingers to the side
/// step Back or Forward through [navigationHistoryProvider], and the page
/// follows them.
///
/// Back pulls the current page away over a picture of the one behind it;
/// Forward slides the next page's picture in over the current one. The
/// pictures are taken as each page is left (see [NavigationPagePicture]); a
/// page with none shows the page background. Once the swipe commits, the
/// router moves and the picture fades to the live page, whose scroll offsets
/// are put back by [HistoryScrollMemory].
///
/// Desktop only. On the web the browser owns history gestures, and phones
/// have route transitions of their own.
class SwipeNavigationPane extends ConsumerStatefulWidget {
  /// Wraps the routed page [child].
  const SwipeNavigationPane({
    super.key,
    required this.child,
    this.systemSetting = systemAllowsSwipeBetweenPages,
  });

  /// The routed page.
  final Widget child;

  /// Reads the system's "Swipe between pages" setting.
  final bool Function() systemSetting;

  /// Whether this platform gets the swipe.
  static bool get supported =>
      !kIsWeb &&
      switch (defaultTargetPlatform) {
        TargetPlatform.macOS ||
        TargetPlatform.windows ||
        TargetPlatform.linux => true,
        TargetPlatform.android ||
        TargetPlatform.iOS ||
        TargetPlatform.fuchsia => false,
      };

  @override
  ConsumerState<SwipeNavigationPane> createState() =>
      _SwipeNavigationPaneState();
}

class _SwipeNavigationPaneState extends ConsumerState<SwipeNavigationPane>
    with TickerProviderStateMixin
    implements NavigationHistoryPane {
  final GlobalKey _pageKey = GlobalKey();
  late final HistoryScrollMemory _scroll = HistoryScrollMemory(
    () => _pageKey.currentContext as Element?,
  );
  late final SwipeMotion _motion = SwipeMotion(
    vsync: this,
    reduced: () => mounted && CcMotion.reduced(context),
    onCommit: ({required back}) =>
        back ? _history.goBack() : _history.goForward(),
  );
  late final NavigationHistoryController _history;
  SwipeNavigationRecognizer? _recognizer;
  DesignSystemTokens? _tokens;

  @override
  void initState() {
    super.initState();
    _history = ref.read(navigationHistoryProvider.notifier);
    if (SwipeNavigationPane.supported) {
      _history.attachPane(this);
      unawaited(refreshSwipeBetweenPagesSetting());
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final tokens = context.designSystem;
    if (_tokens != null && tokens != _tokens) {
      // Pictures drawn in the old theme would flash it during a swipe.
      _history.dropPictures();
    }
    _tokens = tokens;
  }

  @override
  void dispose() {
    _history.detachPane(this);
    _scroll.cancel();
    _motion.dispose();
    super.dispose();
  }

  Size? get _paneSize {
    final box = context.findRenderObject();
    return box is RenderBox && box.hasSize ? box.size : null;
  }

  // ── History side ─────────────────────────────────────────────────────────

  @override
  NavigationPageMemento? capture() {
    final size = _paneSize;
    if (!mounted || size == null) {
      return null;
    }
    // No picture for someone who has the swipe turned off: nothing would
    // ever show it.
    final page = _pageKey.currentContext?.findRenderObject();
    final image = page is RenderPageCapture && widget.systemSetting()
        ? page.capture(View.of(context).devicePixelRatio)
        : null;
    return NavigationPageMemento(
      picture: image == null
          ? null
          : NavigationPagePicture(
              image: image,
              size: size,
              appearance: _tokens,
            ),
      scrollOffsets: _scroll.capture(),
    );
  }

  @override
  void arrived(NavigationEntry entry, {required bool restore}) {
    // The page is live again; what it left behind is out of date.
    final offsets = entry.scrollOffsets;
    entry
      ..dropPicture()
      ..scrollOffsets = const [];
    // Called while the history handler builds: act once the frame is done.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _scroll.cancel();
      if (restore) {
        _scroll.restore(offsets);
      }
      _motion.arrived();
    });
  }

  // ── Gesture side ─────────────────────────────────────────────────────────

  bool _decide(Offset position, double dx) {
    if (!_motion.makeRoom() || !widget.systemSetting()) {
      return false;
    }
    final result = HitTestResult();
    GestureBinding.instance.hitTestInView(
      result,
      position,
      View.of(context).viewId,
    );
    final targets = {for (final entry in result.path) entry.target};
    if (swipeBelongsUnderPointer(context as Element, targets, dx)) {
      return false;
    }
    // Content following the fingers to the right uncovers what came before in
    // a left-to-right layout, and what comes next in a right-to-left one.
    final back = (dx > 0) == (Directionality.of(context) == TextDirection.ltr);
    final target = back ? _history.backTarget : _history.forwardTarget;
    if (target == null && CcMotion.reduced(context)) {
      return false;
    }
    final picture = target?.picture;
    _motion.prepare(
      back: back,
      hasTarget: target != null,
      sign: dx.sign,
      cover: picture != null && picture.drawnIn(_tokens)
          ? picture.share()
          : null,
    );
    return true;
  }

  void _onStart() {
    _scroll.cancel();
    _motion.start();
  }

  void _onUpdate(double dx) {
    final width = _paneSize?.width ?? 0;
    if (width > 0) {
      _motion.dragTo(dx * _motion.sign / width);
    }
  }

  // ── Build ────────────────────────────────────────────────────────────────

  SwipeFrame _frame(BuildContext context) {
    final tokens = context.designSystem;
    // Only without a theme above, which the app never is.
    final dark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    return SwipeFrame(
      back: _motion.back,
      hasTarget: _motion.hasTarget,
      reduced: CcMotion.reduced(context),
      revealing: _motion.phase == SwipePhase.revealing,
      sign: _motion.sign,
      progress: _motion.progress.value,
      reveal: _motion.reveal.value,
      picture: _motion.cover,
      rtl: Directionality.of(context) == TextDirection.rtl,
      shade: AppShadows.golden.first.color.withValues(alpha: 1),
      background:
          tokens?.canvas ??
          (dark ? const Color(0xFF161514) : const Color(0xFFFCFBF9)),
      gap:
          tokens?.surface ??
          (dark ? const Color(0xFF1F1F1F) : const Color(0xFFF2F0E9)),
      hairline:
          tokens?.borderSecondary ??
          (dark ? const Color(0xFF2E2C29) : const Color(0xFFE8E5DC)),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!SwipeNavigationPane.supported) {
      return widget.child;
    }
    return RawGestureDetector(
      behavior: HitTestBehavior.translucent,
      gestures: {
        SwipeNavigationRecognizer:
            GestureRecognizerFactoryWithHandlers<SwipeNavigationRecognizer>(
              () => SwipeNavigationRecognizer(debugOwner: this),
              (recognizer) => (_recognizer = recognizer)
                ..onDecide = _decide
                ..onStart = _onStart
                ..onUpdate = _onUpdate
                ..onEnd = ((velocity) =>
                    _motion.release(velocity * _motion.sign))
                ..onCancel = _motion.cancel,
            ),
      },
      child: Listener(
        // Any input of the person's own ends the scroll put-back: it must
        // never fight them. Updates go to the recognizer ahead of the ones
        // under the pointer (see [SwipeNavigationRecognizer.preview]).
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) => _scroll.cancel(),
        onPointerSignal: (_) => _scroll.cancel(),
        onPointerPanZoomStart: (_) {
          _scroll.cancel();
          unawaited(refreshSwipeBetweenPagesSetting());
        },
        onPointerPanZoomUpdate: (event) => _recognizer?.preview(event),
        child: ListenableBuilder(
          listenable: _motion.frames,
          child: PageCaptureBoundary(key: _pageKey, child: widget.child),
          builder: (context, page) {
            final idle = _motion.phase == SwipePhase.idle;
            return SwipeSurface(
              frame: idle ? null : _frame(context),
              // The page takes no input while it is not where it looks.
              child: IgnorePointer(ignoring: !idle, child: page),
            );
          },
        ),
      ),
    );
  }
}
