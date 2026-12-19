import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/widgets.dart';

/// A y-axis rounded to human steps: the gridline spacing and the ceiling the
/// plot is scaled to.
///
/// Without this the axis ends exactly at the data peak and fl_chart labels
/// both that peak and its own interval steps, so a peak of 165 draws "165"
/// on top of "150". Snapping the ceiling UP to a whole step means every label
/// is a round number and the top one is the ceiling itself.
@immutable
class ChartValueAxis {
  const ChartValueAxis._({required this.step, required this.max});

  /// Builds an axis covering zero through [peak]. A peak of zero still yields
  /// a usable axis, so an idle window renders a flat baseline rather than
  /// collapsing to nothing.
  ///
  /// [wholeSteps] keeps the step at one or more, for values that only come
  /// whole (runs, tokens): a fractional step would round two adjacent labels
  /// to the same integer and print "0" twice.
  factory ChartValueAxis.forPeak(num peak, {bool wholeSteps = false}) {
    if (peak <= 0 || !peak.isFinite) {
      return const ChartValueAxis._(step: 1, max: 1);
    }
    final rough = peak / _targetLines;
    final magnitude = math
        .pow(10, (math.log(rough) / math.ln10).floor())
        .toDouble();
    final normalized = rough / magnitude;
    final double multiple;
    if (normalized <= 1) {
      multiple = 1;
    } else if (normalized <= 2) {
      multiple = 2;
    } else if (normalized <= 5) {
      multiple = 5;
    } else {
      multiple = 10;
    }
    final nice = multiple * magnitude;
    final step = wholeSteps ? math.max(1.0, nice) : nice;
    // The small tolerance keeps a peak that already sits on a step (0.3 with
    // a step of 0.1) from being pushed one step higher by float division.
    return ChartValueAxis._(
      step: step,
      max: (peak / step - 1e-9).ceil() * step,
    );
  }

  /// Roughly this many gridlines, before rounding to a nice step.
  static const int _targetLines = 4;

  /// Spacing between gridlines, a 1/2/5×10ⁿ value.
  final double step;

  /// The plot ceiling: the data peak rounded up to a whole [step].
  final double max;

  /// Decimals needed to print a multiple of [step] without losing it.
  int get decimals =>
      step >= 1 ? 0 : (-(math.log(step) / math.ln10)).ceil().clamp(0, 6);

  /// The label for a gridline at [value]: whole steps through [whole],
  /// sub-unit steps with their decimals kept. Rounded, a peak of 0.3 would
  /// label every gridline "0".
  String label(double value, String Function(int) whole) =>
      decimals == 0 ? whole(value.round()) : value.toStringAsFixed(decimals);

  /// Whether [value] sits on a multiple of [step], within float error.
  bool isOnStep(double value) {
    final steps = value / step;
    return (steps - steps.round()).abs() < 1e-6;
  }
}

/// The left axis for [axis]: one label per gridline, formatted by [format].
AxisTitles chartValueAxisTitles({
  required ChartValueAxis axis,
  required TextStyle style,
  required double reservedSize,
  required String Function(double value) format,
}) => AxisTitles(
  sideTitles: SideTitles(
    showTitles: true,
    reservedSize: reservedSize,
    // Pinned to the same round step as the gridlines. Left to itself
    // fl_chart also emits a title at the DATA max, which lands a hair above
    // the top gridline.
    interval: axis.step,
    getTitlesWidget: (value, _) {
      if (!axis.isOnStep(value)) {
        return const SizedBox.shrink();
      }
      return Text(
        format(value),
        style: style,
        // RTL carve-out: fl_chart draws in physical coordinates — the y-axis
        // gutter is fixed to the plot's left edge, so its labels align
        // against the axis line.
        textAlign: TextAlign.right,
      );
    },
  ),
);
