import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/widgets.dart';

/// Breathing room kept between two neighbouring x labels.
const double _labelGap = 16;

/// The bottom axis of a chart whose x values are indexes into [labels]: one
/// label per point when they fit, thinned to every nth when they do not.
///
/// The thinning follows the axis width fl_chart reports, so a wide chart
/// names every day and a narrow one drops to as many as stay legible — never
/// a fixed count that leaves a wide axis half empty.
AxisTitles chartCategoryAxisTitles({
  required List<String> labels,
  required TextStyle style,
  required TextDirection textDirection,
  double reservedSize = 28,
  double topGap = 4,
}) {
  final slot = _widestLabel(labels, style, textDirection) + _labelGap;
  return AxisTitles(
    sideTitles: SideTitles(
      showTitles: true,
      reservedSize: reservedSize,
      // One tick per point. Left to itself fl_chart picks an interval from
      // the plot width and hands back FRACTIONAL x values on a line chart:
      // 4.5 and 5.0 both round to point 5 and print its label twice.
      interval: 1,
      getTitlesWidget: (value, meta) {
        final i = value.round();
        // fl_chart also emits a title at the axis ends whatever the
        // interval, so a fractional value can still arrive.
        if (value != i || i < 0 || i >= labels.length) {
          return const SizedBox.shrink();
        }
        final stride = chartLabelStride(
          count: labels.length,
          axisSize: meta.parentAxisSize,
          slot: slot,
        );
        if (i % stride != 0) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: EdgeInsets.only(top: topGap),
          child: Text(
            labels[i],
            style: style,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        );
      },
    ),
  );
}

/// How many points apart labels are drawn so that [count] of them, each
/// needing [slot] pixels, fit an axis [axisSize] pixels long. 1 labels every
/// point.
@visibleForTesting
int chartLabelStride({
  required int count,
  required double axisSize,
  required double slot,
}) {
  if (count <= 1 || slot <= 0 || !axisSize.isFinite) {
    return 1;
  }
  final fitting = math.max(1, (axisSize / slot).floor());
  return (count / fitting).ceil();
}

/// The painted width of the widest of [labels].
///
/// Measured rather than guessed from character counts: a localized month
/// name and a `12/14` differ by a factor of three.
double _widestLabel(
  List<String> labels,
  TextStyle style,
  TextDirection textDirection,
) {
  var longest = '';
  for (final label in labels) {
    if (label.length > longest.length) {
      longest = label;
    }
  }
  if (longest.isEmpty) {
    return 0;
  }
  final painter = TextPainter(
    text: TextSpan(text: longest, style: style),
    textDirection: textDirection,
    maxLines: 1,
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}
