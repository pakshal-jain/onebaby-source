import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/sleep/sleep_window_engine.dart';

Map<String, dynamic> sleep(DateTime start, int durMin) => {
      'id': 'test',
      'ts': start.millisecondsSinceEpoch,
      'type': 'sleep',
      'payload': {'durationMinutes': durMin},
    };

void main() {
  group('circadian is monotonic through waking hours', () {
    DateTime predictFor(DateTime anchor, int ageDays) {
      final w = predictSleepWindow(
        entries: const [],
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: ageDays,
        now: anchor.add(const Duration(minutes: 1)),
      );
      return w.windowStart
          .add(w.windowEnd.difference(w.windowStart) ~/ 2);
    }

    for (final ageDays in [180, 540]) {
      test('a later wake never predicts an earlier sleep (age $ageDays d)', () {
        DateTime? prev;
        for (var m = 5 * 60; m <= 23 * 60; m++) {
          final anchor = DateTime(2026, 7, 16, m ~/ 60, m % 60);
          final got = predictFor(anchor, ageDays);
          if (prev != null) {
            expect(
              got.isBefore(prev),
              isFalse,
              reason: 'wake at ${anchor.hour}:${anchor.minute} predicted '
                  '$got, earlier than the wake one minute before ($prev)',
            );
          }
          prev = got;
        }
      });
    }

    test('the 21:44/21:45 inversion is gone (6-month-old)', () {
      final a = predictFor(DateTime(2026, 7, 16, 21, 44), 180);
      final b = predictFor(DateTime(2026, 7, 16, 21, 45), 180);
      expect(b.isBefore(a), isFalse,
          reason: 'waking one minute later must not move bedtime earlier');
    });

    test('the 18:14/18:15 inversion is gone (18-month-old)', () {
      final a = predictFor(DateTime(2026, 7, 16, 18, 14), 540);
      final b = predictFor(DateTime(2026, 7, 16, 18, 15), 540);
      expect(b.isBefore(a), isFalse);
    });
  });

  group('window never leaves the age-appropriate range', () {
    test('holds at every hour, personalized at the ceiling', () {
      final entries = <Map<String, dynamic>>[];
      for (var d = 1; d <= 4; d++) {
        final morning = DateTime(2026, 7, 16 - d, 8, 0);
        entries.add(sleep(morning, 30));
        entries.add(sleep(morning.add(const Duration(minutes: 400)), 30));
        entries.add(sleep(morning.add(const Duration(minutes: 800)), 30));
      }
      final range = wakeRangeFor(180);
      for (var h = 0; h < 24; h++) {
        final anchor = DateTime(2026, 7, 16, h, 30);
        final w = predictSleepWindow(
          entries: entries,
          lastSleepEndTs: anchor.millisecondsSinceEpoch,
          ageDays: 180,
          now: DateTime(2026, 7, 16, 10, 0),
        );
        expect(w.windowMin, inInclusiveRange(range.min, range.max),
            reason: 'hour $h produced ${w.windowMin}, outside '
                '${range.min}-${range.max}');
      }
    });
  });

  group('confidence uses personalization', () {
    test('night-only logs stay learning', () {
      final entries = <Map<String, dynamic>>[];
      for (var d = 1; d <= 7; d++) {
        entries.add(sleep(DateTime(2026, 7, 16 - d, 19, 30), 660));
      }
      final w = predictSleepWindow(
        entries: entries,
        lastSleepEndTs: DateTime(2026, 7, 16, 6, 30).millisecondsSinceEpoch,
        ageDays: 180,
        now: DateTime(2026, 7, 16, 8, 0),
      );
      expect(w.dataDays, greaterThanOrEqualTo(5),
          reason: 'day count too high');
      expect(w.personalized, isFalse);
      expect(w.confidence, SleepConfidence.learning);
      expect(w.windowEnd.difference(w.windowStart).inMinutes, 50,
          reason: 'spread must stay ±25 when nothing was personalized');
    });
  });

  group('night wakings are not daytime wake windows', () {
    test('a 02:00 waking is excluded, the 10:00 one is kept', () {
      final entries = [
        sleep(DateTime(2026, 7, 15, 23, 0), 180),
        sleep(DateTime(2026, 7, 15 + 1, 2, 45), 200),
        sleep(DateTime(2026, 7, 16, 9, 0), 60),
        sleep(DateTime(2026, 7, 16, 12, 0), 60),
      ];
      final windows =
          observedWakeWindows(entries, now: DateTime(2026, 7, 16, 14, 0));
      expect(windows, contains(120));
      expect(windows, isNot(contains(45)),
          reason: 'the 02:00 gap is a night waking, not a wake window');
    });

    test('a 06:00 wake-up still counts (boundary is exclusive)', () {
      final entries = [
        sleep(DateTime(2026, 7, 15, 20, 0), 600),
        sleep(DateTime(2026, 7, 16, 9, 0), 60),
      ];
      final windows =
          observedWakeWindows(entries, now: DateTime(2026, 7, 16, 12, 0));
      expect(windows, contains(180));
    });
  });

  group('medianDaytimeNapMinutes', () {
    test('returns the median of daytime naps only', () {
      final entries = [
        sleep(DateTime(2026, 7, 15, 19, 30), 660),
        sleep(DateTime(2026, 7, 16, 9, 0), 45),
        sleep(DateTime(2026, 7, 16, 12, 0), 60),
        sleep(DateTime(2026, 7, 16, 15, 0), 90),
      ];
      expect(
        medianDaytimeNapMinutes(entries, now: DateTime(2026, 7, 16, 18, 0)),
        60,
      );
    });

    test('null when there is too little to go on', () {
      final entries = [sleep(DateTime(2026, 7, 16, 9, 0), 45)];
      expect(
        medianDaytimeNapMinutes(entries, now: DateTime(2026, 7, 16, 18, 0)),
        isNull,
      );
    });

    test('ignores catnaps and overnights', () {
      final entries = [
        sleep(DateTime(2026, 7, 16, 8, 0), 5),
        sleep(DateTime(2026, 7, 16, 10, 0), 300),
        sleep(DateTime(2026, 7, 16, 15, 0), 60),
      ];
      expect(
        medianDaytimeNapMinutes(entries, now: DateTime(2026, 7, 16, 18, 0)),
        isNull,
      );
    });
  });
}
