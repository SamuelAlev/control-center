import 'package:control_center/shared/widgets/charts/chart_category_axis.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('chartLabelStride', () {
    test('labels every point when they all fit', () {
      expect(chartLabelStride(count: 8, axisSize: 1200, slot: 50), 1);
    });

    test('thins to the widest spacing that still fits', () {
      // 400 px holds 8 labels of 50 px: 30 points need every 4th.
      expect(chartLabelStride(count: 30, axisSize: 400, slot: 50), 4);
    });

    test('an axis narrower than one label still labels the first point', () {
      expect(chartLabelStride(count: 5, axisSize: 10, slot: 50), 5);
    });

    test('degenerate input labels every point', () {
      expect(chartLabelStride(count: 1, axisSize: 0, slot: 50), 1);
      expect(chartLabelStride(count: 9, axisSize: 300, slot: 0), 1);
      expect(
        chartLabelStride(count: 9, axisSize: double.infinity, slot: 50),
        1,
      );
    });
  });
}
