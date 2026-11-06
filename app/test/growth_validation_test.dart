import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/growth/growth_chart_screen.dart';

void main() {
  group('GrowthMetric.plausibleRange', () {
    test('height is 30-120cm', () {
      expect(GrowthMetric.height.plausibleRange, (30.0, 120.0));
    });
    test('weight is 0.5-30kg', () {
      expect(GrowthMetric.weight.plausibleRange, (0.5, 30.0));
    });
    test('head is 25-60cm', () {
      expect(GrowthMetric.head.plausibleRange, (25.0, 60.0));
    });
  });

  group('GrowthMetric.canonicalUnit', () {
    test('weight is kg', () {
      expect(GrowthMetric.weight.canonicalUnit, 'kg');
    });
    test('height and head are cm', () {
      expect(GrowthMetric.height.canonicalUnit, 'cm');
      expect(GrowthMetric.head.canonicalUnit, 'cm');
    });
  });

  group('isPlausibleGrowthValue', () {
    test('accepts boundary values', () {
      expect(isPlausibleGrowthValue(GrowthMetric.weight, 0.5), isTrue);
      expect(isPlausibleGrowthValue(GrowthMetric.weight, 30.0), isTrue);
      expect(isPlausibleGrowthValue(GrowthMetric.height, 30.0), isTrue);
      expect(isPlausibleGrowthValue(GrowthMetric.height, 120.0), isTrue);
      expect(isPlausibleGrowthValue(GrowthMetric.head, 25.0), isTrue);
      expect(isPlausibleGrowthValue(GrowthMetric.head, 60.0), isTrue);
    });

    test('rejects values just outside the boundaries', () {
      expect(isPlausibleGrowthValue(GrowthMetric.weight, 0.49), isFalse);
      expect(isPlausibleGrowthValue(GrowthMetric.weight, 30.01), isFalse);
      expect(isPlausibleGrowthValue(GrowthMetric.height, 29.99), isFalse);
      expect(isPlausibleGrowthValue(GrowthMetric.height, 120.01), isFalse);
    });

    test('rejects typo values', () {
      expect(isPlausibleGrowthValue(GrowthMetric.weight, 9999), isFalse);
    });

    test('rejects wrong unit', () {
      expect(isPlausibleGrowthValue(GrowthMetric.weight, 6200), isFalse);
    });

    test('accepts normal values', () {
      expect(isPlausibleGrowthValue(GrowthMetric.weight, 6.2), isTrue);
      expect(isPlausibleGrowthValue(GrowthMetric.height, 60.5), isTrue);
      expect(isPlausibleGrowthValue(GrowthMetric.head, 39.8), isTrue);
    });
  });
}
