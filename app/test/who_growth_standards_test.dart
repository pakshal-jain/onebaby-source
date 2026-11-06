import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final file = File('assets/data/who_growth_standards.json');
  late Map<String, dynamic> data;

  setUpAll(() {
    expect(file.existsSync(), isTrue,
        reason: 'assets/data/who_growth_standards.json must be bundled');
    data = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  });

  List<double> row(String metric, String sex, int month) => [
        for (final v in (((data[metric] as Map)[sex] as List)[month] as List))
          (v as num).toDouble(),
      ];

  test('declares the five centiles the chart draws', () {
    expect(data['centiles'], [3, 15, 50, 85, 97]);
  });

  test('credits WHO as the source', () {
    final source = data['_source'] as String;
    expect(source.toLowerCase(), contains('who'));
    expect(source, contains('World Health Organization'));
  });

  test('covers 0-60 months for both sexes on all three metrics', () {
    for (final metric in ['height', 'head', 'weight']) {
      for (final sex in ['boy', 'girl']) {
        final months = (data[metric] as Map)[sex] as List;
        expect(months, hasLength(61),
            reason: '$metric/$sex should have months 0..60');
        for (var m = 0; m < months.length; m++) {
          expect((months[m] as List), hasLength(5),
              reason: '$metric/$sex month $m should have 5 centiles');
        }
      }
    }
  });

  group('matches WHO published values', () {
    test('boys weight-for-age median at birth is 3.3 kg', () {
      expect(row('weight', 'boy', 0)[2], closeTo(3.35, 0.05));
    });

    test('girls weight-for-age median at birth is 3.2 kg', () {
      expect(row('weight', 'girl', 0)[2], closeTo(3.23, 0.05));
    });

    test('girls length-for-age median at birth is 49.1 cm', () {
      expect(row('height', 'girl', 0)[2], closeTo(49.1, 0.1));
    });

    test('boys length-for-age median at birth is 49.9 cm', () {
      expect(row('height', 'boy', 0)[2], closeTo(49.9, 0.1));
    });

    test('boys head-for-age median at 24 months is 48.3 cm', () {
      expect(row('head', 'boy', 24)[2], closeTo(48.3, 0.2));
    });

    test('boys weight 3rd-97th at birth spans roughly 2.5-4.4 kg', () {
      final r = row('weight', 'boy', 0);
      expect(r.first, closeTo(2.5, 0.15));
      expect(r.last, closeTo(4.35, 0.15));
    });
  });

  group('internal consistency', () {
    test('centiles ascend within every row', () {
      for (final metric in ['height', 'head', 'weight']) {
        for (final sex in ['boy', 'girl']) {
          for (var m = 0; m <= 60; m++) {
            final r = row(metric, sex, m);
            for (var i = 1; i < r.length; i++) {
              expect(r[i], greaterThan(r[i - 1]),
                  reason: '$metric/$sex month $m: centile $i should exceed '
                      'centile ${i - 1}');
            }
          }
        }
      }
    });

    test('the median grows monotonically with age', () {
      for (final metric in ['height', 'head', 'weight']) {
        for (final sex in ['boy', 'girl']) {
          for (var m = 1; m <= 60; m++) {
            expect(row(metric, sex, m)[2],
                greaterThanOrEqualTo(row(metric, sex, m - 1)[2]),
                reason: '$metric/$sex median dropped between month '
                    '${m - 1} and $m');
          }
        }
      }
    });

    test('values stay in a physically plausible range', () {
      for (final sex in ['boy', 'girl']) {
        for (var m = 0; m <= 60; m++) {
          for (final v in row('height', sex, m)) {
            expect(v, inInclusiveRange(40, 130), reason: 'height cm');
          }
          for (final v in row('head', sex, m)) {
            expect(v, inInclusiveRange(28, 60), reason: 'head cm');
          }
          for (final v in row('weight', sex, m)) {
            expect(v, inInclusiveRange(1.5, 35), reason: 'weight kg');
          }
        }
      }
    });

    test('boys and girls tables are not identical', () {
      for (final metric in ['height', 'head', 'weight']) {
        final differs = List.generate(61, (m) => m)
            .any((m) => row(metric, 'boy', m)[2] != row(metric, 'girl', m)[2]);
        expect(differs, isTrue,
            reason: '$metric is identical for boys and girls');
      }
    });
  });

  test('stays small enough to bundle comfortably', () {
    final kb = file.lengthSync() / 1024;
    expect(kb, lessThan(64),
        reason: 'asset grew to ${kb.toStringAsFixed(1)} KB, monthly '
            'granularity should stay well under this');
  });
}
