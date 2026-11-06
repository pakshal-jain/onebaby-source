

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../auth/baby_provider.dart';

const _kVaccinesDoneKey = 'obaby:vaccines_done';

final _selectedAgeIndexProvider = StateProvider.autoDispose<int?>((ref) => null);
final _vaccineSearchProvider = StateProvider.autoDispose<String>((ref) => '');

final vaccinesDoneProvider =
    StateNotifierProvider<VaccinesDoneNotifier, Set<String>>(
        (ref) => VaccinesDoneNotifier());

class VaccinesDoneNotifier extends StateNotifier<Set<String>> {
  VaccinesDoneNotifier() : super({}) {
    _load();
  }

  bool _loaded = false;
  final List<String> _pendingToggles = [];

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kVaccinesDoneKey);
    Set<String> next = {};
    if (raw != null) {
      try {
        final list = (jsonDecode(raw) as List).cast<String>();
        next = list.toSet();
      } catch (_) {}
    }
    for (final v in _pendingToggles) {
      if (next.contains(v)) {
        next.remove(v);
      } else {
        next.add(v);
      }
    }
    _pendingToggles.clear();
    state = next;
    _loaded = true;
    if (_pendingToggles.isEmpty) await _persist();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kVaccinesDoneKey, jsonEncode(state.toList()));
  }

  Future<void> toggle(String vaccineName) async {
    if (!_loaded) {
      _pendingToggles.add(vaccineName);
      final next = {...state};
      if (next.contains(vaccineName)) {
        next.remove(vaccineName);
      } else {
        next.add(vaccineName);
      }
      state = next;
      return;
    }
    final next = {...state};
    if (next.contains(vaccineName)) {
      next.remove(vaccineName);
    } else {
      next.add(vaccineName);
    }
    state = next;
    await _persist();
  }
}

String _formatDueDate(String? birthDate, int ageInWeeks, String placeholder) {
  if (birthDate == null || birthDate.isEmpty) return placeholder;
  final birth = DateTime.tryParse(birthDate);
  if (birth == null) return placeholder;
  final due = birth.add(Duration(days: ageInWeeks * 7));
  return DateFormat('d MMM yyyy').format(due);
}

class _VaccineGroup {
  final String ageLabel;
  final int ageInWeeks;
  final List<String> vaccines;

  const _VaccineGroup({
    required this.ageLabel,
    required this.ageInWeeks,
    required this.vaccines,
  });
}

List<_VaccineGroup> _buildSchedule(AppLocalizations l10n) => [
      _VaccineGroup(ageLabel: l10n.vaccinationAgeBirth, ageInWeeks: 0, vaccines: ['BCG', 'Hepatitis B (Dose 1)']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge6Weeks, ageInWeeks: 6, vaccines: ['DTwP/DTaP (1)', 'IPV (1)', 'Hib (1)', 'PCV (1)', 'Rotavirus (1)', 'Hepatitis B (Dose 2)']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge10Weeks, ageInWeeks: 10, vaccines: ['DTwP/DTaP (2)', 'IPV (2)', 'Hib (2)', 'PCV (2)', 'Rotavirus (2)']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge14Weeks, ageInWeeks: 14, vaccines: ['DTwP/DTaP (3)', 'IPV (3)', 'Hib (3)', 'PCV (3)', 'Rotavirus (3)']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge6Months, ageInWeeks: 26, vaccines: ['Hepatitis B (Dose 3)', 'Influenza (1)']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge9Months, ageInWeeks: 39, vaccines: ['MMR (1)', 'Typhoid']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge12Months, ageInWeeks: 52, vaccines: ['Hepatitis A (1)']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge15Months, ageInWeeks: 65, vaccines: ['MMR (2)', 'Varicella (1)', 'PCV Booster']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge18Months, ageInWeeks: 78, vaccines: ['DTwP/DTaP Booster', 'IPV Booster', 'Hib Booster']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge2Years, ageInWeeks: 104, vaccines: ['Hepatitis A (2)', 'Typhoid Booster']),
      _VaccineGroup(ageLabel: l10n.vaccinationAge4To6Years, ageInWeeks: 208, vaccines: ['DTwP/DTaP', 'MMR (3)', 'Varicella (2)']),
    ];

enum _VaccineStatus { done, due, upcoming }

_VaccineStatus _statusForGroup(
    _VaccineGroup group, int? babyAgeWeeks, Set<String> done) {
  final allDone = group.vaccines.every(done.contains);
  if (allDone) return _VaccineStatus.done;
  if (babyAgeWeeks == null) return _VaccineStatus.upcoming;
  if (babyAgeWeeks >= group.ageInWeeks - 1) return _VaccineStatus.due;
  return _VaccineStatus.upcoming;
}

class VaccinationScreen extends ConsumerWidget {
  const VaccinationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final baby = ref.watch(babyProvider);
    final babyAgeWeeks =
        baby?.ageInDays != null ? baby!.ageInDays! ~/ 7 : null;
    final schedule = _buildSchedule(l10n);
    final List<String> ageGroups =
        schedule.map((g) => g.ageLabel).toList(growable: false);

    int defaultAgeIndex = 0;
    if (babyAgeWeeks != null) {
      for (var i = 0; i < schedule.length; i++) {
        if (babyAgeWeeks >= schedule[i].ageInWeeks) defaultAgeIndex = i;
      }
    }
    final selectedAgeIndex =
        ref.watch(_selectedAgeIndexProvider) ?? defaultAgeIndex;

    if (baby == null || babyAgeWeeks == null) {
      return CustomAppBar(
        title: l10n.vaccinationScheduleTitle,
        subtitle: l10n.vaccinationTrackImmunizationSubtitle,
        imageAsset: 'assets/images/doctor.png',
        onBack: () => Navigator.maybePop(context),
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.child_care_rounded,
                    size: 64,
                    color: scheme.primary.withOpacity(0.6),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.vaccinationSetupBabyFirstTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.vaccinationSetupBabyFirstBody,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    final vaccinesDone = ref.watch(vaccinesDoneProvider);

    final statuses = schedule
        .map((g) => _statusForGroup(g, babyAgeWeeks, vaccinesDone))
        .toList(growable: false);
    final totalVaccines = schedule.fold<int>(
      0,
      (sum, g) => sum + g.vaccines.length,
    );
    final overdueVaccines = [
      for (var i = 0; i < schedule.length; i++)
        if (statuses[i] == _VaccineStatus.due)
          schedule[i].vaccines.where((v) => !vaccinesDone.contains(v)).length,
    ].fold<int>(0, (sum, v) => sum + v);
    final givenVaccines = vaccinesDone.length;
    final progress =
        totalVaccines == 0 ? 0.0 : givenVaccines / totalVaccines;
    final progressPct = (progress * 100).round();

    final nextDueIndex = statuses.indexWhere(
      (s) => s == _VaccineStatus.due || s == _VaccineStatus.upcoming,
    );
    final _VaccineGroup? nextDueGroup =
        nextDueIndex >= 0 ? schedule[nextDueIndex] : null;
    final _VaccineStatus? nextDueStatus =
        nextDueIndex >= 0 ? statuses[nextDueIndex] : null;

    return CustomAppBar(
      title: l10n.vaccinationAppBarTitle,
      subtitle: l10n.vaccinationAppBarSubtitle,
      imageAsset: 'assets/images/designer/final1_12-vaccination__vaccinationpagebaby.png',
      onBack: () => Navigator.maybePop(context),
      slivers: [SliverToBoxAdapter(
        child: Builder(
          builder: (context) {
            final scheme = Theme.of(context).colorScheme;

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: scheme.error.withOpacity(.06),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: scheme.error.withOpacity(.08),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: scheme.error,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.priority_high_rounded,
                            color: scheme.onError,
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                overdueVaccines == 0
                                    ? l10n.vaccinationOnTrackTitle
                                    : l10n.vaccinationOverdueCount(overdueVaccines),
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontWeight: FontWeight.w900,
                                  fontSize: 17,
                                  color: overdueVaccines == 0
                                      ? scheme.primary
                                      : scheme.error,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                overdueVaccines == 0
                                    ? l10n.vaccinationNoneOverdueBody
                                    : l10n.vaccinationConsultPediatricianBody,
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 14,
                                  color: scheme.onSurface.withOpacity(.6),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Icon(
                          Icons.chevron_right_rounded,
                          color: scheme.onSurface.withOpacity(.4),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  Container(
                    decoration: BoxDecoration(
                        color: td(Colors.white, const Color(0xFF2A211B)).withOpacity(.4),

                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.grey.withOpacity(.3)
                      )
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF5BA970).withOpacity(.12),
                          ),
                          child: const Icon(
                            Icons.vaccines_rounded,
                            color: Color(0xFF5BA970),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [ RichText(
                            text: TextSpan(
                              style: TextStyle(
                                color: scheme.onSurface,
                                fontFamily: 'Nunito',
                              ),
                              children: [
                                TextSpan(
                                  text: '$givenVaccines',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 33,
                                  ),
                                ),
                                TextSpan(
                                  text: ' / $totalVaccines',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 20,
                                    color:
                                    scheme.onSurface.withOpacity(.7),
                                  ),
                                ),
                              ],
                            ),
                          ),

                            const SizedBox(height: 6),

                            Text(
                              l10n.vaccinationGivenLabel,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Nunito',
                                color:
                                scheme.onSurface.withOpacity(.6),
                              ),
                            ),

                            const SizedBox(height: 16),
                            SizedBox(
                              width: 90,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: LinearProgressIndicator(
                                  minHeight: 5,
                                  value: progress,
                                  backgroundColor: scheme.primary.withOpacity(.1),
                                  valueColor: AlwaysStoppedAnimation(
                                    scheme.primary,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(width: 10),
                        Spacer(),

                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 70,
                              width: 70,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    height: 70,
                                    width: 70,
                                    child:
                                    CircularProgressIndicator(
                                      value: progress,
                                      strokeWidth: 7,
                                      backgroundColor:
                                      scheme.surface,
                                      valueColor:
                                      AlwaysStoppedAnimation(
                                        scheme.primary,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '$progressPct%',
                                    style: TextStyle(
                                      fontFamily: 'Nunito',
                                      fontWeight: FontWeight.w800,
                                      fontSize: 25,
                                      color: scheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              l10n.vaccinationCompletedLabel,
                              style: TextStyle(
                                fontFamily: 'Nunito',
                                fontWeight: FontWeight.w700,
                                color:
                                scheme.onSurface.withOpacity(.6),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
            color: td(const Color(0xFFFFF6E8), const Color(0xFF3A311C)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.vaccinationAgeGroupsTitle,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: scheme.onSurface,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          l10n.vaccinationTrackByAgeSubtitle,
                          style: TextStyle(
                            fontSize: 12,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),

                        const SizedBox(height: 14),

                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: List.generate(
                            ageGroups.length,
                                (index) {
                                  final selected =
                                      selectedAgeIndex == index;
                              return IntrinsicWidth(
                                child: InkWell(
                                  borderRadius:
                                  BorderRadius.circular(10),
                                  onTap: () => ref
                                      .read(_selectedAgeIndexProvider.notifier)
                                      .state = index,
                                  child: AnimatedContainer(
                                    duration:
                                    const Duration(milliseconds: 200),
                                    height: 36,
                                    padding:
                                    const EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    decoration: BoxDecoration(
                                      color: scheme.onSecondary,
                                      borderRadius:
                                      BorderRadius.circular(10),
                                      border: Border.all(
                                        color: selected
                                            ? scheme.error
                                            : scheme.outlineVariant
                                            .withOpacity(.1),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        ageGroups[index],
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight:
                                          FontWeight.w500,
                                          color: selected
                                              ? scheme.error
                                              : scheme.onSurface,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              );
                            },
                          ),
                        )                      ],
                    ),
                  ),
                  const SizedBox(height: 15),

                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 62,
                          decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(22),
                            border: Border.all(
                              color:
                              scheme.outline.withOpacity(.08),
                            ),
                          ),
                          child: TextField(
                            onChanged: (v) => ref
                                .read(_vaccineSearchProvider.notifier)
                                .state = v,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              prefixIcon:
                              const Icon(Icons.search),
                              hintText:
                              l10n.vaccinationSearchHint,
                              hintStyle: TextStyle(
                                fontFamily: 'Nunito',
                                color: scheme.onSurface
                                    .withOpacity(.4),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          color: scheme.onSecondary,
                          borderRadius:
                          BorderRadius.circular(20),
                          border: Border.all(
                            color:
                            scheme.outline.withOpacity(.08),
                          ),
                        ),
                        child: Icon(
                          Icons.tune_rounded,
                          color: scheme.onSurface,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Builder(builder: (_) {
                    final query = ref.watch(_vaccineSearchProvider).trim().toLowerCase();
                    bool matches(String vaccine, String age) =>
                        query.isEmpty ||
                        vaccine.toLowerCase().contains(query) ||
                        age.toLowerCase().contains(query);

                    final rows = <Widget>[];
                    for (var i = 0; i < schedule.length; i++) {
                      if (selectedAgeIndex != i && query.isEmpty) continue;
                      for (final vaccine in schedule[i].vaccines) {
                        if (!matches(vaccine, schedule[i].ageLabel)) continue;
                        rows.add(vaccineCard(
                          scheme,
                          l10n,
                          title: vaccine,
                          disease: schedule[i].ageLabel,
                          overdue: statuses[i] == _VaccineStatus.due,
                          dueDate: _formatDueDate(baby.birthDate,
                              schedule[i].ageInWeeks, l10n.vaccinationDueDateUnknown),
                          isDone: vaccinesDone.contains(vaccine),
                          onToggleDone: () => ref
                              .read(vaccinesDoneProvider.notifier)
                              .toggle(vaccine),
                        ));
                        rows.add(const SizedBox(height: 12));
                      }
                    }
                    if (rows.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: Center(
                          child: Text(
                            query.isEmpty
                                ? l10n.vaccinationNoVaccinesInGroup
                                : l10n.vaccinationNoMatchesFor(query),
                            style: TextStyle(color: scheme.onSurface.withOpacity(.6)),
                          ),
                        ),
                      );
                    }
                    return Column(children: rows);
                  }),
                ],
              ),
            );
          },
        ),
      ),],

    );
  }
  Widget _chip(
      ColorScheme scheme, {
        required String label,
        String? count,
        bool selected = false,
      }) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: selected
            ? scheme.primary
            : scheme.onSecondary,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: scheme.outline.withOpacity(.08),
        ),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontFamily: 'Nunito',
              color: selected?scheme.onSecondary:scheme.onSurface,
            ),
          ),
          if (count != null) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 10,
              backgroundColor:
              scheme.primary.withOpacity(.12),
              child: Text(
                count,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: scheme.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget vaccineCard(
      ColorScheme scheme,
      AppLocalizations l10n, {
        required String title,
        required String disease,
        required String dueDate,
        required bool overdue,
        bool isDone = false,
        VoidCallback? onToggleDone,
      }) {
    final Color statusColor = isDone
        ? const Color(0xFF4CAF50)
        : (overdue ? const Color(0xFFE53935) : const Color(0xFFF59E0B));
    final Color statusBgColor = isDone
        ? td(const Color(0xFFE8F5E9), const Color(0xFF273327))
        : (overdue ? td(const Color(0xFFFDE8E8), const Color(0xFF432525)) : td(const Color(0xFFFFF3E0), const Color(0xFF3F2D1F)));

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: td(Colors.white, const Color(0xFF2A211B)).withOpacity(.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.15),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: td(const Color(0xFFEBF3FE), const Color(0xFF243947)),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.vaccines_rounded,
                  color: Color(0xFF4A90E2),
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: td(Colors.black, const Color(0xFFF2E9DF)),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      disease,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: td(const Color(0xFF6B7280), const Color(0xFFB4A79A)),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Divider(color: Colors.grey.withOpacity(0.15), height: 1),
          const SizedBox(height: 12),

          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.vaccinationDueOnLabel,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: td(const Color(0xFF9CA3AF), const Color(0xFF8F8072)),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.calendar_today_rounded, size: 12, color: td(const Color(0xFF4B5563), const Color(0xFFB4A79A))),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              dueDate,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: td(const Color(0xFF1F2937), const Color(0xFFEDE3D8)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.vaccinationStatusLabel,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: td(const Color(0xFF9CA3AF), const Color(0xFF8F8072)),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: statusBgColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          isDone
                              ? l10n.vaccinationStatusDone
                              : (overdue ? l10n.vaccinationStatusOverdue : l10n.vaccinationStatusUpcoming),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.vaccinationNotesLabel,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: td(const Color(0xFF9CA3AF), const Color(0xFF8F8072)),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Icon(
                        Icons.note_add_outlined,
                        size: 18,
                        color: td(const Color(0xFF4B5563), const Color(0xFFB4A79A)),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.vaccinationAddNoteLabel,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: td(const Color(0xFF6B7280), const Color(0xFFB4A79A)),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  flex: 3,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          ' ',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 6),
                        Builder(
                          builder: (ctx) => OutlinedButton(
                            onPressed: () {
                              onToggleDone?.call();
                              ScaffoldMessenger.of(ctx).showSnackBar(
                                SnackBar(
                                  behavior: SnackBarBehavior.floating,
                                  backgroundColor: isDone
                                      ? td(const Color(0xFF6B7280), const Color(0xFFB4A79A))
                                      : td(const Color(0xFF5DA94D), const Color(0xFF7CC26C)),
                                  content: Text(isDone
                                      ? l10n.vaccinationUnmarkedSnackbar(title)
                                      : l10n.vaccinationMarkedDoneSnackbar(title)),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              side: BorderSide(color: statusColor, width: 1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              isDone ? l10n.vaccinationUndoButton : l10n.vaccinationMarkDoneButton,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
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

class _TimelineItem extends StatelessWidget {
  final _VaccineGroup group;
  final _VaccineStatus status;
  final bool isLast;
  final ColorScheme scheme;

  const _TimelineItem({
    required this.group,
    required this.status,
    required this.isLast,
    required this.scheme,
  });

  Color get _statusColor {
    switch (status) {
      case _VaccineStatus.done:
        return scheme.primary;
      case _VaccineStatus.due:
        return scheme.error;
      case _VaccineStatus.upcoming:
        return scheme.onSurfaceVariant.withOpacity(0.4);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dotColor = _statusColor;
    final isDue = status == _VaccineStatus.due;
    final isDone = status == _VaccineStatus.done;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 32,
            child: Column(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  margin: const EdgeInsets.only(top: 14),
                  decoration: BoxDecoration(
                    color: isDue ? scheme.error : dotColor.withOpacity(isDone ? 1.0 : 0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: dotColor,
                      width: isDue ? 0 : 2,
                    ),
                    boxShadow: isDue
                        ? [
                      BoxShadow(
                        color: scheme.error.withOpacity(0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )
                    ]
                        : null,
                  ),
                  child: Icon(
                    isDone
                        ? Icons.check_rounded
                        : isDue
                        ? Icons.priority_high_rounded
                        : Icons.lock_outline_rounded,
                    size: 11,
                    color: isDone || isDue ? scheme.onPrimary : dotColor,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: scheme.outlineVariant.withOpacity(0.25),
                      margin: const EdgeInsets.symmetric(vertical: 6),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 8, bottom: isLast ? 0 : 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDue
                      ? scheme.errorContainer.withOpacity(0.1)
                      : isDone
                      ? scheme.primaryContainer.withOpacity(0.06)
                      : scheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isDue
                        ? scheme.error.withOpacity(0.25)
                        : isDone
                        ? scheme.primary.withOpacity(0.12)
                        : scheme.outlineVariant.withOpacity(0.12),
                    width: isDue ? 1.2 : 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          group.ageLabel,
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            color: isDue ? scheme.error : scheme.onSurface,
                          ),
                        ),
                        const Spacer(),
                        _StatusBadge(status: status, scheme: scheme),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: group.vaccines.map((vaccine) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: isDone
                                ? scheme.primary.withOpacity(0.05)
                                : isDue
                                ? scheme.error.withOpacity(0.05)
                                : scheme.onSurfaceVariant.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isDone
                                  ? scheme.primary.withOpacity(0.08)
                                  : isDue
                                  ? scheme.error.withOpacity(0.08)
                                  : Colors.transparent,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isDone)
                                Padding(
                                  padding: const EdgeInsets.only(right: 4),
                                  child: Icon(Icons.check_rounded, size: 11, color: scheme.primary),
                                ),
                              Text(
                                vaccine,
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: isDone
                                      ? scheme.primary
                                      : isDue
                                      ? scheme.error
                                      : scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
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

class _StatusBadge extends StatelessWidget {
  final _VaccineStatus status;
  final ColorScheme scheme;

  const _StatusBadge({required this.status, required this.scheme});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String label;
    Color baseColor;

    switch (status) {
      case _VaccineStatus.done:
        label = l10n.vaccinationStatusCompleted;
        baseColor = scheme.primary;
        break;
      case _VaccineStatus.due:
        label = l10n.vaccinationStatusDueNow;
        baseColor = scheme.error;
        break;
      case _VaccineStatus.upcoming:
        label = l10n.vaccinationStatusUpcoming;
        baseColor = scheme.onSurfaceVariant.withOpacity(0.5);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: baseColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Nunito',
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: baseColor,
        ),
      ),
    );
  }
}

class _LegendChip extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;
  final ColorScheme scheme;

  const _LegendChip({
    required this.color,
    required this.icon,
    required this.label,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: scheme.outlineVariant.withOpacity(0.12)),
      ),
      child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
      Icon(icon, size: 12, color: color),
      const SizedBox(width: 6),
      Text(
        label,
        style: TextStyle(
          fontFamily: 'Nunito',
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: scheme.onSurfaceVariant,
        ),
      ),
      ],
    ),
    );
  }
}