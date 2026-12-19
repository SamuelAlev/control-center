import 'package:cc_domain/features/observability/domain/usage_stats.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/observability/presentation/obs_format.dart';
import 'package:control_center/features/observability/presentation/widgets/obs_widgets.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/charts/chart_category_axis.dart';
import 'package:control_center/shared/widgets/charts/chart_hover.dart';
import 'package:control_center/shared/widgets/charts/chart_value_axis.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show DateFormat;

/// Must match [UsageTrendChart] titles: left reservedSize 44, bottom 28.
///
/// RTL carve-out: fl_chart lays axes on the physical left/bottom.
const _plotPadding = EdgeInsets.only(left: 44, bottom: 28);

/// The daily token trend: one line per model over the selected window, drawn
/// from dense zero-filled series so a quiet day reads as a dip rather than as
/// a straight segment between the days on either side of it.
///
/// The lines are splined with overshoot prevention on, so bursty token usage
/// reads as rounded peaks over a flat baseline instead of as a saw blade —
/// and never dips below zero on the way down from a spike.
///
/// Series colors come from the design system's categorical ramp and are always
/// named in the legend.
class UsageTrendChart extends StatelessWidget {
  /// Creates a [UsageTrendChart].
  const UsageTrendChart({super.key, required this.series, this.height = 220});

  /// The per-model series; every entry shares one dense day axis.
  final List<UsageTrendSeries> series;

  /// Plot height (the legend adds to this).
  final double height;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();

    final plotted = [
      for (final s in series)
        if (s.points.isNotEmpty) s,
    ];
    if (plotted.isEmpty) {
      return CcEmptyState(
        icon: AppIcons.chartColumn,
        message: l10n.obsUsageNoActivity,
      );
    }

    final ramp = t.chartCategorical;
    Color colorAt(int i) => ramp[i % ramp.length];
    final days = plotted.first.points;
    final labelFormat = DateFormat.MMMd(locale);
    final labels = [for (final day in days) labelFormat.format(day.day)];

    var peak = 0;
    for (final entry in plotted) {
      for (final point in entry.points) {
        if (point.tokens > peak) {
          peak = point.tokens;
        }
      }
    }
    final axis = ChartValueAxis.forPeak(peak, wholeSteps: true);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: _summary(l10n, plotted, labels),
          excludeSemantics: true,
          child: SizedBox(
            height: height,
            child: ChartHoverHost(
              plotPadding: _plotPadding,
              pointCount: days.length,
              maxY: axis.max,
              seriesColors: [
                for (var i = 0; i < plotted.length; i++) colorAt(i),
              ],
              seriesValuesAt: (index) => [
                for (final series in plotted)
                  series.points[index].tokens.toDouble(),
              ],
              flyoutBuilder: (index) => _UsageFlyoutBody(
                labels: labels,
                plotted: plotted,
                index: index,
                l10n: l10n,
              ),
              child: LineChart(
                duration: Duration.zero,
                LineChartData(
                  minY: 0,
                  maxY: axis.max,
                  gridData: FlGridData(
                    drawVerticalLine: false,
                    horizontalInterval: axis.step,
                    getDrawingHorizontalLine: (_) =>
                        FlLine(color: t.borderSecondary, strokeWidth: 1),
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: _titles(
                    labels,
                    axis,
                    t,
                    Directionality.of(context),
                  ),
                  // Hover is owned by [ChartHoverHost]: fl_chart's built-in
                  // tooltip only fires within 10px of a spot, so sweeping
                  // along the line flickered it off between days.
                  lineTouchData: const LineTouchData(enabled: false),
                  lineBarsData: [
                    for (var i = 0; i < plotted.length; i++)
                      LineChartBarData(
                        isCurved: true,
                        // Without this a spike to a daily peak and back swings
                        // the spline well below the baseline on the way down —
                        // a visible dip into negative tokens. It flattens the
                        // vertical tangent at peaks and along quiet runs, which
                        // is also what keeps a zero stretch reading as a
                        // straight baseline rather than a gentle wave.
                        preventCurveOverShooting: true,
                        isStrokeJoinRound: true,
                        isStrokeCapRound: true,
                        color: colorAt(i),
                        barWidth: 2,
                        dotData: const FlDotData(show: false),
                        spots: [
                          for (var d = 0; d < plotted[i].points.length; d++)
                            FlSpot(
                              d.toDouble(),
                              plotted[i].points[d].tokens.toDouble(),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        ObsChartLegend(
          entries: [
            for (var i = 0; i < plotted.length; i++)
              ObsLegendEntry(
                label: _modelLabel(l10n, plotted[i].model),
                color: colorAt(i),
                detail: fmtTokens(
                  plotted[i].points.fold(0, (sum, p) => sum + p.tokens),
                ),
              ),
          ],
        ),
      ],
    );
  }

  /// The display name for a series, translating the overflow bucket.
  static String _modelLabel(AppLocalizations l10n, String model) =>
      model == UsageStatsCalculator.otherModels
      ? l10n.obsUsageOtherModels
      : model;

  String _summary(
    AppLocalizations l10n,
    List<UsageTrendSeries> plotted,
    List<String> labels,
  ) {
    final parts = <String>[l10n.obsUsageTrendTitle];
    for (final s in plotted) {
      final total = s.points.fold(0, (sum, p) => sum + p.tokens);
      parts.add('${_modelLabel(l10n, s.model)}: ${fmtTokens(total)}');
    }
    if (labels.isNotEmpty) {
      parts.add('${labels.first} – ${labels.last}');
    }
    return parts.join('. ');
  }

  FlTitlesData _titles(
    List<String> labels,
    ChartValueAxis axis,
    DesignSystemTokens t,
    TextDirection textDirection,
  ) {
    final style = CcTypography.caption.copyWith(
      color: t.textTertiary,
      fontSize: 10,
    );
    return FlTitlesData(
      topTitles: const AxisTitles(),
      rightTitles: const AxisTitles(),
      leftTitles: chartValueAxisTitles(
        axis: axis,
        style: style,
        reservedSize: 44,
        format: (value) => fmtTokens(value.round()),
      ),
      bottomTitles: chartCategoryAxisTitles(
        labels: labels,
        style: style,
        textDirection: textDirection,
      ),
    );
  }
}

class _UsageFlyoutBody extends StatelessWidget {
  const _UsageFlyoutBody({
    required this.labels,
    required this.plotted,
    required this.index,
    required this.l10n,
  });

  final List<String> labels;
  final List<UsageTrendSeries> plotted;
  final int index;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final date = labels[index];
    if (plotted.length == 1) {
      return Text(
        '${UsageTrendChart._modelLabel(l10n, plotted.single.model)}\n'
        '$date · ${fmtTokens(plotted.single.points[index].tokens)}',
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          date,
          style: CcTypography.caption.copyWith(color: tokens.textTertiary),
        ),
        const SizedBox(height: AppSpacing.xxs),
        for (final series in plotted)
          Text(
            '${UsageTrendChart._modelLabel(l10n, series.model)} · '
            '${fmtTokens(series.points[index].tokens)}',
          ),
      ],
    );
  }
}
