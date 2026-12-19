part of 'space_flyout.dart';

/// Closest the flyout comes to the window's top and bottom.
const double _kViewportInset = AppSpacing.sm;

/// The panel in the overlay: fades in where its first row is, then slides
/// to each next one.
class _Flyout extends StatelessWidget {
  const _Flyout(this.shown);

  final ValueListenable<_Shown?> shown;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return ValueListenableBuilder<_Shown?>(
      valueListenable: shown,
      builder: (context, at, _) {
        if (at == null) {
          return const SizedBox.shrink();
        }
        // Reading only: the pointer passes through to what is under it.
        return IgnorePointer(
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: at.top),
            duration: CcMotion.resolveTravel(context, CcMotion.moderate),
            curve: CcMotion.standard,
            builder: (context, top, child) => CustomSingleChildLayout(
              delegate: _FlyoutLayout(top: top, edge: at.edge, rtl: at.rtl),
              child: child,
            ),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: CcMotion.resolveFade(context, CcMotion.fast),
              builder: (context, opacity, child) =>
                  Opacity(opacity: opacity, child: child),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: kSpaceHoverCardWidth,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: t.bgOverlay,
                    borderRadius: AppRadii.brSm,
                    boxShadow: CcElevation.raised,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    child: at.card,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// RTL carve-out: overlay coordinates. The side is already resolved from the
// row's direction, so left and right here are the screen's.
class _FlyoutLayout extends SingleChildLayoutDelegate {
  const _FlyoutLayout({
    required this.top,
    required this.edge,
    required this.rtl,
  });

  final double top;
  final double edge;
  final bool rtl;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final x = rtl
        ? edge - kSpaceFlyoutGap - childSize.width
        : edge + kSpaceFlyoutGap;
    final lowest = size.height - childSize.height - _kViewportInset;
    final y = lowest < _kViewportInset
        ? _kViewportInset
        : top.clamp(_kViewportInset, lowest);
    return Offset(x, y);
  }

  @override
  bool shouldRelayout(_FlyoutLayout old) =>
      old.top != top || old.edge != edge || old.rtl != rtl;
}

/// The flyout's text style, set directly around the card: the themes
/// captured from the row carry the row's own text style, which would
/// otherwise reach the card in place of the panel's.
class _FlyoutText extends StatelessWidget {
  const _FlyoutText({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    // Complete on purpose: the root overlay's ambient style is the
    // WidgetsApp error fallback.
    return DefaultTextStyle(
      style: CcFonts.ui(
        family: context.ccTheme?.fontFamily,
        textStyle: CcTypography.caption.copyWith(
          color: t.textWhite,
          decoration: TextDecoration.none,
        ),
      ),
      child: child,
    );
  }
}
