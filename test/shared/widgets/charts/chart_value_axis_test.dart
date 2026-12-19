import 'package:control_center/shared/widgets/charts/chart_value_axis.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChartValueAxis.forPeak', () {
    test('rounds the ceiling up to a whole step', () {
      final axis = ChartValueAxis.forPeak(165.08);
      expect(axis.step, 50);
      expect(axis.max, 200);
    });

    test('a peak already on a step is the ceiling', () {
      final axis = ChartValueAxis.forPeak(200);
      expect(axis.step, 50);
      expect(axis.max, 200);
    });

    test('a sub-unit peak gets fractional steps and their decimals', () {
      final axis = ChartValueAxis.forPeak(0.31);
      expect(axis.step, closeTo(0.1, 1e-12));
      expect(axis.max, closeTo(0.4, 1e-12));
      expect(axis.decimals, 1);
      expect(axis.label(0.2, (n) => '$n'), '0.2');
    });

    test('a fractional peak on a step is not pushed a step higher', () {
      expect(ChartValueAxis.forPeak(0.4).max, closeTo(0.4, 1e-12));
    });

    test('whole steps never drop below one', () {
      final axis = ChartValueAxis.forPeak(2, wholeSteps: true);
      expect(axis.step, 1);
      expect(axis.max, 2);
      expect(axis.decimals, 0);
    });

    test('an idle window still has an axis', () {
      final axis = ChartValueAxis.forPeak(0);
      expect(axis.step, 1);
      expect(axis.max, 1);
    });
  });

  test('isOnStep tolerates float error on fractional steps', () {
    final axis = ChartValueAxis.forPeak(0.31);
    expect(axis.isOnStep(0.1 * 3), isTrue);
    expect(axis.isOnStep(0.31), isFalse);
  });
}
