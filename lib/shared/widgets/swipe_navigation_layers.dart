import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:control_center/shared/widgets/navigation_history_stack.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// A repaint boundary around the routed page whose last painted frame can be
/// kept as a picture.
class PageCaptureBoundary extends SingleChildRenderObjectWidget {
  /// Wraps the routed page.
  const PageCaptureBoundary({super.key, super.child});

  @override
  RenderPageCapture createRenderObject(BuildContext context) =>
      RenderPageCapture();
}

/// Render object of [PageCaptureBoundary].
class RenderPageCapture extends RenderProxyBox {
  @override
  bool get isRepaintBoundary => true;

  /// The page as it was last painted, or null before its first paint.
  ///
  /// Reads the retained layer instead of asking for a repaint, so it works at
  /// the moment a navigation is noticed: the page about to be replaced is
  /// still the one in the layer. The image stays on the GPU; nothing is read
  /// back.
  ui.Image? capture(double pixelRatio) {
    final layer = this.layer;
    if (!attached || !hasSize || size.isEmpty || layer is! OffsetLayer) {
      return null;
    }
    return layer.toImageSync(Offset.zero & size, pixelRatio: pixelRatio);
  }
}

/// Everything one frame of the swipe draws.
@immutable
class SwipeFrame {
  /// Describes a frame.
  const SwipeFrame({
    required this.back,
    required this.hasTarget,
    required this.reduced,
    required this.revealing,
    required this.sign,
    required this.progress,
    required this.reveal,
    required this.picture,
    required this.rtl,
    required this.shade,
    required this.background,
    required this.gap,
    required this.hairline,
  });

  /// Back pulls the current page away; Forward slides the next one over it.
  final bool back;

  /// Whether history has a page in this direction. Without one the page only
  /// gives a little and returns.
  final bool hasTarget;

  /// Reduced motion: no travel, the destination fades in under the fingers.
  final bool reduced;

  /// The destination is in place and its picture is fading to the live page.
  final bool revealing;

  /// +1 when the fingers move toward positive x, -1 otherwise.
  final double sign;

  /// How far the swipe has come, 0 to 1.
  final double progress;

  /// Opacity of the picture left over the live destination.
  final double reveal;

  /// The destination's picture, when there is one.
  final NavigationPagePicture? picture;

  /// Whether the layout reads right to left: a picture taken at another pane
  /// size is laid from the leading edge.
  final bool rtl;

  /// The warm shadow hue the dim and the edge falloff are tinted with.
  final Color shade;

  /// Page background, drawn where the destination has no picture.
  final Color background;

  /// What shows behind a page that has nowhere to go.
  final Color gap;

  /// The line on the moving page's edge.
  final Color hairline;

  /// How far the destination trails behind the fingers, as a share of the
  /// pane.
  static const double parallax = 0.25;

  /// The most a page with nowhere to go gives, as a share of the pane.
  static const double give = 0.12;

  static const double _dim = 0.10;
  static const double _falloff = 0.14;
  static const double _edgeWidth = 16;

  /// The live page's horizontal offset as a share of its width.
  double get pageShift {
    if (revealing || reduced) {
      return 0;
    }
    if (!hasTarget) {
      return sign * give * (1 - math.exp(-4 * progress));
    }
    return back ? sign * progress : sign * progress * parallax;
  }

  /// Whether [other] draws the same frame.
  bool sameAs(SwipeFrame other) =>
      back == other.back &&
      hasTarget == other.hasTarget &&
      reduced == other.reduced &&
      revealing == other.revealing &&
      sign == other.sign &&
      progress == other.progress &&
      reveal == other.reveal &&
      picture?.image == other.picture?.image &&
      rtl == other.rtl &&
      shade == other.shade &&
      background == other.background &&
      gap == other.gap &&
      hairline == other.hairline;

  void _panel(Canvas canvas, Rect rect, double opacity) {
    final alpha = opacity.clamp(0.0, 1.0);
    canvas.drawRect(
      rect,
      Paint()..color = background.withValues(alpha: background.a * alpha),
    );
    final picture = this.picture;
    if (picture == null) {
      return;
    }
    final image = picture.image;
    final at = Offset(
      rtl ? rect.right - picture.size.width : rect.left,
      rect.top,
    );
    canvas
      ..save()
      ..clipRect(rect)
      ..drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        at & picture.size,
        Paint()
          ..filterQuality = FilterQuality.low
          ..color = Color.fromRGBO(0, 0, 0, alpha),
      )
      ..restore();
  }

  void _shadeOver(Canvas canvas, Size size, double amount) {
    if (amount <= 0) {
      return;
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = shade.withValues(alpha: _dim * amount),
    );
  }

  /// The moving page's edge at [x]: a hairline and a short falloff on the side
  /// the lower page shows.
  void _edge(Canvas canvas, Size size, double x, {required bool leftward}) {
    final falloff = leftward
        ? Rect.fromLTRB(x - _edgeWidth, 0, x, size.height)
        : Rect.fromLTRB(x, 0, x + _edgeWidth, size.height);
    canvas
      ..drawRect(
        falloff,
        Paint()
          ..shader = ui.Gradient.linear(
            Offset(leftward ? falloff.right : falloff.left, 0),
            Offset(leftward ? falloff.left : falloff.right, 0),
            [shade.withValues(alpha: _falloff), shade.withValues(alpha: 0)],
          ),
      )
      ..drawRect(
        leftward
            ? Rect.fromLTRB(x - 1, 0, x, size.height)
            : Rect.fromLTRB(x, 0, x + 1, size.height),
        Paint()..color = hairline,
      );
  }
}

/// Draws what lies under the live page.
class SwipeUnderPainter extends CustomPainter {
  /// Paints [frame].
  const SwipeUnderPainter(this.frame);

  /// The frame.
  final SwipeFrame frame;

  @override
  void paint(Canvas canvas, Size size) {
    if (frame.revealing || frame.reduced) {
      return;
    }
    if (!frame.hasTarget) {
      canvas.drawRect(Offset.zero & size, Paint()..color = frame.gap);
      return;
    }
    if (!frame.back) {
      return;
    }
    final behind = -frame.sign * (1 - frame.progress) * SwipeFrame.parallax;
    canvas.drawRect(Offset.zero & size, Paint()..color = frame.background);
    frame
      .._panel(canvas, Offset(behind * size.width, 0) & size, 1)
      .._shadeOver(canvas, size, 1 - frame.progress);
  }

  @override
  bool shouldRepaint(SwipeUnderPainter oldDelegate) =>
      !frame.sameAs(oldDelegate.frame);
}

/// Draws what lies over the live page.
class SwipeOverPainter extends CustomPainter {
  /// Paints [frame].
  const SwipeOverPainter(this.frame);

  /// The frame.
  final SwipeFrame frame;

  @override
  void paint(Canvas canvas, Size size) {
    final pane = Offset.zero & size;
    if (frame.revealing) {
      frame._panel(canvas, pane, frame.reveal);
      return;
    }
    if (frame.reduced) {
      if (frame.hasTarget) {
        frame._panel(canvas, pane, frame.progress);
      }
      return;
    }
    final towardRight = frame.sign > 0;
    if (!frame.hasTarget || frame.back) {
      // The live page moved by pageShift; its trailing edge is exposed.
      final shift = frame.pageShift * size.width;
      frame._edge(
        canvas,
        size,
        towardRight ? shift : size.width + shift,
        leftward: towardRight,
      );
      return;
    }
    final x = -frame.sign * (1 - frame.progress) * size.width;
    frame
      .._shadeOver(canvas, size, frame.progress)
      .._panel(canvas, Offset(x, 0) & size, 1)
      .._edge(
        canvas,
        size,
        towardRight ? x + size.width : x,
        leftward: !towardRight,
      );
  }

  @override
  bool shouldRepaint(SwipeOverPainter oldDelegate) =>
      !frame.sameAs(oldDelegate.frame);
}

/// The routed page with the swipe's layers under and over it.
///
/// One shape whether or not a swipe is in flight, so the page is never moved
/// in the tree; with no [frame] nothing here paints or clips.
class SwipeSurface extends StatelessWidget {
  /// Draws [frame] around [child].
  const SwipeSurface({super.key, required this.frame, required this.child});

  /// The frame to draw, or null at rest.
  final SwipeFrame? frame;

  /// The routed page.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final frame = this.frame;
    return ClipRect(
      clipBehavior: frame == null ? Clip.none : Clip.hardEdge,
      child: CustomPaint(
        painter: frame == null ? null : SwipeUnderPainter(frame),
        foregroundPainter: frame == null ? null : SwipeOverPainter(frame),
        // RTL carve-out: the shift is a painter coordinate that already
        // follows the fingers' physical direction.
        child: FractionalTranslation(
          translation: Offset(frame?.pageShift ?? 0, 0),
          child: child,
        ),
      ),
    );
  }
}
