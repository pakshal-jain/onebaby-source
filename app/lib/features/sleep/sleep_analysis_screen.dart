import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

import '../../core/api/api_client.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

final _sleepAnalyticsProvider = FutureProvider.autoDispose<_SleepAnalytics>((ref) async {
  final api = ApiClient();
  final res = await api.get('/api/tracker', params: {'type': 'sleep', 'days': '7'});

  final dynamic raw = (res is Map)
      ? (res['entries'] ?? res['data'] ?? const [])
      : (res is List ? res : const []);
  final List entries = raw is List ? raw : const [];

  return _SleepAnalytics.fromEntries(entries);
});

class _SleepAnalytics {
  final List<_DayData> days;
  final double avgHours;
  final int totalNaps;
  final int longestMinutes;
  final bool isEmpty;

  _SleepAnalytics({
    required this.days,
    required this.avgHours,
    required this.totalNaps,
    required this.longestMinutes,
    this.isEmpty = false,
  });

  factory _SleepAnalytics.fromEntries(List entries) {
    final now = DateTime.now();
    final List<DateTime> bucketDates = List.generate(7, (i) {
      final d = now.subtract(Duration(days: 6 - i));
      return DateTime(d.year, d.month, d.day);
    });

    final List<double> hoursPerDay = List.filled(7, 0.0);
    final List<int> napsPerDay = List.filled(7, 0);

    int longestMin = 0;
    int totalNapCount = 0;

    for (final e in entries) {
      if (e is! Map) continue;
      final ts = e['ts'];
      if (ts is! num) continue;
      final entryDate = DateTime.fromMillisecondsSinceEpoch(ts.toInt());
      final entryDay = DateTime(entryDate.year, entryDate.month, entryDate.day);

      final idx = bucketDates.indexWhere((d) =>
          d.year == entryDay.year && d.month == entryDay.month && d.day == entryDay.day);
      if (idx == -1) continue;

      final payload = e['payload'];
      final num? durRaw = (payload is Map) ? payload['durationMinutes'] as num? : null;
      final int dur = durRaw?.toInt() ?? 0;

      hoursPerDay[idx] += dur / 60.0;
      napsPerDay[idx] += 1;
      totalNapCount += 1;
      if (dur > longestMin) longestMin = dur;
    }

    final days = List<_DayData>.generate(
      7,
      (i) => _DayData(date: bucketDates[i], hours: hoursPerDay[i], naps: napsPerDay[i]),
    );

    final nonZero = days.where((d) => d.hours > 0).toList();
    final avg = nonZero.isEmpty
        ? 0.0
        : nonZero.fold<double>(0.0, (s, d) => s + d.hours) / nonZero.length;

    return _SleepAnalytics(
      days: days,
      avgHours: avg,
      totalNaps: totalNapCount,
      longestMinutes: longestMin,
      isEmpty: entries.isEmpty,
    );
  }

}

class _DayData {
  final DateTime date;
  final double hours;
  final int naps;
  _DayData({required this.date, required this.hours, required this.naps});
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatCard({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.primary, size: 22),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: scheme.onSurface)),
          Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class SleepAnalysisScreen extends ConsumerWidget {
  const SleepAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analyticsAsync = ref.watch(_sleepAnalyticsProvider);
    final l10n = AppLocalizations.of(context);

    return analyticsAsync.when(
      data: (analytics) => CustomAppBar(
        title: l10n.sleepAnalysisTitle,
        subtitle: l10n.sleepAnalysisSubtitle,
        imageAsset: null,
        searchWidget: null,
        onBack: () => Navigator.pop(context),
        slivers: analytics.isEmpty
            ? [_buildEmptyState(context)]
            : _buildSlivers(context, analytics),
      ),
      loading: () => CustomAppBar(
        title: l10n.sleepAnalysisTitle,
        subtitle: l10n.sleepAnalysisSubtitle,
        imageAsset: null,
        searchWidget: null,
        onBack: () => Navigator.pop(context),
        slivers: const [
          SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          ),
        ],
      ),
      error: (e, _) => CustomAppBar(
        title: l10n.sleepAnalysisTitle,
        subtitle: l10n.sleepAnalysisSubtitle,
        imageAsset: null,
        searchWidget: null,
        onBack: () => Navigator.pop(context),
        slivers: [_buildEmptyState(context)],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('😴', style: TextStyle(fontSize: 56, color: scheme.primary.withOpacity(0.7))),
              const SizedBox(height: 16),
              Text(
                l10n.sleepAnalysisEmptyTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurface,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.sleepAnalysisEmptySubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSlivers(BuildContext context, _SleepAnalytics analytics) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return [
      SliverPadding(
        padding: const EdgeInsets.all(20),
        sliver: SliverToBoxAdapter(child: _buildSummaryRow(context, analytics, scheme)),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 8)),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverToBoxAdapter(child: _buildSectionHeader(l10n.sleepAnalysisPerDayTitle, l10n.sleepAnalysisLast7Days, Icons.bar_chart_rounded, scheme)),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 14)),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverToBoxAdapter(child: _buildBarChart(analytics, scheme)),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 28)),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverToBoxAdapter(child: _buildSectionHeader(l10n.sleepAnalysisDailyBreakdownTitle, l10n.sleepAnalysisTrackPatternsSubtitle, Icons.calendar_today_rounded, scheme)),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 12)),
      SliverList(
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            final day = analytics.days.reversed.toList()[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: _buildDayRow(context, day, scheme),
            );
          },
          childCount: analytics.days.length,
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 40)),
    ];
  }

  Widget _buildSummaryRow(BuildContext context, _SleepAnalytics analytics, ColorScheme scheme) {
    final l10n = AppLocalizations.of(context);
    final lm = analytics.longestMinutes;
    final longestLabel = lm == 0 ? '—' : (lm < 60 ? '${lm}m' : '${lm ~/ 60}h ${lm % 60}m');

    return Row(
      children: [
        Expanded(child: _StatCard(icon: Icons.bedtime_rounded, label: l10n.sleepAnalysisAvgPerDayLabel, value: '${analytics.avgHours.toStringAsFixed(1)}h')),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(icon: Icons.nights_stay_rounded, label: l10n.sleepAnalysisTotalNapsLabel, value: '${analytics.totalNaps}')),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(icon: Icons.star_rounded, label: l10n.sleepAnalysisLongestLabel, value: longestLabel)),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String subtitle, IconData icon, ColorScheme scheme) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: scheme.primaryContainer.withOpacity(0.4), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: scheme.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: scheme.onSurface)),
            Text(subtitle, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: scheme.onSurfaceVariant)),
          ],
        ),
      ],
    );
  }

  Widget _buildBarChart(_SleepAnalytics analytics, ColorScheme scheme) {
    final maxY = analytics.days.fold(0.0, (m, d) => d.hours > m ? d.hours : m);
    final chartMax = (maxY + 1).ceilToDouble().clamp(4.0, 20.0);

    return Container(
      height: 220,
      padding: const EdgeInsets.fromLTRB(8, 20, 16, 12),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: BarChart(
        BarChartData(
          maxY: chartMax,
          minY: 0,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: chartMax / 4,
            getDrawingHorizontalLine: (v) => FlLine(color: scheme.outlineVariant.withOpacity(0.5), strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 32,
                interval: chartMax / 4,
                getTitlesWidget: (v, _) => Text('${v.toInt()}h', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: scheme.onSurfaceVariant)),
              ),
            ),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (v, _) {
                  final idx = v.toInt();
                  if (idx < 0 || idx >= analytics.days.length) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(DateFormat('E').format(analytics.days[idx].date), style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: scheme.onSurfaceVariant)),
                  );
                },
              ),
            ),
          ),
          barGroups: List.generate(analytics.days.length, (i) {
            final d = analytics.days[i];
            final isToday = DateFormat('yyyy-MM-dd').format(d.date) == DateFormat('yyyy-MM-dd').format(DateTime.now());
            return BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: d.hours,
                  width: 20,
                  color: isToday ? scheme.primary : scheme.primary.withOpacity(0.5),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                  backDrawRodData: BackgroundBarChartRodData(show: true, toY: chartMax, color: scheme.outlineVariant.withOpacity(0.3)),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildDayRow(BuildContext context, _DayData day, ColorScheme scheme) {
    final l10n = AppLocalizations.of(context);
    final isToday = DateFormat('yyyy-MM-dd').format(day.date) == DateFormat('yyyy-MM-dd').format(DateTime.now());
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isToday ? scheme.primaryContainer.withOpacity(0.3) : scheme.onSecondary,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isToday ? scheme.primary.withOpacity(0.4) : Colors.transparent, width: 1.5),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(isToday ? l10n.sleepAnalysisTodayLabel : DateFormat('EEE, MMM d').format(day.date), style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: isToday ? scheme.primary : scheme.onSurface)),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (day.hours / 16.0).clamp(0.0, 1.0),
                minHeight: 8,
                backgroundColor: scheme.outlineVariant.withOpacity(0.5),
                valueColor: AlwaysStoppedAnimation(isToday ? scheme.primary : scheme.primary.withOpacity(0.6)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(day.hours > 0 ? '${day.hours.toStringAsFixed(1)}h' : '—', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: scheme.onSurface)),
          const SizedBox(width: 8),
          Text(l10n.sleepAnalysisNapsCount(day.naps), style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}

