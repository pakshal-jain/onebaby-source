
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';

import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

class _VideoCategory {
  final String category;
  final IconData icon;
  final Color Function(ColorScheme) iconBgResolver;
  final Color Function(ColorScheme) iconColorResolver;
  final List<_VideoItem> videos;

  const _VideoCategory({
    required this.category,
    required this.icon,
    required this.iconBgResolver,
    required this.iconColorResolver,
    required this.videos,
  });
}

class _VideoItem {
  final String title;
  final String description;
  final String searchQuery;

  const _VideoItem({
    required this.title,
    required this.description,
    required this.searchQuery,
  });

  Uri get youtubeUri => Uri.parse(
      'https://www.youtube.com/results?search_query=${Uri.encodeQueryComponent(searchQuery)}');
}

List<_VideoCategory> _buildVideoCategories(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return [
  _VideoCategory(
    category: l10n.helpfulVideosCategoryBreastfeeding,
    icon: Icons.local_drink_rounded,
    iconBgResolver: (s) => s.primaryContainer.withOpacity(0.4),
    iconColorResolver: (s) => s.primary,
    videos: [
      _VideoItem(
        title: l10n.helpfulVideosGoodLatchTitle,
        description: l10n.helpfulVideosGoodLatchDescription,
        searchQuery: 'breastfeeding deep latch technique newborn',
      ),
      _VideoItem(
        title: l10n.helpfulVideosIncreaseSupplyTitle,
        description: l10n.helpfulVideosIncreaseSupplyDescription,
        searchQuery: 'how to increase breast milk supply naturally',
      ),
      _VideoItem(
        title: l10n.helpfulVideosPositionsTitle,
        description: l10n.helpfulVideosPositionsDescription,
        searchQuery: 'breastfeeding positions for newborn baby',
      ),
      _VideoItem(
        title: l10n.helpfulVideosPumpingStoringTitle,
        description: l10n.helpfulVideosPumpingStoringDescription,
        searchQuery: 'how to pump and store breast milk guide',
      ),
    ],
  ),
  _VideoCategory(
    category: l10n.helpfulVideosCategoryBabyMassage,
    icon: Icons.spa_rounded,
    iconBgResolver: (s) => s.tertiaryContainer.withOpacity(0.5),
    iconColorResolver: (s) => s.tertiary,
    videos: [
      _VideoItem(
        title: l10n.helpfulVideosIndianMassageTitle,
        description: l10n.helpfulVideosIndianMassageDescription,
        searchQuery: 'Indian baby massage oil maalish technique newborn',
      ),
      _VideoItem(
        title: l10n.helpfulVideosColicMassageTitle,
        description: l10n.helpfulVideosColicMassageDescription,
        searchQuery: 'baby massage for colic gas relief tummy',
      ),
      _VideoItem(
        title: l10n.helpfulVideosFullBodyMassageTitle,
        description: l10n.helpfulVideosFullBodyMassageDescription,
        searchQuery: 'full body baby massage routine step by step',
      ),
    ],
  ),
  _VideoCategory(
    category: l10n.helpfulVideosCategorySleepTraining,
    icon: Icons.bedtime_rounded,
    iconBgResolver: (s) => s.secondaryContainer.withOpacity(0.4),
    iconColorResolver: (s) => s.secondary,
    videos: [
      _VideoItem(
        title: l10n.helpfulVideosBedtimeRoutineTitle,
        description: l10n.helpfulVideosBedtimeRoutineDescription,
        searchQuery: 'baby bedtime routine newborn sleep training',
      ),
      _VideoItem(
        title: l10n.helpfulVideosSafeSleepTitle,
        description: l10n.helpfulVideosSafeSleepDescription,
        searchQuery: 'safe sleep guidelines SIDS prevention baby',
      ),
      _VideoItem(
        title: l10n.helpfulVideosWakeWindowsTitle,
        description: l10n.helpfulVideosWakeWindowsDescription,
        searchQuery: 'baby wake windows by age nap schedule',
      ),
      _VideoItem(
        title: l10n.helpfulVideosSleepTrainingMethodsTitle,
        description: l10n.helpfulVideosSleepTrainingMethodsDescription,
        searchQuery: 'gentle baby sleep training methods no cry',
      ),
    ],
  ),
  _VideoCategory(
    category: l10n.helpfulVideosCategorySoothingCrying,
    icon: Icons.child_care_rounded,
    iconBgResolver: (s) => s.errorContainer.withOpacity(0.3),
    iconColorResolver: (s) => s.error,
    videos: [
      _VideoItem(
        title: l10n.helpfulVideosFiveSTitle,
        description: l10n.helpfulVideosFiveSDescription,
        searchQuery: 'Harvey Karp 5 S soothing newborn crying',
      ),
      _VideoItem(
        title: l10n.helpfulVideosSwaddleTitle,
        description: l10n.helpfulVideosSwaddleDescription,
        searchQuery: 'how to swaddle a newborn baby correctly',
      ),
      _VideoItem(
        title: l10n.helpfulVideosColicTitle,
        description: l10n.helpfulVideosColicDescription,
        searchQuery: 'baby colic causes relief tips explained',
      ),
      _VideoItem(
        title: l10n.helpfulVideosBabywearingTitle,
        description: l10n.helpfulVideosBabywearingDescription,
        searchQuery: 'babywearing benefits soothe crying baby carrier',
      ),
    ],
  ),
  _VideoCategory(
    category: l10n.helpfulVideosCategoryFirstFoods,
    icon: Icons.restaurant_rounded,
    iconBgResolver: (s) => s.surfaceContainerHighest.withOpacity(0.8),
    iconColorResolver: (s) => s.onSurfaceVariant,
    videos: [
      _VideoItem(
        title: l10n.helpfulVideosStartingSolidsTitle,
        description: l10n.helpfulVideosStartingSolidsDescription,
        searchQuery: 'starting solids 6 months baby first foods',
      ),
      _VideoItem(
        title: l10n.helpfulVideosBlwTitle,
        description: l10n.helpfulVideosBlwDescription,
        searchQuery: 'baby led weaning beginners guide finger foods',
      ),
      _VideoItem(
        title: l10n.helpfulVideosIndianFirstFoodsTitle,
        description: l10n.helpfulVideosIndianFirstFoodsDescription,
        searchQuery: 'Indian first foods baby 6 months khichdi ragi',
      ),
      _VideoItem(
        title: l10n.helpfulVideosAllergensTitle,
        description: l10n.helpfulVideosAllergensDescription,
        searchQuery: 'introducing allergens to baby safely early',
      ),
    ],
  ),
  ];
}

class HelpfulVideosScreen extends StatelessWidget {
  const HelpfulVideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final videoCategories = _buildVideoCategories(context);

    return CustomAppBar(
      title: l10n.helpfulVideosScreenTitle,
      onBack: () => context.canPop() ? context.pop() : context.go('/main'),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Text(
              l10n.helpfulVideosSubtitle,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, catIndex) {
                final category = videoCategories[catIndex];
                final itemBg = category.iconBgResolver(scheme);
                final itemAccent = category.iconColorResolver(scheme);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12, top: 22),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: scheme.primary.withOpacity(.4),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(category.icon, size: 18, color: itemAccent),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            category.category,
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              color: scheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),

                    ...category.videos.map(
                          (video) => _VideoCard(
                        video: video,
                        categoryBg: itemBg,
                        scheme: scheme,
                      ),
                    ),
                  ],
                );
              },
              childCount: videoCategories.length,
            ),
          ),
        ),
      ],
    );
  }
}

class _VideoCard extends StatelessWidget {
  final _VideoItem video;
  final Color categoryBg;
  final ColorScheme scheme;

  const _VideoCard({
    required this.video,
    required this.categoryBg,
    required this.scheme,
  });

  Future<void> _openYouTube(BuildContext context) async {
    final uri = video.youtubeUri;
    final l10n = AppLocalizations.of(context);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.helpfulVideosYoutubeNotInstalled),
              backgroundColor: scheme.error,
            ),
          );
        }
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.helpfulVideosUnableToConnect),
            backgroundColor: scheme.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(
                color:  scheme.primary.withOpacity(.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: scheme.surface.withOpacity(0.92),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: scheme.error,
                    size: 22,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: scheme.onSurface,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 12),

                  GestureDetector(
                    onTap: () => _openYouTube(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: scheme.errorContainer.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: scheme.error.withOpacity(0.2),
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.smart_display_rounded,
                            color: scheme.error,
                            size: 15,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            AppLocalizations.of(context).helpfulVideosWatchOnYoutube,
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 11,

                              fontWeight: FontWeight.w800,
                              color: scheme.error,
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
      ),
    );
  }
}