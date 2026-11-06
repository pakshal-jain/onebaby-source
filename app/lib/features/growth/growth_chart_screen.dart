import 'dart:convert';
import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/api/api_client.dart';
import '../../core/models/baby.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../auth/baby_provider.dart';
import '../sleep/sleep_window_engine.dart' show mergeLocalTrackerEntries;

class GrowthPoint {
  final double ageMonths;
  final double value;
  final DateTime takenAt;

  const GrowthPoint({
    required this.ageMonths,
    required this.value,
    required this.takenAt,
  });
}

enum GrowthMetric { height, head, weight }

extension GrowthMetricX on GrowthMetric {
  String get key => switch (this) {
        GrowthMetric.height => 'height',
        GrowthMetric.head => 'head',
        GrowthMetric.weight => 'weight',
      };

  String get legacyLabel => switch (this) {
        GrowthMetric.height => 'Height',
        GrowthMetric.head => 'Head',
        GrowthMetric.weight => 'Weight',
      };

  Color get color => switch (this) {
        GrowthMetric.height => const Color(0xFF57B65C),
        GrowthMetric.head => const Color(0xFF2D9CFF),
        GrowthMetric.weight => const Color(0xFFE8556F),
      };

  String label(AppLocalizations l10n) => switch (this) {
        GrowthMetric.height => l10n.growthChartMetricHeight,
        GrowthMetric.head => l10n.growthChartMetricHead,
        GrowthMetric.weight => l10n.growthChartMetricWeight,
      };

  String unit(AppLocalizations l10n) => switch (this) {
        GrowthMetric.weight => l10n.babyDetailsUnitKg,
        _ => l10n.babyDetailsUnitCm,
      };

  String get referenceKey => switch (this) {
        GrowthMetric.height => 'height',
        GrowthMetric.head => 'head',
        GrowthMetric.weight => 'weight',
      };

  (double min, double max) get plausibleRange => switch (this) {
        GrowthMetric.height => (30.0, 120.0),
        GrowthMetric.weight => (0.5, 30.0),
        GrowthMetric.head => (25.0, 60.0),
      };

  String get canonicalUnit => switch (this) {
        GrowthMetric.weight => 'kg',
        _ => 'cm',
      };
}

class WhoReference {
  final List<int> centiles;

  final Map<String, Map<String, List<List<double>>>> _byMetric;

  const WhoReference._(this.centiles, this._byMetric);

  static WhoReference? _cached;

  static Future<WhoReference> load() async {
    if (_cached != null) return _cached!;
    final raw = await rootBundle.loadString('assets/data/who_growth_standards.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final centiles =
        (json['centiles'] as List).map((e) => (e as num).toInt()).toList();

    final byMetric = <String, Map<String, List<List<double>>>>{};
    for (final metric in ['height', 'head', 'weight']) {
      final bySex = json[metric] as Map<String, dynamic>;
      byMetric[metric] = {
        for (final sex in ['boy', 'girl'])
          sex: (bySex[sex] as List)
              .map((row) => (row as List)
                  .map((v) => (v as num).toDouble())
                  .toList())
              .toList(),
      };
    }
    return _cached = WhoReference._(centiles, byMetric);
  }

  List<double>? at(GrowthMetric metric, String sex, int month) {
    final table = _byMetric[metric.referenceKey]?[sex];
    if (table == null || month < 0 || month >= table.length) return null;
    return table[month];
  }

  List<List<FlSpot>> bands(GrowthMetric metric, String? sex, double maxMonths) {
    if (sex == null) return const [];
    final table = _byMetric[metric.referenceKey]?[sex];
    if (table == null) return const [];
    final lastMonth = math.min(maxMonths.floor(), table.length - 1);
    return List.generate(
      centiles.length,
      (c) => [
        for (var m = 0; m <= lastMonth; m++) FlSpot(m.toDouble(), table[m][c]),
      ],
    );
  }
}

String? _whoSexKey(String? gender) => switch (gender) {
      'boy' => 'boy',
      'girl' => 'girl',
      _ => null,
    };

String? whoSexKey(String? gender) => _whoSexKey(gender);

final whoReferenceProvider = FutureProvider<WhoReference>((ref) async {
  return WhoReference.load();
});

Future<Map<GrowthMetric, List<GrowthPoint>>> _loadGrowth(Baby? baby) async {
  final raw = <Map<String, dynamic>>[];
  final seenTs = <int>{};

  try {
    final res = await ApiClient().get('/api/tracker', params: {'type': 'growth'});
    final List remote =
        res is Map ? (res['entries'] as List? ?? const []) : (res is List ? res : const []);
    for (final e in remote) {
      if (e is! Map) continue;
      final m = Map<String, dynamic>.from(e);
      raw.add(m);
      final ts = (m['ts'] as num?)?.toInt();
      if (ts != null) seenTs.add(ts);
    }
  } catch (_) {}

  try {
    final prefs = await SharedPreferences.getInstance();
    final local = prefs.getString('obaby:tracker');
    if (local != null) {
      for (final e in (jsonDecode(local) as List)) {
        if (e is! Map) continue;
        final m = Map<String, dynamic>.from(e);
        final ts = (m['ts'] as num?)?.toInt();
        if (ts != null && !seenTs.contains(ts)) {
          raw.add(m);
          seenTs.add(ts);
        }
      }
    }
  } catch (_) {}

  final birth = baby?.birthDate != null ? DateTime.tryParse(baby!.birthDate!) : null;

  final out = {for (final m in GrowthMetric.values) m: <GrowthPoint>[]};
  for (final e in raw) {
    if (e['type'] != 'growth') continue;
    final ts = (e['ts'] as num?)?.toInt();
    if (ts == null) continue;
    final takenAt = DateTime.fromMillisecondsSinceEpoch(ts);

    final payload = e['payload'];
    final payloadMetric =
        payload is Map ? payload['metric'] as String? : null;
    final payloadValue = payload is Map ? payload['value'] : null;

    for (final metric in GrowthMetric.values) {
      double? value;
      if (payloadMetric == metric.key && payloadValue is num) {
        value = payloadValue.toDouble();
      } else if (payloadMetric == null) {
        final label = e['label']?.toString() ?? '';
        if (label.startsWith('${metric.legacyLabel}:')) {
          final rest = label.substring(metric.legacyLabel.length + 1).trim();
          final numStr = RegExp(r'^-?\d+(\.\d+)?').firstMatch(rest)?.group(0);
          value = numStr != null ? double.tryParse(numStr) : null;
        }
      }
      if (value == null) continue;

      final ageMonths = birth == null
          ? 0.0
          : takenAt.difference(birth).inDays / 30.44;
      out[metric]!.add(GrowthPoint(
        ageMonths: ageMonths < 0 ? 0 : ageMonths,
        value: value,
        takenAt: takenAt,
      ));
      break;
    }
  }

  for (final list in out.values) {
    list.sort((a, b) => a.ageMonths.compareTo(b.ageMonths));
  }
  return out;
}

final growthRefreshProvider = StateProvider<int>((ref) => 0);

final growthProvider =
    FutureProvider.autoDispose<Map<GrowthMetric, List<GrowthPoint>>>((ref) async {
  ref.watch(growthRefreshProvider);
  final baby = ref.watch(babyProvider);
  return _loadGrowth(baby);
});

void bumpGrowthRefresh(WidgetRef ref) =>
    ref.read(growthRefreshProvider.notifier).state++;

Future<void> logGrowthMeasurement(
  WidgetRef ref, {
  required GrowthMetric metric,
  required double value,
  required String unit,
}) async {
  final ts = DateTime.now().millisecondsSinceEpoch;
  final label = '${metric.legacyLabel}: $value $unit';
  final payload = {'metric': metric.key, 'value': value, 'unit': unit};

  await mergeLocalTrackerEntries([
    {
      'id': 'growth-$ts',
      'ts': ts,
      'type': 'growth',
      'label': label,
      'note': '',
      'payload': payload,
    },
  ]);
  bumpGrowthRefresh(ref);

  await ApiClient().post('/api/tracker', data: {
    'type': 'growth',
    'label': label,
    'emoji': '',
    'payload': payload,
    'ts': ts,
  });
}

bool isPlausibleGrowthValue(GrowthMetric metric, double value) {
  final (min, max) = metric.plausibleRange;
  return value >= min && value <= max;
}

const _kRanges = [12, 24, 60];

final _rangeProvider = StateProvider.autoDispose<int>((ref) => 24);

class GrowthChartScreen extends ConsumerWidget {
  const GrowthChartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final baby = ref.watch(babyProvider);
    final growthAsync = ref.watch(growthProvider);
    final range = ref.watch(_rangeProvider);
    final who = ref.watch(whoReferenceProvider).valueOrNull;
    final sex = _whoSexKey(baby?.gender);

    final hasBirthDate =
        baby?.birthDate != null && DateTime.tryParse(baby!.birthDate!) != null;

    return CustomAppBar(
      title: l10n.growthChartTitle,
      subtitle: l10n.growthChartSubtitle,
      onBack: () => context.pop(),
      slivers: [
        if (!hasBirthDate)
          SliverToBoxAdapter(
            child: _Notice(
              icon: Icons.cake_outlined,
              text: l10n.growthChartNoBirthDate,
              onAction: () => context.push('/baby-details'),
              actionLabel: l10n.growthChartAddBirthDate,
            ),
          )
        else
          growthAsync.when(
            loading: () => const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 60),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
            error: (_, __) => SliverToBoxAdapter(
              child: _Notice(
                icon: Icons.error_outline_rounded,
                text: l10n.growthChartLoadError,
                onAction: () => bumpGrowthRefresh(ref),
                actionLabel: l10n.cryAnalyzerTryAgainButton,
              ),
            ),
            data: (data) {
              final total =
                  data.values.fold<int>(0, (sum, l) => sum + l.length);
              if (total == 0) {
                return SliverToBoxAdapter(
                  child: _Notice(
                    icon: Icons.straighten_rounded,
                    text: l10n.growthChartEmpty,
                    onAction: () => context.push('/tracker'),
                    actionLabel: l10n.growthChartLogMeasurement,
                  ),
                );
              }
              return SliverList(
                delegate: SliverChildListDelegate([
                  _RangePicker(
                    selected: range,
                    onSelect: (v) =>
                        ref.read(_rangeProvider.notifier).state = v,
                  ),
                  for (final metric in GrowthMetric.values)
                    _MetricPanel(
                      metric: metric,
                      points: data[metric]!,
                      maxMonths: range.toDouble(),
                      reference: who,
                      sex: sex,
                    ),
                  _ReferenceBandNote(
                    text: sex == null
                        ? l10n.growthChartBandsNeedSex
                        : l10n.growthChartBandsAttribution,
                    onAction: sex == null
                        ? () => context.push('/baby-details')
                        : null,
                    actionLabel: l10n.growthChartSetSex,
                  ),
                  const SizedBox(height: 32),
                ]),
              );
            },
          ),
      ],
    );
  }
}

class _RangePicker extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onSelect;

  const _RangePicker({required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
      child: Row(
        children: [
          for (final months in _kRanges) ...[
            Expanded(
              child: GestureDetector(
                onTap: () => onSelect(months),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: months == selected
                        ? scheme.primary
                        : scheme.onSecondary,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: months == selected
                          ? Colors.transparent
                          : scheme.outlineVariant.withOpacity(0.4),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      l10n.growthChartRangeMonths(months),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: months == selected
                            ? scheme.onPrimary
                            : scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (months != _kRanges.last) const SizedBox(width: 10),
          ],
        ],
      ),
    );
  }
}

class _MetricPanel extends StatelessWidget {
  final GrowthMetric metric;
  final List<GrowthPoint> points;
  final double maxMonths;

  final WhoReference? reference;

  final String? sex;

  const _MetricPanel({
    required this.metric,
    required this.points,
    required this.maxMonths,
    required this.reference,
    required this.sex,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final visible =
        points.where((p) => p.ageMonths <= maxMonths).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 16, 16, 12),
        decoration: BoxDecoration(
          color: scheme.onSecondary,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: scheme.outlineVariant.withOpacity(0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12, bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: metric.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: metric.label(l10n),
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: scheme.onSurface,
                            ),
                          ),
                          TextSpan(
                            text: '  (${metric.unit(l10n)})',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (visible.isNotEmpty)
                    Text(
                      l10n.growthChartLatestValue(
                        _trim(visible.last.value),
                        metric.unit(l10n),
                      ),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: metric.color,
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: 160,
              child: visible.length < 2
                  ? _PanelPlaceholder(
                      text: visible.isEmpty
                          ? l10n.growthChartNoDataForMetric
                          : l10n.growthChartNeedTwoPoints,
                    )
                  : _Chart(
                      metric: metric,
                      points: visible,
                      maxMonths: maxMonths,
                      scheme: scheme,
                      bands: reference?.bands(metric, sex, maxMonths) ??
                          const [],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chart extends StatelessWidget {
  final GrowthMetric metric;
  final List<GrowthPoint> points;
  final double maxMonths;
  final ColorScheme scheme;

  final List<List<FlSpot>> bands;

  const _Chart({
    required this.metric,
    required this.points,
    required this.maxMonths,
    required this.scheme,
    required this.bands,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final values = points.map((p) => p.value).toList();

    if (bands.isNotEmpty) {
      for (final band in bands) {
        for (final spot in band) {
          if (spot.x <= maxMonths) values.add(spot.y);
        }
      }
    }

    final rawMin = values.reduce((a, b) => a < b ? a : b);
    final rawMax = values.reduce((a, b) => a > b ? a : b);
    final span = (rawMax - rawMin).abs();
    final padFactor = bands.isEmpty ? 0.25 : 0.04;
    final pad =
        span < 0.001 ? (rawMax.abs() * 0.1 + 1) : span * padFactor;
    final paddedMin = (rawMin - pad).clamp(0, double.infinity).toDouble();

    final rawInterval =
        ((rawMax + pad - paddedMin) / 3).clamp(0.1, double.infinity);
    final yInterval = _niceStep(rawInterval);
    final minY = (paddedMin / yInterval).floor() * yInterval;
    final maxY = (rawMax + pad) <= minY + yInterval * 3
        ? minY + yInterval * 3
        : minY + yInterval * 4;
    final xInterval = maxMonths <= 12 ? 3.0 : (maxMonths <= 24 ? 6.0 : 12.0);

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: maxMonths,
        minY: minY,
        maxY: maxY,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: yInterval,
          verticalInterval: xInterval,
          getDrawingHorizontalLine: (_) => FlLine(
            color: scheme.outlineVariant.withOpacity(0.35),
            strokeWidth: 1,
          ),
          getDrawingVerticalLine: (_) => FlLine(
            color: scheme.outlineVariant.withOpacity(0.2),
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 38,
              interval: yInterval,
              getTitlesWidget: (v, _) => Text(
                _trim(v),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 26,
              interval: xInterval,
              getTitlesWidget: (v, _) => Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  l10n.growthChartAxisMonthShort(v.toInt()),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          getTouchedSpotIndicator: (barData, indexes) => indexes
              .map((_) => TouchedSpotIndicatorData(
                    FlLine(color: metric.color.withOpacity(0.4), strokeWidth: 2),
                    FlDotData(show: true),
                  ))
              .toList(),
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => scheme.inverseSurface,
            getTooltipItems: (spots) => spots.map((s) {
              final babyBarIndex = bands.length > 3 ? 2 : 0;
              if (s.barIndex != babyBarIndex) return null;
              final p = points[s.spotIndex];
              return LineTooltipItem(
                '${_trim(p.value)} ${metric.unit(l10n)}\n'
                '${l10n.growthChartAxisMonthShort(p.ageMonths.round())}',
                TextStyle(
                  color: scheme.onInverseSurface,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              );
            }).toList(),
          ),
        ),
        lineBarsData: [
          if (bands.length > 3) ...[
            LineChartBarData(
              show: false,
              spots: bands[3],
              isCurved: false,
              dotData: const FlDotData(show: false),
            ),
            LineChartBarData(
              show: false,
              spots: bands[1],
              isCurved: false,
              dotData: const FlDotData(show: false),
            ),
          ],
          LineChartBarData(
            spots: [
              for (final p in points) FlSpot(p.ageMonths, p.value),
            ],
            isCurved: true,
            preventCurveOverShooting: true,
            color: metric.color,
            barWidth: 3,
            dotData: FlDotData(
              show: true,
              getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                radius: 4,
                color: metric.color,
                strokeWidth: 2,
                strokeColor: scheme.onSecondary,
              ),
            ),
            belowBarData: BarAreaData(
              show: bands.isEmpty,
              color: metric.color.withOpacity(0.12),
            ),
          ),
        ],
        betweenBarsData: [
          if (bands.length > 3)
            BetweenBarsData(
              fromIndex: 0,
              toIndex: 1,
              color: metric.color.withOpacity(0.22),
            ),
        ],
      ),
    );
  }
}

double _niceStep(double raw) {
  if (raw <= 0) return 1;
  final magnitude = math.pow(10, (math.log(raw) / math.ln10).floor()).toDouble();
  final normalised = raw / magnitude;
  final step = normalised <= 1
      ? 1.0
      : normalised <= 2
          ? 2.0
          : normalised <= 2.5
              ? 2.5
              : normalised <= 5
                  ? 5.0
                  : 10.0;
  return step * magnitude;
}

String _trim(double v) {
  final s = v.toStringAsFixed(1);
  return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
}

class _PanelPlaceholder extends StatelessWidget {
  final String text;
  const _PanelPlaceholder({required this.text});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  final IconData icon;
  final String text;
  final String actionLabel;
  final VoidCallback onAction;

  const _Notice({
    required this.icon,
    required this.text,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 20),
      child: Column(
        children: [
          Icon(icon, size: 44, color: scheme.onSurfaceVariant),
          const SizedBox(height: 14),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.4,
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(onPressed: onAction, child: Text(actionLabel)),
        ],
      ),
    );
  }
}

class _ReferenceBandNote extends StatelessWidget {
  final String text;
  final VoidCallback? onAction;
  final String actionLabel;

  const _ReferenceBandNote({
    required this.text,
    this.onAction,
    required this.actionLabel,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: td(const Color(0xFFFFF7E6), const Color(0xFF3A311C)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: td(const Color(0xFFF5E3B0), const Color(0xFF4A4126)),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded,
                size: 18, color: scheme.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  if (onAction != null) ...[
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: onAction,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 32),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(actionLabel),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
