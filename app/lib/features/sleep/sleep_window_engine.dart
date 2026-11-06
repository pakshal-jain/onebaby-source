import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/models/baby.dart';
import '../../core/services/notification_service.dart';
import '../../core/storage/storage_service.dart';
import '../../l10n/generated/app_localizations.dart';

class WakeRange {
  final int min;
  final int max;
  const WakeRange(this.min, this.max);
  int get mid => (min + max) ~/ 2;
}

WakeRange wakeRangeFor(int days) {
  if (days <= 30) return const WakeRange(40, 60);
  if (days <= 90) return const WakeRange(45, 90);
  if (days <= 135) return const WakeRange(75, 120);
  if (days <= 210) return const WakeRange(105, 165);
  if (days <= 300) return const WakeRange(135, 210);
  if (days <= 420) return const WakeRange(180, 270);
  if (days <= 540) return const WakeRange(240, 330);
  return const WakeRange(300, 390);
}

enum SleepConfidence { learning, medium, high }

class SleepWindow {
  final int windowMin;
  final DateTime windowStart;
  final DateTime windowEnd;
  final bool isBedtime;
  final int dataDays;
  final bool personalized;
  final int? lastSleepEndTs;

  const SleepWindow({
    required this.windowMin,
    required this.windowStart,
    required this.windowEnd,
    required this.isBedtime,
    required this.dataDays,
    required this.personalized,
    required this.lastSleepEndTs,
  });

  bool get hasData => lastSleepEndTs != null;

  SleepConfidence get confidence => !personalized
      ? SleepConfidence.learning
      : (dataDays >= 5 ? SleepConfidence.high : SleepConfidence.medium);
}

const int _kNightStartHour = 19;
const int _kNightEndHour = 6;

List<int> observedWakeWindows(
  List<Map<String, dynamic>> entries, {
  DateTime? now,
}) {
  final sevenDaysAgo =
      (now ?? DateTime.now()).millisecondsSinceEpoch - 7 * 86400 * 1000;
  final sleeps = <List<int>>[];
  for (final e in entries) {
    final ts = (e['ts'] as num?)?.toInt();
    if (ts == null || ts < sevenDaysAgo) continue;
    final payload = e['payload'];
    final durMin = payload is Map
        ? (payload['durationMinutes'] as num?)?.toInt() ?? 0
        : 0;
    sleeps.add([ts, ts + durMin * 60000]);
  }
  sleeps.sort((a, b) => a[0].compareTo(b[0]));
  final windows = <int>[];
  for (var i = 0; i < sleeps.length - 1; i++) {
    final wokeAt = DateTime.fromMillisecondsSinceEpoch(sleeps[i][1]);
    if (wokeAt.hour >= _kNightStartHour || wokeAt.hour < _kNightEndHour) {
      continue;
    }
    final gapMin = ((sleeps[i + 1][0] - sleeps[i][1]) / 60000).round();
    if (gapMin >= 20 && gapMin <= 480) windows.add(gapMin);
  }
  return windows;
}

const int kTypicalNapMinutes = 60;

int? medianDaytimeNapMinutes(
  List<Map<String, dynamic>> entries, {
  DateTime? now,
}) {
  final sevenDaysAgo =
      (now ?? DateTime.now()).millisecondsSinceEpoch - 7 * 86400 * 1000;
  final naps = <int>[];
  for (final e in entries) {
    final ts = (e['ts'] as num?)?.toInt();
    if (ts == null || ts < sevenDaysAgo) continue;
    final payload = e['payload'];
    final durMin = payload is Map
        ? (payload['durationMinutes'] as num?)?.toInt() ?? 0
        : 0;
    if (durMin < 15 || durMin > 240) continue;
    final startedAt = DateTime.fromMillisecondsSinceEpoch(ts);
    if (startedAt.hour >= _kNightStartHour || startedAt.hour < _kNightEndHour) {
      continue;
    }
    naps.add(durMin);
  }
  if (naps.length < 3) return null;
  naps.sort();
  return naps[naps.length ~/ 2];
}

int _distinctLogDays(List<Map<String, dynamic>> entries, {DateTime? now}) {
  final sevenDaysAgo =
      (now ?? DateTime.now()).millisecondsSinceEpoch - 7 * 86400 * 1000;
  final days = <String>{};
  for (final e in entries) {
    final ts = (e['ts'] as num?)?.toInt();
    if (ts == null || ts < sevenDaysAgo) continue;
    final d = DateTime.fromMillisecondsSinceEpoch(ts);
    days.add('${d.year}-${d.month}-${d.day}');
  }
  return days.length;
}

SleepWindow predictSleepWindow({
  required List<Map<String, dynamic>> entries,
  required int? lastSleepEndTs,
  required int? ageDays,
  DateTime? now,
}) {
  final nowDt = now ?? DateTime.now();
  final range =
      ageDays == null ? const WakeRange(75, 150) : wakeRangeFor(ageDays);
  final observed = observedWakeWindows(entries, now: nowDt);
  final dataDays = _distinctLogDays(entries, now: nowDt);
  final personalized = observed.length >= 3 && dataDays >= 3;

  int windowMin;
  if (personalized) {
    final sorted = [...observed]..sort();
    windowMin = sorted[sorted.length ~/ 2].clamp(range.min, range.max);
  } else {
    windowMin = range.mid;
  }

  int? effectiveLast = lastSleepEndTs;
  if (effectiveLast != null &&
      nowDt.millisecondsSinceEpoch - effectiveLast > 12 * 3600 * 1000) {
    effectiveLast = null;
  }
  final anchor = effectiveLast != null
      ? DateTime.fromMillisecondsSinceEpoch(effectiveLast)
      : nowDt;

  final h = anchor.hour;
  final circadian = h < 10 ? 0.9 : (h < 15 ? 1.0 : 1.1);
  windowMin = (windowMin * circadian).round().clamp(range.min, range.max);
  final predicted = anchor.add(Duration(minutes: windowMin));
  final isBedtime = predicted.hour >= 18 || predicted.hour < 4;

  final spread = !personalized ? 25 : (dataDays >= 5 ? 10 : 15);

  return SleepWindow(
    windowMin: windowMin,
    windowStart: predicted.subtract(Duration(minutes: spread)),
    windowEnd: predicted.add(Duration(minutes: spread)),
    isBedtime: isBedtime,
    dataDays: dataDays,
    personalized: personalized,
    lastSleepEndTs: effectiveLast,
  );
}

const String kTrackerStorageKey = 'obaby:tracker';

const String kSleepActiveStorageKey = 'obaby:sleep_active';

Future<List<Map<String, dynamic>>> readLocalTrackerEntries() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(kTrackerStorageKey);
    if (raw == null) return [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return [];
    return decoded.whereType<Map>().map((e) => e.cast<String, dynamic>()).toList();
  } catch (_) {
    return [];
  }
}

Future<void> writeLocalTrackerEntries(List<Map<String, dynamic>> entries) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    entries.sort((a, b) => ((b['ts'] as num?)?.toInt() ?? 0)
        .compareTo((a['ts'] as num?)?.toInt() ?? 0));
    final capped = entries.length > 200 ? entries.sublist(0, 200) : entries;
    await prefs.setString(kTrackerStorageKey, jsonEncode(capped));
  } catch (_) {}
}

Future<void> mergeLocalTrackerEntries(List<Map<String, dynamic>> incoming) async {
  final stored = await readLocalTrackerEntries();
  final byKey = <String, Map<String, dynamic>>{};
  for (final e in [...stored, ...incoming]) {
    final ts = (e['ts'] as num?)?.toInt();
    if (ts == null) continue;
    byKey['${e['type']}:$ts'] = e;
  }
  await writeLocalTrackerEntries(byKey.values.toList());
}

Future<void> removeLocalEntryByTs(int ts, {String? type}) async {
  final stored = await readLocalTrackerEntries();
  stored.removeWhere((e) =>
      (e['ts'] as num?)?.toInt() == ts && (type == null || e['type'] == type));
  await writeLocalTrackerEntries(stored);
}

Future<void> updateLocalEntryTs({
  required int fromTs,
  required int toTs,
  String? type,
}) async {
  final stored = await readLocalTrackerEntries();
  for (final e in stored) {
    if ((e['ts'] as num?)?.toInt() == fromTs && (type == null || e['type'] == type)) {
      e['ts'] = toTs;
    }
  }
  await writeLocalTrackerEntries(stored);
}

Future<(List<Map<String, dynamic>>, int?)> loadLocalSleepEntries() async {
  final entries = <Map<String, dynamic>>[];
  try {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(kTrackerStorageKey);
    if (raw != null) {
      for (final e in (jsonDecode(raw) as List)) {
        if (e is Map && e['type'] == 'sleep') {
          entries.add(e.cast<String, dynamic>());
        }
      }
    }
  } catch (_) {}
  if (entries.isEmpty) return (entries, null);
  entries.sort((a, b) =>
      ((b['ts'] as num?)?.toInt() ?? 0).compareTo((a['ts'] as num?)?.toInt() ?? 0));
  int? lastEnd = (entries.first['ts'] as num?)?.toInt();
  if (lastEnd != null) {
    final payload = entries.first['payload'];
    final durMin = payload is Map
        ? (payload['durationMinutes'] as num?)?.toInt() ?? 0
        : 0;
    lastEnd = lastEnd + durMin * 60000;
  }
  return (entries, lastEnd);
}

Future<void> appendLocalSleepEntry({
  required int startMs,
  required int durationMinutes,
  required String label,
  String note = '',
}) async {
  await mergeLocalTrackerEntries([
    {
      'id': 'sleep-$startMs',
      'ts': startMs,
      'type': 'sleep',
      'label': label,
      'note': note,
      'payload': {
        'durationMinutes': durationMinutes,
        'durationMs': durationMinutes * 60000,
      },
    },
  ]);
}

Future<int?> _babyAgeDays() async {
  try {
    final local = await StorageService().getBaby();
    if (local != null) return Baby.fromJson(local).ageInDays;
  } catch (_) {}
  return null;
}

Future<SleepWindow> computeNextSleepWindow() async {
  final (entries, lastEnd) = await loadLocalSleepEntries();
  final ageDays = await _babyAgeDays();
  return predictSleepWindow(
    entries: entries,
    lastSleepEndTs: lastEnd,
    ageDays: ageDays,
  );
}

final nextSleepWindowProvider =
    FutureProvider.autoDispose<SleepWindow>((ref) => computeNextSleepWindow());

class SleepClockFormat {
  final MaterialLocalizations _mat;
  final bool _use24h;
  const SleepClockFormat._(this._mat, this._use24h);

  factory SleepClockFormat.of(BuildContext context) => SleepClockFormat._(
        MaterialLocalizations.of(context),
        MediaQuery.of(context).alwaysUse24HourFormat,
      );

  String call(DateTime t) => _mat.formatTimeOfDay(
        TimeOfDay.fromDateTime(t),
        alwaysUse24HourFormat: _use24h,
      );
}

String sleepWindowBannerLabel(BuildContext context, SleepWindow w) {
  final l10n = AppLocalizations.of(context);
  final fmt = SleepClockFormat.of(context);
  final start = fmt(w.windowStart);
  final end = fmt(w.windowEnd);
  return w.isBedtime
      ? l10n.sleepBannerBedtimeWindow(start, end)
      : l10n.sleepBannerNapWindow(start, end);
}

const _kSleepWindowNotifId = 'sleep_window_heads_up';

const int _kMinAgeDaysForSleepPush = 84;

bool _isQuietHour(DateTime t) => t.hour >= 22 || t.hour < 6;

Future<void> scheduleSleepWindowReminder({
  required AppLocalizations l10n,
  required SleepClockFormat clock,
}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(kSleepActiveStorageKey) != null) {
      await NotificationService().cancelReminder(_kSleepWindowNotifId);
      return;
    }

    final w = await computeNextSleepWindow();
    final fireAt = w.windowStart.subtract(const Duration(minutes: 10));
    final ageDays = await _babyAgeDays();
    if (!w.hasData ||
        fireAt.isBefore(DateTime.now()) ||
        _isQuietHour(fireAt) ||
        (ageDays != null && ageDays < _kMinAgeDaysForSleepPush)) {
      await NotificationService().cancelReminder(_kSleepWindowNotifId);
      return;
    }
    await NotificationService().requestPermission();
    await NotificationService().scheduleReminder(
      id: _kSleepWindowNotifId,
      title: w.isBedtime
          ? l10n.sleepReminderBedtimeTitle
          : l10n.sleepReminderNapTitle,
      body: l10n.sleepReminderBody(clock(w.windowStart)),
      when: fireAt,
    );
  } catch (_) {}
}

Future<void> cancelSleepWindowReminder() async {
  try {
    await NotificationService().cancelReminder(_kSleepWindowNotifId);
  } catch (_) {}
}
