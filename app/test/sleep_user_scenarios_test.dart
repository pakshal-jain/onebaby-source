import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/sleep/sleep_window_engine.dart';

Map<String, dynamic> sleep(DateTime start, int durMin) => {
      'id': 'test',
      'ts': start.millisecondsSinceEpoch,
      'type': 'sleep',
      'payload': {'durationMinutes': durMin},
    };

void main() {
  group('user scenarios', () {
    test('no birth date uses neutral windows',
        () {
      final now = DateTime(2026, 7, 16, 11, 0);
      final w = predictSleepWindow(
        entries: [],
        lastSleepEndTs:
            now.subtract(const Duration(minutes: 10)).millisecondsSinceEpoch,
        ageDays: null,
        now: now,
      );
      expect(w.windowMin, greaterThanOrEqualTo(75));
      expect(w.windowMin, lessThanOrEqualTo(150));
      expect(w.confidence, SleepConfidence.learning);
    });

    test('day 1: 2-month-old, first nap just ended midday', () {
      final now = DateTime(2026, 7, 16, 13, 0);
      final napEnd = now.subtract(const Duration(minutes: 30));
      final w = predictSleepWindow(
        entries: [sleep(napEnd.subtract(const Duration(minutes: 45)), 45)],
        lastSleepEndTs: napEnd.millisecondsSinceEpoch,
        ageDays: 60,
        now: now,
      );
      expect(w.windowMin, 67);
      expect(w.isBedtime, isFalse);
      expect(
        w.windowStart.isAfter(napEnd),
        isTrue,
        reason: 'window opens after the nap ended',
      );
    });

    test('realistic week: 5-month-old with 3 naps/day personalizes to ~120min',
        () {
      final now = DateTime(2026, 7, 16, 10, 0);
      final entries = <Map<String, dynamic>>[];
      for (var d = 1; d <= 5; d++) {
        final wakeUp = DateTime(2026, 7, 16 - d, 6, 30);
        entries.add(sleep(wakeUp.subtract(const Duration(minutes: 660)), 660));
        entries.add(sleep(wakeUp.add(const Duration(minutes: 120)), 60));
        entries.add(sleep(wakeUp.add(const Duration(minutes: 300)), 90));
        entries.add(sleep(wakeUp.add(const Duration(minutes: 510)), 45));
      }
      final anchor = DateTime(2026, 7, 16, 6, 30);
      final w = predictSleepWindow(
        entries: entries,
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: 150,
        now: now,
      );
      expect(w.personalized, isTrue);
      expect(w.confidence, SleepConfidence.high);
      expect(w.windowMin, inInclusiveRange(105, 132));
      expect(w.windowEnd.difference(w.windowStart).inMinutes, 20);
    });

    test('night-only logging', () {
      final now = DateTime(2026, 7, 16, 20, 0);
      final wakeUp = DateTime(2026, 7, 16, 6, 30);
      final w = predictSleepWindow(
        entries: [sleep(wakeUp.subtract(const Duration(minutes: 640)), 640)],
        lastSleepEndTs: wakeUp.millisecondsSinceEpoch,
        ageDays: 400,
        now: now,
      );
      expect(w.hasData, isFalse);
      expect(w.lastSleepEndTs, isNull);
    });

    test('late-afternoon nap end rolls into a bedtime prediction', () {
      final now = DateTime(2026, 7, 16, 17, 45);
      final napEnd = DateTime(2026, 7, 16, 17, 30);
      final w = predictSleepWindow(
        entries: [],
        lastSleepEndTs: napEnd.millisecondsSinceEpoch,
        ageDays: 60,
        now: now,
      );
      expect(w.isBedtime, isTrue,
          reason: 'a window landing after 18:00 is bedtime, not a nap');
    });

    test('post-23:00 anchor predicts bedtime across midnight', () {
      final now = DateTime(2026, 7, 16, 23, 15);
      final anchor = DateTime(2026, 7, 16, 23, 0);
      final w = predictSleepWindow(
        entries: [],
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: 60,
        now: now,
      );
      expect(w.isBedtime, isTrue);
      expect(w.windowStart.isAfter(anchor), isTrue);
    });

    test('cross-midnight gap counts as a valid observed window', () {
      final entries = <Map<String, dynamic>>[];
      for (var d = 1; d <= 3; d++) {
        final wakeUp = DateTime(2026, 7, 16 - d, 6, 0);
        entries.add(sleep(wakeUp.subtract(const Duration(minutes: 600)), 600));
        entries.add(sleep(wakeUp.add(const Duration(minutes: 180)), 60));
      }
      final windows =
          observedWakeWindows(entries, now: DateTime(2026, 7, 16, 10, 0));
      expect(windows.where((g) => g == 180).length, greaterThanOrEqualTo(3));
    });

    test('ignores zero-gap logs', () {
      final t = DateTime(2026, 7, 15, 10, 0);
      final entries = [sleep(t, 30), sleep(t, 30), sleep(t.add(const Duration(minutes: 30)), 20)];
      expect(
        observedWakeWindows(entries, now: DateTime(2026, 7, 16, 10, 0))
            .where((g) => g < 20),
        isEmpty,
      );
    });
  });
}
