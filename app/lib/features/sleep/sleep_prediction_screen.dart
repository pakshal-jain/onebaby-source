import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/api/api_client.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../auth/baby_provider.dart';
import '../home/home_screen.dart';
import 'sleep_window_engine.dart';
import 'dart:math';

class _Logs {
  final int? lastSleepEndTs;
  final int totalLast7;
  final double avgNapsPerDay;
  final int countAll;
  final List<Map<String, dynamic>> entries;

  _Logs({
    required this.lastSleepEndTs,
    required this.totalLast7,
    required this.avgNapsPerDay,
    required this.countAll,
    this.entries = const [],
  });
}

final _logsProvider = FutureProvider.autoDispose<_Logs>((ref) async {
  final list = <Map<String, dynamic>>[];
  final seenTs = <int>{};
  try {
    final api = ApiClient();
    final res = await api.get(
      '/api/tracker',
      params: {'type': 'sleep', 'limit': '50'},
    );
    final raw = res is List ? res : (res['entries'] ?? res['data'] ?? []);
    for (final e in (raw as List)) {
      if (e is Map) {
        final m = e.cast<String, dynamic>();
        list.add(m);
        final ts = (m['ts'] as num?)?.toInt();
        if (ts != null) seenTs.add(ts);
      }
    }
  } catch (_) {}
  try {
    final prefs = await SharedPreferences.getInstance();
    final rawLocal = prefs.getString('obaby:tracker');
    if (rawLocal != null) {
      for (final e in (jsonDecode(rawLocal) as List)) {
        if (e is Map && e['type'] == 'sleep') {
          final m = e.cast<String, dynamic>();
          final ts = (m['ts'] as num?)?.toInt();
          if (ts != null && !seenTs.contains(ts)) {
            list.add(m);
            seenTs.add(ts);
          }
        }
      }
    }
  } catch (_) {}
  try {
    if (list.isEmpty) {
      return _Logs(
        lastSleepEndTs: null,
        totalLast7: 0,
        avgNapsPerDay: 0,
        countAll: 0,
      );
    }
    list.sort((a, b) {
      final ta = (a['ts'] as num?)?.toInt() ?? 0;
      final tb = (b['ts'] as num?)?.toInt() ?? 0;
      return tb.compareTo(ta);
    });
    int? lastTs = (list.first['ts'] as num?)?.toInt();
    if (lastTs != null) {
      final payload = list.first['payload'];
      final durMin = payload is Map
          ? (payload['durationMinutes'] as num?)?.toInt() ?? 0
          : 0;
      lastTs = lastTs + durMin * 60000;
    }
    final sevenDaysAgo =
        DateTime.now().millisecondsSinceEpoch - 7 * 86400 * 1000;
    final last7 = list
        .where((e) => ((e['ts'] as num?)?.toInt() ?? 0) >= sevenDaysAgo)
        .toList();
    return _Logs(
      lastSleepEndTs: lastTs,
      totalLast7: last7.length,
      avgNapsPerDay: last7.length / 7,
      countAll: list.length,
      entries: list,
    );
  } catch (_) {
    return _Logs(
      lastSleepEndTs: null,
      totalLast7: 0,
      avgNapsPerDay: 0,
      countAll: 0,
    );
  }
});

const _kSleepBlue = Color(0xFF4A78B5);
const _kAwakeAmber = Color(0xFFE89040);
const _kWakeGreen = Color(0xFF5DA94D);
const _kTipYellow = Color(0xFFC99A24);
const _kTimelineIndigo = Color(0xFF6B5CA5);

class SleepPredictionScreen extends ConsumerStatefulWidget {
  const SleepPredictionScreen({super.key});

  @override
  ConsumerState<SleepPredictionScreen> createState() =>
      _SleepPredictionScreenState();
}

class _SleepPredictionScreenState extends ConsumerState<SleepPredictionScreen> {
  Timer? _tick;

  static const _kSleepActiveKey = 'obaby:sleep_active';
  int? _sleepActiveStart;

  @override
  void initState() {
    super.initState();
    _loadSleepActive();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  Future<void> _loadSleepActive() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_kSleepActiveKey);
      if (raw != null) {
        _sleepActiveStart = ((jsonDecode(raw) as Map)['startedAt'] as num?)?.toInt();
      }
    } catch (_) {}
    if (mounted) setState(() {});
  }

  Future<void> _toggleSleep() async {
    final prefs = await SharedPreferences.getInstance();
    int? activeStart;
    final activeRaw = prefs.getString(_kSleepActiveKey);
    if (activeRaw != null) {
      try {
        activeStart =
            ((jsonDecode(activeRaw) as Map)['startedAt'] as num?)?.toInt();
      } catch (_) {}
    }
    if (activeStart != _sleepActiveStart) {
      if (mounted) setState(() => _sleepActiveStart = activeStart);
      return;
    }

    if (activeStart == null) {
      final ts = DateTime.now().millisecondsSinceEpoch;
      await prefs.setString(_kSleepActiveKey, jsonEncode({'startedAt': ts}));
      unawaited(cancelSleepWindowReminder());
      if (mounted) setState(() => _sleepActiveStart = ts);
      return;
    }
    final startedAt = activeStart;
    final dur = DateTime.now().millisecondsSinceEpoch - startedAt;
    final durMin = (dur / 60000).round();
    await prefs.remove(_kSleepActiveKey);
    if (dur < 60000) {
      if (mounted) {
        setState(() => _sleepActiveStart = null);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(AppLocalizations.of(context).sleepPredictionDiscardedTooShort),
          duration: const Duration(seconds: 2),
        ));
      }
      return;
    }
    try {
      final raw = prefs.getString('obaby:tracker');
      final list = raw != null ? (jsonDecode(raw) as List) : <dynamic>[];
      list.insert(0, {
        'id': '$startedAt',
        'ts': startedAt,
        'type': 'sleep',
        'label': 'Sleep',
        'note': durMin >= 60 ? '${durMin ~/ 60}h ${durMin % 60}m' : '${durMin}m',
        'payload': {'durationMs': dur, 'durationMinutes': durMin},
      });
      await prefs.setString('obaby:tracker', jsonEncode(list));
    } catch (_) {}
    try {
      await ApiClient().post('/api/tracker', data: {
        'type': 'sleep',
        'label': 'Sleep',
        'emoji': '',
        'payload': {'durationMs': dur, 'durationMinutes': durMin},
        'ts': startedAt,
      });
    } catch (_) {}
    if (mounted) {
      setState(() => _sleepActiveStart = null);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(AppLocalizations.of(context).sleepPredictionLoggedMinutes(durMin)),
        duration: const Duration(seconds: 2),
      ));
    }
    ref.invalidate(_logsProvider);
    ref.invalidate(nextSleepWindowProvider);
    if (mounted) {
      unawaited(scheduleSleepWindowReminder(
        l10n: AppLocalizations.of(context),
        clock: SleepClockFormat.of(context),
      ));
    }
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  String _formatTime(BuildContext context, DateTime dt) =>
      SleepClockFormat.of(context)(dt);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final baby = ref.watch(babyProvider);
    final int? ageDays = baby?.ageInDays;
    ref.listen(_logsProvider, (_, next) {
      if (!next.hasValue) return;
      unawaited(scheduleSleepWindowReminder(
        l10n: AppLocalizations.of(context),
        clock: SleepClockFormat.of(context),
      ));
    });
    final logsAsync = ref.watch(_logsProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: scheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: scheme.onSurface),
          onPressed: () => context.pop(),
        ),
        title: Text(
          AppLocalizations.of(context).homeSleepPredictionTitle,
          style: TextStyle(
            color: scheme.onSurface,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh_rounded, color: scheme.primary),
            onPressed: () => ref.invalidate(_logsProvider),
          ),
        ],
      ),
      backgroundColor: scheme.surface,
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        child: GestureDetector(
          onTap: _toggleSleep,
          child: Container(
            height: 54,
            decoration: BoxDecoration(
              color: _sleepActiveStart != null
                  ? const Color(0xFF4A5A7A)
                  : scheme.primary,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _sleepActiveStart != null
                      ? Icons.stop_circle_outlined
                      : Icons.bedtime_rounded,
                  color: Colors.white,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  _sleepActiveStart != null
                      ? AppLocalizations.of(context).sleepPredictionTapToStopAndLog(
                          math.max(0, (DateTime.now().millisecondsSinceEpoch - _sleepActiveStart!) ~/ 60000))
                      : AppLocalizations.of(context).sleepPredictionStartSleepNow,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: logsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, __) => Center(child: Text(AppLocalizations.of(context).sleepPredictionSomethingWentWrong)),
          data: (logs) {
            final prediction = predictSleepWindow(
              entries: logs.entries,
              lastSleepEndTs: logs.lastSleepEndTs,
              ageDays: ageDays,
            );
            final windowMin = prediction.windowMin;
            final typicalNapMin =
                medianDaytimeNapMinutes(logs.entries) ?? kTypicalNapMinutes;
            final elapsedMin = prediction.lastSleepEndTs != null
                ? math.max(
                    0,
                    (DateTime.now().millisecondsSinceEpoch -
                            prediction.lastSleepEndTs!) ~/
                        60000)
                : 0;
            final remainingMin = math.max(0, windowMin - elapsedMin);
            final predictedAt = DateTime.now().add(
              Duration(minutes: remainingMin),
            );
            final windowPassed =
                DateTime.now().isAfter(prediction.windowEnd);
            final sleepingNow = _sleepActiveStart != null;
            final sleepingMins = sleepingNow
                ? math.max(
                    0,
                    (DateTime.now().millisecondsSinceEpoch -
                            _sleepActiveStart!) ~/
                        60000)
                : 0;
            final sweetSpotLabel = sleepingNow
                ? AppLocalizations.of(context).sleepPredictionStartedAt(
                    _formatTime(context, DateTime.fromMillisecondsSinceEpoch(_sleepActiveStart!)))
                : windowPassed
                    ? AppLocalizations.of(context).sleepPredictionWindowPassed
                    : '${_formatTime(context, prediction.windowStart)} – ${_formatTime(context, prediction.windowEnd)}';
            final napTitle = sleepingNow
                ? AppLocalizations.of(context).sleepPredictionSleepingNowLabel
                : prediction.isBedtime
                    ? AppLocalizations.of(context).sleepPredictionBedtimeLabel
                    : AppLocalizations.of(context).sleepPredictionNextNapLabel;
            final confidence = prediction.confidence;
            final progress = sleepingNow ||
                    windowMin == 0 ||
                    prediction.lastSleepEndTs == null
                ? 0.0
                : (1.0 -
                        (DateTime.now().millisecondsSinceEpoch -
                                prediction.lastSleepEndTs!) /
                            (windowMin * 60000))
                    .clamp(0.0, 1.0);

            return SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: scheme.onSecondary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Image.asset(
                                    "assets/images/sleep_baby.png",
                                    height: 120,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  flex: 6,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.bed_rounded,
                                            size: 20,
                                            color: _kSleepBlue,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            napTitle,
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w800,
                                              color: scheme.primary,
                                              letterSpacing: 0.8,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        sleepingNow
                                            ? AppLocalizations.of(context)
                                                .sleepPredictionMinutesShort(sleepingMins)
                                            : _formatTime(context, predictedAt),
                                        style: TextStyle(
                                          fontSize: 48,
                                          fontWeight: FontWeight.w800,
                                          color: scheme.onSurface,
                                          height: 0.95,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        AppLocalizations.of(context).sleepPredictionInMinutes(remainingMin),
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: scheme.primary,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: scheme.surface,
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.access_time,
                                              size: 12,
                                              color: scheme.onSurfaceVariant,
                                            ),
                                            const SizedBox(width: 4),
                                            Flexible(
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .sleepPredictionBestWindow(sweetSpotLabel),
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  color: scheme.onSurfaceVariant,
                                                  fontWeight: FontWeight.w500,
                                                ),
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
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: scheme.onSecondary,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: scheme.shadow.withOpacity(.08),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final width = constraints.maxWidth;

                        final circleSize = width * .30;
                        final valueFont = width * .09;

                        return Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    AppLocalizations.of(context).sleepPredictionScheduleTitle,
                                    style: TextStyle(
                                      fontSize: width * .05,
                                      fontWeight: FontWeight.w800,
                                      color: scheme.onSurface,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: td(const Color(0xFFE8D6C4), const Color(0xFF3C3023)),
                                    borderRadius:
                                    BorderRadius.circular(100),
                                  ),
                                  child: Text(
                                    switch (confidence) {
                                      SleepConfidence.learning =>
                                        AppLocalizations.of(context).sleepPredictionLearningEllipsis,
                                      SleepConfidence.medium =>
                                        AppLocalizations.of(context).sleepConfidenceMediumBadge,
                                      SleepConfidence.high =>
                                        AppLocalizations.of(context).sleepConfidenceHighBadge,
                                    },
                                    style: const TextStyle(
                                      color: Color(0xFFC18755),
                                      fontWeight:
                                      FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),

                            Row(
                              children: [
                                SizedBox(
                                  width: circleSize,
                                  height: circleSize,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      SizedBox(
                                        width: circleSize,
                                        height: circleSize,
                                        child:
                                        CircularProgressIndicator(
                                          value: progress,
                                          strokeWidth: 10,
                                          strokeCap:
                                          StrokeCap.round,
                                          backgroundColor: scheme
                                              .surfaceContainerHighest,
                                          valueColor:
                                          AlwaysStoppedAnimation(
                                            scheme.primary,
                                          ),
                                        ),
                                      ),

                                      Column(
                                        mainAxisSize:
                                        MainAxisSize.min,
                                        children: [
                                          Text(
                                            "$remainingMin",
                                            style: TextStyle(
                                              fontSize:
                                              valueFont,
                                              fontWeight:
                                              FontWeight
                                                  .w900,
                                              color: scheme
                                                  .onSurface,
                                              height: 1,
                                            ),
                                          ),
                                          Text(
                                            "min",
                                            style: TextStyle(
                                              fontSize:
                                              width *
                                                  .03,
                                              color: scheme
                                                  .primary,
                                              fontWeight:
                                              FontWeight
                                                  .w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(
                                  width: width * .05,
                                ),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
                                    children: [
                                      Text(
                                        prediction.isBedtime
                                            ? AppLocalizations.of(context).sleepPredictionBedtimeLabel
                                            : AppLocalizations.of(context).sleepPredictionNextNapLabel,
                                        style: TextStyle(
                                          color: scheme
                                              .onSurfaceVariant,
                                          fontSize:
                                          width * .035,
                                        ),
                                      ),

                                      const SizedBox(
                                        height: 4,
                                      ),

                                      Text(
                                        _formatTime(context, predictedAt),
                                        style: TextStyle(
                                          fontSize:
                                          width * .07,
                                          fontWeight:
                                          FontWeight
                                              .w800,
                                          color: scheme
                                              .onSurface,
                                        ),
                                      ),

                                      const SizedBox(
                                        height: 10,
                                      ),

                                      Container(
                                        padding:
                                        const EdgeInsets
                                            .symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration:
                                        BoxDecoration(
                                          color: scheme
                                              .surfaceContainerLow,
                                          borderRadius:
                                          BorderRadius
                                              .circular(
                                              100),
                                        ),
                                        child: Text(
                                          sleepingNow
                                              ? AppLocalizations.of(context)
                                                  .sleepPredictionSleepingEmoji(sleepingMins)
                                              : prediction.personalized
                                                  ? AppLocalizations.of(context)
                                                      .sleepPredictionWakeWindowPersonalized(elapsedMin, windowMin)
                                                  : AppLocalizations.of(context)
                                                      .sleepPredictionWakeWindow(elapsedMin, windowMin),
                                          style:
                                          TextStyle(
                                            color: scheme
                                                .primary,
                                            fontWeight:
                                            FontWeight
                                                .w700,
                                            fontSize:
                                            width *
                                                .028,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 15),

                            if (prediction.lastSleepEndTs != null) ...[
                              _sleepTimelineTile(
                                scheme,
                                title: AppLocalizations.of(context).sleepPredictionLastWakeTitle,
                                subtitle: AppLocalizations.of(context).sleepPredictionCompletedLabel,
                                time: _formatTime(context, DateTime.fromMillisecondsSinceEpoch(
                                    prediction.lastSleepEndTs!)),
                                icon: Icons.wb_sunny_rounded,
                                iconColor: _kWakeGreen,
                              ),
                              const SizedBox(height: 5),
                            ],
                            _sleepTimelineTile(
                              scheme,
                              title: prediction.isBedtime
                                  ? AppLocalizations.of(context).sleepPredictionBedtimeTileTitle
                                  : AppLocalizations.of(context).sleepPredictionNextNapTileTitle,
                              subtitle: remainingMin <= 0
                                  ? AppLocalizations.of(context).sleepPredictionNowLabel
                                  : AppLocalizations.of(context).sleepPredictionInMinutesShort(remainingMin),
                              time: windowPassed
                                  ? AppLocalizations.of(context).sleepPredictionNowLabel
                                  : '${_formatTime(context, prediction.windowStart)} – ${_formatTime(context, prediction.windowEnd)}',
                              icon: Icons.bedtime_rounded,
                            ),
                            if (!prediction.isBedtime) ...[
                              const SizedBox(height: 5),
                              _sleepTimelineTile(
                                scheme,
                                title: AppLocalizations.of(context).sleepPredictionFollowingNapTitle,
                                subtitle: AppLocalizations.of(context).sleepPredictionEstimatedLabel,
                                time: _formatTime(
                                  context,
                                  predictedAt.add(Duration(
                                    minutes: typicalNapMin + windowMin,
                                  )),
                                ),
                                icon: Icons.bedtime_rounded,
                              ),
                            ],
                            const SizedBox(height: 14),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.tips_and_updates_outlined,
                                    size: 16,
                                    color: scheme.onSurfaceVariant),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    prediction.dataDays < 3
                                        ? AppLocalizations.of(context).sleepPredictionAgeNormsTip
                                        : AppLocalizations.of(context).sleepPredictionWeatherForecastTip,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      height: 1.4,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.info_outline_rounded,
                                    size: 14, color: scheme.onSurfaceVariant),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    AppLocalizations.of(context)
                                        .sleepPredictionGuidanceDisclaimer,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      height: 1.35,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: scheme.onSecondary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  Icons.access_time_filled,
                                  color: _kAwakeAmber,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppLocalizations.of(context).sleepPredictionAwakeTimeTitle,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: scheme.onSurface,
                                    ),
                                  ),
                                  Text(
                                    sleepingNow
                                        ? AppLocalizations.of(context).sleepPredictionAwakeTimerPaused
                                        : AppLocalizations.of(context)
                                            .sleepPredictionMinOfMin(elapsedMin, windowMin),
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: (elapsedMin / windowMin).clamp(0.0, 1.0),
                              minHeight: 8,
                              backgroundColor: scheme.outlineVariant
                                  .withOpacity(0.2),
                              valueColor: AlwaysStoppedAnimation(
                                scheme.primary,
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: scheme.surface,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.bedtime_rounded,
                                  color: _kSleepBlue,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    sleepingNow
                                        ? AppLocalizations.of(context).sleepPredictionStatusSleepingNow
                                        : prediction.lastSleepEndTs == null
                                            ? AppLocalizations.of(context).sleepPredictionStatusNoLogYet
                                            : elapsedMin >= windowMin
                                                ? AppLocalizations.of(context).sleepPredictionStatusOvertired
                                                : elapsedMin >= windowMin * 0.7
                                                    ? AppLocalizations.of(context).sleepPredictionStatusSleepySoon
                                                    : AppLocalizations.of(context).sleepPredictionStatusComfortablyAwake,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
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

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: scheme.onSecondary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: scheme.surface,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  Icons.timeline,
                                  color: _kTimelineIndigo,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context).sleepPredictionTodaysTimelineTitle,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                        color: scheme.onSurface,
                                      ),
                                    ),
                                    const SizedBox(height: 15),
                                    Builder(
                                      builder: (_) {
                                        final now = DateTime.now();
                                        final startOfDay = DateTime(
                                          now.year,
                                          now.month,
                                          now.day,
                                        ).millisecondsSinceEpoch;
                                        final todays =
                                        logs.entries.where((e) {
                                          final ts = (e['ts'] as num?)?.toInt() ?? 0;
                                          return ts >= startOfDay;
                                        }).toList()..sort((a, b) {
                                          final ta = (a['ts'] as num?)?.toInt() ?? 0;
                                          final tb = (b['ts'] as num?)?.toInt() ?? 0;
                                          return ta.compareTo(tb);
                                        });
                                
                                        if (todays.isEmpty) {
                                          return Text(
                                            AppLocalizations.of(context).sleepPredictionNoSleepLoggedToday,
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: scheme.onSurfaceVariant,
                                              height: 1.4,
                                            ),
                                          );
                                        }
                                
                                        final items = <Widget>[];
                                        for (var i = 0; i < todays.length; i++) {
                                          final e = todays[i];
                                          final tsMs = (e['ts'] as num?)?.toInt() ?? 0;
                                          final start =
                                          DateTime.fromMillisecondsSinceEpoch(tsMs);
                                          final payload =
                                              (e['payload'] as Map?)
                                                  ?.cast<String, dynamic>() ??
                                                  const <String, dynamic>{};
                                          final durMin =
                                              (payload['durationMinutes'] as num?)
                                                  ?.toInt() ??
                                                  0;
                                          items.add(
                                            _buildTimelineItem(
                                              scheme,
                                              AppLocalizations.of(context).sleepPredictionNapNumber(i + 1),
                                              _formatTime(context, start),
                                              Icons.bedtime,
                                            ),
                                          );
                                          if (durMin > 0) {
                                            final wake = start.add(
                                              Duration(minutes: durMin),
                                            );
                                            items.add(
                                              _buildTimelineItem(
                                                scheme,
                                                AppLocalizations.of(context).sleepPredictionAwakeLabel,
                                                _formatTime(context, wake),
                                                Icons.emoji_emotions,
                                              ),
                                            );
                                          }
                                        }
                                        items.add(
                                          _buildTimelineItem(
                                            scheme,
                                            AppLocalizations.of(context).sleepPredictionNextNapPredictedLabel,
                                            _formatTime(context, predictedAt),
                                            Icons.bed_rounded,
                                            isHighlight: true,
                                          ),
                                        );
                                
                                        return Column(
                                          crossAxisAlignment: CrossAxisAlignment.stretch,
                                          children: [
                                            for (var i = 0; i < items.length; i++) ...[
                                              if (i > 0) const SizedBox(height: 10),
                                              items[i],
                                            ],
                                          ],
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: scheme.onSecondary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: scheme.surface,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.tips_and_updates,
                                  color: _kTipYellow,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    AppLocalizations.of(context).sleepPredictionWatchForCuesTip,
                                    style: TextStyle(
                                      fontSize: 12,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: scheme.surface,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.tips_and_updates,
                                  color: _kTipYellow,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    AppLocalizations.of(context).sleepPredictionLogMoreNapsTip,
                                    style: TextStyle(
                                      fontSize: 12,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        ],
                      )
                    ),
                  ),

                  SafeArea(
                    child: Padding(
                      padding: EdgeInsetsGeometry.all(15),
                      child: GestureDetector(
                        onTap: () => context
                            .push('/tracker', extra: true)
                            .then((_) => ref.invalidate(todaySummaryProvider)),
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            color: scheme.primary,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Center(
                            child: Text(
                              AppLocalizations.of(context).sleepPredictionLogASleepButton,
                              style: TextStyle(
                                color: scheme.onPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            );
          },
        ),
      ),

    );
  }

  final todaySummaryProvider =
  FutureProvider.autoDispose<TodaySummary>((ref) async {
    try {
      final now = DateTime.now();
      final startOfDay =
          DateTime(now.year, now.month, now.day).millisecondsSinceEpoch;

      final list = <Map>[];
      final seenKeys = <String>{};
      try {
        final api = ApiClient();
        final res = await api
            .get('/api/tracker', params: {'since': startOfDay.toString()});
        final List remote = res is Map
            ? (res['entries'] as List? ?? const [])
            : (res is List ? res : const []);
        for (final raw in remote) {
          if (raw is! Map) continue;
          list.add(raw);
          final ts = (raw['ts'] as num?)?.toInt();
          if (ts != null) seenKeys.add('${raw['type']}:$ts');
        }
      } catch (_) {}
      try {
        final prefs = await SharedPreferences.getInstance();
        final rawLocal = prefs.getString('obaby:tracker');
        if (rawLocal != null) {
          for (final raw in (jsonDecode(rawLocal) as List)) {
            if (raw is! Map) continue;
            final ts = (raw['ts'] as num?)?.toInt();
            final key = '${raw['type']}:$ts';
            if (ts != null && !seenKeys.contains(key)) {
              list.add(raw);
              seenKeys.add(key);
            }
          }
        }
      } catch (_) {}

      int feedCount = 0;
      int sleepMinutes = 0;
      int sleepCount = 0;
      int diaperCount = 0;
      int pumpCount = 0;

      for (final raw in list) {
        if (raw is! Map) continue;
        try {
          final e = Map<String, dynamic>.from(raw);
          final ts = (e['ts'] as num?)?.toInt() ?? 0;
          if (ts > 0 && ts < startOfDay) continue;
          final type = (e['type'] ?? '').toString();
          if (type == 'feed' || type == 'breastfeed' || type.startsWith('feed')) {
            feedCount++;
          }
          if (type == 'sleep') {
            sleepCount++;
            final payload = e['payload'];
            if (payload is Map) {
              final p = Map<String, dynamic>.from(payload);
              final dur =
                  (p['durationMinutes'] ?? p['durationMin'] ?? 0) as num? ?? 0;
              sleepMinutes += dur.toInt();
            }
          }
          if (type == 'diaper') diaperCount++;
          if (type == 'pump') pumpCount++;
        } catch (_) {
          continue;
        }
      }

      return TodaySummary(
        feedCount: feedCount,
        sleepMinutes: sleepMinutes,
        sleepCount: sleepCount,
        diaperCount: diaperCount,
        pumpCount: pumpCount,
      );
    } catch (_) {
      return const TodaySummary(
        feedCount: 0,
        sleepMinutes: 0,
        diaperCount: 0,
      );
    }
  });

  Widget _sleepTimelineTile(
      ColorScheme scheme, {
        required String title,
        required String subtitle,
        required String time,
        required IconData icon,
        Color? iconColor,
      }) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: scheme.onSecondary,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor ?? _kSleepBlue,
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight:
                    FontWeight.w700,
                    color:
                    scheme.onSurface,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: scheme
                        .onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          Text(
            time,
            style: TextStyle(
              fontWeight:
              FontWeight.w700,
              color:
              scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildTimelineItem(
    ColorScheme scheme,
    String label,
    String time,
    IconData icon, {
    bool isHighlight = false,
  }) {
    final row = Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: scheme.surface,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: isHighlight ? _kSleepBlue : _kTimelineIndigo,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isHighlight ? scheme.primary : scheme.onSurface,
            ),
          ),
        ),
        Text(
          time,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isHighlight ? scheme.primary : scheme.onSurfaceVariant,
          ),
        ),
      ],
    );

    if (isHighlight) {
      return Container(
        decoration: BoxDecoration(
          color: scheme.primary.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: row,
      );
    }
    return row;
  }
}

class NapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * .52);

    final shortest = min(size.width, size.height);

    final ringRadius = shortest * .25;
    final markerRadius = shortest * .35;

    final bgPaint = Paint()
      ..color = const Color(0xffE9E2DC)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = const Color(0xffC99A73)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: ringRadius),
      -2.3,
      5.0,
      false,
      bgPaint,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: ringRadius),
      1.0,
      3.5,
      false,
      progressPaint,
    );

    final naps = [
      NapData("Nap 1", "12:54 PM", -pi / 2),
      NapData("Nap 2", "3:20 PM", -0.25),
      NapData("Nap 3", "5:50 PM", 0.60),
      NapData("Nap 4", "7:40 PM", pi / 2),
      NapData("Nap 5", "10:30 PM", 2.55),
      NapData("Nap 6", "8:00 AM", 3.90),
    ];

    for (final nap in naps) {
      _drawNap(canvas, center, markerRadius, nap);
    }

    _drawWakeUp(canvas, center, markerRadius);

    _drawCenterContent(canvas, center);
  }

  void _drawCenterContent(Canvas canvas, Offset center) {
    final tp = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );

    tp.text = const TextSpan(text: "🌙", style: TextStyle(fontSize: 24));
    tp.layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - 75));

    tp.text = const TextSpan(
      text: "Next Nap",
      style: TextStyle(fontSize: 14, color: Colors.grey),
    );
    tp.layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - 45));

    tp.text = const TextSpan(
      text: "60 min",
      style: TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
    tp.layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - 10));

    tp.text = const TextSpan(
      text: "of 90 min wake window",
      style: TextStyle(fontSize: 13, color: Color(0xffC99A73)),
    );
    tp.layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy + 40));

    canvas.drawLine(
      Offset(center.dx - 60, center.dy + 70),
      Offset(center.dx + 60, center.dy + 70),
      Paint()
        ..strokeWidth = 1
        ..color = Colors.grey.shade300,
    );

    tp.text = const TextSpan(
      text: "Expected around",
      style: TextStyle(fontSize: 12, color: Colors.grey),
    );
    tp.layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy + 82));

    tp.text = const TextSpan(
      text: "12:54 PM",
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Color(0xffC99A73),
      ),
    );
    tp.layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy + 102));
  }

  void _drawWakeUp(Canvas canvas, Offset center, double radius) {
    final p = Offset(center.dx - radius - 35, center.dy + 15);

    _drawBubble(canvas, p, "☀", "Wake Up", "10:14 AM", leftSide: true);
  }

  void _drawNap(Canvas canvas, Offset center, double radius, NapData nap) {
    final p = Offset(
      center.dx + radius * cos(nap.angle),
      center.dy + radius * sin(nap.angle),
    );

    final inner = Offset(
      center.dx + (radius - 45) * cos(nap.angle),
      center.dy + (radius - 45) * sin(nap.angle),
    );

    final dotPaint = Paint()..color = const Color(0xffD8CFC8);

    for (int i = 0; i < 8; i++) {
      final dx = inner.dx + (p.dx - inner.dx) * i / 8;
      final dy = inner.dy + (p.dy - inner.dy) * i / 8;

      canvas.drawCircle(Offset(dx, dy), 1.5, dotPaint);
    }

    _drawBubble(
      canvas,
      p,
      "☾",
      nap.title,
      nap.time,
      leftSide: p.dx < center.dx,
    );
  }

  void _drawBubble(
    Canvas canvas,
    Offset p,
    String icon,
    String title,
    String time, {
    required bool leftSide,
  }) {
    canvas.drawCircle(p, 16, Paint()..color = const Color(0xffF4EEE8));

    final iconPainter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(text: icon, style: const TextStyle(fontSize: 16)),
    );

    iconPainter.layout();
    iconPainter.paint(
      canvas,
      Offset(p.dx - iconPainter.width / 2, p.dy - iconPainter.height / 2),
    );

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: "$title\n$time",
        style: const TextStyle(fontSize: 11, color: Colors.black87),
      ),
    );

    textPainter.layout(maxWidth: 80);

    textPainter.paint(
      canvas,
      Offset(leftSide ? p.dx - textPainter.width - 20 : p.dx + 20, p.dy - 14),
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class NapData {
  final String title;
  final String time;
  final double angle;

  NapData(this.title, this.time, this.angle);
}
