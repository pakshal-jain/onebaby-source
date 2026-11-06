import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/sleep/sleep_window_engine.dart';
import 'package:shared_preferences/shared_preferences.dart';

Map<String, dynamic> row(String type, int ts, {String id = 'x', int? durMin}) => {
      'id': id,
      'ts': ts,
      'type': type,
      'label': type,
      'note': '',
      'payload': durMin == null ? <String, dynamic>{} : {'durationMinutes': durMin},
    };

Future<List<Map<String, dynamic>>> stored() async {
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString(kTrackerStorageKey);
  if (raw == null) return [];
  return (jsonDecode(raw) as List).map((e) => (e as Map).cast<String, dynamic>()).toList();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('mergeLocalTrackerEntries', () {
    test('does not erase rows written by another screen', () async {
      await mergeLocalTrackerEntries([row('sleep', 1000, id: 'sleep-1000')]);
      await mergeLocalTrackerEntries([row('diaper', 2000, id: 'd1')]);

      final all = await stored();
      expect(all.map((e) => e['id']), containsAll(['sleep-1000', 'd1']),
          reason: 'a blind overwrite used to drop the nap here');
    });

    test('merge replaces same type and ts', () async {
      await mergeLocalTrackerEntries([row('sleep', 1000, id: 'a', durMin: 30)]);
      await mergeLocalTrackerEntries([row('sleep', 1000, id: 'a', durMin: 45)]);

      final all = await stored();
      expect(all.length, 1);
      expect(all.first['payload']['durationMinutes'], 45);
    });

    test('keeps entries newest-first and caps at 200', () async {
      await mergeLocalTrackerEntries(
        List.generate(250, (i) => row('sleep', 1000 + i, id: 's$i')),
      );
      final all = await stored();
      expect(all.length, 200);
      final tsList = all.map((e) => e['ts'] as int).toList();
      expect(tsList.first, greaterThan(tsList.last), reason: 'newest first');
      expect(tsList.first, 1249);
    });
  });

  group('appendLocalSleepEntry', () {
    test('writes the full row shape the tracker list expects', () async {
      await appendLocalSleepEntry(
        startMs: 5000,
        durationMinutes: 90,
        label: 'Sleep',
      );
      final all = await stored();
      expect(all.length, 1);
      final e = all.first;
      expect(e['id'], 'sleep-5000');
      expect(e['label'], 'Sleep');
      expect(e['type'], 'sleep');
      expect(e['ts'], 5000, reason: 'ts is the sleep START');
      expect(e['payload']['durationMinutes'], 90);
    });

    test('is stable when the same nap is written twice', () async {
      await appendLocalSleepEntry(startMs: 5000, durationMinutes: 90, label: 'Sleep');
      await appendLocalSleepEntry(startMs: 5000, durationMinutes: 90, label: 'Sleep');
      expect((await stored()).length, 1);
    });
  });

  group('removeLocalEntryByTs', () {
    test('removes only the matching row', () async {
      await mergeLocalTrackerEntries([
        row('sleep', 1000, id: 'a'),
        row('sleep', 2000, id: 'b'),
        row('diaper', 1000, id: 'c'),
      ]);
      await removeLocalEntryByTs(1000, type: 'sleep');

      final ids = (await stored()).map((e) => e['id']).toList();
      expect(ids, containsAll(['b', 'c']));
      expect(ids, isNot(contains('a')));
    });

    test('without a type, removes every row at that ts', () async {
      await mergeLocalTrackerEntries([
        row('sleep', 1000, id: 'a'),
        row('diaper', 1000, id: 'c'),
      ]);
      await removeLocalEntryByTs(1000);
      expect(await stored(), isEmpty);
    });
  });

  group('updateLocalEntryTs', () {
    test('moves row without duplicate', () async {
      await mergeLocalTrackerEntries([row('sleep', 1000, id: 'a', durMin: 60)]);
      await updateLocalEntryTs(fromTs: 1000, toTs: 900, type: 'sleep');

      final all = await stored();
      expect(all.length, 1, reason: 'a corrected nap must not become two rows');
      expect(all.first['ts'], 900);
      expect(all.first['payload']['durationMinutes'], 60);
    });

    test('leaves other rows alone', () async {
      await mergeLocalTrackerEntries([
        row('sleep', 1000, id: 'a'),
        row('sleep', 3000, id: 'b'),
      ]);
      await updateLocalEntryTs(fromTs: 1000, toTs: 900, type: 'sleep');

      final tsList = (await stored()).map((e) => e['ts']).toList()..sort();
      expect(tsList, [900, 3000]);
    });
  });

  group('the engine reads what these helpers write', () {
    test('an appended nap becomes the prediction anchor', () async {
      final start = DateTime(2026, 7, 16, 9, 0);
      await appendLocalSleepEntry(
        startMs: start.millisecondsSinceEpoch,
        durationMinutes: 60,
        label: 'Sleep',
      );
      final (entries, lastEnd) = await loadLocalSleepEntries();
      expect(entries.length, 1);
      expect(
        lastEnd,
        start.add(const Duration(minutes: 60)).millisecondsSinceEpoch,
        reason: 'wake = ts + duration',
      );
    });

    test('a deleted nap stops being the anchor', () async {
      final start = DateTime(2026, 7, 16, 9, 0);
      await appendLocalSleepEntry(
        startMs: start.millisecondsSinceEpoch,
        durationMinutes: 60,
        label: 'Sleep',
      );
      await removeLocalEntryByTs(start.millisecondsSinceEpoch, type: 'sleep');

      final (entries, lastEnd) = await loadLocalSleepEntries();
      expect(entries, isEmpty);
      expect(lastEnd, isNull);
    });
  });
}
