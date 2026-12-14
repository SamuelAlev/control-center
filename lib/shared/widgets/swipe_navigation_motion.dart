import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/shared/widgets/navigation_history_stack.dart';
import 'package:flutter/widgets.dart';

/// Where a swipe is in its life.
enum SwipePhase {
  /// Nothing in flight.
  idle,

  /// The page follows the fingers.
  dragging,

  /// The fingers lifted; the page runs to its end or back to rest.
  settling,

  /// The router is moving, or has moved: the destination's picture covers the
  /// page and fades to the live one.
  revealing,
}

/// The motion of one two-finger history swipe: follow, settle, commit, reveal.
///
/// Owns no navigation. When a swipe commits it calls [onCommit] and holds the
/// destination's picture over the page until [arrived] says the router
/// landed, or [arrivalPatience] runs out.
class SwipeMotion extends ChangeNotifier {
  /// Creates the motion. [reduced] reads the reduced-motion preference when
  /// an animation starts.
  SwipeMotion({
    required TickerProvider vsync,
    required this.onCommit,
    required this.reduced,
  }) : progress = AnimationController(vsync: vsync),
       reveal = AnimationController(vsync: vsync);

  /// Steps history once a swipe has run to its end.
  final void Function({required bool back}) onCommit;

  /// Whether travel is suppressed.
  final bool Function() reduced;

  /// How far the swipe has come, 0 to 1.
  final AnimationController progress;

  /// Opacity of the picture left over the live destination.
  final AnimationController reveal;

  /// Past the middle a release commits.
  static const double commitAt = 0.5;

  /// A flick this fast (logical pixels a second) commits from anywhere.
  static const double flick = 500;

  /// How long a committed swipe waits for the router before it shows the page
  /// regardless.
  static const Duration arrivalPatience = Duration(milliseconds: 800);

  SwipePhase _phase = SwipePhase.idle;
  bool _awaitingArrival = false;
  Timer? _arrivalTimer;
  NavigationPagePicture? _cover;

  /// The current phase.
  SwipePhase get phase => _phase;

  /// Back pulls the current page away; Forward slides the next one over it.
  bool back = true;

  /// Whether history has a page in the swipe's direction.
  bool hasTarget = false;

  /// +1 when the fingers move toward positive x, -1 otherwise.
  double sign = 1;

  /// The destination's picture, owned by the motion while a swipe lasts.
  NavigationPagePicture? get cover => _cover;

  /// Everything a frame depends on.
  late final Listenable frames = Listenable.merge([this, progress, reveal]);

  /// Whether a new swipe may start. One that arrives while the last picture
  /// is still fading ends the fade.
  bool makeRoom() {
    if (_phase == SwipePhase.revealing && !_awaitingArrival) {
      reset();
    }
    return _phase == SwipePhase.idle;
  }

  /// Sets up a swipe that was just decided. [cover] is owned from here on.
  void prepare({
    required bool back,
    required bool hasTarget,
    required double sign,
    required NavigationPagePicture? cover,
  }) {
    _cover?.image.dispose();
    _cover = cover;
    this.back = back;
    this.hasTarget = hasTarget;
    this.sign = sign;
  }

  /// The swipe won its gesture: the page follows from here.
  void start() {
    progress.value = 0;
    _setPhase(SwipePhase.dragging);
  }

  /// Moves the page to [fraction] of the pane.
  void dragTo(double fraction) {
    if (_phase == SwipePhase.dragging) {
      progress.value = fraction.clamp(0.0, 1.0);
    }
  }

  /// The fingers lifted, moving at [along] logical pixels a second in the
  /// swipe's direction.
  void release(double along) {
    final commit =
        hasTarget &&
        along > -flick / 2 &&
        (progress.value > commitAt || (along > flick && progress.value > 0.04));
    _settle(commit: commit);
  }

  /// The swipe was taken away: back to rest.
  void cancel() => _settle(commit: false);

  /// The router landed on a page. A committed swipe starts its fade; any
  /// other swipe in flight has nothing left to slide and ends.
  void arrived() {
    if (_phase == SwipePhase.revealing) {
      _startReveal();
    } else if (_phase != SwipePhase.idle) {
      reset();
    }
  }

  /// Back to rest, at once.
  void reset() {
    _arrivalTimer?.cancel();
    _arrivalTimer = null;
    _awaitingArrival = false;
    progress.stop();
    reveal.stop();
    _cover?.image.dispose();
    _cover = null;
    progress.value = 0;
    reveal.value = 0;
    _setPhase(SwipePhase.idle);
  }

  void _setPhase(SwipePhase phase) {
    if (_phase != phase) {
      _phase = phase;
      notifyListeners();
    }
  }

  void _settle({required bool commit}) {
    if (_phase != SwipePhase.dragging) {
      return;
    }
    final target = commit ? 1.0 : 0.0;
    final remaining = (target - progress.value).abs();
    void done() {
      if (_phase != SwipePhase.settling) {
        return;
      }
      if (commit) {
        _commit();
      } else {
        reset();
      }
    }

    _setPhase(SwipePhase.settling);
    if (remaining == 0) {
      done();
      return;
    }
    final full = commit ? CcMotion.slow : CcMotion.slowExit;
    final duration = reduced()
        ? CcMotion.fade
        : Duration(
            milliseconds: (full.inMilliseconds * remaining).round().clamp(
              CcMotion.fast.inMilliseconds,
              full.inMilliseconds,
            ),
          );
    unawaited(
      progress
          .animateTo(target, duration: duration, curve: CcMotion.emphasized)
          .whenComplete(done),
    );
  }

  /// The slide is over: step history, keeping the picture over the page until
  /// the live one has arrived.
  void _commit() {
    _awaitingArrival = true;
    reveal.value = 1;
    progress.value = 0;
    _setPhase(SwipePhase.revealing);
    _arrivalTimer = Timer(arrivalPatience, _startReveal);
    onCommit(back: back);
  }

  void _startReveal() {
    _arrivalTimer?.cancel();
    _arrivalTimer = null;
    if (_phase != SwipePhase.revealing || !_awaitingArrival) {
      return;
    }
    _awaitingArrival = false;
    unawaited(
      reveal
          .animateTo(
            0,
            duration: reduced() ? CcMotion.fade : CcMotion.moderateExit,
            curve: CcMotion.standard,
          )
          .whenComplete(() {
            if (_phase == SwipePhase.revealing) {
              reset();
            }
          }),
    );
  }

  @override
  void dispose() {
    _arrivalTimer?.cancel();
    _cover?.image.dispose();
    _cover = null;
    progress.dispose();
    reveal.dispose();
    super.dispose();
  }
}
