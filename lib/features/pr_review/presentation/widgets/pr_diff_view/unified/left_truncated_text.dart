import 'package:flutter/widgets.dart';

/// Single-line text that truncates from the LEFT (keeping the filename tail
/// visible) when it overflows.
class LeftTruncatedText extends StatelessWidget {
  /// Creates a left-truncated text.
  const LeftTruncatedText({super.key, required this.text, required this.style});

  static const String _ellipsis = '…';

  /// Full text.
  final String text;

  /// Text style.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth;
        if (!maxW.isFinite || maxW <= 0 || text.isEmpty) {
          return Text(text, style: style, maxLines: 1, softWrap: false);
        }
        final direction = Directionality.of(context);
        double widthOf(String s) {
          final tp = TextPainter(
            text: TextSpan(text: s, style: style),
            textDirection: direction,
            maxLines: 1,
          )..layout();
          return tp.size.width;
        }

        if (widthOf(text) <= maxW) {
          return Text(text, style: style, maxLines: 1, softWrap: false);
        }

        var lo = 1;
        var hi = text.length;
        var best = text.length;
        while (lo <= hi) {
          final mid = (lo + hi) ~/ 2;
          final probe = '$_ellipsis${text.substring(mid)}';
          if (widthOf(probe) <= maxW) {
            best = mid;
            hi = mid - 1;
          } else {
            lo = mid + 1;
          }
        }
        final display = '$_ellipsis${text.substring(best)}';
        return Text(display, style: style, maxLines: 1, softWrap: false);
      },
    );
  }
}
