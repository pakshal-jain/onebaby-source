
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../shared/widgets/custome_app_bar.dart';

final selectedCategoryProvider = StateProvider<String>((ref) => 'All');
final tipsSearchProvider = StateProvider<String>((ref) => '');

class HelpTipsScreen extends ConsumerWidget {
  const HelpTipsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final selectedCategory = ref.watch(selectedCategoryProvider);
    final query = ref.watch(tipsSearchProvider).trim().toLowerCase();
    bool matches(_TipCardData c) {
      if (query.isEmpty) return true;
      return c.title.toLowerCase().contains(query) ||
          c.subtitle.toLowerCase().contains(query) ||
          c.tag.toLowerCase().contains(query) ||
          c.points.any((p) => p.toLowerCase().contains(query));
    }
    final all = _getAllCards(context, scheme);
    final popularCards = all
        .where((c) =>
            (selectedCategory == 'All' || c.tag == selectedCategory) &&
            matches(c))
        .toList();
    final sleepCards = all
        .where((c) =>
            c.tag == 'Sleep' &&
            (selectedCategory == 'All' || selectedCategory == 'Sleep') &&
            matches(c))
        .toList();

    final l10n = AppLocalizations.of(context);

    return CustomAppBar(
      title: l10n.helpTipsAppBarTitle,
      subtitle: l10n.helpTipsAppBarSubtitle,
      imageAsset: 'assets/images/helptipspageassets.png',
      onBack: () => Navigator.maybePop(context),

      searchWidget: TextField(
        onChanged: (v) => ref.read(tipsSearchProvider.notifier).state = v,
        decoration: InputDecoration(
          hintText: l10n.helpTipsSearchHint,
          hintStyle: TextStyle(
            color: scheme.onSurfaceVariant.withOpacity(0.7),
            fontSize: 15,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: scheme.onSurfaceVariant,
            size: 22,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),

      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _CategoryChip(
                    'All',
                    l10n.helpTipsCategoryAll,
                    Icons.star_rounded,
                    selectedCategory == 'All',
                    const Color(0xFFF58A3A),
                        () => ref.read(selectedCategoryProvider.notifier).state = 'All',
                    scheme,
                  ),
                  _CategoryChip(
                    'Feeding',
                    l10n.helpTipsCategoryFeeding,
                    Icons.local_drink_rounded,
                    selectedCategory == 'Feeding',
                    const Color(0xFFE58A43),
                        () => ref.read(selectedCategoryProvider.notifier).state = 'Feeding',
                    scheme,
                  ),
                  _CategoryChip(
                    'Sleep',
                    l10n.helpTipsCategorySleep,
                    Icons.bedtime_rounded,
                    selectedCategory == 'Sleep',
                    td(const Color(0xFF7D5CE6), const Color(0xFFA893F0)),
                        () => ref.read(selectedCategoryProvider.notifier).state = 'Sleep',
                    scheme,
                  ),
                  _CategoryChip(
                    'Crying',
                    l10n.helpTipsCategoryCrying,
                    Icons.child_care_rounded,
                    selectedCategory == 'Crying',
                    const Color(0xFFF56C63),
                        () => ref.read(selectedCategoryProvider.notifier).state = 'Crying',
                    scheme,
                  ),
                  _CategoryChip(
                    'Growth',
                    l10n.helpTipsCategoryGrowth,
                    Icons.eco_rounded,
                    selectedCategory == 'Growth',
                    td(const Color(0xFF6AA35D), const Color(0xFF8FC783)),
                        () => ref.read(selectedCategoryProvider.notifier).state = 'Growth',
                    scheme,
                  ),
                  _CategoryChip(
                    'Care',
                    l10n.helpTipsCategoryCare,
                    Icons.favorite_rounded,
                    selectedCategory == 'Care',
                    const Color(0xFFF58A3A),
                        () => ref.read(selectedCategoryProvider.notifier).state = 'Care',
                    scheme,
                  ),
                ],
              ),
            ),
          ),
        ),

        if (popularCards.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: l10n.helpTipsMostPopularSectionTitle,
              viewAllLabel: l10n.helpTipsViewAllLink,
              icon: Icons.star_rounded,
              iconColor: scheme.primary,
              scheme: scheme,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) => _TipCard(data: popularCards[index], scheme: scheme),
                childCount: popularCards.length,
              ),
            ),
          ),
        ],

        if (sleepCards.isNotEmpty) ...[
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: l10n.helpTipsSleepEssentialsSectionTitle,
              viewAllLabel: l10n.helpTipsViewAllLink,
              icon: Icons.bedtime_rounded,
              iconColor: scheme.secondary,
              scheme: scheme,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) => _TipCard(data: sleepCards[index], scheme: scheme),
                childCount: sleepCards.length,
              ),
            ),
          ),
        ],
      ],
    );

  }

  static Map<String, ({Color bg, Color accent})> get _tagColors => {
    'Feeding': (bg: td(const Color(0xFFFFE5D0), const Color(0xFF452F1E)), accent: const Color(0xFFE58A43)),
    'Sleep':   (bg: td(const Color(0xFFEAE1FF), const Color(0xFF332C4E)), accent: td(const Color(0xFF7D5CE6), const Color(0xFFA893F0))),
    'Growth':  (bg: td(const Color(0xFFE4F5E5), const Color(0xFF233123)), accent: td(const Color(0xFF6AA35D), const Color(0xFF8FC783))),
    'Crying':  (bg: td(const Color(0xFFFCE9E6), const Color(0xFF432A26)), accent: const Color(0xFFF56C63)),
  };

  ({Color bg, Color accent}) _tagStyle(String tag) =>
      _tagColors[tag] ?? (bg: td(const Color(0xFFEEE6DE), const Color(0xFF3E332A)), accent: const Color(0xFFF58A3A));

  List<_TipCardData> _getAllCards(BuildContext context, ColorScheme scheme) {
    final l10n = AppLocalizations.of(context);

    _TipCardData mk(IconData icon, String tag, String title, String subtitle,
        {String? asset, List<String> points = const []}) {
      final s = _tagStyle(tag);
      return _TipCardData(
        icon: icon,
        asset: asset,
        iconBg: s.bg,
        accentColor: s.accent,
        tag: tag,
        title: title,
        subtitle: subtitle,
        points: points,
      );
    }

    const d = 'assets/images/designer';
    return [
      mk(Icons.local_drink_rounded, 'Feeding', l10n.helpTipsCard1Title,
          l10n.helpTipsCard1Subtitle,
          asset: '$d/Final2_10-tips__baby-bottle-svgrepo-com.svg',
          points: [
            l10n.helpTipsCard1Point1,
            l10n.helpTipsCard1Point2,
            l10n.helpTipsCard1Point3,
            l10n.helpTipsCard1Point4,
            l10n.helpTipsCard1Point5,
            l10n.helpTipsCard1Point6,
            l10n.helpTipsCard1Point7,
          ]),
      mk(Icons.egg_rounded, 'Feeding', l10n.helpTipsCard2Title,
          l10n.helpTipsCard2Subtitle,
          asset: '$d/Final2_10-tips__skin-allergy.png',
          points: [
            l10n.helpTipsCard2Point1,
            l10n.helpTipsCard2Point2,
            l10n.helpTipsCard2Point3,
            l10n.helpTipsCard2Point4,
            l10n.helpTipsCard2Point5,
            l10n.helpTipsCard2Point6,
            l10n.helpTipsCard2Point7,
          ]),
      mk(Icons.face_rounded, 'Feeding', l10n.helpTipsCard3Title,
          l10n.helpTipsCard3Subtitle,
          asset: '$d/Final2_10-tips__breastfeeding.png',
          points: [
            l10n.helpTipsCard3Point1,
            l10n.helpTipsCard3Point2,
            l10n.helpTipsCard3Point3,
            l10n.helpTipsCard3Point4,
            l10n.helpTipsCard3Point5,
            l10n.helpTipsCard3Point6,
            l10n.helpTipsCard3Point7,
          ]),
      mk(Icons.biotech_rounded, 'Feeding', l10n.helpTipsCard4Title,
          l10n.helpTipsCard4Subtitle,
          asset: '$d/Final2_10-tips__formula.png',
          points: [
            l10n.helpTipsCard4Point1,
            l10n.helpTipsCard4Point2,
            l10n.helpTipsCard4Point3,
            l10n.helpTipsCard4Point4,
            l10n.helpTipsCard4Point5,
            l10n.helpTipsCard4Point6,
            l10n.helpTipsCard4Point7,
          ]),
      mk(Icons.bedtime_rounded, 'Sleep', l10n.helpTipsCard5Title,
          l10n.helpTipsCard5Subtitle,
          asset: '$d/Final2_10-tips__sweet-dream.png',
          points: [
            l10n.helpTipsCard5Point1,
            l10n.helpTipsCard5Point2,
            l10n.helpTipsCard5Point3,
            l10n.helpTipsCard5Point4,
            l10n.helpTipsCard5Point5,
            l10n.helpTipsCard5Point6,
            l10n.helpTipsCard5Point7,
          ]),
      mk(Icons.child_care_rounded, 'Crying', l10n.helpTipsCard6Title,
          l10n.helpTipsCard6Subtitle,
          asset: '$d/Final2_10-tips__cry.png',
          points: [
            l10n.helpTipsCard6Point1,
            l10n.helpTipsCard6Point2,
            l10n.helpTipsCard6Point3,
            l10n.helpTipsCard6Point4,
            l10n.helpTipsCard6Point5,
            l10n.helpTipsCard6Point6,
            l10n.helpTipsCard6Point7,
          ]),
      mk(Icons.spa_rounded, 'Growth', l10n.helpTipsCard7Title,
          l10n.helpTipsCard7Subtitle,
          asset: '$d/Final2_10-tips__height-svgrepo-com.svg',
          points: [
            l10n.helpTipsCard7Point1,
            l10n.helpTipsCard7Point2,
            l10n.helpTipsCard7Point3,
            l10n.helpTipsCard7Point4,
            l10n.helpTipsCard7Point5,
            l10n.helpTipsCard7Point6,
            l10n.helpTipsCard7Point7,
          ]),
      mk(Icons.mood_rounded, 'Growth', l10n.helpTipsCard8Title,
          l10n.helpTipsCard8Subtitle,
          points: [
            l10n.helpTipsCard8Point1,
            l10n.helpTipsCard8Point2,
            l10n.helpTipsCard8Point3,
            l10n.helpTipsCard8Point4,
            l10n.helpTipsCard8Point5,
            l10n.helpTipsCard8Point6,
          ]),
      mk(Icons.bathtub_rounded, 'Care', l10n.helpTipsCard9Title,
          l10n.helpTipsCard9Subtitle,
          points: [
            l10n.helpTipsCard9Point1,
            l10n.helpTipsCard9Point2,
            l10n.helpTipsCard9Point3,
            l10n.helpTipsCard9Point4,
            l10n.helpTipsCard9Point5,
            l10n.helpTipsCard9Point6,
          ]),
      mk(Icons.baby_changing_station_rounded, 'Care', l10n.helpTipsCard10Title,
          l10n.helpTipsCard10Subtitle,
          points: [
            l10n.helpTipsCard10Point1,
            l10n.helpTipsCard10Point2,
            l10n.helpTipsCard10Point3,
            l10n.helpTipsCard10Point4,
            l10n.helpTipsCard10Point5,
            l10n.helpTipsCard10Point6,
          ]),
      mk(Icons.sports_gymnastics_rounded, 'Growth', l10n.helpTipsCard11Title,
          l10n.helpTipsCard11Subtitle,
          points: [
            l10n.helpTipsCard11Point1,
            l10n.helpTipsCard11Point2,
            l10n.helpTipsCard11Point3,
            l10n.helpTipsCard11Point4,
            l10n.helpTipsCard11Point5,
            l10n.helpTipsCard11Point6,
          ]),
      mk(Icons.medical_services_rounded, 'Care', l10n.helpTipsCard12Title,
          l10n.helpTipsCard12Subtitle,
          points: [
            l10n.helpTipsCard12Point1,
            l10n.helpTipsCard12Point2,
            l10n.helpTipsCard12Point3,
            l10n.helpTipsCard12Point4,
            l10n.helpTipsCard12Point5,
            l10n.helpTipsCard12Point6,
            l10n.helpTipsCard12Point7,
          ]),
      mk(Icons.bedtime_rounded, 'Sleep', l10n.helpTipsCard13Title,
          l10n.helpTipsCard13Subtitle,
          points: [
            l10n.helpTipsCard13Point1,
            l10n.helpTipsCard13Point2,
            l10n.helpTipsCard13Point3,
            l10n.helpTipsCard13Point4,
            l10n.helpTipsCard13Point5,
            l10n.helpTipsCard13Point6,
          ]),
      mk(Icons.nightlight_round, 'Sleep', l10n.helpTipsCard14Title,
          l10n.helpTipsCard14Subtitle,
          points: [
            l10n.helpTipsCard14Point1,
            l10n.helpTipsCard14Point2,
            l10n.helpTipsCard14Point3,
            l10n.helpTipsCard14Point4,
            l10n.helpTipsCard14Point5,
            l10n.helpTipsCard14Point6,
          ]),
      mk(Icons.volume_up_rounded, 'Crying', l10n.helpTipsCard15Title,
          l10n.helpTipsCard15Subtitle,
          points: [
            l10n.helpTipsCard15Point1,
            l10n.helpTipsCard15Point2,
            l10n.helpTipsCard15Point3,
            l10n.helpTipsCard15Point4,
            l10n.helpTipsCard15Point5,
            l10n.helpTipsCard15Point6,
          ]),
      mk(Icons.thermostat_rounded, 'Care', l10n.helpTipsCard16Title,
          l10n.helpTipsCard16Subtitle,
          points: [
            l10n.helpTipsCard16Point1,
            l10n.helpTipsCard16Point2,
            l10n.helpTipsCard16Point3,
            l10n.helpTipsCard16Point4,
            l10n.helpTipsCard16Point5,
            l10n.helpTipsCard16Point6,
          ]),
      mk(Icons.shield_rounded, 'Care', l10n.helpTipsCard17Title,
          l10n.helpTipsCard17Subtitle,
          points: [
            l10n.helpTipsCard17Point1,
            l10n.helpTipsCard17Point2,
            l10n.helpTipsCard17Point3,
            l10n.helpTipsCard17Point4,
            l10n.helpTipsCard17Point5,
            l10n.helpTipsCard17Point6,
          ]),
      mk(Icons.vaccines_rounded, 'Care', l10n.helpTipsCard18Title,
          l10n.helpTipsCard18Subtitle,
          points: [
            l10n.helpTipsCard18Point1,
            l10n.helpTipsCard18Point2,
            l10n.helpTipsCard18Point3,
            l10n.helpTipsCard18Point4,
            l10n.helpTipsCard18Point5,
            l10n.helpTipsCard18Point6,
          ]),
    ];
  }
  Color _generateRandomDarkBg() {
    final double hue = Random().nextDouble() * 360;
    return HSLColor.fromAHSL(1.0, hue, 0.50, 0.50).toColor();
  }

  Color _generateMatchingAccent(Color darkColor) {
    final hsl = HSLColor.fromColor(darkColor);
    return hsl.withSaturation(0.90).withLightness(0.70).toColor();
  }

}

class _CategoryChip extends StatelessWidget {
  final String label;
  final String displayLabel;
  final IconData icon;
  final bool isSelected;
  final Color activeColor;
  final VoidCallback onTap;
  final ColorScheme scheme;

  const _CategoryChip(
      this.label,
      this.displayLabel,
      this.icon,
      this.isSelected,
      this.activeColor,
      this.onTap,
      this.scheme,
      );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : scheme.onSecondary,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? scheme.onPrimary : scheme.onSurfaceVariant,
            ),
            const SizedBox(width: 6),
            Text(
              displayLabel,
              style: TextStyle(
                color: isSelected ? scheme.onPrimary : scheme.onSurface,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String viewAllLabel;
  final IconData icon;
  final Color iconColor;
  final ColorScheme scheme;

  const _SectionHeader({
    required this.title,
    required this.viewAllLabel,
    required this.icon,
    required this.iconColor,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 22),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurface,
                ),
              ),
            ],
          ),
          Text(
            viewAllLabel,
            style: TextStyle(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  final _TipCardData data;
  final ColorScheme scheme;

  const _TipCard({required this.data, required this.scheme});

  String _tagLabel(BuildContext context, String tag) {
    final l10n = AppLocalizations.of(context);
    switch (tag) {
      case 'Feeding':
        return l10n.helpTipsCategoryFeeding;
      case 'Sleep':
        return l10n.helpTipsCategorySleep;
      case 'Crying':
        return l10n.helpTipsCategoryCrying;
      case 'Growth':
        return l10n.helpTipsCategoryGrowth;
      case 'Care':
        return l10n.helpTipsCategoryCare;
      default:
        return tag;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (_) => DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.65,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          builder: (context, scrollController) => Container(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            decoration: BoxDecoration(
              color: td(const Color(0xFFFFFFFF), const Color(0xFF2A211B)),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: ListView(
              controller: scrollController,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2D8CE),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: data.iconBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _tagLabel(context, data.tag),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: data.accentColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  data.title,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: td(const Color(0xFF2E1B12), const Color(0xFFF2E9DF)),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data.subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: td(const Color(0xFF6F7175), const Color(0xFFB4A79A)),
                  ),
                ),
                const SizedBox(height: 18),
                ...data.points.map((p) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Icon(Icons.circle,
                                size: 7, color: data.accentColor),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              p,
                              style: TextStyle(
                                fontSize: 14.5,
                                height: 1.5,
                                color: td(const Color(0xFF4A443E), const Color(0xFFEDE3D8)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context).helpTipsGeneralGuidanceDisclaimer,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: td(const Color(0xFF6F7175), const Color(0xFFB4A79A)).withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: data.iconBg.withOpacity(.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: data.asset != null
                ? (data.asset!.endsWith('.svg')
                    ? SvgPicture.asset(
                        data.asset!,
                        colorFilter: data.asset!.contains('svgrepo')
                            ? null
                            : ColorFilter.mode(data.accentColor, BlendMode.srcIn),
                      )
                    : Image.asset(
                        data.asset!,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) =>
                            Icon(data.icon, size: 28, color: data.accentColor),
                      ))
                : Icon(data.icon, size: 28, color: data.accentColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: data.iconBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _tagLabel(context, data.tag),
                    style: TextStyle(
                      color: data.accentColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  data.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.subtitle,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: scheme.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: scheme.onSurfaceVariant.withOpacity(0.6),
            size: 24,
          ),
        ],
      ),
    ),
    );
  }
}

class _TipCardData {
  final IconData icon;
  final String? asset;
  final Color iconBg;
  final Color accentColor;
  final String tag;
  final String title;
  final String subtitle;
  final List<String> points;

  _TipCardData({
    required this.icon,
    this.asset,
    required this.iconBg,
    required this.accentColor,
    required this.tag,
    required this.title,
    required this.subtitle,
    this.points = const [],
  });
}