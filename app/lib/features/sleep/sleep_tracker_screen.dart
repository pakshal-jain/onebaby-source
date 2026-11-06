import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import '../../core/api/api_client.dart';
import '../../core/models/tracker_entry.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';
import 'sleep_window_engine.dart';

final _sleepSessionProvider =
StateNotifierProvider<_SleepSessionNotifier, _SleepSession>((ref) {
  return _SleepSessionNotifier();
});

final _sleepEntriesProvider =
StateNotifierProvider.autoDispose<_SleepEntriesNotifier, AsyncValue<List<TrackerEntry>>>(
        (ref) {
      return _SleepEntriesNotifier();
    });

class _SleepSession {
  final bool isActive;
  final DateTime? startTime;

  const _SleepSession({this.isActive = false, this.startTime});
}

class _SleepSessionNotifier extends StateNotifier<_SleepSession> {
  _SleepSessionNotifier() : super(const _SleepSession());

  void start() {
    state = _SleepSession(isActive: true, startTime: DateTime.now());
  }

  void stop() {
    state = const _SleepSession();
  }
}

class _SleepEntriesNotifier
    extends StateNotifier<AsyncValue<List<TrackerEntry>>> {
  final _api = ApiClient();

  _SleepEntriesNotifier() : super(const AsyncValue.loading()) {
    fetch();
  }

  Future<void> fetch() async {
    state = const AsyncValue.loading();
    try {
      final now = DateTime.now();
      final startOfDay =
          DateTime(now.year, now.month, now.day).millisecondsSinceEpoch;
      final res = await _api.get('/api/tracker',
          params: {'type': 'sleep', 'since': startOfDay.toString()});
      final raw = res is List ? res : (res['entries'] ?? res['data'] ?? []);
      final list = (raw as List)
          .map((e) => TrackerEntry.fromJson(e as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      if (!mounted) return;
      state = AsyncValue.data(list);
    } catch (e, st) {
      if (!mounted) return;
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addEntry(TrackerEntry entry) async {
    final current = state.valueOrNull ?? [];
    state = AsyncValue.data([entry, ...current]);
  }
}

class SleepTrackerScreen extends ConsumerStatefulWidget {
  const SleepTrackerScreen({super.key});

  @override
  ConsumerState<SleepTrackerScreen> createState() => _SleepTrackerScreenState();
}

class _SleepTrackerScreenState extends ConsumerState<SleepTrackerScreen> {
  Timer? _timer;
  Duration _elapsed = Duration.zero;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final session = ref.read(_sleepSessionProvider);
      if (session.isActive && session.startTime != null) {
        if (mounted) {
          setState(() {
            _elapsed = DateTime.now().difference(session.startTime!);
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _toggleSleep() async {
    final session = ref.read(_sleepSessionProvider);
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    if (!session.isActive) {
      ref.read(_sleepSessionProvider.notifier).start();
      setState(() => _elapsed = Duration.zero);
      unawaited(cancelSleepWindowReminder());
    } else {
      final start = session.startTime!;
      final end = DateTime.now();
      final durationMinutes = end.difference(start).inMinutes;
      setState(() => _saving = true);
      final l10nForReminder = AppLocalizations.of(context);
      final clockForReminder = SleepClockFormat.of(context);
      await appendLocalSleepEntry(
        startMs: start.millisecondsSinceEpoch,
        durationMinutes: durationMinutes,
        label: l10nForReminder.trackerLabelSleep,
        note: l10nForReminder.sleepTrackerLoggedMinutes(durationMinutes),
      );
      try {
        await ApiClient().post('/api/tracker', data: {
          'type': 'sleep',
          'label': '${durationMinutes}min sleep',
          'emoji': '😴',
          'payload': {
            'startTime': start.toIso8601String(),
            'endTime': end.toIso8601String(),
            'durationMinutes': durationMinutes,
          },
          'ts': start.millisecondsSinceEpoch,
        });
        if (!mounted) return;
        ref.read(_sleepSessionProvider.notifier).stop();
        setState(() => _elapsed = Duration.zero);
        ref.invalidate(nextSleepWindowProvider);
        unawaited(scheduleSleepWindowReminder(
          l10n: l10nForReminder,
          clock: clockForReminder,
        ));
        await ref.read(_sleepEntriesProvider.notifier).fetch();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.sleepTrackerLoggedMinutes(durationMinutes)),
              backgroundColor: scheme.primary,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.sleepTrackerSaveFailed),
              backgroundColor: scheme.error,
            ),
          );
        }
      } finally {
        if (mounted) setState(() => _saving = false);
      }
    }
  }

  String _formatElapsed(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return h > 0 ? '$h:$m:$s' : '$m:$s';
  }

  String _formatDuration(int minutes) {
    if (minutes < 60) return '${minutes}m';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return m > 0 ? '${h}h ${m}m' : '${h}h';
  }

  double _totalSleepHours(List<TrackerEntry> entries) {
    int total = 0;
    for (final e in entries) {
      total += (e.data['durationMinutes'] as num? ?? 0).toInt();
    }
    return total / 60.0;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(_sleepSessionProvider);
    final entriesAsync = ref.watch(_sleepEntriesProvider);

    final appBarBg = session.isActive ? scheme.inverseSurface : scheme.surface;
    final appBarContent = session.isActive ? scheme.onInverseSurface : scheme.onSurface;
    final appBarContainer = session.isActive
        ? scheme.onInverseSurface.withOpacity(0.12)
        : scheme.surfaceContainer;

    final headerTitle = session.isActive ? _formatElapsed(_elapsed) : l10n.sleepTrackerTitle;
    final headerSubtitle = session.isActive
        ? l10n.sleepTrackerStartedAt(DateFormat('h:mm a').format(session.startTime!))
        : l10n.sleepTrackerHeaderSubtitle;

    return RefreshIndicator(
      color: scheme.primary,
      onRefresh: () => ref.read(_sleepEntriesProvider.notifier).fetch(),
      child: CustomAppBar(
        title: headerTitle,
        subtitle: headerSubtitle,
        searchWidget: ElevatedButton.icon(
          onPressed: _saving ? null : _toggleSleep,
          style: ElevatedButton.styleFrom(
            backgroundColor: session.isActive ? scheme.error : scheme.primary,
            foregroundColor: session.isActive ? scheme.onError : scheme.onPrimary,
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(100)),
            ),
          ),
          icon: _saving
              ? SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              color: session.isActive ? scheme.onError : scheme.onPrimary,
              strokeWidth: 2,
            ),
          )
              : Icon(session.isActive ? Icons.stop_rounded : Icons.play_arrow_rounded, size: 20),
          label: Text(
            _saving
                ? l10n.sleepTrackerSavingEllipsis
                : session.isActive
                ? l10n.sleepTrackerStopTracking
                : l10n.sleepTrackerStartLogging,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Nunito'),
          ),
        ),

        slivers: [
          entriesAsync.when(
            data: (entries) {
              final total = _totalSleepHours(entries);
              final totalLabel = total < 1 ? '${(total * 60).round()} min' : '${total.toStringAsFixed(1)} hrs';

              return SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: scheme.onSecondary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: scheme.primary,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(Icons.bedtime_rounded, color: scheme.onSecondaryContainer, size: 24),
                        ),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              totalLabel,
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: scheme.onSurface),
                            ),
                            Text(
                              l10n.sleepTrackerTotalTrackedToday,
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            l10n.sleepTrackerLogsCount(entries.length),
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: scheme.onSurface),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(child: SizedBox.shrink()),
            error: (_, __) => const SliverToBoxAdapter(child: SizedBox.shrink()),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 16, 8),
              child: Row(
                children: [
                  Icon(Icons.history_toggle_off_rounded, color: scheme.secondary, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n.sleepTrackerTodaysHistory,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: scheme.onSurface),
                  ),
                ],
              ),
            ),
          ),

          entriesAsync.when(
            data: (entries) {
              if (entries.isEmpty) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 60),
                    child: Column(
                      children: [
                        Icon(Icons.nights_stay_outlined, size: 48, color: scheme.onSurfaceVariant.withOpacity(0.4)),
                        const SizedBox(height: 12),
                        Text(
                          l10n.sleepTrackerNoEntriesToday,
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      final entry = entries[index];
                      final start = entry.data['startTime'] != null
                          ? DateTime.tryParse(entry.data['startTime'].toString()) ?? entry.timestamp
                          : entry.timestamp;
                      final endStr = entry.data['endTime']?.toString();
                      final end = endStr != null ? DateTime.tryParse(endStr) : null;
                      final dur = (entry.data['durationMinutes'] as num? ?? 0).toInt();

                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: scheme.onSecondary,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(Icons.nights_stay_rounded, color: scheme.onPrimary, size: 22),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    end != null
                                        ? '${DateFormat('h:mm a').format(start)} – ${DateFormat('h:mm a').format(end)}'
                                        : DateFormat('h:mm a').format(start),
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: scheme.onSurface),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    _formatDuration(dur),
                                    style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant, fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                              decoration: BoxDecoration(
                                color: scheme.primaryContainer,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                _formatDuration(dur),
                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: scheme.onPrimaryContainer),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    childCount: entries.length,
                  ),
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(60),
                  child: CircularProgressIndicator(strokeWidth: 3),
                ),
              ),
            ),
            error: (e, _) => SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(l10n.sleepTrackerErrorLoadingData, style: TextStyle(color: scheme.error, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}