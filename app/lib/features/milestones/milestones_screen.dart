
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/baby_provider.dart';
import '../../core/theme/designer_tokens.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

class _T {
  static Color get bg => td(const Color(0xFFF5EEE6), const Color(0xFF1C1613));
  static const heroBg = Color(0xFFC9A57D);
  static Color get heroText => td(const Color(0xFF1F1712), const Color(0xFFF2E9DF));
  static Color get cardBg => td(Colors.white, const Color(0xFF2A211B));
  static Color get cardBorder => td(const Color(0xFFEADFD3), const Color(0xFF3E332A));
  static Color get divider => td(const Color(0xFFEEE5DC), const Color(0xFF3E332A));

  static Color get darkText => td(const Color(0xFF2F2723), const Color(0xFFF2E9DF));
  static Color get secondaryText => td(const Color(0xFF6B615B), const Color(0xFFB4A79A));
  static Color get bodyText => td(const Color(0xFF6E6762), const Color(0xFFB4A79A));
  static Color get captionText => td(const Color(0xFF8C837C), const Color(0xFFA99A8B));

  static Color get progressTrack => td(const Color(0xFFECE5DE), const Color(0xFF453A2F));
  static const progressFill = Color(0xFF5FA085);
  static const successGreen = Color(0xFF5A9D7E);
  static const buttonGreen = Color(0xFF5C9E80);

  static const orangeAccent = Color(0xFFF28A3A);
  static Color get trophyBg => td(const Color(0xFFFFF2E5), const Color(0xFF3F2D1F));
}

class Milestone {
  final String id;
  final String asset;
  final int typicalMonths;
  const Milestone(this.id, this.asset, this.typicalMonths);

  String title(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    switch (id) {
      case 'first_smile':
        return l10n.milestoneFirstSmileTitle;
      case 'first_laugh':
        return l10n.milestoneFirstLaughTitle;
      case 'rolls_over':
        return l10n.milestoneRollsOverTitle;
      case 'first_sit':
        return l10n.milestoneFirstSitTitle;
      case 'first_crawl':
        return l10n.milestoneFirstCrawlTitle;
      case 'first_stand':
        return l10n.milestoneFirstStandTitle;
      case 'wave_bye':
        return l10n.milestoneWaveByeTitle;
      case 'first_clap':
        return l10n.milestoneFirstClapTitle;
      case 'first_word':
        return l10n.milestoneFirstWordTitle;
      case 'first_steps':
        return l10n.milestoneFirstStepsTitle;
      default:
        return id;
    }
  }

  String subtitle(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    switch (id) {
      case 'first_smile':
        return l10n.milestoneFirstSmileSubtitle;
      case 'first_laugh':
        return l10n.milestoneFirstLaughSubtitle;
      case 'rolls_over':
        return l10n.milestoneRollsOverSubtitle;
      case 'first_sit':
        return l10n.milestoneFirstSitSubtitle;
      case 'first_crawl':
        return l10n.milestoneFirstCrawlSubtitle;
      case 'first_stand':
        return l10n.milestoneFirstStandSubtitle;
      case 'wave_bye':
        return l10n.milestoneWaveByeSubtitle;
      case 'first_clap':
        return l10n.milestoneFirstClapSubtitle;
      case 'first_word':
        return l10n.milestoneFirstWordSubtitle;
      case 'first_steps':
        return l10n.milestoneFirstStepsSubtitle;
      default:
        return '';
    }
  }
}

const List<Milestone> _milestones = [
  Milestone(
    'first_smile',
    'assets/images/designer/Milestones_18__smile-svgrepo-com.svg',
    2,
  ),
  Milestone(
    'first_laugh',
    'assets/images/designer/Milestones_18__baby-svgrepo-com.svg',
    4,
  ),
  Milestone(
    'rolls_over',
    'assets/images/designer/Milestones_18__boy-svgrepo-com.svg',
    5,
  ),
  Milestone(
    'first_sit',
    'assets/images/designer/Milestones_18__papapishu-Baby-girl-sitting.svg',
    7,
  ),
  Milestone(
    'first_crawl',
    'assets/images/designer/Milestones_18__Baby-Girl-Crawling.svg',
    9,
  ),
  Milestone(
    'first_stand',
    'assets/images/designer/Milestones_18__babystand.jpg',
    10,
  ),
  Milestone(
    'wave_bye',
    'assets/images/designer/Milestones_18__babywave.jpg',
    10,
  ),
  Milestone(
    'first_clap',
    'assets/images/designer/Milestones_18__babyclap.jpg',
    10,
  ),
  Milestone(
    'first_word',
    'assets/images/designer/Milestones_18__babyspeak.jpg',
    12,
  ),
  Milestone(
    'first_steps',
    'assets/images/designer/Milestones_18__baby.png',
    13,
  ),
];

const _kStorageKey = 'obaby:milestones_done';

final milestonesDoneProvider =
    StateNotifierProvider<_MilestonesNotifier, Map<String, DateTime>>(
        (ref) => _MilestonesNotifier());

class _MilestonesNotifier extends StateNotifier<Map<String, DateTime>> {
  _MilestonesNotifier() : super({}) {
    _load();
  }

  bool _loaded = false;

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kStorageKey);
    Map<String, DateTime> diskState = {};
    if (raw != null) {
      try {
        final m = jsonDecode(raw) as Map<String, dynamic>;
        diskState = m.map(
          (k, v) => MapEntry(k, DateTime.parse(v as String)),
        );
      } catch (_) {}
    }
    final merged = {...diskState};
    for (final entry in state.entries) {
      merged[entry.key] = entry.value;
    }
    state = merged;
    _loaded = true;
    await _persist();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _kStorageKey,
      jsonEncode(state.map((k, v) => MapEntry(k, v.toIso8601String()))),
    );
  }

  Future<void> markDone(String id, {DateTime? when}) async {
    state = {...state, id: when ?? DateTime.now()};
    if (_loaded) await _persist();
  }

  Future<void> unmark(String id) async {
    final next = {...state};
    next.remove(id);
    state = next;
    if (_loaded) await _persist();
  }
}

class MilestonesScreen extends ConsumerWidget {
  const MilestonesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final done = ref.watch(milestonesDoneProvider);
    final baby = ref.watch(babyProvider);
    final doneCount = done.length;
    final total = _milestones.length;
    final progress = total == 0 ? 0.0 : doneCount / total;

    final l10n = AppLocalizations.of(context)!;
    return CustomAppBar(
      title: l10n.milestonesScreenTitle,
      subtitle: l10n.milestonesScreenSubtitle,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _HeroCard(),
              const SizedBox(height: 20),

              Text(l10n.milestoneProgressHeading,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: _T.darkText,
                  )),
              const SizedBox(height: 12),
              _ProgressBlock(doneCount: doneCount, total: total, progress: progress),
              const SizedBox(height: 20),

              const _InfoTipCard(),
              const SizedBox(height: 20),

              ..._milestones.map((m) {
                final isDone = done.containsKey(m.id);
                final doneAt = done[m.id];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _MilestoneRow(
                    milestone: m,
                    isDone: isDone,
                    doneAt: doneAt,
                    babyBirth: baby?.birthDate != null
                        ? DateTime.tryParse(baby!.birthDate!)
                        : null,
                    onMarkDone: () =>
                        ref.read(milestonesDoneProvider.notifier).markDone(m.id),
                    onUnmark: () =>
                        ref.read(milestonesDoneProvider.notifier).unmark(m.id),
                  ),
                );
              }),

            ]),
          ),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _T.heroBg,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Text(
              AppLocalizations.of(context)!.milestonesHeroTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: _T.heroText,
                height: 1.25,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 4,
            child: Image.asset(
              'assets/images/designer/Milestones_18__baby.png',
              fit: BoxFit.contain,
              height: 100,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.child_care_rounded,
                size: 80,
                color: Colors.white70,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressBlock extends StatelessWidget {
  final int doneCount;
  final int total;
  final double progress;
  const _ProgressBlock({
    required this.doneCount,
    required this.total,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _T.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _T.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _T.trophyBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.emoji_events_rounded,
              color: _T.orangeAccent,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.milestonesCountOfTotal(doneCount, total),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: _T.darkText,
                  ),
                ),
                Text(
                  l10n.milestonesAchievedLabel,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: _T.captionText,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress.clamp(0.0, 1.0),
                    minHeight: 10,
                    backgroundColor: _T.progressTrack,
                    valueColor: const AlwaysStoppedAnimation(_T.progressFill),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTipCard extends StatelessWidget {
  const _InfoTipCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _T.trophyBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.bolt_rounded, color: _T.orangeAccent, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.milestonesNoNeedToTypeTitle,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _T.darkText,
                    )),
                Text(
                  l10n.milestonesNoNeedToTypeBody,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: _T.captionText,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: _T.orangeAccent,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_rounded, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }
}

class _MilestoneRow extends StatelessWidget {
  final Milestone milestone;
  final bool isDone;
  final DateTime? doneAt;
  final DateTime? babyBirth;
  final VoidCallback onMarkDone;
  final VoidCallback onUnmark;

  const _MilestoneRow({
    required this.milestone,
    required this.isDone,
    required this.doneAt,
    required this.babyBirth,
    required this.onMarkDone,
    required this.onUnmark,
  });

  String _ageAt(BuildContext context, DateTime date) {
    if (babyBirth == null) return '';
    final d = date.difference(babyBirth!);
    final days = d.inDays;
    if (days < 0) return '';
    final months = days ~/ 30;
    final rem = days - months * 30;
    final l10n = AppLocalizations.of(context)!;
    if (months == 0) return l10n.milestoneAgeDaysOnly(days);
    return l10n.milestoneAgeMonthsDays(months, rem);
  }

  bool get _isNotYet {
    if (babyBirth == null) return false;
    final ageMonths =
        DateTime.now().difference(babyBirth!).inDays ~/ 30;
    return milestone.typicalMonths > ageMonths + 2;
  }

  @override
  Widget build(BuildContext context) {
    final cardWidth = MediaQuery.of(context).size.width - 40;
    return Container(
      width: cardWidth,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _T.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _T.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: td(const Color(0xFFF7EFE4), const Color(0xFF2E241D)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: milestone.asset.endsWith('.svg')
                ? SvgPicture.asset(
                    milestone.asset,
                    fit: BoxFit.contain,
                    placeholderBuilder: (_) => const Icon(
                        Icons.child_care_rounded,
                        color: _T.heroBg,
                        size: 28),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      milestone.asset,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(
                          Icons.child_care_rounded,
                          color: _T.heroBg,
                          size: 28),
                    ),
                  ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(milestone.title(context),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: _T.darkText,
                    )),
                const SizedBox(height: 2),
                Text(
                  milestone.subtitle(context),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: _T.captionText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (isDone)
            GestureDetector(
              onLongPress: onUnmark,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.check_circle_rounded,
                          color: _T.successGreen, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        doneAt != null
                            ? DateFormat('d MMM yyyy').format(doneAt!)
                            : '',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: _T.darkText,
                        ),
                      ),
                    ],
                  ),
                  if (doneAt != null && babyBirth != null)
                    Text(
                      _ageAt(context, doneAt!),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: _T.captionText,
                      ),
                    ),
                ],
              ),
            )
          else if (_isNotYet)
            GestureDetector(
              onTap: onMarkDone,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Text(
                  AppLocalizations.of(context)!.milestoneNotYetLabel,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: _T.captionText.withOpacity(0.9),
                  ),
                ),
              ),
            )
          else
            ElevatedButton(
              onPressed: onMarkDone,
              style: ElevatedButton.styleFrom(
                backgroundColor: _T.buttonGreen,
                foregroundColor: Colors.white,
                elevation: 0,
                minimumSize: const Size(0, 40),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                AppLocalizations.of(context)!.milestoneMarkAsDoneButton,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

