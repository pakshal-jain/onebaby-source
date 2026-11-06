// ignore_for_file: unused_element, prefer_const_constructors_in_immutables

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:onebaby/shared/widgets/custome_app_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:go_router/go_router.dart';

import '../../core/api/api_client.dart';
import '../../core/theme/designer_tokens.dart';
import '../auth/baby_provider.dart';
import '../growth/growth_chart_screen.dart' show bumpGrowthRefresh;
import '../sleep/sleep_window_engine.dart'
    show
        scheduleSleepWindowReminder,
        cancelSleepWindowReminder,
        mergeLocalTrackerEntries,
        removeLocalEntryByTs,
        SleepClockFormat,
        nextSleepWindowProvider;
import '../../l10n/generated/app_localizations.dart';

const _kKeyTracker = 'obaby:tracker';
const _kKeySleepActive = 'obaby:sleep_active';
const _kKeyPumpActive = 'obaby:pump_active';
const _kKeyBreastActive = 'obaby:breast_active';
const _kKeyStreakLastCelebrated = 'obaby:streak_last_celebrated';
const _kKeyOverdueDismissedTs = 'obaby:overdue_dismissed_ts';

class TrackerEntry {
  final String id;
  final int ts;
  final String type;
  final String label;
  final String note;
  final Map<String, dynamic> payload;

  TrackerEntry({
    required this.id,
    required this.ts,
    required this.type,
    required this.label,
    this.note = '',
    this.payload = const {},
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'ts': ts,
    'type': type,
    'label': label,
    'note': note,
    'payload': payload,
  };

  factory TrackerEntry.fromJson(Map<String, dynamic> j) => TrackerEntry(
    id: j['id']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
    ts: (j['ts'] as num?)?.toInt() ?? DateTime.now().millisecondsSinceEpoch,
    type: j['type']?.toString() ?? 'unknown',
    label: j['label']?.toString() ?? '',
    note: j['note']?.toString() ?? '',
    payload: (j['payload'] as Map?)?.cast<String, dynamic>() ?? const {},
  );
}

class DynamicTone {
  final Color bg;
  final Color accent;
  final Color text;
  const DynamicTone({required this.bg, required this.accent, required this.text});

  factory DynamicTone.fromSeed({
    required ColorScheme scheme,
    required Color baseSeed,
  }) {
    final isDark = scheme.brightness == Brightness.dark;
    return DynamicTone(
      bg: isDark ? baseSeed.withOpacity(0.15) : baseSeed.withOpacity(0.12),
      accent: baseSeed,
      text: isDark ? Color.alphaBlend(Colors.white.withOpacity(0.85), baseSeed) : Color.alphaBlend(Colors.black.withOpacity(0.75), baseSeed),
    );
  }
}

DynamicTone _getMetricTone(String type, ColorScheme scheme) {
  if (type.startsWith('feed')) {
    return DynamicTone.fromSeed(scheme: scheme, baseSeed: scheme.primary);
  }
  switch (type) {
    case 'diaper':
      return DynamicTone.fromSeed(scheme: scheme, baseSeed: scheme.tertiary);
    case 'sleep':
      return DynamicTone.fromSeed(scheme: scheme, baseSeed: scheme.secondary);
    case 'pump':
      return DynamicTone.fromSeed(scheme: scheme, baseSeed: scheme.inverseSurface);
    case 'growth':
      return DynamicTone.fromSeed(scheme: scheme, baseSeed: scheme.scrim.withOpacity(0.65));
    case 'temperature':
      return DynamicTone.fromSeed(scheme: scheme, baseSeed: scheme.error);
    default:
      return DynamicTone.fromSeed(scheme: scheme, baseSeed: scheme.primary);
  }
}

String _fmtClockDur(int ms) {
  if (ms <= 0) return '00:00';
  final s = ms ~/ 1000;
  final m = s ~/ 60;
  final h = m ~/ 60;
  if (h > 0) return '$h:${(m % 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
  return '${m.toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
}

String _fmtMin(int ms) {
  final m = (ms / 60000).round();
  if (m < 1) return '<1 min';
  return '$m min';
}

String _fmtTime(int ts) {
  final dt = DateTime.fromMillisecondsSinceEpoch(ts);
  final hh = dt.hour.toString().padLeft(2, '0');
  final mm = dt.minute.toString().padLeft(2, '0');
  return '$hh:$mm';
}

String _fmtAgo(int? ms) {
  if (ms == null) return '—';
  final m = (ms / 60000).floor();
  if (m < 1) return 'just now';
  if (m < 60) return '${m}m ago';
  final h = m ~/ 60;
  if (h < 24) return '${h}h ${m % 60}m ago';
  return '${h ~/ 24}d ago';
}

bool _isToday(int ts) {
  final now = DateTime.now();
  final dt = DateTime.fromMillisecondsSinceEpoch(ts);
  return dt.year == now.year && dt.month == now.month && dt.day == now.day;
}

String _greetingText() {
  final h = DateTime.now().hour;
  if (h < 5) return 'Good night';
  if (h < 12) return 'Good morning';
  if (h < 17) return 'Good afternoon';
  if (h < 21) return 'Good evening';
  return 'Good night';
}

IconData _iconFor(String type) {
  if (type == 'feed_breast_l' || type == 'feed_breast_r') return Icons.favorite_outline_rounded;
  if (type == 'feed_bottle') return Icons.local_drink_outlined;
  if (type == 'feed_solid') return Icons.eco_outlined;
  if (type == 'diaper') return Icons.water_drop_outlined;
  if (type == 'sleep') return Icons.bedtime_outlined;
  if (type == 'pump') return Icons.water_outlined;
  if (type == 'temperature') return Icons.thermostat_rounded;
  if (type == 'growth') return Icons.straighten_rounded;
  return Icons.circle_outlined;
}

class TrackerScreen extends ConsumerStatefulWidget {
  const TrackerScreen({super.key, this.autoOpenSleep = false});

  final bool autoOpenSleep;

  @override
  ConsumerState<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends ConsumerState<TrackerScreen> with TickerProviderStateMixin {
  final List<TrackerEntry> _entries = [];
  final ApiClient _api = ApiClient();
  bool _loaded = false;
  bool _autoSleepHandled = false;

  int? _breastStart;
  String? _breastSide;
  int? _sleepStart;
  int? _pumpStart;
  Timer? _tick;

  bool _toastVisible = false;
  String _toastMsg = '';
  Color _toastColor = Colors.transparent;
  String? _toastUndoId;

  final Map<String, String> _serverIdOf = {};

  final Set<String> _undoneBeforeSync = {};
  Timer? _toastTimer;
  late final AnimationController _toastAnim;

  bool _overdueDismissed = false;
  int? _overdueDismissedFor;

  @override
  void initState() {
    super.initState();
    _toastAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 220));
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
    _load();
  }

  @override
  void dispose() {
    _tick?.cancel();
    _toastTimer?.cancel();
    _toastAnim.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kKeyTracker);
    if (raw != null) {
      try {
        final list = (jsonDecode(raw) as List).map((e) => TrackerEntry.fromJson(e as Map<String, dynamic>)).toList();
        _entries
          ..clear()
          ..addAll(list);
      } catch (_) {}
    }
    final s = prefs.getString(_kKeySleepActive);
    if (s != null) {
      try {
        final m = jsonDecode(s) as Map<String, dynamic>;
        _sleepStart = m['startedAt'] as int?;
      } catch (_) {}
    }
    final p = prefs.getString(_kKeyPumpActive);
    if (p != null) {
      try {
        final m = jsonDecode(p) as Map<String, dynamic>;
        _pumpStart = m['startedAt'] as int?;
      } catch (_) {}
    }
    final b = prefs.getString(_kKeyBreastActive);
    if (b != null) {
      try {
        final m = jsonDecode(b) as Map<String, dynamic>;
        _breastStart = m['startedAt'] as int?;
        _breastSide = m['side'] as String?;
      } catch (_) {}
    }
    if (mounted) {
      setState(() => _loaded = true);
    }
  }

  Future<void> _persistEntries() async {
    await mergeLocalTrackerEntries(
      _entries.take(200).map((e) => e.toJson()).toList(),
    );
  }

  void _haptic() {
    HapticFeedback.lightImpact();
  }

  void _showToast(String msg, Color color, {String? undoId}) {
    setState(() {
      _toastVisible = true;
      _toastMsg = msg;
      _toastColor = color;
      _toastUndoId = undoId;
    });
    _toastAnim.forward(from: 0);
    _toastTimer?.cancel();
    final ms = undoId != null ? 5000 : 1800;
    _toastTimer = Timer(Duration(milliseconds: ms), () {
      if (!mounted) return;
      _toastAnim.reverse();
      Future.delayed(const Duration(milliseconds: 220), () {
        if (!mounted) return;
        setState(() {
          _toastVisible = false;
          _toastUndoId = null;
        });
      });
    });
  }

  void _undoLast() {
    if (_toastUndoId == null) return;
    final id = _toastUndoId!;
    TrackerEntry? removed;
    for (final e in _entries) {
      if (e.id == id) {
        removed = e;
        break;
      }
    }
    setState(() {
      _entries.removeWhere((e) => e.id == id);
      _toastVisible = false;
      _toastUndoId = null;
    });
    final gone = removed;
    unawaited(() async {
      if (gone != null) {
        await removeLocalEntryByTs(
          gone.ts,
          type: gone.type,
        );
      }
      await _persistEntries();
    }());
    final serverId = _serverIdOf.remove(id);
    if (serverId != null) {
      unawaited(_deleteOnServer(serverId));
    } else {
      _undoneBeforeSync.add(id);
    }
    _haptic();
  }

  Future<void> _deleteOnServer(String serverId) async {
    try {
      await _api.delete('/api/tracker/$serverId');
    } catch (_) {
      if (mounted) {
        _showToast(
          AppLocalizations.of(context).trackerLogSyncFailedError,
          Theme.of(context).colorScheme.error,
        );
      }
    }
  }

  String? _latestGrowth(String metric) {
    for (final e in _entries) {
      if (e.type == 'growth' && e.label.startsWith('$metric:')) {
        final v = e.label.substring(metric.length + 1).trim();
        if (v.isNotEmpty) return v;
      }
    }
    return null;
  }

  List<(int, double)> _growthHistory(String metric) {
    final out = <(int, double)>[];
    for (final e in _entries.reversed) {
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

  String? _latestTemperature() {
    for (final e in _entries) {
      if (e.type == 'temperature' && e.note.isNotEmpty) return e.note;
    }
    return null;
  }

  String _growthMetricLabel(String metric, BuildContext context) {
    switch (metric) {
      case 'Height':
        return AppLocalizations.of(context).trackerGrowthMetricHeight;
      case 'Weight':
        return AppLocalizations.of(context).trackerGrowthMetricWeight;
      case 'Head':
        return AppLocalizations.of(context).trackerGrowthMetricHead;
      default:
        return metric;
    }
  }

  String _diaperKindLabel(String kind, BuildContext context) {
    switch (kind) {
      case 'Wet':
        return AppLocalizations.of(context).trackerDiaperWet;
      case 'Dirty':
        return AppLocalizations.of(context).trackerDiaperDirty;
      case 'Mixed':
        return AppLocalizations.of(context).trackerDiaperMixed;
      default:
        return kind;
    }
  }

  String _tempStatus(String t, BuildContext context) {
    final m = RegExp(r'([\d.]+)').firstMatch(t);
    final v = double.tryParse(m?.group(1) ?? '');
    if (v == null) return '';
    final c = t.contains('F') ? (v - 32) * 5 / 9 : v;
    if (c < 36.0) return AppLocalizations.of(context).trackerTempStatusLow;
    if (c > 37.5) return AppLocalizations.of(context).trackerTempStatusHigh;
    return AppLocalizations.of(context).trackerTempStatusNormal;
  }

  Future<void> _pushLog({
    required String type,
    required String label,
    String note = '',
    Map<String, dynamic> payload = const {},
    int? ts,
  }) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    ts ??= DateTime.now().millisecondsSinceEpoch;
    final entry = TrackerEntry(id: id, ts: ts, type: type, label: label, note: note, payload: payload);
    setState(() {
      _entries.insert(0, entry);
      if (_entries.length > 200) _entries.removeRange(200, _entries.length);
      _overdueDismissed = false;
    });
    _persistEntries();
    _haptic();

    final scheme = Theme.of(context).colorScheme;
    final tone = _getMetricTone(type, scheme);
    final msg = note.isNotEmpty
        ? AppLocalizations.of(context).trackerLabelWithNote(label, note)
        : AppLocalizations.of(context).trackerLabelLogged(label);
    _showToast(msg, tone.accent, undoId: id);

    try {
      final res = await _api.post('/api/tracker', data: {
        'type': type,
        'label': label,
        'emoji': '',
        'payload': {...payload, if (note.isNotEmpty) 'note': note},
        'ts': ts,
      });
      final created = res is Map ? (res['entry'] ?? res) : null;
      final serverId = created is Map ? created['_id']?.toString() : null;
      if (serverId != null && serverId.isNotEmpty) {
        if (_undoneBeforeSync.remove(id)) {
          await _deleteOnServer(serverId);
        } else {
          _serverIdOf[id] = serverId;
        }
      }
    } catch (_) {
      _undoneBeforeSync.remove(id);
      if (mounted) {
        _showToast(
          AppLocalizations.of(context).trackerLogSyncFailedError,
          scheme.error,
        );
      }
    }
  }

  Future<void> _onSleepTap(ColorScheme scheme) async {
    final prefs = await SharedPreferences.getInstance();
    if (_sleepStart != null) {
      final startedAt = _sleepStart!;
      final dur = DateTime.now().millisecondsSinceEpoch - startedAt;
      await prefs.remove(_kKeySleepActive);
      setState(() => _sleepStart = null);
      if (dur < 60000) {
        _showToast(AppLocalizations.of(context).trackerSleepDiscardedTooShort,
            _getMetricTone('sleep', scheme).accent);
        return;
      }
      await _pushLog(
        type: 'sleep',
        label: AppLocalizations.of(context).trackerLabelSleep,
        note: _fmtMin(dur),
        ts: startedAt,
        payload: {
          'durationMs': dur,
          'durationMinutes': (dur / 60000).round(),
        },
      );
      ref.invalidate(nextSleepWindowProvider);
      unawaited(scheduleSleepWindowReminder(
        l10n: AppLocalizations.of(context),
        clock: SleepClockFormat.of(context),
      ));
    } else {
      final l10n = AppLocalizations.of(context);
      final choice = await _askTimerOrManual(
        scheme,
        metric: 'sleep',
        title: l10n.trackerLabelSleep,
        timerLabel: l10n.trackerStartTimerLabel,
      );
      if (choice == null || !mounted) return;
      if (choice == 'manual') {
        await _manualSleep(scheme);
        return;
      }
      _haptic();
      final startedAt = DateTime.now().millisecondsSinceEpoch;
      setState(() => _sleepStart = startedAt);
      await prefs.setString(_kKeySleepActive, jsonEncode({'startedAt': startedAt}));
      unawaited(cancelSleepWindowReminder());
      _showToast(AppLocalizations.of(context).trackerSleepStarted, _getMetricTone('sleep', scheme).accent);
    }
  }

  Future<void> _onPumpTap(ColorScheme scheme) async {
    final prefs = await SharedPreferences.getInstance();
    if (_pumpStart != null) {
      final startedAt = _pumpStart!;
      final dur = DateTime.now().millisecondsSinceEpoch - startedAt;
      final ml = await _showPumpVolumeSheet(dur, scheme);
      await prefs.remove(_kKeyPumpActive);
      setState(() => _pumpStart = null);
      final note = [_fmtMin(dur), if (ml != null && ml > 0) '$ml ml'].join(' · ');
      await _pushLog(
        type: 'pump',
        label: AppLocalizations.of(context).trackerLabelPump,
        note: note,
        ts: startedAt,
        payload: {
          'durationMs': dur,
          if (ml != null && ml > 0) 'ml': ml,
        },
      );
    } else {
      final l10n = AppLocalizations.of(context);
      final choice = await _askTimerOrManual(
        scheme,
        metric: 'pump',
        title: l10n.trackerLabelPump,
        timerLabel: l10n.trackerStartTimerLabel,
      );
      if (choice == null || !mounted) return;
      if (choice == 'manual') {
        await _manualPump(scheme);
        return;
      }
      _haptic();
      final startedAt = DateTime.now().millisecondsSinceEpoch;
      setState(() => _pumpStart = startedAt);
      await prefs.setString(_kKeyPumpActive, jsonEncode({'startedAt': startedAt}));
      _showToast(AppLocalizations.of(context).trackerPumpStarted, _getMetricTone('pump', scheme).accent);
    }
  }

  Future<void> _breastTapped(String side, ColorScheme scheme) async {
    final l10n = AppLocalizations.of(context);
    final choice = await _askTimerOrManual(
      scheme,
      metric: 'feed',
      title: l10n.trackerBreastSideLabel(side),
      timerLabel: l10n.trackerStartTimerLabel,
    );
    if (choice == null || !mounted) return;
    if (choice == 'timer') {
      await _startBreast(side, scheme);
    } else {
      await _manualBreast(side, scheme);
    }
  }

  Future<void> _startBreast(String side, ColorScheme scheme) async {
    _haptic();
    final startedAt = DateTime.now().millisecondsSinceEpoch;
    setState(() {
      _breastStart = startedAt;
      _breastSide = side;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kKeyBreastActive, jsonEncode({'startedAt': startedAt, 'side': side}));
    _showToast(AppLocalizations.of(context).trackerBreastSideStarted(side), _getMetricTone('feed', scheme).accent);
  }

  Future<void> _stopBreast(ColorScheme scheme) async {
    if (_breastStart == null) return;
    final startedAt = _breastStart!;
    final dur = DateTime.now().millisecondsSinceEpoch - startedAt;
    final side = _breastSide ?? 'L';
    setState(() {
      _breastStart = null;
      _breastSide = null;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kKeyBreastActive);
    await _pushLog(
      type: side == 'L' ? 'feed_breast_l' : 'feed_breast_r',
      label: AppLocalizations.of(context).trackerBreastSideLabel(side),
      note: _fmtMin(dur),
      ts: startedAt,
      payload: {'durationMs': dur},
    );
  }

  Future<void> _manualBreast(String side, ColorScheme scheme) async {
    final l10n = AppLocalizations.of(context);
    final r = await _showManualEntrySheet(
      scheme,
      metric: 'feed',
      title: l10n.trackerManualFeedTitle,
      subtitle: l10n.trackerManualFeedSubtitle,
      confirmLabel: l10n.trackerManualLogButton,
      defaultMinutes: 15,
    );
    if (r == null || !mounted) return;
    final dur = r['durationMs'] as int;
    await _pushLog(
      type: side == 'L' ? 'feed_breast_l' : 'feed_breast_r',
      label: l10n.trackerBreastSideLabel(side),
      note: _fmtMin(dur),
      ts: r['startMs'] as int,
      payload: {'durationMs': dur, 'manual': true},
    );
  }

  Future<String?> _askTimerOrManual(
    ColorScheme scheme, {
    required String metric,
    required String title,
    required String timerLabel,
  }) {
    final tone = _getMetricTone(metric, scheme);
    final l10n = AppLocalizations.of(context);
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _BottomSheet(
        title: title,
        subtitle: l10n.trackerStartOrManualSubtitle,
        scheme: scheme,
        children: [
          _ChoiceRow(
            icon: Icons.play_circle_outline_rounded,
            label: timerLabel,
            hint: l10n.trackerStartTimerHint,
            accent: tone.accent,
            scheme: scheme,
            onTap: () => Navigator.pop(ctx, 'timer'),
          ),
          const SizedBox(height: 12),
          _ChoiceRow(
            icon: Icons.edit_calendar_outlined,
            label: l10n.trackerEnterManuallyLabel,
            hint: l10n.trackerEnterManuallyHint,
            accent: tone.accent,
            scheme: scheme,
            onTap: () => Navigator.pop(ctx, 'manual'),
          ),
          const SizedBox(height: 16),
          _OutlineBtn(
            label: l10n.trackerCancelButton,
            scheme: scheme,
            onTap: () => Navigator.pop(ctx, null),
          ),
        ],
      ),
    );
  }

  Future<int?> _pickPastTime() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now.subtract(const Duration(days: 31)),
      lastDate: now,
    );
    if (d == null || !mounted) return null;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now),
    );
    if (t == null) return null;
    final picked = DateTime(d.year, d.month, d.day, t.hour, t.minute);
    final nowTs = DateTime.now();
    return (picked.isAfter(nowTs) ? nowTs : picked).millisecondsSinceEpoch;
  }

  Future<void> _manualPump(ColorScheme scheme) async {
    final l10n = AppLocalizations.of(context);
    final r = await _showManualEntrySheet(
      scheme,
      metric: 'pump',
      title: l10n.trackerManualPumpTitle,
      subtitle: l10n.trackerManualPumpSubtitle,
      confirmLabel: l10n.trackerManualLogButton,
      defaultMinutes: 20,
    );
    if (r == null || !mounted) return;
    final dur = r['durationMs'] as int;
    final ml = await _showPumpVolumeSheet(dur, scheme);
    if (!mounted) return;
    await _pushLog(
      type: 'pump',
      label: l10n.trackerLabelPump,
      note: [_fmtMin(dur), if (ml != null && ml > 0) '$ml ml'].join(' · '),
      ts: r['startMs'] as int,
      payload: {
        'durationMs': dur,
        if (ml != null && ml > 0) 'ml': ml,
        'manual': true,
      },
    );
  }

  Future<void> _manualBottle(ColorScheme scheme) async {
    final ml = await _showBottleSheet(scheme);
    if (ml == null || !mounted) return;
    final ts = await _pickPastTime();
    if (ts == null || !mounted) return;
    await _pushLog(
      type: 'feed_bottle',
      label: AppLocalizations.of(context).trackerLabelBottle,
      note: ml > 0 ? '$ml ml' : '',
      ts: ts,
      payload: ml > 0 ? {'ml': ml, 'manual': true} : {'manual': true},
    );
  }

  Future<void> _manualSolid(ColorScheme scheme) async {
    final name = await _showSolidSheet(scheme);
    if (name == null || !mounted) return;
    final ts = await _pickPastTime();
    if (ts == null || !mounted) return;
    await _pushLog(
      type: 'feed_solid',
      label: AppLocalizations.of(context).trackerLabelSolidFood,
      note: name,
      ts: ts,
      payload: const {'manual': true},
    );
  }

  Future<void> _manualDiaper(ColorScheme scheme) async {
    final kind = await _showDiaperSheet(scheme);
    if (kind == null || !mounted) return;
    final ts = await _pickPastTime();
    if (ts == null || !mounted) return;
    await _pushLog(
      type: 'diaper',
      label: AppLocalizations.of(context).trackerLabelDiaper,
      note: _diaperKindLabel(kind, context),
      ts: ts,
      payload: {'kind': kind.toLowerCase(), 'manual': true},
    );
  }

  Future<void> _manualSleep(ColorScheme scheme) async {
    final l10n = AppLocalizations.of(context);
    final r = await _showManualEntrySheet(
      scheme,
      metric: 'sleep',
      title: l10n.trackerManualSleepTitle,
      subtitle: l10n.trackerManualSleepSubtitle,
      confirmLabel: l10n.trackerManualLogButton,
      defaultMinutes: 60,
    );
    if (r == null || !mounted) return;
    final dur = r['durationMs'] as int;
    await _pushLog(
      type: 'sleep',
      label: l10n.trackerLabelSleep,
      note: _fmtMin(dur),
      ts: r['startMs'] as int,
      payload: {
        'durationMs': dur,
        'durationMinutes': (dur / 60000).round(),
        'manual': true,
      },
    );
    ref.invalidate(nextSleepWindowProvider);
    if (mounted) {
      unawaited(scheduleSleepWindowReminder(
        l10n: AppLocalizations.of(context),
        clock: SleepClockFormat.of(context),
      ));
    }
  }

  Future<void> _onGrowthTap(ColorScheme scheme) async {
    final result = await _showGrowthSheet(scheme);
    if (result == null) return;
    final metric = result['metric'] as String;
    final value = result['value'] as double;
    final unit = result['unit'] as String;
    await _pushLog(
      type: 'growth',
      label: '$metric: $value $unit',
      payload: {
        'metric': metric.toLowerCase(),
        'value': value,
        'unit': unit,
      },
    );
    if (!mounted) return;
    bumpGrowthRefresh(ref);
  }

  Future<void> _onTemperatureTap(ColorScheme scheme) async {
    final t = await _showTemperatureSheet(scheme);
    if (t == null) return;
    await _pushLog(type: 'temperature', label: AppLocalizations.of(context).trackerLabelTemperature, note: '${t['value']}°${t['unit']}');
  }

  Future<String?> _showFeedSheet(ColorScheme scheme) {
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _BottomSheet(
        title: AppLocalizations.of(context).trackerLogAFeedTitle,
        subtitle: AppLocalizations.of(context).trackerPickLoggingCategory,
        scheme: scheme,
        children: [
          Row(children: [
            Expanded(
              child: _BigOption(
                tone: _getMetricTone('feed', scheme),
                icon: Icons.favorite_rounded,
                label: AppLocalizations.of(context).trackerBreastfeedingLeft,
                meta: AppLocalizations.of(context).trackerStartLeft,
                onTap: () => Navigator.pop(context, 'breast_l'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _BigOption(
                tone: _getMetricTone('feed', scheme),
                icon: Icons.favorite_rounded,
                label: AppLocalizations.of(context).trackerBreastfeedingRight,
                meta: AppLocalizations.of(context).trackerStartRight,
                onTap: () => Navigator.pop(context, 'breast_r'),
              ),
            ),

          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: _BigOption(
                tone: _getMetricTone('sleep', scheme),
                icon: Icons.local_drink_outlined,
                label: AppLocalizations.of(context).trackerLabelBottle,
                meta: AppLocalizations.of(context).trackerEnterVolume,
                onTap: () => Navigator.pop(context, 'bottle'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _BigOption(
                tone: _getMetricTone('diaper', scheme),
                icon: Icons.eco_outlined,
                label: AppLocalizations.of(context).trackerLabelSolid,
                meta: AppLocalizations.of(context).trackerFoodName,
                onTap: () => Navigator.pop(context, 'solid'),
              ),
            ),
          ]),
        ],
      ),
    );
  }

  Future<int?> _showBottleSheet(ColorScheme scheme) {
    return showModalBottomSheet<int>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ControllerSheet(
        builder: (sheetContext, ctrl) => _BottomSheet(
          title: AppLocalizations.of(context).trackerBottleFeedTitle,
          subtitle: AppLocalizations.of(context).trackerHowMuchDidBabyDrink,
          scheme: scheme,
          children: [
            _SheetInputRow(
              controller: ctrl,
              hint: '120',
              suffix: 'ml',
              scheme: scheme,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _OutlineBtn(
                    label: AppLocalizations.of(context).trackerCancelButton,
                    scheme: scheme,
                    onTap: () => Navigator.pop(sheetContext, null),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _PrimaryBtn(
                    label: AppLocalizations.of(context).trackerSaveDataButton,
                    color: _getMetricTone('feed', scheme).accent,
                    scheme: scheme,
                    onTap: () {
                      final raw = ctrl.text.trim();

                      if (raw.isEmpty) {
                        Navigator.pop(sheetContext, 0);
                        return;
                      }

                      final value = double.tryParse(raw);

                      if (value == null || value <= 0 || value > 500) {
                        ScaffoldMessenger.of(sheetContext).showSnackBar(
                          SnackBar(
                            backgroundColor: scheme.error,
                            content: Text(
                              AppLocalizations.of(context)
                                  .trackerEnterVolumeRangeError,
                            ),
                          ),
                        );
                        return;
                      }

                      Navigator.pop(sheetContext, value.round());
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<String?> _showSolidSheet(ColorScheme scheme) {
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ControllerSheet(
        builder: (sheetContext, ctrl) => _BottomSheet(
          title: AppLocalizations.of(context).trackerSolidFoodTitle,
          subtitle: AppLocalizations.of(context).trackerWhatDidBabyEat,
          scheme: scheme,
          children: [
            _SheetInputRow(
              controller: ctrl,
              hint: AppLocalizations.of(context).trackerSolidFoodHint,
              scheme: scheme,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _OutlineBtn(
                    label: AppLocalizations.of(context).trackerCancelButton,
                    scheme: scheme,
                    onTap: () => Navigator.pop(sheetContext, null),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _PrimaryBtn(
                    label: AppLocalizations.of(context).trackerSaveLogButton,
                    color: scheme.primary,
                    scheme: scheme,
                    onTap: () {
                      Navigator.pop(sheetContext, ctrl.text.trim());
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<String?> _showDiaperSheet(ColorScheme scheme) async {
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _BottomSheet(
        title: AppLocalizations.of(context).trackerDiaperChangeTitle,
        subtitle: AppLocalizations.of(context).trackerWhatKindWasIt,
        scheme: scheme,
        children: [
          for (final entry in [
            {'sub': 'Wet', 'label': AppLocalizations.of(context).trackerDiaperWet, 'icon': Icons.water_drop_outlined, 'color': scheme.primary},
            {'sub': 'Dirty', 'label': AppLocalizations.of(context).trackerDiaperDirty, 'icon': Icons.circle_outlined, 'color': scheme.secondary},
            {'sub': 'Mixed', 'label': AppLocalizations.of(context).trackerDiaperMixed, 'icon': Icons.layers_outlined, 'color': scheme.tertiary},
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _DiaperOption(
                label: entry['label'] as String,
                icon: entry['icon'] as IconData,
                color: entry['color'] as Color,
                scheme: scheme,
                onTap: () => Navigator.pop(context, entry['sub'] as String),
              ),
            ),
          const SizedBox(height: 8),
          _OutlineBtn(label: AppLocalizations.of(context).trackerCancelButton, scheme: scheme, onTap: () => Navigator.pop(context, null)),
        ],
      ),
    );
  }

  Future<int?> _showPumpVolumeSheet(int durationMs, ColorScheme scheme) {
    return showModalBottomSheet<int>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => _ControllerSheet(
        builder: (sheetContext, ctrl) => _BottomSheet(
          title: AppLocalizations.of(context).trackerPumpingSessionCompleteTitle,
          subtitle: AppLocalizations.of(context)
              .trackerHowMuchDidYouPump(_fmtMin(durationMs)),
          scheme: scheme,
          children: [
            _SheetInputRow(
              controller: ctrl,
              hint: '80',
              suffix: 'ml',
              scheme: scheme,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: _OutlineBtn(
                  label: AppLocalizations.of(context).trackerSkipVolumeButton,
                  scheme: scheme,
                  onTap: () => Navigator.pop(sheetContext, 0),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _PrimaryBtn(
                  label: AppLocalizations.of(context).trackerConfirmSaveButton,
                  color: _getMetricTone('pump', scheme).accent,
                  scheme: scheme,
                  onTap: () {
                    final raw = ctrl.text.trim();
                    if (raw.isEmpty) {
                      Navigator.pop(sheetContext, 0);
                      return;
                    }
                    final v = double.tryParse(raw);
                    if (v == null || v <= 0 || v > 500) {
                      ScaffoldMessenger.of(sheetContext).showSnackBar(
                        SnackBar(
                          backgroundColor: scheme.error,
                          content: Text(AppLocalizations.of(context)
                              .trackerEnterVolumeRangeError),
                        ),
                      );
                      return;
                    }
                    Navigator.pop(sheetContext, v.round());
                  },
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Future<Map<String, dynamic>?> _showGrowthSheet(ColorScheme scheme) {
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _GrowthSheet(scheme: scheme),
    );
  }
  Future<Map<String, dynamic>?> _showManualEntrySheet(
      ColorScheme scheme, {
        required String metric,
        required String title,
        required String subtitle,
        required String confirmLabel,
        required int defaultMinutes,
      }) {
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ManualEntrySheet(
        scheme: scheme,
        metric: metric,
        title: title,
        subtitle: subtitle,
        confirmLabel: confirmLabel,
        defaultMinutes: defaultMinutes,
        fmtManualStart: _fmtManualStart,
      ),
    );
  }

  String _fmtManualStart(DateTime d) {
    final now = DateTime.now();
    final hh = d.hour.toString().padLeft(2, '0');
    final mm = d.minute.toString().padLeft(2, '0');
    final isToday =
        d.year == now.year && d.month == now.month && d.day == now.day;
    if (isToday) return '${AppLocalizations.of(context).trackerManualToday} $hh:$mm';
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${d.day} ${months[d.month - 1]} $hh:$mm';
  }

  Future<Map<String, dynamic>?> _showTemperatureSheet(ColorScheme scheme) {
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ControllerSheet(
        builder: (sheetContext, ctrl) {
          String unit = 'C';
          return StatefulBuilder(
            builder: (ctx, setS) {
              final tone = _getMetricTone('temperature', scheme);
              return _BottomSheet(
                title: AppLocalizations.of(context).trackerLogTemperatureTitle,
                subtitle: AppLocalizations.of(context).trackerWhatsBabysTemperature,
                scheme: scheme,
                children: [
                  Row(children: [
                    for (final u in ['C', 'F'])
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setS(() => unit = u),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: unit == u
                                  ? tone.accent
                                  : scheme.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: unit == u
                                    ? Colors.transparent
                                    : scheme.outlineVariant.withOpacity(0.4),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '°$u',
                                style: TextStyle(
                                  color: unit == u
                                      ? scheme.onError
                                      : scheme.onSurfaceVariant,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Nunito',
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ]),
                  const SizedBox(height: 18),
                  _SheetInputRow(
                    controller: ctrl,
                    hint: unit == 'C' ? '37.0' : '98.6',
                    suffix: '°$unit',
                    scheme: scheme,
                    keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                  ),
                  const SizedBox(height: 20),
                  Row(children: [
                    Expanded(
                      child: _OutlineBtn(
                        label: AppLocalizations.of(context).trackerCancelButton,
                        scheme: scheme,
                        onTap: () => Navigator.pop(ctx, null),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _PrimaryBtn(
                        label: AppLocalizations.of(context)
                            .trackerLogTemperatureButton,
                        color: tone.accent,
                        scheme: scheme,
                        onTap: () {
                          final v = double.tryParse(ctrl.text.trim());
                          final lo = unit == 'C' ? 30.0 : 86.0;
                          final hi = unit == 'C' ? 45.0 : 113.0;
                          if (v == null || v < lo || v > hi) {
                            ScaffoldMessenger.of(ctx).showSnackBar(
                              SnackBar(
                                backgroundColor: scheme.error,
                                content: Text(
                                  AppLocalizations.of(context)
                                      .trackerTemperatureRangeError(lo, hi, unit),
                                ),
                              ),
                            );
                            return;
                          }
                          Navigator.pop(
                              ctx, {'value': v.toStringAsFixed(1), 'unit': unit});
                        },
                      ),
                    ),
                  ]),
                ],
              );
            },
          );
        },
      ),
    );
  }
  List<TrackerEntry> get _today => _entries.where((e) => _isToday(e.ts)).toList();

  int? _lastAgoOf(List<String> types) {
    for (final e in _entries) {
      if (types.contains(e.type)) return DateTime.now().millisecondsSinceEpoch - e.ts;
    }
    return null;
  }

  TrackerEntry? get _lastEntry => _entries.isNotEmpty ? _entries.first : null;
  bool get _hasActiveTimer => _breastStart != null || _sleepStart != null || _pumpStart != null;

  String? get _lastNightSleep {
    final since = DateTime.now().millisecondsSinceEpoch - 24 * 3600 * 1000;
    var totalMs = 0;
    for (final e in _entries) {
      if (e.type != 'sleep' || e.ts < since) continue;
      final m = RegExp(r'(\d+)\s*min').firstMatch(e.note);
      if (m != null) totalMs += int.parse(m.group(1)!) * 60000;
    }
    if (totalMs < 60000) return null;
    final h = totalMs ~/ 3600000;
    final mins = (totalMs % 3600000) ~/ 60000;
    return h > 0 ? '${h}h ${mins}m' : '${mins}m';
  }

  int get _streakDays {
    if (_entries.isEmpty) return 0;
    final daySet = <String>{};
    for (final e in _entries) {
      final d = DateTime.fromMillisecondsSinceEpoch(e.ts);
      daySet.add('${d.year}-${d.month}-${d.day}');
    }
    final today = DateTime.now();
    final dayOnly = DateTime(today.year, today.month, today.day);
    var streak = 0;
    for (var i = 0; i < 60; i++) {
      final d = dayOnly.subtract(Duration(days: i));
      final k = '${d.year}-${d.month}-${d.day}';
      if (daySet.contains(k)) {
        streak++;
      } else if (i > 0) {
        break;
      }
    }
    return streak;
  }

  Map<String, dynamic>? get _feedPrediction {
    final since = DateTime.now().millisecondsSinceEpoch - 7 * 86400 * 1000;
    final feeds = _entries.where((e) => e.type.startsWith('feed') && e.ts >= since).toList()..sort((a, b) => a.ts.compareTo(b.ts));
    if (feeds.length < 4) return null;
    var totalInterval = 0;
    for (var i = 1; i < feeds.length; i++) {
      totalInterval += feeds[i].ts - feeds[i - 1].ts;
    }
    final avgMs = totalInterval ~/ (feeds.length - 1);
    final lastFeed = feeds.last;
    final nextAt = lastFeed.ts + avgMs;
    return {'nextAt': nextAt, 'avgMs': avgMs, 'lastFeedTs': lastFeed.ts};
  }

  Map<String, String>? get _overdueBanner {
    final pred = _feedPrediction;
    if (pred == null) return null;
    if (_breastStart != null) return null;
    final lastFeedTs = pred['lastFeedTs'] as int;
    if (_overdueDismissed && _overdueDismissedFor == lastFeedTs) return null;
    final elapsed = DateTime.now().millisecondsSinceEpoch - lastFeedTs;
    final avgMs = pred['avgMs'] as int;
    if (elapsed < (avgMs * 1.5).round()) return null;
    final m = elapsed ~/ 60000;
    final em = m % 60, eh = m ~/ 60;
    final avgM = avgMs ~/ 60000;
    final aam = avgM % 60, ah = avgM ~/ 60;
    return {
      'elapsedStr': eh > 0 ? '${eh}h ${em}m' : '${em}m',
      'avgStr': ah > 0 ? '~${ah}h ${aam}m' : '~${aam}m',
    };
  }

  Widget _section({required String title, required int count, required Color accent, required Widget child}) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
      padding: EdgeInsetsGeometry.all(15),
      decoration: BoxDecoration(
          color: scheme.onSecondary.withOpacity(.4),
          borderRadius: BorderRadius.circular(22),

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(Icons.circle, size: 8, color: accent),
            const SizedBox(width: 6),
            Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.2, color: accent)),
            const Spacer(),
            Text(AppLocalizations.of(context).trackerCountToday(count), style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
          ]),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _designTile({
    required Color bg,
    required IconData icon,
    required Color iconColor,
    required String label,
    required String subtitle,
    required VoidCallback onTap, String? image,
    VoidCallback? onLongPress,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,

          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(.2),
                blurRadius: 1,
                spreadRadius: 0,
                offset: Offset(0, 1)

            )
          ]
      ),

      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              image!=null?
              (image.toLowerCase().endsWith('.svg')?
          SvgPicture.asset(
            image,
          ):
              Image.asset(image??'')):
              Container(
                width: 50,
                height: 50,

                decoration: BoxDecoration(color: td(Colors.white, const Color(0xFF2A211B)), borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(height: 10),
              Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (widget.autoOpenSleep && _loaded && !_autoSleepHandled && _sleepStart == null) {
      _autoSleepHandled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _onSleepTap(Theme.of(context).colorScheme);
      });
    }

    final todays = _today;
    final feedCountToday = todays.where((e) => e.type.startsWith('feed')).length;
    final diaperCountToday = todays.where((e) => e.type == 'diaper').length;
    final sleepCountToday = todays.where((e) => e.type == 'sleep').length;
    final sleepActive = _sleepStart != null;

    return CustomAppBar(title: AppLocalizations.of(context).trackerAppBarTitle,
      imageAsset:'assets/images/growth.png' ,
      subtitle: AppLocalizations.of(context).trackerAppBarSubtitle,
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'tracker_view_logs',
        onPressed: () => context.push('/logs'),
        backgroundColor: scheme.onSecondary,
        foregroundColor: scheme.primary,
        icon: const Icon(Icons.event_note_rounded),
        label: Text(AppLocalizations.of(context).trackerLogsButton),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_toastVisible)
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _toastVisible ? 1 : 0,
                child: Container(
                  margin: EdgeInsets.only(
                    bottom: _hasActiveTimer ? 12 : 0,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.inverseSurface,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _toastMsg,
                          style: TextStyle(
                            color: scheme.onInverseSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (_toastUndoId != null)
                        TextButton(
                          onPressed: _undoLast,
                          child: Text(AppLocalizations.of(context).trackerUndoButton),
                        ),
                    ],
                  ),
                ),
              ),

            if (_hasActiveTimer)
              _ActiveTimerPill(
                breastStart: _breastStart,
                breastSide: _breastSide,
                sleepStart: _sleepStart,
                pumpStart: _pumpStart,
                scheme: scheme,
                onStopBreast: () => _stopBreast(scheme),
                onStopSleep: () => _onSleepTap(scheme),
                onStopPump: () => _onPumpTap(scheme),
              ),
          ],
        ),
      ),
      slivers: [

        SliverToBoxAdapter(
          child: _section(
            title: AppLocalizations.of(context).trackerSectionFeed,
            count: feedCountToday,
            accent: Colors.blue,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppLocalizations.of(context).trackerBreastfeedingHeading, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Row(children: [
                  Expanded(
                    child: _designTile(
                      bg: const Color(0xFFFFE4EC),
                      icon: Icons.favorite_outline,
                      iconColor: const Color(0xFFE85C8A),
                      label: AppLocalizations.of(context).trackerBreastfeedingLeft,
                      image:"assets/images/leftfeed.png",
                      subtitle: (_breastStart != null && _breastSide == 'L')
                          ? AppLocalizations.of(context).trackerTapToStop
                          : AppLocalizations.of(context).trackerTapToStart,
                      onTap: () {
                        if (_breastStart != null) {
                          _stopBreast(scheme);
                        } else {
                          _breastTapped('L', scheme);
                        }
                      },
                      onLongPress: () => _manualBreast('L', scheme),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _designTile(
                      bg: const Color(0xFFFFE4EC),
                      icon: Icons.favorite_outline,
                      iconColor: const Color(0xFFE85C8A),
                      label: AppLocalizations.of(context).trackerBreastfeedingRight,
                      image: 'assets/images/rightfeed.png',
                      subtitle: (_breastStart != null && _breastSide == 'R')
                          ? AppLocalizations.of(context).trackerTapToStop
                          : AppLocalizations.of(context).trackerTapToStart,
                      onTap: () {
                        if (_breastStart != null) {
                          _stopBreast(scheme);
                        } else {
                          _breastTapped('R', scheme);
                        }
                      },
                      onLongPress: () => _manualBreast('R', scheme),
                    ),
                  ),
                  const SizedBox(width: 12),

                  Expanded(
                    child: _designTile(
                      bg: const Color(0xFFFFEDD5),
                      icon: Icons.local_drink_outlined,
                      iconColor: const Color(0xFFE89A4F),
                      label: AppLocalizations.of(context).trackerLabelBottle,
                      subtitle: AppLocalizations.of(context).trackerTapToLog,
                      image: 'assets/images/bottle.svg',
                      onTap: () async {
                        final ml = await _showBottleSheet(scheme);
                        if (ml == null) return;
                        await _pushLog(
                          type: 'feed_bottle',
                          label: AppLocalizations.of(context).trackerLabelBottle,
                          note: ml > 0 ? '$ml ml' : '',
                          payload: ml > 0 ? {'ml': ml} : {},
                        );
                      },
                      onLongPress: () => _manualBottle(scheme),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _designTile(
                      bg: const Color(0xFFFFEDD5),
                      icon: Icons.rice_bowl_outlined,
                      image: 'assets/images/solid.svg',

                      iconColor: const Color(0xFFE89A4F),
                      label: AppLocalizations.of(context).trackerLabelSolidFood,
                      subtitle: AppLocalizations.of(context).trackerTapToLog,
                      onTap: () async {
                        final name = await _showSolidSheet(scheme);
                        if (name == null) return;
                        await _pushLog(type: 'feed_solid', label: AppLocalizations.of(context).trackerLabelSolidFood, note: name);
                      },
                      onLongPress: () => _manualSolid(scheme),
                    ),
                  ),
                ]),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child:  Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _onPumpTap(scheme),
                    onLongPress: () => _manualPump(scheme),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _pumpStart != null
                          ? Theme.of(context).colorScheme.primary.withOpacity(0.08)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          padding: EdgeInsetsGeometry.all(10),
                          height: 50,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Image.asset(
                            'assets/images/pump.png',

                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.image, color: Theme.of(context).colorScheme.primary),
                          ),
                        ),
                        const SizedBox(width: 14),

                        Expanded(
                          child: Text(
                            _pumpStart != null
                                ? AppLocalizations.of(context).trackerPumpingInProgress
                                : AppLocalizations.of(context).trackerPumpUppercase,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        Icon(
                          _pumpStart != null
                              ? Icons.stop_circle_outlined
                              : Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ],
                    ),
                  ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      final kind = await _showDiaperSheet(scheme);
                      if (kind == null) return;
                      await _pushLog(
                        type: 'diaper',
                        label: AppLocalizations.of(context).trackerLabelDiaper,
                        note: _diaperKindLabel(kind, context),
                        payload: {'kind': kind.toLowerCase()},
                      );
                    },
                    onLongPress: () => _manualDiaper(scheme),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          padding: EdgeInsetsGeometry.all(10),
                          height: 50,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Image.asset(
                            'assets/images/diaper.png',
                       
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.image, color: Theme.of(context).colorScheme.primary),
                          ),
                        ),
                        const SizedBox(width: 14),

                        Expanded(
                          child: Text(
                            AppLocalizations.of(context).trackerDiaperUppercase,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ],
                    ),
                  ),
                  ),
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFFF3F8FF),
                  const Color(0xFFEAF2FF),
                ],
              ),
              border: Border.all(
                color: const Color(0xFFDCE9FF),
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.chevron_right_rounded,
                        color: const Color(0xFF2962FF),
                        size: 34,
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Container(
                        height: 35,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(
                            color: const Color(0xFFD5E3FF),
                          ),
                          color: Colors.white.withOpacity(.35),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(32),
                          onTap: () => _onSleepTap(scheme),
                          onLongPress: () => _manualSleep(scheme),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.nightlight_round,
                                color: Color(0xFF2962FF),
                                size: 15,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                sleepActive
                                    ? AppLocalizations.of(context).trackerStopSleepButton
                                    : AppLocalizations.of(context).trackerStartSleepButton,
                                style: const TextStyle(
                                  color: Color(0xFF2962FF),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 20,
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 60,
                        height: 60,
                        child: Image.asset(
                          "assets/images/sleep.png",
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(width: 18),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppLocalizations.of(context).trackerSleepUppercase,
                              style: const TextStyle(
                                color: Color(0xFF2456D3),
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),

                            const SizedBox(height: 8),
                            Text(
                              sleepActive
                                  ? AppLocalizations.of(context).trackerSleepingEllipsis
                                  : AppLocalizations.of(context).trackerAwake,
                              style: TextStyle(
                                color: sleepActive
                                    ? const Color(0xFF2962FF)
                                    : const Color(0xFF34C759),
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              sleepActive
                                  ? AppLocalizations.of(context).trackerBabyIsSleepingNow
                                  : AppLocalizations.of(context).trackerBabyIsCurrentlyAwake,
                              style: TextStyle(
                                color: Colors.black.withOpacity(.55),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => _onGrowthTap(scheme),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDF8EB),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFDF3D8),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.show_chart_rounded,
                              size: 24,
                              color: Color(0xFF8C6C36),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            AppLocalizations.of(context).trackerGrowthUppercase,
                            style: const TextStyle(
                              color: Color(0xFF8C6C36),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const Spacer(),
                          const Icon(Icons.chevron_right, color: Color(0xFF8C6C36)),
                        ],
                      ),
                      const SizedBox(height: 10),

                      IntrinsicHeight(
                        child: Row(
                          children: [
                            Expanded(
                              child: _buildMetricItem(
                                icon: 'assets/images/designer/Final2_7-tracker__weight.svg',
                                label: AppLocalizations.of(context).trackerGrowthMetricWeight,
                                value: _latestGrowth('Weight') ?? '—',
                                percentile: _latestGrowth('Weight') != null
                                    ? AppLocalizations.of(context).trackerLatestEntry
                                    : AppLocalizations.of(context).trackerTapToLog,
                                iconColor: const Color(0xFF4A6FA5),
                              ),
                            ),
                            _buildVerticalDivider(),
                            Expanded(
                              child: _buildMetricItem(
                                icon: 'assets/images/designer/Final2_7-tracker__height.svg',
                                label: AppLocalizations.of(context).trackerGrowthMetricHeight,
                                value: _latestGrowth('Height') ?? '—',
                                percentile: _latestGrowth('Height') != null
                                    ? AppLocalizations.of(context).trackerLatestEntry
                                    : AppLocalizations.of(context).trackerTapToLog,
                                iconColor: const Color(0xFF8C6C36),
                              ),
                            ),
                            _buildVerticalDivider(),
                            Expanded(
                              child: _buildMetricItem(
                                icon: 'assets/images/designer/Final2_7-tracker__circumference.svg',
                                label: AppLocalizations.of(context).trackerHeadCircumference,
                                value: _latestGrowth('Head') ?? '—',
                                percentile: _latestGrowth('Head') != null
                                    ? AppLocalizations.of(context).trackerLatestEntry
                                    : AppLocalizations.of(context).trackerTapToLog,
                                iconColor: const Color(0xFF8C6C36),
                                isHead: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  ),
                ),

                const SizedBox(height: 10),

                GestureDetector(
                  onTap: () => _onTemperatureTap(scheme),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDF1F3),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFCE4E8),
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset(
                          'assets/images/designer/Final2_7-tracker__temperature.svg',
                          width: 24,
                          height: 24,
                          errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.thermostat, color: Color(0xFFD81B60)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        AppLocalizations.of(context).trackerTemperatureUppercase,
                        style: const TextStyle(
                          color: Color(0xFFD81B60),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            _latestTemperature() ?? '—',
                            style: const TextStyle(
                              color: Color(0xFFD81B60),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE0F2F1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _latestTemperature() != null
                                  ? _tempStatus(_latestTemperature()!, context)
                                  : AppLocalizations.of(context).trackerTapToLog,
                              style: const TextStyle(
                                color: Color(0xFF00695C),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.chevron_right, color: Color(0xFFD81B60)),
                    ],
                  ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],

    );
    return Scaffold(
      backgroundColor: scheme.surface,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _greetingText(),
                                style: TextStyle(fontFamily: 'Nunito', fontSize: 14, color: scheme.onSurfaceVariant, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                AppLocalizations.of(context).trackerAppBarTitle,
                                style: TextStyle(fontFamily: 'Nunito', fontSize: 24, fontWeight: FontWeight.w900, color: scheme.onSurface),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Log baby\'s first moment of the day',
                                style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                        Image.asset('assets/images/crying.png', width: 56, height: 56),
                        const SizedBox(width: 8),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(color: scheme.surfaceContainer, shape: BoxShape.circle),
                          child: IconButton(
                            icon: Icon(Icons.ios_share_rounded, size: 18, color: scheme.onSurface),
                            onPressed: () => _haptic(),
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: _section(
                    title: 'FEED',
                    count: feedCountToday,
                    accent: const Color(0xFFE89A4F),
                    child: _rowContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(AppLocalizations.of(context).trackerBreastfeedingHeading, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          Row(children: [
                            Expanded(
                              child: _designTile(
                                bg: const Color(0xFFFFE4EC),
                                icon: Icons.favorite_outline,
                                iconColor: const Color(0xFFE85C8A),
                                label: 'Breastfeeding\nLeft',
                                image:"assets/images/leftfeed.png",
                                subtitle: (_breastStart != null && _breastSide == 'L') ? 'Tap to stop' : 'Tap to start',
                                onTap: () {
                                  if (_breastStart != null) {
                                    _stopBreast(scheme);
                                  } else {
                                    _breastTapped('L', scheme);
                                  }
                                },
                                onLongPress: () => _manualBreast('L', scheme),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _designTile(
                                bg: const Color(0xFFFFE4EC),
                                icon: Icons.favorite_outline,
                                iconColor: const Color(0xFFE85C8A),
                                label: 'Breastfeeding\nRight',
                                image: 'assets/images/rightfeed.png',
                                subtitle: (_breastStart != null && _breastSide == 'R') ? 'Tap to stop' : 'Tap to start',
                                onTap: () {
                                  if (_breastStart != null) {
                                    _stopBreast(scheme);
                                  } else {
                                    _breastTapped('R', scheme);
                                  }
                                },
                                onLongPress: () => _manualBreast('R', scheme),
                              ),
                            ),
                            const SizedBox(width: 12),

                            Expanded(
                              child: _designTile(
                                bg: const Color(0xFFFFEDD5),
                                icon: Icons.local_drink_outlined,
                                iconColor: const Color(0xFFE89A4F),
                                label: 'Bottle',
                                subtitle: 'Tap to log',
                                image: 'assets/images/bottle.svg',
                                onTap: () async {
                                  final ml = await _showBottleSheet(scheme);
                                  if (ml == null) return;
                                  await _pushLog(
                                    type: 'feed_bottle',
                                    label: 'Bottle',
                                    note: ml > 0 ? '$ml ml' : '',
                                    payload: ml > 0 ? {'ml': ml} : {},
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _designTile(
                                bg: const Color(0xFFFFEDD5),
                                icon: Icons.rice_bowl_outlined,
                                image: 'assets/images/solid.svg',

                                iconColor: const Color(0xFFE89A4F),
                                label: 'Solid Food',
                                subtitle: 'Tap to log',
                                onTap: () async {
                                  final name = await _showSolidSheet(scheme);
                                  if (name == null) return;
                                  await _pushLog(type: 'feed_solid', label: 'Solid Food', note: name);
                                },
                              ),
                            ),
                          ]),
                          const SizedBox(height: 16),
                          Text(AppLocalizations.of(context).trackerBottleSolidHeading, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          Row(children: [
                            Expanded(
                              child: _designTile(
                                bg: const Color(0xFFFFEDD5),
                                icon: Icons.local_drink_outlined,
                                iconColor: const Color(0xFFE89A4F),
                                label: 'Bottle',
                                subtitle: 'Tap to log',
                                onTap: () async {
                                  final ml = await _showBottleSheet(scheme);
                                  if (ml == null) return;
                                  await _pushLog(
                                    type: 'feed_bottle',
                                    label: 'Bottle',
                                    note: ml > 0 ? '$ml ml' : '',
                                    payload: ml > 0 ? {'ml': ml} : {},
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _designTile(
                                bg: const Color(0xFFFFEDD5),
                                icon: Icons.rice_bowl_outlined,
                                iconColor: const Color(0xFFE89A4F),
                                label: 'Solid Food',
                                subtitle: 'Tap to log',
                                onTap: () async {
                                  final name = await _showSolidSheet(scheme);
                                  if (name == null) return;
                                  await _pushLog(type: 'feed_solid', label: 'Solid Food', note: name);
                                },
                              ),
                            ),
                          ]),
                        ],
                      ),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: _section(
                    title: 'DIAPER',
                    count: diaperCountToday,
                    accent: const Color(0xFF7B8FBE),
                    child: _rowContainer(
                      child: Row(children: [
                        Expanded(
                          child: _designTile(
                            bg: const Color(0xFFDBEAFE),
                            icon: Icons.water_drop_outlined,
                            iconColor: const Color(0xFF4A90E2),
                            label: 'Wet',
                            subtitle: 'Tap to log',
                            onTap: () => _pushLog(type: 'diaper', label: 'Diaper', note: 'Wet', payload: {'kind': 'wet'}),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _designTile(
                            bg: const Color(0xFFF3E4D2),
                            icon: Icons.opacity,
                            iconColor: const Color(0xFF8B6F47),
                            label: 'Dirty',
                            subtitle: 'Tap to log',
                            onTap: () => _pushLog(type: 'diaper', label: 'Diaper', note: 'Dirty', payload: {'kind': 'dirty'}),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _designTile(
                            bg: const Color(0xFFFEF3C7),
                            icon: Icons.layers_outlined,
                            iconColor: const Color(0xFFD4A045),
                            label: 'Mixed',
                            subtitle: 'Tap to log',
                            onTap: () => _pushLog(type: 'diaper', label: 'Diaper', note: 'Mixed', payload: {'kind': 'mixed'}),
                          ),
                        ),
                      ]),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: _section(
                    title: AppLocalizations.of(context).trackerSleepUppercase,
                    count: sleepCountToday,
                    accent: const Color(0xFF8B7AB8),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFFF3F8FF),
                            const Color(0xFFEAF2FF),
                          ],
                        ),
                        border: Border.all(
                          color: const Color(0xFFDCE9FF),
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 20,
                            right: 20,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: const Color(0xFF2962FF),
                                  size: 34,
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Container(
                                  height: 35,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(32),
                                    border: Border.all(
                                      color: const Color(0xFFD5E3FF),
                                    ),
                                    color: Colors.white.withOpacity(.35),
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(32),
                                    onTap: () => _onSleepTap(scheme),
                                    onLongPress: () => _manualSleep(scheme),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.nightlight_round,
                                          color: Color(0xFF2962FF),
                                          size: 15,
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          sleepActive ? "Stop Sleep" : "Start Sleep",
                                          style: const TextStyle(
                                            color: Color(0xFF2962FF),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 20,
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 60,
                                  height: 60,
                                  child: Image.asset(
                                    "assets/images/sleep.png",
                                    fit: BoxFit.contain,
                                  ),
                                ),

                                const SizedBox(width: 18),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        AppLocalizations.of(context).trackerSleepUppercase,
                                        style: const TextStyle(
                                          color: Color(0xFF2456D3),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.5,
                                        ),
                                      ),

                                      const SizedBox(height: 8),
                                      Text(
                                        sleepActive ? 'Sleeping...' : 'Awake',
                                        style: TextStyle(
                                          color: sleepActive
                                              ? const Color(0xFF2962FF)
                                              : const Color(0xFF34C759),
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),

                                      const SizedBox(height: 6),

                                      Text(
                                        sleepActive
                                            ? 'Baby is sleeping now'
                                            : 'Baby is currently awake',
                                        style: TextStyle(
                                          color: Colors.black.withOpacity(.55),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),

                                    ],
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ],
                      ),
                    ),                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: [
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _onGrowthTap(Theme.of(context).colorScheme),
                          child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDF8EB),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFDF3D8),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.asset(
                                      'assets/icon_graph.png',
                                      width: 24,
                                      height: 24,
                                      errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.show_chart, color: Color(0xFF8C6C36)),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    AppLocalizations.of(context).trackerGrowthUppercase,
                                    style: const TextStyle(
                                      color: Color(0xFF8C6C36),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const Spacer(),
                                  const Icon(Icons.chevron_right, color: Color(0xFF8C6C36)),
                                ],
                              ),
                              const SizedBox(height: 10),

                              IntrinsicHeight(
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: _buildMetricItem(
                                        icon: 'assets/images/reduce-fat-svgrepo-com.svg',
                                        label: 'Weight',
                                        value: '6.2 kg',
                                        percentile: '45th percentile',
                                        iconColor: const Color(0xFF4A6FA5),
                                      ),
                                    ),
                                    _buildVerticalDivider(),
                                    Expanded(
                                      child: _buildMetricItem(
                                        icon: 'assets/images/measuring-tape-fashion-svgrepo-com.svg',
                                        label: 'Height',
                                        value: '61.5 cm',
                                        percentile: '62nd percentile',
                                        iconColor: const Color(0xFF8C6C36),
                                      ),
                                    ),
                                    _buildVerticalDivider(),
                                    Expanded(
                                      child: _buildMetricItem(
                                        icon: 'assets/images/pageaftersignupbaby.png',
                                        label: 'Head Circumference',
                                        value: '40.2 cm',
                                        percentile: '55th percentile',
                                        iconColor: const Color(0xFF8C6C36),
                                        isHead: true,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        ),

                        const SizedBox(height: 10),

                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _onTemperatureTap(Theme.of(context).colorScheme),
                          child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDF1F3),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFFCE4E8),
                                  shape: BoxShape.circle,
                                ),
                                child: SvgPicture.asset(
                                  'assets/images/temperature.svg',
                                  width: 24,
                                  height: 24,
                                  errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.thermostat, color: Color(0xFFD81B60)),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                AppLocalizations.of(context).trackerTemperatureUppercase,
                                style: const TextStyle(
                                  color: Color(0xFFD81B60),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const Text(
                                    '36.7 °C',
                                    style: TextStyle(
                                      color: Color(0xFFD81B60),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE0F2F1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      AppLocalizations.of(context).trackerTempStatusNormal,
                                      style: TextStyle(
                                        color: Color(0xFF00695C),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.chevron_right, color: Color(0xFFD81B60)),
                            ],
                          ),
                        ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 120)),
              ],
            ),
          ),

          if (_hasActiveTimer)
            Positioned(
              left: 20,
              right: 20,
              bottom: 30,
              child: _ActiveTimerPill(
                breastStart: _breastStart,
                breastSide: _breastSide,
                sleepStart: _sleepStart,
                pumpStart: _pumpStart,
                scheme: scheme,
                onStopBreast: () => _stopBreast(scheme),
                onStopSleep: () => _onSleepTap(scheme),
                onStopPump: () => _onPumpTap(scheme),
              ),
            ),

          if (_toastVisible)
            Positioned(
              left: 16,
              right: 16,
              bottom: _hasActiveTimer ? 104 : 32,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _toastVisible ? 1.0 : 0.0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: scheme.inverseSurface,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          _toastMsg,
                          style: TextStyle(fontFamily: 'Nunito', color: scheme.onInverseSurface, fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                      ),
                      if (_toastUndoId != null)
                        TextButton(
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            backgroundColor: scheme.onInverseSurface.withOpacity(0.1),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          onPressed: _undoLast,
                          child: Text(
                            AppLocalizations.of(context).trackerUndoButton,
                            style: TextStyle(fontFamily: 'Nunito', color: scheme.inversePrimary, fontSize: 12, fontWeight: FontWeight.w900),
                          ),
                        )
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  _rowContainer( {required child}){
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsetsGeometry.all(15),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 2,
            spreadRadius: 0,
            offset: Offset(0, 2)

          )
        ]
      ),
      child: child,
    );
  }

  Widget _buildMetricItem({
    required String icon,
    required String label,
    required String value,
    required String percentile,
    required Color iconColor,
    bool isHead = false,
  }) {
    return Column(
      children: [
        SizedBox(
          height: 36,
          child:icon.contains('svg')? SvgPicture.asset(
            icon,
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.image_not_supported, color: iconColor, size: 28);
            },
          ):Image.asset(
            icon,
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.image_not_supported, color: iconColor, size: 28);
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFF5D4037),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFF3E2723),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          percentile,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFF8D6E63),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: const Color(0xFFE0D5C1),
      height: 50,
    );
  }
}

class _SummaryChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final ColorScheme scheme;

  const _SummaryChip({required this.label, required this.icon, required this.color, required this.scheme});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(fontFamily: 'Nunito', fontSize: 13, fontWeight: FontWeight.bold, color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _GridTile extends StatelessWidget {
  final String title;
  final String meta;
  final IconData icon;
  final DynamicTone tone;
  final bool isActive;
  final VoidCallback onTap;

  const _GridTile({required this.title, required this.meta, required this.icon, required this.tone, this.isActive = false, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isActive ? tone.accent : tone.bg,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: isActive ? Colors.transparent : tone.accent.withOpacity(0.15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(color: isActive ? Colors.white.withOpacity(0.2) : tone.accent.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                  child: Icon(icon, color: isActive ? Colors.white : tone.accent, size: 20),
                ),
                if (isActive)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  )
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontFamily: 'Nunito', fontSize: 14, fontWeight: FontWeight.w800, color: isActive ? Colors.white : tone.text)),
                const SizedBox(height: 2),
                Text(meta, style: TextStyle(fontFamily: 'Nunito', fontSize: 11, color: isActive ? Colors.white.withOpacity(0.8) : tone.text.withOpacity(0.65))),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _ActiveTimerPill extends StatelessWidget {
  final int? breastStart;
  final String? breastSide;
  final int? sleepStart;
  final int? pumpStart;
  final ColorScheme scheme;
  final VoidCallback onStopBreast;
  final VoidCallback onStopSleep;
  final VoidCallback onStopPump;

  const _ActiveTimerPill({
    this.breastStart,
    this.breastSide,
    this.sleepStart,
    this.pumpStart,
    required this.scheme,
    required this.onStopBreast,
    required this.onStopSleep,
    required this.onStopPump,
  });

  @override
  Widget build(BuildContext context) {
    String label = '';
    int elapsed = 0;
    VoidCallback action = () {};

    if (breastStart != null) {
      label = AppLocalizations.of(context).trackerBreastSideLabel(breastSide ?? "L");
      elapsed = DateTime.now().millisecondsSinceEpoch - breastStart!;
      action = onStopBreast;
    } else if (pumpStart != null) {
      label = AppLocalizations.of(context).trackerPumpSessionLabel;
      elapsed = DateTime.now().millisecondsSinceEpoch - pumpStart!;
      action = onStopPump;
    } else if (sleepStart != null) {
      label = AppLocalizations.of(context).trackerSleepStreamLabel;
      elapsed = DateTime.now().millisecondsSinceEpoch - sleepStart!;
      action = onStopSleep;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.inverseSurface,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(color: scheme.primary, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              Text(
                '$label · ${_fmtClockDur(elapsed)}',
                style: TextStyle(fontFamily: 'Nunito', color: scheme.onInverseSurface, fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          GestureDetector(
            onTap: action,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(color: scheme.error, borderRadius: BorderRadius.circular(20)),
              child: Text(AppLocalizations.of(context).trackerStopButton, style: TextStyle(fontFamily: 'Nunito', color: scheme.onError, fontSize: 11, fontWeight: FontWeight.w900)),
            ),
          )
        ],
      ),
    );
  }
}

class _BottomSheet extends StatelessWidget {
  final String title;
  final String subtitle;
  final ColorScheme scheme;
  final List<Widget> children;

  const _BottomSheet({
    required this.title,
    required this.subtitle,
    required this.scheme,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    return SafeArea(
      top: false,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: media.size.height * 0.85,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(28),
              ),
            ),
            child: SingleChildScrollView(
              keyboardDismissBehavior:
              ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: scheme.outlineVariant.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 13,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...children,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
class _BigOption extends StatelessWidget {
  final DynamicTone tone;
  final IconData icon;
  final String label;
  final String meta;
  final VoidCallback onTap;

  const _BigOption({required this.tone, required this.icon, required this.label, required this.meta, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: tone.bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: tone.accent.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: tone.accent, size: 24),
            const SizedBox(height: 14),
            Text(label, style: TextStyle(fontFamily: 'Nunito', fontSize: 15, fontWeight: FontWeight.w800, color: tone.text)),
            const SizedBox(height: 1),
            Text(meta, style: TextStyle(fontFamily: 'Nunito', fontSize: 11, color: tone.text.withOpacity(0.6))),
          ],
        ),
      ),
    );
  }
}

class _DiaperOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final ColorScheme scheme;
  final VoidCallback onTap;

  const _DiaperOption({required this.label, required this.icon, required this.color, required this.scheme, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.outlineVariant.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 14),
            Text(label, style: TextStyle(fontFamily: 'Nunito', fontSize: 15, fontWeight: FontWeight.w700, color: scheme.onSurface)),
            const Spacer(),
            Icon(Icons.arrow_forward_rounded, color: scheme.onSurfaceVariant.withOpacity(0.4), size: 18),
          ],
        ),
      ),
    );
  }
}

class _SheetInputRow extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String? suffix;
  final ColorScheme scheme;
  final TextInputType keyboardType;

  const _SheetInputRow({
    required this.controller,
    required this.hint,
    this.suffix,
    required this.scheme,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(fontFamily: 'Nunito', fontSize: 16, color: scheme.onSurface, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: scheme.onSurfaceVariant.withOpacity(0.5)),
          border: InputBorder.none,
          suffixText: suffix,
          suffixStyle: TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.bold, color: scheme.primary),
        ),
      ),
    );
  }
}

class _PrimaryBtn extends StatelessWidget {
  final String label;
  final Color color;
  final ColorScheme scheme;
  final VoidCallback onTap;

  const _PrimaryBtn({required this.label, required this.color, required this.scheme, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: scheme.surface,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: onTap,
      child: Text(label, style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w800, fontSize: 14)),
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String hint;
  final Color accent;
  final ColorScheme scheme;
  final VoidCallback onTap;

  const _ChoiceRow({
    required this.icon,
    required this.label,
    required this.hint,
    required this.accent,
    required this.scheme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.outlineVariant.withOpacity(0.4)),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accent.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 21, color: accent),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    hint,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 12,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                size: 20, color: scheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

class _OutlineBtn extends StatelessWidget {
  final String label;
  final ColorScheme scheme;
  final VoidCallback onTap;

  const _OutlineBtn({required this.label, required this.scheme, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        side: BorderSide(color: scheme.outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: onTap,
      child: Text(label, style: TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w700, color: scheme.onSurfaceVariant, fontSize: 14)),
    );
  }
}

class _ControllerSheet extends StatefulWidget {
  const _ControllerSheet({
    required this.builder,
  });

  final Widget Function(
      BuildContext context,
      TextEditingController controller,
      ) builder;

  @override
  State<_ControllerSheet> createState() => _ControllerSheetState();
}

class _ControllerSheetState extends State<_ControllerSheet> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _controller);
  }
}
class _GrowthSheet extends StatefulWidget {
  final ColorScheme scheme;
  const _GrowthSheet({required this.scheme});

  @override
  State<_GrowthSheet> createState() => _GrowthSheetState();
}

class _GrowthSheetState extends State<_GrowthSheet> {
  static const _lbsPerKg = 2.2046226218;
  static const _limits = {
    'Height': {'min': 30.0, 'max': 120.0, 'unit': 'cm'},
    'Weight': {'min': 0.5, 'max': 30.0, 'unit': 'kg'},
    'Head':   {'min': 25.0, 'max': 60.0, 'unit': 'cm'},
  };

  final _ctrl = TextEditingController();
  String _metric = 'Weight';
  String _unit = 'kg';
  String _weightUnit = 'kg';

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = widget.scheme;
    final tone = _getMetricTone('growth', scheme);
    final l10n = AppLocalizations.of(context);

    return _BottomSheet(
      title: l10n.trackerLogGrowthTitle,
      subtitle: l10n.trackerWhichMeasurementAreYouAdding,
      scheme: scheme,
      children: [
        Row(children: [
          for (final m in ['Height', 'Weight', 'Head'])
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() {
                  _metric = m;
                  _unit = _limits[m]!['unit'] as String;
                }),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: _metric == m ? tone.accent : scheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _metric == m
                          ? Colors.transparent
                          : scheme.outlineVariant.withOpacity(0.4),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      _growthMetricLabel(m, context),
                      style: TextStyle(
                        color: _metric == m ? scheme.onPrimary : scheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Nunito',
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ]),
        const SizedBox(height: 18),

        if (_metric == 'Weight') ...[
          Row(children: [
            for (final u in ['kg', 'lbs'])
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _weightUnit = u),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: _weightUnit == u ? tone.accent : scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _weightUnit == u
                            ? Colors.transparent
                            : scheme.outlineVariant.withOpacity(0.4),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        u,
                        style: TextStyle(
                          color: _weightUnit == u ? scheme.onPrimary : scheme.onSurfaceVariant,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Nunito',
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ]),
          const SizedBox(height: 12),
        ],

        _SheetInputRow(
          controller: _ctrl,
          hint: '0',
          suffix: _metric == 'Weight' ? _weightUnit : _unit,
          scheme: scheme,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        const SizedBox(height: 20),

        Row(children: [
          Expanded(
            child: _OutlineBtn(
              label: l10n.trackerCancelButton,
              scheme: scheme,
              onTap: () => Navigator.pop(context, null),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _PrimaryBtn(
              label: l10n.trackerSaveButton,
              color: tone.accent,
              scheme: scheme,
              onTap: _onSave,
            ),
          ),
        ]),
      ],
    );
  }

  void _onSave() {
    final scheme = widget.scheme;
    final l10n = AppLocalizations.of(context);

    final lim = _limits[_metric]!;
    final lo = lim['min'] as double;
    final hi = lim['max'] as double;

    var v = double.tryParse(_ctrl.text.trim());
    final enteredLbs = _metric == 'Weight' && _weightUnit == 'lbs';
    if (v != null && enteredLbs) {
      v = double.parse((v / _lbsPerKg).toStringAsFixed(2));
    }

    if (v == null || v <= 0 || v < lo || v > hi) {
      final loD = enteredLbs ? (lo * _lbsPerKg).toStringAsFixed(1) : '$lo';
      final hiD = enteredLbs ? (hi * _lbsPerKg).toStringAsFixed(1) : '$hi';
      final uD = _metric == 'Weight' ? _weightUnit : _unit;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: scheme.error,
          content: Text(
            l10n.trackerGrowthRangeError(
              _growthMetricLabel(_metric, context), loD, hiD, uD,
            ),
          ),
        ),
      );
      return;
    }

    Navigator.pop(context, {'metric': _metric, 'value': v, 'unit': _unit});
  }
}
String _growthMetricLabel(String metric, BuildContext context) {
  switch (metric) {
    case 'Height':
      return AppLocalizations.of(context).trackerGrowthMetricHeight;
    case 'Weight':
      return AppLocalizations.of(context).trackerGrowthMetricWeight;
    case 'Head':
      return AppLocalizations.of(context).trackerGrowthMetricHead;
    default:
      return metric;
  }
}
class _ManualEntrySheet extends StatefulWidget {
  final ColorScheme scheme;
  final String metric, title, subtitle, confirmLabel;
  final int defaultMinutes;
  final String Function(DateTime) fmtManualStart;

  const _ManualEntrySheet({
    required this.scheme,
    required this.metric,
    required this.title,
    required this.subtitle,
    required this.confirmLabel,
    required this.defaultMinutes,
    required this.fmtManualStart,
  });

  @override
  State<_ManualEntrySheet> createState() => _ManualEntrySheetState();
}

class _ManualEntrySheetState extends State<_ManualEntrySheet> {
  late final TextEditingController _durCtrl;
  late DateTime _start;

  @override
  void initState() {
    super.initState();
    _durCtrl = TextEditingController(text: '${widget.defaultMinutes}');
    _start = DateTime.now().subtract(Duration(minutes: widget.defaultMinutes));
  }

  @override
  void dispose() {
    _durCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = widget.scheme;
    final tone = _getMetricTone(widget.metric, scheme);
    final l10n = AppLocalizations.of(context);

    return _BottomSheet(
      title: widget.title,
      subtitle: widget.subtitle,
      scheme: scheme,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () async {
            final now = DateTime.now();
            final d = await showDatePicker(
              context: context,
              initialDate: _start,
              firstDate: now.subtract(const Duration(days: 31)),
              lastDate: now,
            );
            if (d == null || !mounted) return;
            final t = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.fromDateTime(_start),
            );
            if (t == null || !mounted) return;
            final picked = DateTime(d.year, d.month, d.day, t.hour, t.minute);
            final nowTs = DateTime.now();
            setState(() => _start = picked.isAfter(nowTs) ? nowTs : picked);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: scheme.outlineVariant.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                Icon(Icons.schedule_rounded, size: 20, color: tone.accent),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.trackerManualStartedAt(widget.fmtManualStart(_start)),
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
                Icon(Icons.edit_outlined, size: 18, color: scheme.onSurfaceVariant),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        _SheetInputRow(
          controller: _durCtrl,
          hint: '${widget.defaultMinutes}',
          suffix: l10n.trackerManualMinutesSuffix,
          scheme: scheme,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(
            child: _OutlineBtn(
              label: l10n.trackerCancelButton,
              scheme: scheme,
              onTap: () => Navigator.pop(context, null),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _PrimaryBtn(
              label: widget.confirmLabel,
              color: tone.accent,
              scheme: scheme,
              onTap: () {
                final mins = int.tryParse(_durCtrl.text.trim());
                if (mins == null || mins <= 0 || mins > 24 * 60) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: scheme.error,
                      content: Text(l10n.trackerManualDurationError),
                    ),
                  );
                  return;
                }
                Navigator.pop(context, {
                  'startMs': _start.millisecondsSinceEpoch,
                  'durationMs': mins * 60000,
                });
              },
            ),
          ),
        ]),
      ],
    );
  }
}