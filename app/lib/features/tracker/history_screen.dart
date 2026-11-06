import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_client.dart';
import '../../core/models/tracker_entry.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

final _historyProvider = StateNotifierProvider.autoDispose<_HistoryNotifier, AsyncValue<List<TrackerEntry>>>(
      (ref) => _HistoryNotifier(),
);

class _HistoryNotifier extends StateNotifier<AsyncValue<List<TrackerEntry>>> {
  final _api = ApiClient();

  _HistoryNotifier() : super(const AsyncValue.loading()) {
    fetch();
  }

  Future<void> fetch() async {
    state = const AsyncValue.loading();
    try {
      final res = await _api.get('/api/tracker', params: {'limit': '50'});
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
}

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  Map<String, List<TrackerEntry>> _groupByDate(List<TrackerEntry> entries) {
    final Map<String, List<TrackerEntry>> map = {};
    for (final e in entries) {
      final key = DateFormat('yyyy-MM-dd').format(e.timestamp);
      map.putIfAbsent(key, () => []).add(e);
    }
    return map;
  }

  String _dateLabel(BuildContext context, String key) {
    final l10n = AppLocalizations.of(context);
    final date = DateTime.parse(key);
    final now = DateTime.now();
    final today = DateFormat('yyyy-MM-dd').format(now);
    final yesterday = DateFormat('yyyy-MM-dd').format(now.subtract(const Duration(days: 1)));
    if (key == today) return l10n.historyDateToday;
    if (key == yesterday) return l10n.historyDateYesterday;
    return DateFormat('EEEE, MMM d').format(date);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(_historyProvider);
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return historyAsync.when(
      data: (entries) {
        if (entries.isEmpty) {
          return CustomAppBar(
            title: l10n.historyScreenTitle,
            onBack: () => context.pop(),
            slivers: [
              SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.history_rounded, size: 64, color: scheme.onSurfaceVariant.withOpacity(0.4)),
                      const SizedBox(height: 16),
                      Text(
                        l10n.historyNoEntriesYet,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.historyStartTrackingPrompt,
                        style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant.withOpacity(0.7)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        final grouped = _groupByDate(entries);
        final sortedKeys = grouped.keys.toList()..sort((a, b) => b.compareTo(a));

        return CustomAppBar(
          title: l10n.historyScreenTitle,
          onBack: () => context.pop(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, idx) {
                    final key = sortedKeys[idx];
                    final dayEntries = grouped[key]!;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(4, 20, 4, 12),
                          child: Row(
                            children: [
                              Text(
                                _dateLabel(context, key),
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: scheme.onSurface,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: scheme.primary.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  l10n.historyEntryCount(dayEntries.length),
                                  style: TextStyle(
                                    fontFamily: 'Nunito',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: scheme.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ...dayEntries.map((e) => _HistoryTile(entry: e)),
                        const SizedBox(height: 8),
                      ],
                    );
                  },
                  childCount: sortedKeys.length,
                ),
              ),
            ),
          ],
        );
      },
      loading: () => CustomAppBar(
        title: l10n.historyScreenTitle,
        subtitle: l10n.historyScreenSubtitle,
        onBack: () => context.pop(),
        slivers: const [
          SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          ),
        ],
      ),
      error: (e, _) => CustomAppBar(
        title: l10n.historyScreenTitle,
        subtitle: l10n.historyScreenSubtitle,
        onBack: () => context.pop(),
        slivers: [
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.error_outline_rounded, color: scheme.error, size: 64),
                  const SizedBox(height: 16),
                  Text(
                    l10n.historyFailedToLoad,
                    style: TextStyle(fontSize: 16, color: scheme.onSurface),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => ref.read(_historyProvider.notifier).fetch(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: scheme.primary,
                      foregroundColor: scheme.onPrimary,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    ),
                    child: Text(l10n.historyRetryButton),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final TrackerEntry entry;

  const _HistoryTile({required this.entry});

  Color _getTypeColor(String type, ColorScheme scheme) {
    switch (type) {
      case 'feed':
      case 'breastfeed':
      case 'feed_breast_l':
      case 'feed_breast_r':
      case 'feed_bottle':
      case 'feed_solid':
      case 'pump':
        return scheme.tertiary;
      case 'diaper':
        return scheme.secondary;
      case 'sleep':
        return scheme.primary;
      case 'water':
        return scheme.primaryContainer;
      case 'temperature':
        return scheme.error;
      case 'growth':
        return scheme.tertiary;
      default:
        return scheme.onSurfaceVariant;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'feed':
      case 'breastfeed':
      case 'feed_breast_l':
      case 'feed_breast_r':
      case 'feed_bottle':
      case 'pump':
        return Icons.local_drink_rounded;
      case 'feed_solid':
        return Icons.restaurant_rounded;
      case 'diaper':
        return Icons.baby_changing_station_rounded;
      case 'sleep':
        return Icons.bedtime_rounded;
      case 'water':
        return Icons.water_drop_rounded;
      case 'temperature':
        return Icons.device_thermostat_rounded;
      case 'growth':
        return Icons.straighten_rounded;
      default:
        return Icons.circle_rounded;
    }
  }

  String _getTypeLabel(BuildContext context, String type) {
    final l10n = AppLocalizations.of(context);
    switch (type) {
      case 'feed':
        return l10n.historyTypeFeed;
      case 'breastfeed':
        return l10n.historyTypeBreastfeed;
      case 'feed_breast_l':
        return l10n.historyTypeBreastLeft;
      case 'feed_breast_r':
        return l10n.historyTypeBreastRight;
      case 'feed_bottle':
        return l10n.historyTypeBottle;
      case 'feed_solid':
        return l10n.historyTypeSolidFood;
      case 'pump':
        return l10n.historyTypePump;
      case 'diaper':
        return l10n.historyTypeDiaper;
      case 'sleep':
        return l10n.historyTypeSleep;
      case 'water':
        return l10n.historyTypeWater;
      case 'temperature':
        return l10n.historyTypeTemperature;
      case 'growth':
        return l10n.historyTypeGrowth;
      default:
        return l10n.historyTypeActivity;
    }
  }

  String _summaryText(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final raw = entry.data['payload'];
    final d = (raw is Map) ? raw.cast<String, dynamic>() : entry.data;
    switch (entry.type) {
      case 'feed':
      case 'breastfeed':
      case 'feed_breast_l':
      case 'feed_breast_r':
      case 'feed_bottle':
      case 'feed_solid':
      case 'pump':
        final type = d['feedType'] ?? 'breast';
        final side = d['side'];
        final ml = d['ml'];
        if (type == 'bottle' && ml != null) return l10n.historyMlBottle(ml.toString());
        if (entry.type == 'feed_bottle' && ml != null) return l10n.historyMlBottle(ml.toString());
        if (entry.type == 'feed_solid') return (d['note'] ?? d['foodName'] ?? l10n.historyDefaultSolidFood).toString();
        if (entry.type == 'feed_breast_l') return l10n.historyLeftSide;
        if (entry.type == 'feed_breast_r') return l10n.historyRightSide;
        if (entry.type == 'pump') return ml != null ? l10n.historyMlPumped(ml.toString()) : l10n.historyPumped;
        if (side != null) return l10n.historySideLabel(side.toString());
        return l10n.historyTypeBreastfeed;
      case 'diaper':
        final t = d['diaperType'] ?? '';
        return t.isNotEmpty ? '${t[0].toUpperCase()}${t.substring(1)}' : l10n.historyTypeDiaper;
      case 'sleep':
        final dur = (d['durationMinutes'] as num? ?? 0).toInt();
        if (dur == 0) return l10n.historySleepSession;
        final h = dur ~/ 60;
        final m = dur % 60;
        return h > 0 ? l10n.historyDurationHoursMinutes(h, m) : l10n.historyDurationMinutes(m);
      case 'water':
        return l10n.historyMlAmount((d['ml'] ?? '?').toString());
      case 'temperature':
        final c = (d['celsius'] as num?)?.toStringAsFixed(1) ?? '?';
        final fever = d['fever'] == true;
        return fever ? l10n.historyTemperatureWithFever(c) : l10n.historyTemperatureCelsius(c);
      case 'growth':
        final w = d['weightKg'] ?? d['weight'];
        final hgt = d['heightCm'] ?? d['height'];
        if (w != null && hgt != null) return l10n.historyWeightAndHeight(w.toString(), hgt.toString());
        if (w != null) return l10n.historyWeightKg(w.toString());
        if (hgt != null) return l10n.historyHeightCm(hgt.toString());
        return l10n.historyTypeGrowth;
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final typeColor = _getTypeColor(entry.type, scheme);
    final typeIcon = _getTypeIcon(entry.type);
    final typeLabel = _getTypeLabel(context, entry.type);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: typeColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(typeIcon, color: typeColor, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  typeLabel,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _summaryText(context),
                  style: TextStyle(
                    fontSize: 13.5,
                    color: scheme.onSurfaceVariant,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          Text(
            DateFormat('h:mm a').format(entry.timestamp),
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}