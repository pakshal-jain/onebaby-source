import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/api/api_client.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../auth/baby_provider.dart';
import '../growth/growth_chart_screen.dart' show bumpGrowthRefresh;
import '../sleep/sleep_window_engine.dart';

Color get _kScreenBg => td(const Color(0xFFF7F3ED), const Color(0xFF15110E));
Color get _kSurface => td(const Color(0xFFFFFFFF), const Color(0xFF201A15));
Color get _kSurfaceAlt => td(const Color(0xFFFFFBF6), const Color(0xFF28211B));
Color get _kPrimaryText => td(const Color(0xFF1B1715), const Color(0xFFF7EFE8));
Color get _kSecondaryText => td(const Color(0xFF6B615B), const Color(0xFFC9BEB4));
Color get _kMutedText => td(const Color(0xFF9A918B), const Color(0xFF8F8177));

Color get _kPillBg => td(const Color(0xFFF1EADF), const Color(0xFF2B231D));
Color get _kPillActive => td(const Color(0xFFFFFFFF), const Color(0xFF3E3327));
Color get _kPillActiveText => td(const Color(0xFF1B1715), const Color(0xFFFFF4E6));
Color get _kPillInactiveText => td(const Color(0xFF7A736E), const Color(0xFFA69789));

Color get _kDivider => td(const Color(0xFFF0E8DF), const Color(0xFF2F2721));
Color get _kTimelineLine => td(const Color(0xFFEADFD2), const Color(0xFF3A312A));
Color get _kTimelineDot => td(const Color(0xFFB8A695), const Color(0xFF8C7B6C));

Color get _kCardBorder => td(const Color(0xFFF1EAE2), const Color(0xFF352C25));
Color get _kEditIcon => td(const Color(0xFF7A716B), const Color(0xFFB4A99E));
const _kDeleteIcon = Color(0xFFE53935);

const _kWetColor = Color(0xFF2BB673);
const _kDirtyColor = Color(0xFFD07F2F);
const _kBottleColor = Color(0xFFB0732A);
const _kSleepColor = Color(0xFF5B5CFF);
const _kPumpColor = Color(0xFFE53935);

Color get _kDiaperTint => td(const Color(0xFFE6F7EE), const Color(0xFF17332A));
Color get _kBottleTint => td(const Color(0xFFFFF6DE), const Color(0xFF33290F));
Color get _kSleepTint => td(const Color(0xFFEEF0FF), const Color(0xFF1C1E3A));
Color get _kPumpTint => td(const Color(0xFFFDECEF), const Color(0xFF331A1F));
Color get _kGrowthTint => td(const Color(0xFFEDF3FF), const Color(0xFF18202F));
Color get _kTempTint => td(const Color(0xFFFFEEE8), const Color(0xFF331B14));

const _kDiaperAccent = Color(0xFF4FC18A);
const _kBottleAccent = Color(0xFFE7B73F);
const _kSleepAccent = Color(0xFF5A5BFF);
const _kPumpAccent = Color(0xFFF08D98);
const _kGrowthAccent = Color(0xFF5B8DEF);
const _kTempAccent = Color(0xFFF07A5A);

const _kHeroGradStart = Color(0xFFFFE9D0);
const _kHeroGradEnd = Color(0xFFFFD0E2);
const _kHeroGradStartDark = Color(0xFF3A2A1E);
const _kHeroGradEndDark = Color(0xFF2A1F2A);

const _kCardRadius = 26.0;
const _kButtonRadius = 22.0;
const _kIconCircleRadius = 22.0;
const _kScreenPadding = 22.0;
const _kCardPadding = 18.0;
const _kVSpacing = 16.0;

const _kToggleHeaderHeight = 64.0;
const _kWeekStripHeaderHeight = 72.0;
const _kWeekStripInnerHeight = 52.0;

class _LogEntry {
  final String? id;
  final String type;
  final DateTime ts;
  final Map<String, dynamic> payload;
  final String note;

  _LogEntry({
    this.id,
    required this.type,
    required this.ts,
    this.payload = const {},
    this.note = '',
  });

  factory _LogEntry.fromJson(Map<String, dynamic> j) {
    final tsRaw = j['ts'];
    final DateTime ts = tsRaw is num
        ? DateTime.fromMillisecondsSinceEpoch(tsRaw.toInt())
        : DateTime.tryParse(j['timestamp']?.toString() ?? '') ?? DateTime.now();
    final payload = j['payload'];
    final payloadMap =
    payload is Map ? Map<String, dynamic>.from(payload) : const <String, dynamic>{};
    final note = (payloadMap['note'] ?? j['note'] ?? '').toString();
    return _LogEntry(
      id: (j['_id'] ?? j['id'])?.toString(),
      type: (j['type'] ?? '').toString(),
      ts: ts,
      payload: payloadMap,
      note: note,
    );
  }
}

class _LogKind {
  final String title;
  final IconData icon;
  final Color tint;
  final Color accent;
  const _LogKind(this.title, this.icon, this.tint, this.accent);
}

Map<String, _LogKind> _kKindsFor(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return <String, _LogKind>{
    'diaper': _LogKind(l10n.logsKindDiaperChange, Icons.water_drop_rounded, _kDiaperTint, _kDiaperAccent),
    'feed_bottle': _LogKind(l10n.logsKindFeedingBottle, Icons.local_drink_rounded, _kBottleTint, _kBottleAccent),
    'feed': _LogKind(l10n.logsKindFeedingBottle, Icons.local_drink_rounded, _kBottleTint, _kBottleAccent),
    'feed_solid': _LogKind(l10n.logsKindSolidFood, Icons.eco_rounded, _kBottleTint, _kBottleAccent),
    'feed_breast_l': _LogKind(l10n.logsKindBreastfeedingLeft, Icons.favorite_rounded, _kBottleTint, _kBottleAccent),
    'feed_breast_r': _LogKind(l10n.logsKindBreastfeedingRight, Icons.favorite_rounded, _kBottleTint, _kBottleAccent),
    'sleep': _LogKind(l10n.trackerLabelSleep, Icons.nightlight_round, _kSleepTint, _kSleepAccent),
    'pump': _LogKind(l10n.trackerLabelPump, Icons.opacity_rounded, _kPumpTint, _kPumpAccent),
    'growth': _LogKind(l10n.logsKindGrowth, Icons.straighten_rounded, _kGrowthTint, _kGrowthAccent),
    'temperature': _LogKind(l10n.trackerLabelTemperature, Icons.thermostat_rounded, _kTempTint, _kTempAccent),
  };
}

_LogKind _kindFor(BuildContext context, String type) =>
    _kKindsFor(context)[type] ??
        _LogKind(AppLocalizations.of(context).logsKindGeneric,
            Icons.event_note_rounded, const Color(0xFFEFEFEF), const Color(0xFF8E8680));

String _diaperKind(_LogEntry e) {
  final raw = (e.payload['kind'] ?? e.note).toString().toLowerCase();
  if (raw.contains('wet')) return 'wet';
  if (raw.contains('mixed')) return 'mixed';
  return 'dirty';
}

int _sleepMinutesOf(_LogEntry e) {
  final structured = e.payload['durationMinutes'];
  if (structured is num) return structured.round();
  final match = RegExp(r'(\d+)').firstMatch(e.note);
  return match != null ? int.tryParse(match.group(1)!) ?? 0 : 0;
}

num? _mlOf(_LogEntry e) => e.payload['ml'] as num?;

bool _isFeed(_LogEntry e) => e.type.startsWith('feed');

String _subtitleFor(BuildContext context, _LogEntry e) {
  final l10n = AppLocalizations.of(context);
  final payload = e.payload;
  String payloadNote() => (payload['note'] ?? e.note).toString().trim();

  switch (e.type) {
    case 'diaper':
      switch (_diaperKind(e)) {
        case 'wet':
          return l10n.trackerDiaperWet;
        case 'mixed':
          return l10n.trackerDiaperMixed;
        default:
          return l10n.trackerDiaperDirty;
      }
    case 'feed_bottle':
    case 'feed':
      final ml = _mlOf(e);
      return ml != null ? l10n.logsVolumeMl(ml) : '';
    case 'feed_solid':
    case 'feed_breast_l':
    case 'feed_breast_r':
      return payloadNote();
    case 'sleep':
      final minutes = _sleepMinutesOf(e);
      final hours = minutes ~/ 60;
      final rem = minutes % 60;
      return hours > 0
          ? l10n.logsDurationHoursMinutes(hours, rem)
          : l10n.logsDurationMinutes(rem);
    case 'pump':
      final ml = _mlOf(e);
      if (ml != null) return l10n.logsVolumeMl(ml);
      final note = payloadNote();
      return note.isNotEmpty ? note : '';
    case 'growth':
      final metric = (payload['metric'] ?? '').toString().toLowerCase();
      final value = payload['value'];
      final unit = (payload['unit'] ?? '').toString();
      if (value != null) {
        final number = value is num ? value.toDouble() : double.tryParse(value.toString());
        if (number != null) {
          final metricLabel = switch (metric) {
            'weight' => 'Weight',
            'height' => 'Height',
            'head' || 'head_circumference' => 'Head',
            _ => 'Growth',
          };
          return '$metricLabel: ${number.toStringAsFixed(1)} $unit';
        }
      }
      return e.type;
    case 'temperature':
      final note = payloadNote();
      if (note.isNotEmpty) return note;
      return e.type == 'Temperature' ? '' : e.type;
    default:
      return '';
  }
}

Color _subtitleColor(_LogEntry e) {
  switch (e.type) {
    case 'diaper':
      switch (_diaperKind(e)) {
        case 'wet':
          return _kWetColor;
        case 'mixed':
          return _kBottleColor;
        default:
          return _kDirtyColor;
      }
    case 'feed_bottle':
    case 'feed':
      return _kBottleColor;
    case 'sleep':
      return _kSleepColor;
    case 'pump':
      return _kPumpColor;
    default:
      return _kSecondaryText;
  }
}

Future<List<_LogEntry>> _fetchRange(DateTime start, DateTime end) async {
  final list = <Map<String, dynamic>>[];
  final seenKeys = <String>{};

  try {
    final res = await ApiClient().get('/api/tracker', params: {
      'since': start.millisecondsSinceEpoch.toString(),
      'until': end.millisecondsSinceEpoch.toString(),
    });
    final List remote = res is Map
        ? (res['entries'] as List? ?? const [])
        : (res is List ? res : const []);
    log('lkkghjklgf ${res['entries']}');
    for (final raw in remote) {
      if (raw is! Map) continue;
      final m = Map<String, dynamic>.from(raw);
      list.add(m);
      final ts = (m['ts'] as num?)?.toInt();
      if (ts != null) seenKeys.add('${m['type']}:$ts');
    }
  } catch (_) {}

  try {
    final prefs = await SharedPreferences.getInstance();
    final rawLocal = prefs.getString('obaby:tracker');
    if (rawLocal != null) {
      for (final raw in (jsonDecode(rawLocal) as List)) {
        if (raw is! Map) continue;
        final m = Map<String, dynamic>.from(raw);
        final ts = (m['ts'] as num?)?.toInt();
        final key = '${m['type']}:$ts';
        if (ts != null && !seenKeys.contains(key)) {
          list.add(m);
          seenKeys.add(key);
        }
      }
    }
  } catch (_) {}

  final entries = list.map(_LogEntry.fromJson).where((e) {
    return !e.ts.isBefore(start) && e.ts.isBefore(end);
  }).toList()
    ..sort((a, b) => b.ts.compareTo(a.ts));
  return entries;
}

final _dayLogsProvider =
FutureProvider.autoDispose.family<List<_LogEntry>, DateTime>((ref, day) async {
  final start = DateTime(day.year, day.month, day.day);
  final end = start.add(const Duration(days: 1));
  return _fetchRange(start, end);
});

final _weekLogsProvider =
FutureProvider.autoDispose.family<List<_LogEntry>, DateTime>((ref, weekStart) async {
  final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
  final end = start.add(const Duration(days: 7));
  return _fetchRange(start, end);
});

DateTime _mondayOf(DateTime d) {
  final date = DateTime(d.year, d.month, d.day);
  return date.subtract(Duration(days: date.weekday - 1));
}

class LogsScreen extends ConsumerStatefulWidget {
  const LogsScreen({super.key});

  @override
  ConsumerState<LogsScreen> createState() => _LogsScreenState();
}

class _LogsScreenState extends ConsumerState<LogsScreen> {
  bool _weeklyView = false;
  DateTime _selectedDay = DateTime.now();
  DateTime _weekStart = _mondayOf(DateTime.now());

  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baby = ref.watch(babyProvider);

    return Scaffold(
      backgroundColor: _kScreenBg,
      floatingActionButton: _FloatingLogOrb(onTap: () => _addLog(context)),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          controller: _scroll,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    _kScreenPadding, _kScreenPadding, _kScreenPadding, 0),
                child: _HeroHeader(babyPhoto: baby?.photo),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _StickyDelegate(
                height: _kToggleHeaderHeight,
                child: Container(
                  color: _kScreenBg,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(
                    horizontal: _kScreenPadding,
                    vertical: 8,
                  ),
                  child: _ViewToggle(
                    weekly: _weeklyView,
                    onChanged: (w) => setState(() => _weeklyView = w),
                  ),
                ),
              ),
            ),
            if (!_weeklyView)
              ..._buildDailySlivers(context)
            else
              ..._buildWeeklySlivers(context),
            const SliverPadding(padding: EdgeInsets.only(bottom: 120)),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDailySlivers(BuildContext context) {
    final async = ref.watch(_dayLogsProvider(_selectedDay));

    return [
      SliverPersistentHeader(
        pinned: true,
        delegate: _StickyDelegate(
          height: _kWeekStripHeaderHeight,
          child: Container(
            color: _kScreenBg,
            alignment: Alignment.center,
            padding: const EdgeInsets.fromLTRB(
                _kScreenPadding, 8, _kScreenPadding, 12),
            child: _WeekStripSelector(
              selected: _selectedDay,
              onSelect: (d) => setState(() => _selectedDay = d),
              onOpenPicker: () => _pickDate(context),
            ),
          ),
        ),
      ),

      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
            _kScreenPadding, 8, _kScreenPadding, 0),
        sliver: SliverToBoxAdapter(
          child: async.when(
            data: (entries) => _SummaryHero(entries: entries),
            loading: () => const _SummaryHeroSkeleton(),
            error: (_, __) => const _SummaryHero(entries: []),
          ),
        ),
      ),

      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
            _kScreenPadding, 24, _kScreenPadding, 8),
        sliver: SliverToBoxAdapter(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context).logsDailyLogsHeading,
                    style: TextStyle(
                      fontFamily: 'SF Pro Display',
                      fontWeight: FontWeight.w800,
                      fontSize: 24,
                      letterSpacing: -0.5,
                      color: _kPrimaryText,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 40,
                    height: 3,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_kSleepAccent, _kPumpAccent],
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              async.maybeWhen(
                data: (entries) => entries.isEmpty
                    ? const SizedBox.shrink()
                    : Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: _kPillBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${entries.length} ${entries.length == 1 ? "entry" : "entries"}',
                    style: TextStyle(
                      fontFamily: 'SF Pro Text',
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                      color: _kSecondaryText,
                    ),
                  ),
                ),
                orElse: () => const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),

      async.when(
        data: (entries) => entries.isEmpty
            ? const SliverToBoxAdapter(child: _EmptyState())
            : SliverPadding(
          padding: const EdgeInsets.fromLTRB(
              _kScreenPadding, 8, _kScreenPadding, 0),
          sliver: SliverList.separated(
            itemCount: entries.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) => _TimelineRow(
              entry: entries[i],
              index: i,
              isFirst: i == 0,
              isLast: i == entries.length - 1,
              onEdit: () => _editEntry(entries[i]),
              onDelete: () => _deleteEntry(entries[i]),
            ),
          ),
        ),
        loading: () => const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          ),
        ),
        error: (_, __) => const SliverToBoxAdapter(child: _EmptyState()),
      ),
    ];
  }

  List<Widget> _buildWeeklySlivers(BuildContext context) {
    final async = ref.watch(_weekLogsProvider(_weekStart));
    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: _kScreenPadding),
        sliver: SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _WeekSelector(
                weekStart: _weekStart,
                onPrev: () => setState(
                        () => _weekStart = _weekStart.subtract(const Duration(days: 7))),
                onNext: () =>
                    setState(() => _weekStart = _weekStart.add(const Duration(days: 7))),
              ),
              const SizedBox(height: _kVSpacing),
              async.when(
                data: (entries) => _WeeklySummaryCard(entries: entries),
                loading: () => const _SummaryHeroSkeleton(),
                error: (_, __) => const _WeeklySummaryCard(entries: []),
              ),
              const SizedBox(height: 24),
              async.when(
                data: (entries) => _WeeklyHeatmapStrip(
                  weekStart: _weekStart,
                  entries: entries,
                  onDayTap: (day) => setState(() {
                    _selectedDay = day;
                    _weeklyView = false;
                  }),
                ),
                loading: () => const SizedBox(height: 90),
                error: (_, __) => const SizedBox.shrink(),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context).logsDailyLogsHeading,
                    style: TextStyle(
                      fontFamily: 'SF Pro Display',
                      fontWeight: FontWeight.w800,
                      fontSize: 22,
                      letterSpacing: -0.4,
                      color: _kPrimaryText,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _kPillBg,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      AppLocalizations.of(context).logsSevenDaysLabel,
                      style: TextStyle(
                        fontFamily: 'SF Pro Text',
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: _kSecondaryText,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: _kVSpacing),
            ],
          ),
        ),
      ),
      async.when(
        data: (entries) => SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: _kScreenPadding),
          sliver: SliverList.separated(
            itemCount: 7,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final day = _weekStart.add(Duration(days: i));
              final dayEntries = entries
                  .where((e) => e.ts.year == day.year &&
                  e.ts.month == day.month &&
                  e.ts.day == day.day)
                  .toList();
              final isToday = _isSameDay(day, DateTime.now());
              return _WeekDayRow(
                day: day,
                entries: dayEntries,
                isToday: isToday,
                onTap: () => setState(() {
                  _selectedDay = day;
                  _weeklyView = false;
                }),
              );
            },
          ),
        ),
        loading: () => const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          ),
        ),
        error: (_, __) => const SliverToBoxAdapter(child: SizedBox.shrink()),
      ),
    ];
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDay,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _selectedDay = picked);
  }

  Future<void> _addLog(BuildContext context) async {
    final type = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _AddLogSheet(),
    );
    if (type == null) return;
    if (!context.mounted) return;
    switch (type) {
      case 'diaper':
      case 'feed_bottle':
        context.push('/tracker');
        break;
      case 'sleep':
        context.push('/sleep-tracker');
        break;
      case 'pump':
        context.push('/breastfeeding');
        break;
    }
  }

  void _refreshGrowthChart(_LogEntry entry) {
    if (entry.type != 'growth') return;
    if (!mounted) return;
    bumpGrowthRefresh(ref);
  }

  Future<void> _refreshSleepPrediction(_LogEntry entry) async {
    if (entry.type != 'sleep') return;
    ref.invalidate(nextSleepWindowProvider);
    if (!mounted) return;
    await scheduleSleepWindowReminder(
      l10n: AppLocalizations.of(context),
      clock: SleepClockFormat.of(context),
    );
  }

  Future<void> _editEntry(_LogEntry entry) async {
    if (entry.id == null) return;
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();

    final d = await showDatePicker(
      context: context,
      initialDate: entry.ts,
      firstDate: now.subtract(const Duration(days: 31)),
      lastDate: now,
    );
    if (d == null || !mounted) return;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(entry.ts),
    );
    if (t == null || !mounted) return;

    var picked = DateTime(d.year, d.month, d.day, t.hour, t.minute);
    final nowTs = DateTime.now();
    if (picked.isAfter(nowTs)) picked = nowTs;
    if (picked.millisecondsSinceEpoch == entry.ts.millisecondsSinceEpoch) return;

    try {
      await ApiClient().put(
        '/api/tracker/${entry.id}',
        data: {'ts': picked.millisecondsSinceEpoch},
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Theme.of(context).colorScheme.error,
          content: Text(l10n.logsEditFailedError),
        ),
      );
      return;
    }
    if (!mounted) return;
    await updateLocalEntryTs(
      fromTs: entry.ts.millisecondsSinceEpoch,
      toTs: picked.millisecondsSinceEpoch,
      type: entry.type,
    );
    if (!mounted) return;
    ref.invalidate(_dayLogsProvider(_selectedDay));
    ref.invalidate(_weekLogsProvider(_weekStart));
    await _refreshSleepPrediction(entry);
    _refreshGrowthChart(entry);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.logsEditSavedMessage)),
    );
  }

  Future<void> _deleteEntry(_LogEntry entry) async {
    if (entry.id == null) return;
    final l10n = AppLocalizations.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(l10n.logsDeleteConfirmTitle),
        content: Text(l10n.logsDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.trackerCancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.logsDeleteConfirmAction,
              style: TextStyle(color: Theme.of(ctx).colorScheme.error),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    try {
      await ApiClient().delete('/api/tracker/${entry.id}');
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Theme.of(context).colorScheme.error,
          content: Text(l10n.logsDeleteFailedError),
        ),
      );
      return;
    }
    await removeLocalEntryByTs(
      entry.ts.millisecondsSinceEpoch,
      type: entry.type,
    );
    ref.invalidate(_dayLogsProvider(_selectedDay));
    ref.invalidate(_weekLogsProvider(_weekStart));
    await _refreshSleepPrediction(entry);
    _refreshGrowthChart(entry);
  }
}

class _StickyDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;
  _StickyDelegate({required this.height, required this.child});

  @override
  double get minExtent => height;
  @override
  double get maxExtent => height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(
      height: height,
      child: child,
    );
  }

  @override
  bool shouldRebuild(covariant _StickyDelegate old) =>
      old.child != child || old.height != height;
}

class _HeroHeader extends StatelessWidget {
  final String? babyPhoto;
  const _HeroHeader({this.babyPhoto});

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    final isDark = AppDark.on;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [_kHeroGradStartDark, _kHeroGradEndDark]
              : [_kHeroGradStart, _kHeroGradEnd],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.black : const Color(0xFFD9BFA4))
                .withOpacity(isDark ? 0.4 : 0.25),
            blurRadius: 26,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (canPop)
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white.withOpacity(0.08)
                          : Colors.white.withOpacity(0.7),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.arrow_back_ios_new_rounded,
                        size: 16, color: _kPrimaryText),
                  ),
                ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.08)
                      : Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: _kWetColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      DateFormat('EEE, d MMM').format(DateTime.now()),
                      style: TextStyle(
                        fontFamily: 'SF Pro Text',
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        color: _kPrimaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context).logsScreenTitle,
                      style: TextStyle(
                        fontFamily: 'SF Pro Display',
                        fontWeight: FontWeight.w800,
                        fontSize: 38,
                        letterSpacing: -1.0,
                        color: _kPrimaryText,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppLocalizations.of(context).logsScreenSubtitle,
                      style: TextStyle(
                        fontFamily: 'SF Pro Text',
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        color: _kSecondaryText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _BabyMascot(photo: babyPhoto),
            ],
          ),
        ],
      ),
    );
  }
}

class _BabyMascot extends StatelessWidget {
  final String? photo;
  const _BabyMascot({this.photo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 78,
      height: 78,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.1),
            blurRadius: 14,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: ClipOval(
        child: Image.asset(
          'assets/images/pageaftersignupbaby.png',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const Icon(Icons.child_care_rounded),
        ),
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  final bool weekly;
  final ValueChanged<bool> onChanged;
  const _ViewToggle({required this.weekly, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: _kPillBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tabWidth = (constraints.maxWidth - 10) / 2;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
                left: weekly ? tabWidth : 0,
                top: 0,
                bottom: 0,
                width: tabWidth,
                child: Container(
                  decoration: BoxDecoration(
                    color: _kPillActive,
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: _ToggleTab(
                      icon: Icons.calendar_month_rounded,
                      label: AppLocalizations.of(context).logsCalendarTab,
                      active: !weekly,
                      onTap: () => onChanged(false),
                    ),
                  ),
                  Expanded(
                    child: _ToggleTab(
                      icon: Icons.insights_rounded,
                      label: AppLocalizations.of(context).logsWeeklyTab,
                      active: weekly,
                      onTap: () => onChanged(true),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ToggleTab extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _ToggleTab(
      {required this.icon, required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = active ? _kPillActiveText : _kPillInactiveText;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'SF Pro Text',
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                fontSize: 14,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekStripSelector extends StatelessWidget {
  final DateTime selected;
  final ValueChanged<DateTime> onSelect;
  final VoidCallback onOpenPicker;
  const _WeekStripSelector({
    required this.selected,
    required this.onSelect,
    required this.onOpenPicker,
  });

  @override
  Widget build(BuildContext context) {
    final monday = _mondayOf(selected);
    final today = DateTime.now();

    return SizedBox(
      height: _kWeekStripInnerHeight,
      child: Container(
        height: _kWeekStripInnerHeight,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: _kSurface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: _kCardBorder),
        ),
        child: Row(
          children: [
            for (int i = 0; i < 7; i++) ...[
              Expanded(
                child: _DayChip(
                  day: monday.add(Duration(days: i)),
                  selected: _isSameDay(monday.add(Duration(days: i)), selected),
                  isToday: _isSameDay(monday.add(Duration(days: i)), today),
                  onTap: () => onSelect(monday.add(Duration(days: i))),
                ),
              ),
              if (i < 6) const SizedBox(width: 3),
            ],
            const SizedBox(width: 3),
            InkWell(
              onTap: onOpenPicker,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: 34,
                height: 40,
                decoration: BoxDecoration(
                  color: _kPillBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.calendar_month_rounded,
                    size: 17, color: _kSecondaryText),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _DayChip extends StatelessWidget {
  final DateTime day;
  final bool selected;
  final bool isToday;
  final VoidCallback onTap;
  const _DayChip({
    required this.day,
    required this.selected,
    required this.isToday,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = selected
        ? null
        : (isToday ? _kSleepTint : Colors.transparent);
    final fg = selected ? Colors.white : _kPrimaryText;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_kSleepAccent, _kPumpAccent],
          )
              : null,
          color: bg,
          borderRadius: BorderRadius.circular(14),
          boxShadow: selected
              ? [
            BoxShadow(
              color: _kSleepAccent.withOpacity(0.35),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              DateFormat('E').format(day).substring(0, 1),
              style: TextStyle(
                fontFamily: 'SF Pro Text',
                fontWeight: FontWeight.w600,
                fontSize: 10,
                color: selected ? Colors.white70 : _kMutedText,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '${day.day}',
              style: TextStyle(
                fontFamily: 'SF Pro Display',
                fontWeight: FontWeight.w800,
                fontSize: 17,
                color: fg,
              ),
            ),
            const SizedBox(height: 2),
            Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white
                    : (isToday ? _kSleepAccent : Colors.transparent),
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryHero extends StatefulWidget {
  final List<_LogEntry> entries;
  const _SummaryHero({required this.entries});

  @override
  State<_SummaryHero> createState() => _SummaryHeroState();
}

class _SummaryHeroState extends State<_SummaryHero> {
  int? _activeIndex;

  @override
  Widget build(BuildContext context) {
    final diaper = widget.entries.where((e) => e.type == 'diaper').length;
    final feeding = widget.entries.where(_isFeed).length;
    final sleep = widget.entries.where((e) => e.type == 'sleep').length;
    final more = widget.entries
        .where((e) => e.type != 'diaper' && e.type != 'sleep' && !_isFeed(e))
        .length;

    final stats = [
      _SummaryData(
        icon: Icons.water_drop_rounded,
        tint: _kDiaperTint,
        accent: _kDiaperAccent,
        value: '$diaper',
        label: AppLocalizations.of(context).trackerLabelDiaper,
        caption: diaper == 0 ? 'No changes' : '$diaper change${diaper == 1 ? "" : "s"}',
      ),
      _SummaryData(
        icon: Icons.local_drink_rounded,
        tint: _kBottleTint,
        accent: _kBottleAccent,
        value: '$feeding',
        label: AppLocalizations.of(context).logsSummaryFeeding,
        caption: feeding == 0 ? 'No feeds' : '$feeding feed${feeding == 1 ? "" : "s"}',
      ),
      _SummaryData(
        icon: Icons.nightlight_round,
        tint: _kSleepTint,
        accent: _kSleepAccent,
        value: '$sleep',
        label: AppLocalizations.of(context).trackerLabelSleep,
        caption: sleep == 0 ? 'No naps' : '$sleep nap${sleep == 1 ? "" : "s"}',
      ),
      _SummaryData(
        icon: Icons.auto_awesome_rounded,
        tint: _kPumpTint,
        accent: _kPumpAccent,
        value: '$more',
        label: AppLocalizations.of(context).logsSummaryMore,
        caption: more == 0 ? 'Nothing else' : '$more more',
      ),
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 18, 12, 16),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(_kCardRadius),
        border: Border.all(color: _kCardBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              for (int i = 0; i < stats.length; i++) ...[
                Expanded(
                  child: _SummaryRing(
                    data: stats[i],
                    active: _activeIndex == i,
                    onTap: () =>
                        setState(() => _activeIndex = _activeIndex == i ? null : i),
                  ),
                ),
                if (i < stats.length - 1) const SizedBox(width: 6),
              ],
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            child: _activeIndex == null
                ? const SizedBox(width: double.infinity, height: 0)
                : Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: stats[_activeIndex!].tint,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(stats[_activeIndex!].icon,
                        size: 16, color: stats[_activeIndex!].accent),
                    const SizedBox(width: 8),
                    Text(
                      stats[_activeIndex!].caption,
                      style: TextStyle(
                        fontFamily: 'SF Pro Text',
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: stats[_activeIndex!].accent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryData {
  final IconData icon;
  final Color tint;
  final Color accent;
  final String value;
  final String label;
  final String caption;
  const _SummaryData({
    required this.icon,
    required this.tint,
    required this.accent,
    required this.value,
    required this.label,
    required this.caption,
  });
}

class _SummaryRing extends StatelessWidget {
  final _SummaryData data;
  final bool active;
  final VoidCallback onTap;
  const _SummaryRing({
    required this.data,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedScale(
        scale: active ? 1.04 : 1.0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    data.tint,
                    active
                        ? data.accent.withOpacity(0.28)
                        : data.tint.withOpacity(0.6),
                  ],
                ),
                border: Border.all(
                  color: active ? data.accent : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(data.icon,
                      size: 20, color: data.accent.withOpacity(0.6)),
                  Text(
                    data.value,
                    style: TextStyle(
                      fontFamily: 'SF Pro Display',
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                      color: data.accent,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              data.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'SF Pro Text',
                fontWeight: FontWeight.w600,
                fontSize: 11,
                color: _kSecondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryHeroSkeleton extends StatelessWidget {
  const _SummaryHeroSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(_kCardRadius),
        border: Border.all(color: _kCardBorder),
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final _LogEntry entry;
  final int index;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _TimelineRow({
    required this.entry,
    required this.index,
    required this.isFirst,
    required this.isLast,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hour = entry.ts.hour;
    final h12 = hour % 12 == 0 ? 12 : hour % 12;
    final ampm = hour < 12 ? l10n.logsAmLabel : l10n.logsPmLabel;
    final time =
        '${h12.toString().padLeft(2, '0')}:${entry.ts.minute.toString().padLeft(2, '0')}';

    final kind = _kindFor(context, entry.type);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 280 + index * 45),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child:
        Transform.translate(offset: Offset(0, (1 - t) * 16), child: child),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 54,
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      time,
                      style: TextStyle(
                        fontFamily: 'SF Pro Display',
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        letterSpacing: -0.4,
                        color: _kPrimaryText,
                        height: 1.05,
                      ),
                    ),
                    Text(
                      ampm,
                      style: TextStyle(
                        fontFamily: 'SF Pro Text',
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        color: _kMutedText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: 22,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: kind.accent,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: kind.accent.withOpacity(0.45),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        width: 5,
                        height: 5,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        margin: const EdgeInsets.symmetric(vertical: 3),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              kind.accent.withOpacity(0.55),
                              _kTimelineLine,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _SwipeableLogCard(
                entry: entry,
                onEdit: onEdit,
                onDelete: onDelete,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeableLogCard extends StatelessWidget {
  final _LogEntry entry;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _SwipeableLogCard({
    required this.entry,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('${entry.type}-${entry.ts.millisecondsSinceEpoch}-${entry.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onDelete();
        return false;
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 22),
        decoration: BoxDecoration(
          color: _kDeleteIcon.withOpacity(0.12),
          borderRadius: BorderRadius.circular(_kCardRadius),
        ),
        child: const Icon(Icons.delete_outline_rounded,
            color: _kDeleteIcon, size: 26),
      ),
      child: _LogCard(entry: entry, onEdit: onEdit, onDelete: onDelete),
    );
  }
}

class _LogCard extends StatefulWidget {
  final _LogEntry entry;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _LogCard(
      {required this.entry, required this.onEdit, required this.onDelete});

  @override
  State<_LogCard> createState() => _LogCardState();
}

class _LogCardState extends State<_LogCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final kind = _kindFor(context, widget.entry.type);
    final subtitle = _subtitleFor(context, widget.entry);
    final subtitleColor = _subtitleColor(widget.entry);

    return Listener(
      onPointerDown: (_) => setState(() => _pressed = true),
      onPointerUp: (_) => setState(() => _pressed = false),
      onPointerCancel: (_) => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.985 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _kSurface,
            borderRadius: BorderRadius.circular(_kCardRadius),
            border: Border.all(color: _kCardBorder),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: kind.tint,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(kind.icon, size: 24, color: kind.accent),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      kind.title,
                      style: TextStyle(
                        fontFamily: 'SF Pro Display',
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: _kPrimaryText,
                        height: 1.2,
                      ),
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontFamily: 'SF Pro Text',
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: subtitleColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              _ActionChip(
                icon: Icons.edit_rounded,
                color: _kEditIcon,
                onTap: widget.onEdit,
              ),
              const SizedBox(width: 6),
              _ActionChip(
                icon: Icons.delete_outline_rounded,
                color: _kDeleteIcon,
                onTap: widget.onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _ActionChip(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: _kPillBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 17, color: color),
      ),
    );
  }
}

class _FloatingLogOrb extends StatelessWidget {
  final VoidCallback onTap;
  const _FloatingLogOrb({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 62,
        height: 62,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_kSleepAccent, _kPumpAccent],
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: _kSleepAccent.withOpacity(0.45),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 30),
      ),
    );
  }
}

class _AddLogSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: _kMutedText.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                AppLocalizations.of(context).logsAddNewLogButton,
                style: TextStyle(
                  fontFamily: 'SF Pro Display',
                  fontWeight: FontWeight.w800,
                  fontSize: 22,
                  color: _kPrimaryText,
                ),
              ),
              const SizedBox(height: 16),
              _sheetTile(context, 'diaper', Icons.water_drop_rounded,
                  _kDiaperTint, _kDiaperAccent,
                  AppLocalizations.of(context).logsKindDiaperChange),
              _sheetTile(context, 'feed_bottle', Icons.local_drink_rounded,
                  _kBottleTint, _kBottleAccent,
                  AppLocalizations.of(context).logsKindFeedingBottle),
              _sheetTile(context, 'sleep', Icons.nightlight_round, _kSleepTint,
                  _kSleepAccent, AppLocalizations.of(context).trackerLabelSleep),
              _sheetTile(context, 'pump', Icons.opacity_rounded, _kPumpTint,
                  _kPumpAccent, AppLocalizations.of(context).trackerLabelPump),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheetTile(BuildContext context, String type, IconData icon,
      Color tint, Color accent, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.pop(context, type),
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: _kPillBg.withOpacity(0.5),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: tint,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, size: 22, color: accent),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontFamily: 'SF Pro Text',
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: _kPrimaryText,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 14, color: _kMutedText),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Center(
        child: Column(
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [_kSleepTint, _kPumpTint],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.auto_awesome_rounded,
                  size: 40, color: _kSleepAccent),
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context).logsEmptyStateForDay,
              style: TextStyle(
                fontFamily: 'SF Pro Text',
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: _kMutedText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekSelector extends StatelessWidget {
  final DateTime weekStart;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  const _WeekSelector(
      {required this.weekStart, required this.onPrev, required this.onNext});

  @override
  Widget build(BuildContext context) {
    final end = weekStart.add(const Duration(days: 6));
    final sameMonth = weekStart.month == end.month;
    final startLabel =
    sameMonth ? '${weekStart.day}' : DateFormat('d MMM').format(weekStart);
    final label = '$startLabel – ${DateFormat('d MMM yyyy').format(end)}';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: _kCardBorder),
      ),
      child: Row(
        children: [
          _CircleArrow(icon: Icons.chevron_left_rounded, onTap: onPrev),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.date_range_rounded,
                    size: 17, color: _kSleepAccent),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'SF Pro Text',
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: _kPrimaryText,
                  ),
                ),
              ],
            ),
          ),
          _CircleArrow(icon: Icons.chevron_right_rounded, onTap: onNext),
        ],
      ),
    );
  }
}

class _CircleArrow extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleArrow({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(color: _kPillBg, shape: BoxShape.circle),
        child: Icon(icon, size: 20, color: _kPrimaryText),
      ),
    );
  }
}

class _WeeklySummaryCard extends StatelessWidget {
  final List<_LogEntry> entries;
  const _WeeklySummaryCard({required this.entries});

  @override
  Widget build(BuildContext context) {
    final diaper = entries.where((e) => e.type == 'diaper').length;
    final feeding = entries.where(_isFeed).length;
    final pump = entries.where((e) => e.type == 'pump').length;
    final sleepEntries = entries.where((e) => e.type == 'sleep');
    var sleepMinutes = 0;
    for (final e in sleepEntries) {
      sleepMinutes += _sleepMinutesOf(e);
    }
    final sleepH = sleepMinutes ~/ 60;
    final sleepM = sleepMinutes % 60;

    return Container(
      padding: const EdgeInsets.all(_kCardPadding),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(_kCardRadius),
        border: Border.all(color: _kCardBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _WeeklyStat(
              icon: Icons.water_drop_rounded,
              tint: _kDiaperTint,
              accent: _kDiaperAccent,
              value: '$diaper',
              perDay: AppLocalizations.of(context)
                  .logsPerDaySuffix((diaper / 7).toStringAsFixed(1)),
              label: AppLocalizations.of(context).trackerLabelDiaper,
            ),
          ),
          Expanded(
            child: _WeeklyStat(
              icon: Icons.local_drink_rounded,
              tint: _kBottleTint,
              accent: _kBottleAccent,
              value: '$feeding',
              perDay: AppLocalizations.of(context)
                  .logsPerDaySuffix((feeding / 7).toStringAsFixed(1)),
              label: AppLocalizations.of(context).logsSummaryFeeding,
            ),
          ),
          Expanded(
            child: _WeeklyStat(
              icon: Icons.nightlight_round,
              tint: _kSleepTint,
              accent: _kSleepAccent,
              value: sleepH > 0 ? '${sleepH}h ${sleepM}m' : '${sleepM}m',
              perDay: AppLocalizations.of(context).logsPerDayDurationSuffix(
                  '${sleepMinutes ~/ 7 ~/ 60}', '${sleepMinutes ~/ 7 % 60}'),
              label: AppLocalizations.of(context).trackerLabelSleep,
            ),
          ),
          Expanded(
            child: _WeeklyStat(
              icon: Icons.opacity_rounded,
              tint: _kPumpTint,
              accent: _kPumpAccent,
              value: '$pump',
              perDay: AppLocalizations.of(context)
                  .logsPerDaySuffix((pump / 7).toStringAsFixed(1)),
              label: AppLocalizations.of(context).trackerLabelPump,
            ),
          ),
        ],
      ),
    );
  }
}

class _WeeklyStat extends StatelessWidget {
  final IconData icon;
  final Color tint;
  final Color accent;
  final String value;
  final String perDay;
  final String label;
  const _WeeklyStat({
    required this.icon,
    required this.tint,
    required this.accent,
    required this.value,
    required this.perDay,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
          child: Icon(icon, size: 19, color: accent),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'SF Pro Text',
            fontWeight: FontWeight.w500,
            fontSize: 11,
            color: _kSecondaryText,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'SF Pro Display',
            fontWeight: FontWeight.w800,
            fontSize: 16,
            color: _kPrimaryText,
          ),
        ),
        Text(
          perDay,
          style: TextStyle(
            fontFamily: 'SF Pro Text',
            fontWeight: FontWeight.w400,
            fontSize: 10,
            color: _kMutedText,
          ),
        ),
      ],
    );
  }
}

class _WeeklyHeatmapStrip extends StatelessWidget {
  final DateTime weekStart;
  final List<_LogEntry> entries;
  final ValueChanged<DateTime> onDayTap;
  const _WeeklyHeatmapStrip({
    required this.weekStart,
    required this.entries,
    required this.onDayTap,
  });

  @override
  Widget build(BuildContext context) {
    final counts = List<int>.generate(7, (i) {
      final day = weekStart.add(Duration(days: i));
      return entries
          .where((e) => e.ts.year == day.year &&
          e.ts.month == day.month &&
          e.ts.day == day.day)
          .length;
    });
    final maxCount = counts.fold<int>(1, (m, c) => c > m ? c : m);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(_kCardRadius),
        border: Border.all(color: _kCardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Activity rhythm',
            style: TextStyle(
              fontFamily: 'SF Pro Text',
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: _kMutedText,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 72,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (i) {
                final day = weekStart.add(Duration(days: i));
                final count = counts[i];
                final ratio = count / maxCount;
                final isToday = _isSameDay(day, DateTime.now());
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: InkWell(
                      onTap: () => onDayTap(day),
                      borderRadius: BorderRadius.circular(8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeOutCubic,
                            height: 8 + ratio * 40,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: isToday
                                    ? [_kPumpAccent, _kBottleAccent]
                                    : [
                                  _kSleepAccent.withOpacity(0.5),
                                  _kSleepAccent
                                ],
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            DateFormat('E').format(day).substring(0, 1),
                            style: TextStyle(
                              fontFamily: 'SF Pro Text',
                              fontWeight:
                              isToday ? FontWeight.w800 : FontWeight.w500,
                              fontSize: 10,
                              color: isToday ? _kPrimaryText : _kMutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _WeekDayRow extends StatelessWidget {
  final DateTime day;
  final List<_LogEntry> entries;
  final bool isToday;
  final VoidCallback onTap;
  const _WeekDayRow({
    required this.day,
    required this.entries,
    required this.isToday,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final diaper = entries.where((e) => e.type == 'diaper').length;
    final feeding = entries.where(_isFeed).length;
    var sleepMinutes = 0;
    for (final e in entries.where((e) => e.type == 'sleep')) {
      sleepMinutes += _sleepMinutesOf(e);
    }
    final sleepLabel =
        '${sleepMinutes ~/ 60}h ${(sleepMinutes % 60).toString().padLeft(1, '0')}m';

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_kCardRadius),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: isToday ? _kSleepTint.withOpacity(0.4) : _kSurface,
            borderRadius: BorderRadius.circular(_kCardRadius),
            border: Border.all(
              color: isToday ? _kSleepAccent.withOpacity(0.35) : _kCardBorder,
              width: isToday ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    DateFormat('EEE').format(day),
                    style: TextStyle(
                      fontFamily: 'SF Pro Display',
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: _kPrimaryText,
                    ),
                  ),
                  Text(
                    DateFormat('d MMM').format(day),
                    style: TextStyle(
                      fontFamily: 'SF Pro Text',
                      fontWeight: FontWeight.w400,
                      fontSize: 11,
                      color: _kMutedText,
                    ),
                  ),
                  if (isToday) ...[
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: _kSleepAccent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        AppLocalizations.of(context).logsTodayBadge,
                        style: const TextStyle(
                          fontFamily: 'SF Pro Text',
                          fontWeight: FontWeight.w700,
                          fontSize: 9,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _MiniStat(
                        icon: Icons.water_drop_rounded,
                        color: _kDiaperAccent,
                        value: '$diaper'),
                    _MiniStat(
                        icon: Icons.local_drink_rounded,
                        color: _kBottleAccent,
                        value: '$feeding'),
                    _MiniStat(
                        icon: Icons.nightlight_round,
                        color: _kSleepAccent,
                        value: sleepLabel),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: _kMutedText, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  const _MiniStat(
      {required this.icon, required this.color, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 4),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'SF Pro Text',
            fontWeight: FontWeight.w700,
            fontSize: 13,
            color: _kPrimaryText,
          ),
        ),
      ],
    );
  }
}