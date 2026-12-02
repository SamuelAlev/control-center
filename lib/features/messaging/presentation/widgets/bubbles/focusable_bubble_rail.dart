part of 'focusable_bubble.dart';

/// The two reasons the rail shows that come from the message itself: the
/// pointer over it, or keyboard focus on it or one of its actions. The message
/// is a Tab stop, so the rail has to show for focus as well as hover, or the
/// next Tab could never reach it (a hidden rail is out of traversal).
mixin _RailReveal on ConsumerState<FocusableBubble> {
  bool _hoverBubble = false;

  /// Sampled when focus arrives, like [FocusRing]: a clicked rail action takes
  /// focus too, and must not pin the rail open once the pointer leaves.
  bool _focusWithin = false;

  /// Recomputes whether the rail shows.
  void _sync();

  void _setHoverBubble(bool value) {
    if (_hoverBubble == value) {
      return;
    }
    _hoverBubble = value;
    _sync();
  }

  // Focus reports descendants too, so Tab from the message into the rail keeps
  // it shown.
  void _onFocusChange(bool focused) {
    final value = focused && FocusModality.instance.isKeyboard;
    if (_focusWithin == value) {
      return;
    }
    _focusWithin = value;
    _sync();
  }
}

/// The action rail: one row of icons directly under the message.
///
/// Its height is reserved unconditionally — the strip occupies the same
/// [_railItemExtent] whether or not the pointer is on the message, so revealing
/// it moves nothing in the feed. That is the whole reason it is laid out here
/// rather than floated beside the message in the app Overlay, which is what it
/// used to be: an overlay costs no space, but it also has to be chased across
/// scroll ticks, kept alive while the cursor crosses the dead pixels between
/// the message and the icons, and de-duplicated against every other rail. In
/// flow, inside the message's own hover region, none of that exists.
///
/// The icons themselves are built on the first reveal and kept from then on.
/// Up to seven tooltips, tappables and focus nodes per row, for every row the
/// feed builds, were the bulk of a row's element count — for a toolbar most
/// rows never show. The reserved box is what keeps the layout still, not the
/// icons inside it.
class _Rail extends StatefulWidget {
  const _Rail({
    required this.revealed,
    required this.actions,
    required this.reserveWidth,
  });

  /// Whether the icons are showing. Only this subtree listens, so a hover never
  /// rebuilds the message body.
  final ValueListenable<bool> revealed;

  final List<Widget> actions;

  /// Whether the strip also holds its full width while hidden. A rail that
  /// shares a wrapping line with other content needs it: growing from nothing
  /// on reveal could push it, or its neighbours, onto another line.
  final bool reserveWidth;

  @override
  State<_Rail> createState() => _RailState();
}

class _RailState extends State<_Rail> {
  /// Whether the icons have been built (first reveal onward).
  bool _materialized = false;

  /// True for the single frame the icons are first laid down transparent, so
  /// the first reveal fades in like every later one.
  bool _priming = false;

  @override
  Widget build(BuildContext context) {
    return Align(
      // Shrink-wraps, so a parent that hands down a tight width (a stretching
      // column) cannot widen the strip past its icons.
      widthFactor: 1,
      heightFactor: 1,
      alignment: AlignmentDirectional.centerStart,
      child: SizedBox(
        height: _railItemExtent,
        width: widget.reserveWidth
            ? widget.actions.length * _railItemExtent
            : null,
        child: ValueListenableBuilder<bool>(
          valueListenable: widget.revealed,
          builder: (context, revealed, _) {
            if (!_materialized) {
              if (!revealed) {
                return const SizedBox.shrink();
              }
              _materialized = true;
              _priming = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() => _priming = false);
                }
              });
            }
            final shown = revealed && !_priming;
            return ExcludeSemantics(
              excluding: !shown,
              // A hidden rail must not be clickable and must not add a tab
              // stop: seven invisible buttons per message would otherwise put
              // hundreds of them between a keyboard user and the composer.
              child: ExcludeFocus(
                excluding: !shown,
                child: IgnorePointer(
                  ignoring: !shown,
                  child: AnimatedOpacity(
                    opacity: shown ? 1 : 0,
                    duration: CcMotion.resolve(context, CcMotion.fast),
                    curve: CcMotion.standard,
                    // The same action instances every reveal, so a reveal
                    // rebuilds the opacity wrappers alone, never the icons or
                    // their hit regions.
                    child: RepaintBoundary(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: widget.actions,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Hands the rail of an inline-rail [FocusableBubble] down to its child.
class _RailScope extends InheritedWidget {
  const _RailScope({required this.rail, required super.child});

  /// The rail, or null when the message has no actions.
  final Widget? rail;

  @override
  bool updateShouldNotify(_RailScope oldWidget) => rail != oldWidget.rail;
}

/// Where a [FocusableBubble] built with `inlineRail` lays out its action rail.
///
/// Holds the rail's full footprint whether or not the icons are showing.
/// Outside such a bubble, or for a message with no actions, it takes no space.
class BubbleRailSlot extends StatelessWidget {
  /// Creates a [BubbleRailSlot].
  const BubbleRailSlot({super.key});

  @override
  Widget build(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_RailScope>()?.rail ??
      const SizedBox.shrink();
}
