import 'package:cc_domain/features/observability/domain/observability_metrics.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/observability/presentation/widgets/insights_charts.dart';
import 'package:control_center/features/observability/providers/insights_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// [count] day buckets starting 11 December, each with some runs and cost.
List<TimeBucket> _days(int count) => [
  for (var i = 0; i < count; i++)
    TimeBucket(
      bucketStart: DateTime(2026, 12, 11).add(Duration(days: i)),
      runs: 10 + i,
      errors: i.isEven ? 1 : 0,
      tokens: 1000 * (i + 1),
      costMicros: 5000000 * (i + 1),
    ),
];

Future<void> _pump(WidgetTester tester, Widget chart, double width) async {
  tester.view.physicalSize = Size(width, 600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: CcTheme(
        data: CcThemeData(
          tokens: DesignSystemTokens.light(),
          brightness: CcBrightness.light,
        ),
        child: Scaffold(body: chart),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// The x labels as drawn: every `Text` shaped like a `month/day` bucket.
List<String> _xLabels(WidgetTester tester) => tester
    .widgetList<Text>(find.byType(Text))
    .map((w) => w.data)
    .whereType<String>()
    .where((s) => RegExp(r'^\d+/\d+$').hasMatch(s))
    .toList();

final _eightDays = [for (var d = 11; d <= 18; d++) '12/$d'];

void main() {
  testWidgets('activity names every day of a week on a wide plot', (
    tester,
  ) async {
    await _pump(
      tester,
      ObsActivityChart(buckets: _days(8), kind: ObsBucketKind.day),
      1300,
    );

    expect(_xLabels(tester), _eightDays);
  });

  testWidgets('cost names every day of a week on a wide plot', (tester) async {
    await _pump(
      tester,
      ObsCostChart(buckets: _days(8), kind: ObsBucketKind.day),
      1300,
    );

    expect(_xLabels(tester), _eightDays);
  });

  testWidgets('a long window on a narrow plot thins without repeating', (
    tester,
  ) async {
    for (final chart in <Widget>[
      ObsActivityChart(buckets: _days(60), kind: ObsBucketKind.day),
      ObsCostChart(buckets: _days(60), kind: ObsBucketKind.day),
    ]) {
      await _pump(tester, chart, 500);

      final labels = _xLabels(tester);
      expect(labels.length, inInclusiveRange(2, 20));
      expect(labels.first, '12/11');
      expect(labels.toSet(), hasLength(labels.length));
    }
  });

  /// One day bucket per entry of [runs], costing [dollars] each day.
  List<TimeBucket> shaped(List<int> runs, List<double> dollars) => [
    for (var i = 0; i < runs.length; i++)
      TimeBucket(
        bucketStart: DateTime(2026, 12, 11).add(Duration(days: i)),
        runs: runs[i],
        errors: 0,
        tokens: 0,
        costMicros: (dollars[i] * 1000000).round(),
      ),
  ];

  testWidgets('cost y labels are round steps, never the raw peak', (
    tester,
  ) async {
    // A $165 peak is the case that printed "165" on top of "150".
    await _pump(
      tester,
      ObsCostChart(
        buckets: shaped([1, 1, 1], [12, 165.08, 43]),
        kind: ObsBucketKind.day,
      ),
      1300,
    );

    expect(find.text('165'), findsNothing);
    for (final label in ['0', '50', '100', '150', '200']) {
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('a sub-dollar cost axis keeps its decimals', (tester) async {
    await _pump(
      tester,
      ObsCostChart(
        buckets: shaped([1, 1, 1], [0.05, 0.31, 0.12]),
        kind: ObsBucketKind.day,
      ),
      1300,
    );

    for (final label in ['0.0', '0.1', '0.2', '0.3', '0.4']) {
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('activity y labels are round steps up to the ceiling', (
    tester,
  ) async {
    await _pump(
      tester,
      ObsActivityChart(
        buckets: shaped([5, 90, 34], [0, 0, 0]),
        kind: ObsBucketKind.day,
      ),
      1300,
    );

    expect(find.text('90'), findsNothing);
    for (final label in ['0', '50', '100']) {
      expect(find.text(label), findsOneWidget);
    }
  });
}
