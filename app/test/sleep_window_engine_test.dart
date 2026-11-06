import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/sleep/sleep_window_engine.dart';
import 'package:onebaby/l10n/generated/app_localizations.dart';

Map<String, dynamic> sleep(DateTime start, int durationMinutes) => {
      'id': '${start.millisecondsSinceEpoch}',
      'ts': start.millisecondsSinceEpoch,
      'type': 'sleep',
      'label': 'Sleep',
      'note': '',
      'payload': {'durationMinutes': durationMinutes},
    };

void main() {
  group('wakeRangeFor', () {
    test('returns age-appropriate ranges', () {
      expect(wakeRangeFor(10).min, 40);
      expect(wakeRangeFor(10).max, 60);
      expect(wakeRangeFor(60).min, 45);
      expect(wakeRangeFor(200).max, 165);
      expect(wakeRangeFor(600).min, 300);
    });

    test('bands are contiguous and increasing', () {
      int prevMid = 0;
      for (final d in [10, 60, 120, 180, 250, 350, 500, 700]) {
        final mid = wakeRangeFor(d).mid;
        expect(mid, greaterThanOrEqualTo(prevMid),
            reason: 'mid window should not shrink with age (day $d)');
        prevMid = mid;
      }
    });
  });

  group('observedWakeWindows', () {
    test('computes gap from sleep END to next sleep START', () {
      final now = DateTime.now();
      final base = DateTime(now.year, now.month, now.day - 1, 9, 0);
      final entries = [
        sleep(base, 60),
        sleep(base.add(const Duration(hours: 3)), 45),
      ];
      final windows = observedWakeWindows(entries);
      expect(windows, [120]);
    });

    test('filters artifact gaps (<20m or >8h)', () {
      final now = DateTime.now();
      final base = DateTime(now.year, now.month, now.day - 1, 6, 0);
      final entries = [
        sleep(base, 30),
        sleep(base.add(const Duration(minutes: 40)), 30),
        sleep(base.add(const Duration(hours: 20)), 30),
      ];
      expect(observedWakeWindows(entries), isEmpty);
    });

    test('ignores entries older than 7 days', () {
      final old = DateTime.now().subtract(const Duration(days: 9));
      final entries = [sleep(old, 60), sleep(old.add(const Duration(hours: 3)), 45)];
      expect(observedWakeWindows(entries), isEmpty);
    });
  });

  group('predictSleepWindow', () {
    test('no data → age-norm midpoint, Learning, wide spread', () {
      final w = predictSleepWindow(entries: [], lastSleepEndTs: null, ageDays: 60);
      expect(w.hasData, isFalse);
      expect(w.personalized, isFalse);
      expect(w.confidence, SleepConfidence.learning);
      expect(w.windowEnd.difference(w.windowStart).inMinutes, 50);
      expect(w.windowMin, inInclusiveRange(38, 104));
    });

    test('midday anchor → no circadian change, mid window', () {
      final now = DateTime.now();
      final anchor = DateTime(now.year, now.month, now.day, 11, 0);
      final w = predictSleepWindow(
        entries: [],
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: 60,
        now: anchor.add(const Duration(minutes: 5)),
      );
      expect(w.windowMin, 67);
      expect(w.isBedtime, isFalse);
    });

    test('evening anchor → longer window and bedtime flag', () {
      final now = DateTime.now();
      final anchor = DateTime(now.year, now.month, now.day, 17, 30);
      final w = predictSleepWindow(
        entries: [],
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: 60,
        now: anchor.add(const Duration(minutes: 5)),
      );
      expect(w.windowMin, 74);
      expect(w.isBedtime, isTrue);
    });

    test('early morning anchor → shorter window', () {
      final now = DateTime.now();
      final anchor = DateTime(now.year, now.month, now.day, 7, 0);
      final w = predictSleepWindow(
        entries: [],
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: 60,
        now: anchor.add(const Duration(minutes: 5)),
      );
      expect(w.windowMin, 60);
      expect(w.isBedtime, isFalse);
    });

    test('personalizes to median of observed windows across 3+ days', () {
      final now = DateTime.now();
      final entries = <Map<String, dynamic>>[];
      for (var d = 1; d <= 3; d++) {
        final morning = DateTime(now.year, now.month, now.day - d, 9, 0);
        entries.add(sleep(morning, 60));
        entries.add(sleep(morning.add(const Duration(minutes: 140)), 60));
        entries.add(sleep(morning.add(const Duration(minutes: 280)), 60));
      }
      final anchor = DateTime(now.year, now.month, now.day, 11, 0);
      final w = predictSleepWindow(
        entries: entries,
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: 60,
        now: anchor.add(const Duration(minutes: 5)),
      );
      expect(w.personalized, isTrue);
      expect(w.windowMin, 80);
      expect(w.dataDays, 3);
      expect(w.confidence, SleepConfidence.medium);
      expect(w.windowEnd.difference(w.windowStart).inMinutes, 30);
    });

    test('median is clamped inside the expert range', () {
      final now = DateTime.now();
      final entries = <Map<String, dynamic>>[];
      for (var d = 1; d <= 3; d++) {
        final morning = DateTime(now.year, now.month, now.day - d, 8, 0);
        entries.add(sleep(morning, 30));
        entries.add(sleep(morning.add(const Duration(minutes: 330)), 30));
        entries.add(sleep(morning.add(const Duration(minutes: 660)), 30));
      }
      final anchor = DateTime(now.year, now.month, now.day, 11, 0);
      final w = predictSleepWindow(
        entries: entries,
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: 60,
        now: anchor.add(const Duration(minutes: 5)),
      );
      expect(w.windowMin, 90);
    });

    test('one weird day does not skew the median', () {
      final now = DateTime.now();
      final entries = <Map<String, dynamic>>[];
      for (var d = 1; d <= 4; d++) {
        final morning = DateTime(now.year, now.month, now.day - d, 9, 0);
        entries.add(sleep(morning, 60));
        final gap = d == 1 ? 400 : 70;
        entries.add(sleep(morning.add(Duration(minutes: 60 + gap)), 60));
      }
      final anchor = DateTime(now.year, now.month, now.day, 11, 0);
      final w = predictSleepWindow(
        entries: entries,
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: 60,
        now: anchor.add(const Duration(minutes: 5)),
      );
      expect(w.windowMin, 70);
    });
  });

  group('sleepWindowBannerLabel', () {
    Future<String> labelFor(
      WidgetTester tester,
      SleepWindow w, {
      bool use24h = false,
    }) async {
      late String captured;
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(builder: (context) {
          return MediaQuery(
            data: MediaQueryData(alwaysUse24HourFormat: use24h),
            child: Builder(builder: (inner) {
              captured = sleepWindowBannerLabel(inner, w);
              return const SizedBox();
            }),
          );
        }),
      ));
      return captured;
    }

    SleepWindow napWindow() {
      final now = DateTime.now();
      final anchor = DateTime(now.year, now.month, now.day, 11, 0);
      return predictSleepWindow(
        entries: [],
        lastSleepEndTs: anchor.millisecondsSinceEpoch,
        ageDays: 60,
        now: anchor.add(const Duration(minutes: 5)),
      );
    }

    testWidgets('formats nap window', (tester) async {
      final label = await labelFor(tester, napWindow());
      expect(label, startsWith('Next nap window: '));
      expect(label, contains('–'));
    });

    testWidgets('honours the device 24-hour setting', (tester) async {
      final w = napWindow();
      final ampm = await labelFor(tester, w, use24h: false);
      final h24 = await labelFor(tester, w, use24h: true);
      expect(ampm, anyOf(contains('AM'), contains('PM')));
      expect(h24, isNot(contains('AM')));
      expect(h24, isNot(contains('PM')));
      expect(ampm, isNot(h24));
    });
  });
}
