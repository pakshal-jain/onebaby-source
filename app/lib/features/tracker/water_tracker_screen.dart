
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import '../../core/api/api_client.dart';
import '../../core/models/tracker_entry.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

final _waterEntriesProvider =
StateNotifierProvider.autoDispose<_WaterEntriesNotifier, AsyncValue<List<TrackerEntry>>>(
        (ref) => _WaterEntriesNotifier());

class _WaterEntriesNotifier extends StateNotifier<AsyncValue<List<TrackerEntry>>> {
  final _api = ApiClient();
  _WaterEntriesNotifier() : super(const AsyncValue.loading()) { fetch(); }

  Future<void> fetch() async {
    state = const AsyncValue.loading();
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day).millisecondsSinceEpoch;
      final res = await _api.get('/api/tracker', params: {'type': 'water', 'since': startOfDay.toString()});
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

const _dailyGoalMl = 2000;

class WaterTrackerScreen extends ConsumerStatefulWidget {
  const WaterTrackerScreen({super.key});

  @override
  ConsumerState<WaterTrackerScreen> createState() => _WaterTrackerScreenState();
}

class _WaterTrackerScreenState extends ConsumerState<WaterTrackerScreen> {
  bool _saving = false;

  Future<void> _logWater(int ml) async {
    setState(() => _saving = true);
    try {
      await ApiClient().post('/api/tracker', data: {
        'type': 'water',
        'label': '${ml}ml water',
        'emoji': '💧',
        'payload': {'ml': ml},
        'ts': DateTime.now().millisecondsSinceEpoch,
      });
      await ref.read(_waterEntriesProvider.notifier).fetch();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).waterTrackerSaveError)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final entriesAsync = ref.watch(_waterEntriesProvider);
    final theme = Theme.of(context);

    return CustomAppBar(
      title: AppLocalizations.of(context).waterTrackerAppBarTitle,
      subtitle: AppLocalizations.of(context).waterTrackerAppBarSubtitle,
      onBack: () => context.canPop() ? context.pop() : context.go('/main'),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              entriesAsync.when(
                data: (entries) {
                  final total = entries.fold<int>(0, (sum, e) => sum + (e.data['ml'] as num? ?? 0).toInt());
                  final progress = (total / _dailyGoalMl).clamp(0.0, 1.0);
                  return Column(
                    children: [
                      _buildProgressCard(total, progress),
                      const SizedBox(height: 16),
                      _buildQuickAdd(),
                      const SizedBox(height: 24),
                      Text(AppLocalizations.of(context).waterTrackerTodaysLogTitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, fontFamily: 'Nunito')),
                      const SizedBox(height: 12),
                      ...entries.map((e) => _buildLogTile(e)),
                    ],
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, __) => Center(child: Text(AppLocalizations.of(context).waterTrackerErrorLoadingData)),
              ),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard(int total, double progress) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Theme.of(context).colorScheme.onSecondary, borderRadius: BorderRadius.circular(24)),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            height: 70,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 10,
              strokeCap: StrokeCap.round,
              backgroundColor:
              scheme.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation(
                scheme.primary,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppLocalizations.of(context).waterTrackerMlAmount(total), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, fontFamily: 'Nunito')),
              Text(AppLocalizations.of(context).waterTrackerOfMlGoal(_dailyGoalMl), style: const TextStyle(fontFamily: 'Nunito')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAdd() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppLocalizations.of(context).waterTrackerQuickAddTitle, style: const TextStyle(fontWeight: FontWeight.w800, fontFamily: 'Nunito')),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [200, 300, 500].map((ml) =>
            FilledButton(onPressed: _saving ? null : () => _logWater(ml), child: Text(AppLocalizations.of(context).waterTrackerAddMlButton(ml)))).toList()),
      ],
    );
  }

  Widget _buildLogTile(TrackerEntry e) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    child: ListTile(
      leading: const Icon(Icons.water_drop_rounded),
      title: Text(AppLocalizations.of(context).waterTrackerMlAmount((e.data['ml'] as num? ?? 0).toInt())),
      trailing: Text(DateFormat('hh:mm a').format(e.timestamp)),
    ),
  );
}