import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/api/api_client.dart';
import '../../core/models/reminder.dart';
import '../../core/services/notification_service.dart';
import '../../core/theme/colors.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

final remindersProvider =
    StateNotifierProvider<RemindersNotifier, AsyncValue<List<Reminder>>>(
        (ref) => RemindersNotifier());

class RemindersNotifier extends StateNotifier<AsyncValue<List<Reminder>>> {
  final _api = ApiClient();

  RemindersNotifier() : super(const AsyncValue.loading()) {
    fetch();
  }

  Future<void> fetch() async {
    state = const AsyncValue.loading();
    try {
      final res = await _api.get('/api/reminders');
      final raw = res['reminders'] ?? res['data'] ?? (res is List ? res : []);
      final list = (raw as List)
          .map((e) => Reminder.fromJson(e as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => a.time.compareTo(b.time));
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> toggleDone(Reminder reminder) async {
    final updated = reminder.copyWith(active: !reminder.active);
    final current = state.valueOrNull ?? [];
    state = AsyncValue.data(
      current.map((r) => r.id == reminder.id ? updated : r).toList(),
    );
    try {
      await _api.patch('/api/reminders/${reminder.id}',
          data: {'active': updated.active});
      if (!updated.active && reminder.id != null) {
        await NotificationService().cancelReminder(reminder.id!);
      }
    } catch (e) {
      state = AsyncValue.data(current);
      rethrow;
    }
  }

  Future<void> markDone(String id) async {
    final current = state.valueOrNull ?? [];
    state = AsyncValue.data(
      current.map((r) => r.id == id ? r.copyWith(active: false) : r).toList(),
    );
    try {
      await _api.patch('/api/reminders/$id', data: {'active': false});
      await NotificationService().cancelReminder(id);
    } catch (e) {
      state = AsyncValue.data(current);
      rethrow;
    }
  }

  Future<void> delete(String id) async {
    final current = state.valueOrNull ?? [];
    state = AsyncValue.data(current.where((r) => r.id != id).toList());
    try {
      await _api.delete('/api/reminders/$id');
      await NotificationService().cancelReminder(id);
    } catch (e) {
      state = AsyncValue.data(current);
      rethrow;
    }
  }
}

const _kAccent = Color(0xFFC26A4F);
const _kBg = Color(0xFFF7E8D7);
const _kText = Color(0xFF4A3828);
const _kMuted = Color(0xFF8A7868);
const _kBlueTime = Color(0xFF4A90D9);

class _CategoryStyle {
  final Color bg;
  final IconData icon;
  final Color color;
  const _CategoryStyle(this.bg, this.icon, this.color);
}

const _kCategories = <String, _CategoryStyle>{
  'feed': _CategoryStyle(
      Color(0xFFD8EEFA), Icons.water_drop_outlined, Color(0xFF5B9FD4)),
  'medicine': _CategoryStyle(
      Color(0xFFD4ECDD), Icons.science_outlined, Color(0xFF5BAF7A)),
  'doctor': _CategoryStyle(
      Color(0xFFE6DCFF), Icons.monitor_heart_outlined, Color(0xFF8B7DC4)),
  'sleep': _CategoryStyle(
      Color(0xFFFFF0D0), Icons.bedtime_outlined, Color(0xFFE8A74E)),
  'other': _CategoryStyle(
      Color(0xFFEFEFEF), Icons.more_horiz_rounded, Color(0xFF9A9A9A)),
};

_CategoryStyle _catFor(Reminder r) {
  final t = r.title.toLowerCase();
  if (t.contains('feed') || t.contains('milk') || t.contains('nurse') || t.contains('bottle')) {
    return _kCategories['feed']!;
  }
  if (t.contains('medicine') || t.contains('medication') || t.contains('dose') || t.contains('vitamin')) {
    return _kCategories['medicine']!;
  }
  if (t.contains('doctor') || t.contains('appointment') || t.contains('clinic') || t.contains('check')) {
    return _kCategories['doctor']!;
  }
  if (t.contains('sleep') || t.contains('nap') || t.contains('bed') || t.contains('night')) {
    return _kCategories['sleep']!;
  }
  return _kCategories['other']!;
}

bool _isToday(DateTime d) {
  final now = DateTime.now();
  return d.year == now.year && d.month == now.month && d.day == now.day;
}

bool _isTomorrow(DateTime d) {
  final t = DateTime.now().add(const Duration(days: 1));
  return d.year == t.year && d.month == t.month && d.day == t.day;
}

String _fmtTimeLabel(BuildContext context, Reminder r) {
  final t = r.time;

  final time = DateFormat('hh:mm a').format(t);
  final date = DateFormat('dd MMM yyyy').format(t);
  final l10n = AppLocalizations.of(context);

  if (t.isAfter(DateTime.now())) {
    if (_isToday(t)) {
      return l10n.reminderTimeTodayAt(time);
    }

    if (_isTomorrow(t)) {
      return l10n.reminderTimeTomorrowAt(time);
    }
  }

  return l10n.reminderTimeDateAt(date, time);
}

Reminder? _nextReminder(List<Reminder> list) {
  final now = DateTime.now();
  Reminder? best;
  DateTime? bestT;
  for (final r in list) {
    if (!r.active) continue;
    if (r.time.isAfter(now)) {
      if (bestT == null || r.time.isBefore(bestT)) {
        bestT = r.time;
        best = r;
      }
    }
  }
  return best;
}

class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final remindersAsync = ref.watch(remindersProvider);
    final safeBottom = MediaQuery.of(context).padding.bottom;

    final reminders = remindersAsync.valueOrNull ?? [];
    final today = <Reminder>[];
    final upcoming = <Reminder>[];
    final done = <Reminder>[];

    for (final r in reminders) {
      if (!r.active) {
        done.add(r);
      } else {
        final occ = r.time;
        if (_isToday(occ) || occ.isBefore(DateTime.now())) {
          today.add(r);
        } else {
          upcoming.add(r);
        }
      }
    }

    final nextR = _nextReminder(reminders);
    final l10n = AppLocalizations.of(context);

    return CustomAppBar(
      title: l10n.toolRemindersTitle,
      subtitle: l10n.toolRemindersDescription,
      imageAsset: 'assets/images/clock.png',

      floatingActionButton: FloatingActionButton(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: () => context.push('/add-reminder').then((_) {
          ref.read(remindersProvider.notifier).fetch();
        }),
        child: const Icon(Icons.add_rounded, size: 26),
      ),

      slivers: [
        remindersAsync.when(
          loading: () => const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
          ),
          error: (e, _) => SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('⏰', style: TextStyle(fontSize: 44, color: scheme.primary.withOpacity(0.6))),
                    const SizedBox(height: 12),
                    Text(
                      l10n.remindersSyncErrorTitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.remindersSyncErrorBody,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => ref.read(remindersProvider.notifier).fetch(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: scheme.primary,
                            side: BorderSide(color: scheme.primary.withOpacity(0.4)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                          ),
                          icon: const Icon(Icons.refresh_rounded, size: 16),
                          label: Text(l10n.remindersRetryButton, style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          onPressed: () => context.push('/add-reminder').then((_) {
                            ref.read(remindersProvider.notifier).fetch();
                          }),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: scheme.primary,
                            foregroundColor: scheme.onPrimary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                          ),
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: Text(l10n.remindersAddReminderButton, style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          data: (_) => SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 16),

              if (nextR != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: scheme.primary.withOpacity(0.08),
                      border: Border.all(color: scheme.primary.withOpacity(0.15), width: 1.2),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: scheme.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.notifications_rounded, size: 20, color: scheme.onPrimary),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.remindersNextReminderLabel,
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: scheme.primary,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                nextR.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: scheme.onSurface,
                                  letterSpacing: -0.2,
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                _fmtTimeLabel(context, nextR),
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: scheme.onSurfaceVariant.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () async {
                            final id = nextR.id;
                            if (id == null || id.isEmpty) return;
                            try {
                              await ref
                                  .read(remindersProvider.notifier)
                                  .markDone(id);
                            } catch (_) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    content: Text(l10n.remindersCouldNotMarkDone),
                                  ),
                                );
                              }
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: scheme.primary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              l10n.remindersDoneButton,
                              style: TextStyle(
                                fontFamily: 'Nunito',
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                color: scheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Row(
                  children: [
                    Text(
                      l10n.remindersTodaySectionTitle,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: scheme.onSurface,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),

              if (today.isEmpty && upcoming.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    decoration: BoxDecoration(
                      color: scheme.onSecondary,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('⏰', style: TextStyle(fontSize: 44, color: scheme.primary.withOpacity(0.6))),
                        const SizedBox(height: 12),
                        Text(
                          l10n.remindersEmptyStateTitle,
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: scheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.remindersEmptyStateBody,
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: () => context.push('/add-reminder').then((_) {
                            ref.read(remindersProvider.notifier).fetch();
                          }),
                          icon: const Icon(Icons.add_rounded, size: 20),
                          label: Text(
                            l10n.remindersAddFirstReminderButton,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: scheme.primary,
                            foregroundColor: scheme.onPrimary,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              if (today.isNotEmpty)
                _ListCard(
                  reminders: today,
                  isUpcoming: false,
                  scheme: scheme,
                  onToggle: (r) async {
                    try {
                      await ref.read(remindersProvider.notifier).toggleDone(r);
                    } catch (_) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            behavior: SnackBarBehavior.floating,
                            content: Text(l10n.remindersCouldNotUpdate),
                          ),
                        );
                      }
                    }
                  },
                  onDelete: (r) => _confirmDelete(context, r, ref.read(remindersProvider.notifier)),
                ),

              if (upcoming.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                  child: Text(
                    l10n.remindersUpcomingScheduleHeading,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: scheme.onSurface,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
                _ListCard(
                  reminders: upcoming,
                  isUpcoming: true,
                  scheme: scheme,
                  onToggle: (r) async {
                    try {
                      await ref.read(remindersProvider.notifier).toggleDone(r);
                    } catch (_) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            behavior: SnackBarBehavior.floating,
                            content: Text(l10n.remindersCouldNotUpdate),
                          ),
                        );
                      }
                    }
                  },
                  onDelete: (r) => _confirmDelete(context, r, ref.read(remindersProvider.notifier)),
                ),
              ],

              SizedBox(height: safeBottom + 32),
            ]),
          ),
        ),
      ],
    );
  }

  void _confirmDelete(BuildContext context, Reminder r, RemindersNotifier notifier) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.remindersDeleteDialogTitle,
          style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w900),
        ),
        content: Text(
          r.title,
          style: TextStyle(fontFamily: 'Nunito', color: scheme.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.trackerCancelButton, style: TextStyle(fontFamily: 'Nunito', color: scheme.onSurfaceVariant, fontWeight: FontWeight.bold)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              notifier.delete(r.id ?? '');
            },
            child: Text(l10n.remindersDeleteButton, style: TextStyle(fontFamily: 'Nunito', color: scheme.error, fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}

class _ListCard extends StatelessWidget {
  final List<Reminder> reminders;
  final bool isUpcoming;
  final bool isDoneSection;
  final ColorScheme scheme;
  final void Function(Reminder) onToggle;
  final void Function(Reminder) onDelete;

  const _ListCard({
    required this.reminders,
    required this.isUpcoming,
    this.isDoneSection = false,
    required this.scheme,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: scheme.onSecondary,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: scheme.outlineVariant.withOpacity(0.12)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: List.generate(reminders.length, (i) {
            final r = reminders[i];
            final isLast = i == reminders.length - 1;
            return _ReminderRow(
              reminder: r,
              isLast: isLast,
              isUpcoming: isUpcoming,
              isDone: isDoneSection || !r.active,
              scheme: scheme,
              onToggle: () => onToggle(r),
              onDelete: () => onDelete(r),
            );
          }),
        ),
      ),
    );
  }
}

class _ReminderRow extends StatelessWidget {
  final Reminder reminder;
  final bool isLast;
  final bool isUpcoming;
  final bool isDone;
  final ColorScheme scheme;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const _ReminderRow({
    required this.reminder,
    required this.isLast,
    required this.isUpcoming,
    required this.isDone,
    required this.scheme,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final cat = _catFor(reminder);
    final timeLabel = _fmtTimeLabel(context, reminder);

    final labelColor = isDone
        ? scheme.onSurfaceVariant.withOpacity(0.4)
        : scheme.onSurface;

    final subLabelColor = isDone
        ? scheme.onSurfaceVariant.withOpacity(0.3)
        : isUpcoming
        ? scheme.onSurfaceVariant.withOpacity(0.7)
        : scheme.primary;

    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
          bottom: BorderSide(
            color: scheme.outlineVariant.withOpacity(0.12),
            width: 1.0,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: isDone ? scheme.surfaceContainerHighest.withOpacity(0.5) : cat.bg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                cat.icon,
                size: 20,
                color: isDone ? scheme.onSurfaceVariant.withOpacity(0.4) : cat.color,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reminder.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: labelColor,
                      decoration: isDone ? TextDecoration.lineThrough : TextDecoration.none,
                    ),
                  ),
                  if (timeLabel.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      timeLabel,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: subLabelColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onToggle,
              onLongPress: onDelete,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: isDone ? scheme.primary : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDone ? scheme.primary : scheme.onSurfaceVariant.withOpacity(0.4),
                    width: 1.5,
                  ),
                ),
                child: isDone ? Icon(Icons.check_rounded, size: 14, color: scheme.onPrimary) : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

