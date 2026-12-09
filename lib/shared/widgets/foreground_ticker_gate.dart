import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// [TickerMode] off in a main window nobody can see.
///
/// macOS keeps rasterizing scheduled frames into a covered window — native
/// surfaces balloon. Tickers run while the app is
/// [AppLifecycleState.resumed], and under [AppLifecycleState.inactive] only
/// while [onScreenWhileInactive] says the window is really on screen: another
/// app taking focus is not a reason to freeze a window that sits right beside
/// it. Main windows only: HUD windows are always on top and stay ungated.
/// Deeper states disable frames outright; they are still tracked so the resume
/// state is correct.
class ForegroundTickerGate extends StatefulWidget {
  /// Creates a [ForegroundTickerGate].
  const ForegroundTickerGate({
    super.key,
    required this.onScreenWhileInactive,
    required this.child,
  });

  /// Whether the window is on screen (not covered, minimized or hidden) as the
  /// platform reports it for the window itself. Only consulted under
  /// [AppLifecycleState.inactive]; a constant false mutes on every unfocus.
  final ValueListenable<bool> onScreenWhileInactive;

  /// The subtree whose tickers are muted while its window cannot be seen.
  final Widget child;

  @override
  State<ForegroundTickerGate> createState() => _ForegroundTickerGateState();
}

class _ForegroundTickerGateState extends State<ForegroundTickerGate>
    with WidgetsBindingObserver {
  late bool _enabled;

  // `lifecycleState` is null until the platform reports the first state; at
  // launch the window is foreground by definition. Reading it (instead of
  // assuming) keeps a hot restart performed while backgrounded from
  // resurrecting the tickers.
  //
  // Only `resumed` and an on-screen `inactive` present frames the user can
  // see. `hidden` (Cmd+H, every window covered) and `paused`/`detached` (the
  // engine going away) must stop ticker-driven frame production.
  bool _compute() => switch (WidgetsBinding.instance.lifecycleState) {
    null || AppLifecycleState.resumed => true,
    AppLifecycleState.inactive => widget.onScreenWhileInactive.value,
    _ => false,
  };

  @override
  void initState() {
    super.initState();
    _enabled = _compute();
    WidgetsBinding.instance.addObserver(this);
    widget.onScreenWhileInactive.addListener(_sync);
  }

  @override
  void didUpdateWidget(covariant ForegroundTickerGate oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.onScreenWhileInactive != widget.onScreenWhileInactive) {
      oldWidget.onScreenWhileInactive.removeListener(_sync);
      widget.onScreenWhileInactive.addListener(_sync);
      _enabled = _compute();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => _sync();

  void _sync() {
    final enabled = _compute();
    if (enabled != _enabled) {
      setState(() => _enabled = enabled);
    }
  }

  @override
  void dispose() {
    widget.onScreenWhileInactive.removeListener(_sync);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      TickerMode(enabled: _enabled, child: widget.child);
}
