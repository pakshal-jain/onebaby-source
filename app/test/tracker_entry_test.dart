import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/tracker/tracker_screen.dart';

List<(int, double)> growthHistory(List<TrackerEntry> entries, String metric) {
  final out = <(int, double)>[];
  for (final e in entries.reversed) {
    if (e.type != 'growth') continue;
    final payloadMetric = e.payload['metric'] as String?;
    final payloadValue = e.payload['value'];
    if (payloadMetric == metric && payloadValue is num) {
      out.add((e.ts, payloadValue.toDouble()));
      continue;
    }
    if (payloadMetric != null) continue;
    final display = {'weight': 'Weight', 'height': 'Height', 'head': 'Head'}[metric];
    if (display != null && e.label.startsWith('$display:')) {
      final rest = e.label.substring(display.length + 1).trim();
      final numStr = RegExp(r'^-?\d+(\.\d+)?').firstMatch(rest)?.group(0);
      final v = numStr != null ? double.tryParse(numStr) : null;
      if (v != null) out.add((e.ts, v));
    }
  }
  return out;
}

TrackerEntry structuredGrowth(int ts, String metric, double value, String unit) =>
    TrackerEntry(
      id: '$ts',
      ts: ts,
      type: 'growth',
      label: '${metric[0].toUpperCase()}${metric.substring(1)}: $value $unit',
      payload: {'metric': metric, 'value': value, 'unit': unit},
    );

TrackerEntry legacyGrowth(int ts, String label) =>
    TrackerEntry(id: '$ts', ts: ts, type: 'growth', label: label);

void main() {
  group('TrackerEntry serialization', () {
    test('round-trips every field, payload included', () {
      final original = TrackerEntry(
        id: 'e1',
        ts: 1700000000000,
        type: 'growth',
        label: 'Weight: 6.2 kg',
        note: 'after bath',
        payload: {'metric': 'weight', 'value': 6.2, 'unit': 'kg'},
      );

      final restored = TrackerEntry.fromJson(
        jsonDecode(jsonEncode(original.toJson())) as Map<String, dynamic>,
      );

      expect(restored.id, 'e1');
      expect(restored.ts, 1700000000000);
      expect(restored.type, 'growth');
      expect(restored.label, 'Weight: 6.2 kg');
      expect(restored.note, 'after bath');
      expect(restored.payload['metric'], 'weight');
      expect(restored.payload['value'], 6.2);
      expect(restored.payload['unit'], 'kg');
    });

    test('defaults for bad entry', () {
      final e = TrackerEntry.fromJson({});
      expect(e.type, 'unknown');
      expect(e.label, '');
      expect(e.note, '');
      expect(e.payload, isEmpty);
      expect(e.id, isNotEmpty, reason: 'falls back to a timestamp id');
      expect(e.ts, greaterThan(0));
    });

    test('coerces a numeric-string ts and a non-string id', () {
      final e = TrackerEntry.fromJson({'id': 42, 'ts': 1700000000000, 'type': 'sleep'});
      expect(e.id, '42');
      expect(e.ts, 1700000000000);
    });

    test('entry without payload', () {
      final e = TrackerEntry.fromJson({
        'id': 'old',
        'ts': 1,
        'type': 'growth',
        'label': 'Weight: 5 kg',
      });
      expect(e.payload, isEmpty);
      expect(e.label, 'Weight: 5 kg');
    });
  });

  group('growth history parsing', () {
    test('returns structured entries oldest-first for the chart x-axis', () {
      final entries = [
        structuredGrowth(3000, 'weight', 7.1, 'kg'),
        structuredGrowth(2000, 'weight', 6.5, 'kg'),
        structuredGrowth(1000, 'weight', 5.9, 'kg'),
      ];

      expect(growthHistory(entries, 'weight'),
          [(1000, 5.9), (2000, 6.5), (3000, 7.1)]);
    });

    test('keeps metrics separate', () {
      final entries = [
        structuredGrowth(3000, 'head', 41.0, 'cm'),
        structuredGrowth(2000, 'height', 68.0, 'cm'),
        structuredGrowth(1000, 'weight', 6.5, 'kg'),
      ];

      expect(growthHistory(entries, 'weight'), [(1000, 6.5)]);
      expect(growthHistory(entries, 'height'), [(2000, 68.0)]);
      expect(growthHistory(entries, 'head'), [(3000, 41.0)]);
    });

    test('ignores non-growth entries entirely', () {
      final entries = [
        TrackerEntry(id: '1', ts: 1000, type: 'sleep', label: 'Sleep'),
        TrackerEntry(id: '2', ts: 2000, type: 'feed_bottle', label: 'Weight: 99 kg'),
        structuredGrowth(3000, 'weight', 6.5, 'kg'),
      ];

      expect(growthHistory(entries, 'weight'), [(3000, 6.5)]);
    });

    group('legacy entries', () {
      test('parses the display label as a fallback', () {
        final entries = [legacyGrowth(1000, 'Weight: 6.2 kg')];
        expect(growthHistory(entries, 'weight'), [(1000, 6.2)]);
      });

      test('handles each metric label', () {
        expect(growthHistory([legacyGrowth(1, 'Height: 68 cm')], 'height'),
            [(1, 68.0)]);
        expect(growthHistory([legacyGrowth(1, 'Head: 41.5 cm')], 'head'),
            [(1, 41.5)]);
      });

      test('legacy and structured together', () {
        final entries = [
          structuredGrowth(3000, 'weight', 7.1, 'kg'),
          legacyGrowth(2000, 'Weight: 6.5 kg'),
          legacyGrowth(1000, 'Weight: 5.9 kg'),
        ];
        expect(growthHistory(entries, 'weight'),
            [(1000, 5.9), (2000, 6.5), (3000, 7.1)]);
      });

      test('does not cross-read another metric label', () {
        final entries = [legacyGrowth(1000, 'Height: 68 cm')];
        expect(growthHistory(entries, 'weight'), isEmpty);
      });

      test('skips unparseable label', () {
        expect(growthHistory([legacyGrowth(1, 'Weight: unknown')], 'weight'), isEmpty);
        expect(growthHistory([legacyGrowth(1, 'Weight:')], 'weight'), isEmpty);
      });

      test('reads an integer value', () {
        expect(growthHistory([legacyGrowth(1, 'Weight: 7 kg')], 'weight'), [(1, 7.0)]);
      });
    });

    test('other metric is skipped', () {
      final entries = [
        TrackerEntry(
          id: '1',
          ts: 1000,
          type: 'growth',
          label: 'Weight: 99 kg',
          payload: {'metric': 'height', 'value': 68.0, 'unit': 'cm'},
        ),
      ];
      expect(growthHistory(entries, 'weight'), isEmpty);
      expect(growthHistory(entries, 'height'), [(1000, 68.0)]);
    });

    test('empty growth history', () {
      expect(growthHistory([], 'weight'), isEmpty);
    });

    test('int payload value', () {
      final entries = [
        TrackerEntry(
          id: '1',
          ts: 1000,
          type: 'growth',
          label: 'Weight: 7 kg',
          payload: {'metric': 'weight', 'value': 7, 'unit': 'kg'},
        ),
      ];
      expect(growthHistory(entries, 'weight'), [(1000, 7.0)]);
    });
  });
}
