
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import '../../core/api/api_client.dart';
import '../../core/models/tracker_entry.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

final _bfEntriesProvider =
StateNotifierProvider.autoDispose<_BFEntriesNotifier, AsyncValue<List<TrackerEntry>>>(
        (ref) => _BFEntriesNotifier());

class _BFEntriesNotifier extends StateNotifier<AsyncValue<List<TrackerEntry>>> {
  final _api = ApiClient();

  _BFEntriesNotifier() : super(const AsyncValue.loading()) { fetch(); }

  Future<void> fetch() async {
    state = const AsyncValue.loading();
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day).millisecondsSinceEpoch;
      final res = await _api.get('/api/tracker', params: {'type': 'breastfeed', 'since': startOfDay.toString()});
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

class BreastfeedingScreen extends ConsumerStatefulWidget {
  const BreastfeedingScreen({super.key});

  @override
  ConsumerState<BreastfeedingScreen> createState() => _BreastfeedingScreenState();
}

class _BreastfeedingScreenState extends ConsumerState<BreastfeedingScreen> {
  bool _isActive = false;
  DateTime? _startTime;
  Duration _elapsed = Duration.zero;
  Timer? _timer;
  String _side = 'Left';
  final _notesController = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_isActive && _startTime != null && mounted) {
        setState(() => _elapsed = DateTime.now().difference(_startTime!));
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _logSession() async {
    setState(() => _saving = true);
    try {
      await ApiClient().post('/api/tracker', data: {
        'type': 'breastfeed',
        'label': '$_side side',
        'emoji': '🤱',
        'payload': {
          'side': _side,
          'durationMinutes': _elapsed.inSeconds / 60.0,
          'notes': _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        },
        'ts': DateTime.now().millisecondsSinceEpoch,
      });
      _resetTimer();
      _notesController.clear();
      await ref.read(_bfEntriesProvider.notifier).fetch();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).bfSaveError)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _resetTimer() {
    setState(() {
      _isActive = false;
      _startTime = null;
      _elapsed = Duration.zero;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final entriesAsync = ref.watch(_bfEntriesProvider);
    final l10n = AppLocalizations.of(context);

    return CustomAppBar(
      title: l10n.bfScreenTitle,
      subtitle: _isActive ? l10n.bfSessionInProgress : l10n.bfTrackNursingSessions,
      onBack: () => context.canPop() ? context.pop() : context.go('/main'),

      searchWidget: ElevatedButton.icon(
        onPressed: _saving
            ? null
            : () {
                if (_isActive) {
                  _logSession();
                } else {
                  setState(() {
                    _isActive = true;
                    _startTime = DateTime.now();
                  });
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: _isActive ? scheme.error : scheme.primary,
          foregroundColor: _isActive ? scheme.onError : scheme.onPrimary,
          elevation: 0,
          shape: const StadiumBorder(),
        ),
        icon: Icon(_isActive ? Icons.stop_rounded : Icons.play_arrow_rounded),
        label: Text(_isActive ? l10n.bfLogAndStopButton : l10n.bfStartSessionButton),
      ),

      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _buildCard(
                child: Center(
                  child: Text(
                    '${(_elapsed.inMinutes % 60).toString().padLeft(2, '0')}:${(_elapsed.inSeconds % 60).toString().padLeft(2, '0')}',
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, fontFamily: 'Nunito'),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.bfSelectSideLabel, style: const TextStyle(fontWeight: FontWeight.w800, fontFamily: 'Nunito')),
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, children: _sideOptions(l10n).map((s) => ChoiceChip(label: Text(s), selected: _side == s, onSelected: (_) => setState(() => _side = s),selectedColor: scheme.primary,)).toList()),
                    const SizedBox(height: 12),
                    TextField(controller: _notesController, decoration: InputDecoration(hintText: l10n.bfAddNotesHint, border: const OutlineInputBorder())),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(l10n.bfTodaysSessionsHeading, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, fontFamily: 'Nunito')),
            ]),
          ),
        ),

        entriesAsync.when(
          data: (entries) => SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final e = entries[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const Icon(Icons.local_drink_rounded),
                      title: Text(l10n.bfSideLabel(e.data['side'] as String? ?? '?')),
                      subtitle: Text(DateFormat('hh:mm a').format(e.timestamp)),
                      trailing: Text(l10n.bfMinutesShort((e.data['durationMinutes'] as num? ?? 0).toInt())),
                    ),
                  );
                },
                childCount: entries.length,
              ),
            ),
          ),
          loading: () => const SliverFillRemaining(child: Center(child: CircularProgressIndicator())),
          error: (_, __) => SliverToBoxAdapter(child: Center(child: Text(l10n.bfErrorLoading))),
        ),
      ],
    );
  }

  List<String> _sideOptions(AppLocalizations l10n) => [
        l10n.bfSideLeft,
        l10n.bfSideRight,
        l10n.bfSideBoth,
      ];

  Widget _buildCard({required Widget child}) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainer, borderRadius: BorderRadius.circular(20)),
    child: child,
  );
}