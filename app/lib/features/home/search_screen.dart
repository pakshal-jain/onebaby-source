import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';

class _SearchItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String route;
  final List<String> keywords;

  const _SearchItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.route,
    required this.keywords,
  });

  bool matches(String query) {
    if (query.isEmpty) return false;
    final q = query.toLowerCase();
    return title.toLowerCase().contains(q) ||
        subtitle.toLowerCase().contains(q) ||
        keywords.any((k) => k.toLowerCase().contains(q));
  }
}

List<_SearchItem> _searchIndex(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return [
    _SearchItem(
      title: l10n.searchItemCryAnalyzerTitle,
      subtitle: l10n.searchItemCryAnalyzerSubtitle,
      icon: Icons.graphic_eq_rounded,
      iconBg: const Color(0xFFF3E0DA),
      iconColor: AppColors.primary,
      route: '/cry',
      keywords: ['analyze', 'sound', 'noise', 'wail', 'crying', 'microphone'],
    ),
    _SearchItem(
      title: l10n.searchItemSleepTrackerTitle,
      subtitle: l10n.searchItemSleepTrackerSubtitle,
      icon: Icons.bedtime_rounded,
      iconBg: const Color(0xFFDDE4F5),
      iconColor: const Color(0xFF6B7FD4),
      route: '/sleep-tracker',
      keywords: ['nap', 'rest', 'log sleep', 'wake', 'night'],
    ),
    _SearchItem(
      title: l10n.searchItemSleepAnalysisTitle,
      subtitle: l10n.searchItemSleepAnalysisSubtitle,
      icon: Icons.bar_chart_rounded,
      iconBg: const Color(0xFFD8E8F5),
      iconColor: const Color(0xFF5B8FD4),
      route: '/sleep-analysis',
      keywords: ['chart', 'insight', 'trend', 'report'],
    ),
    _SearchItem(
      title: l10n.searchItemSleepPredictionTitle,
      subtitle: l10n.searchItemSleepPredictionSubtitle,
      icon: Icons.auto_awesome_rounded,
      iconBg: const Color(0xFFE8E0F5),
      iconColor: const Color(0xFF8B6BD4),
      route: '/sleep',
      keywords: ['predict', 'ai', 'window', 'next nap'],
    ),
    _SearchItem(
      title: l10n.searchItemFeedTrackerTitle,
      subtitle: l10n.searchItemFeedTrackerSubtitle,
      icon: Icons.local_drink_rounded,
      iconBg: const Color(0xFFD8F0E4),
      iconColor: AppColors.success,
      route: '/tracker',
      keywords: ['bottle', 'solid', 'formula', 'milk', 'feeding', 'food'],
    ),
    _SearchItem(
      title: l10n.searchItemBreastfeedingTitle,
      subtitle: l10n.searchItemBreastfeedingSubtitle,
      icon: Icons.favorite_rounded,
      iconBg: const Color(0xFFF5D8E0),
      iconColor: const Color(0xFFD46B7F),
      route: '/breastfeeding',
      keywords: ['breast', 'nursing', 'latch', 'nurse'],
    ),
    _SearchItem(
      title: l10n.searchItemWaterTrackerTitle,
      subtitle: l10n.searchItemWaterTrackerSubtitle,
      icon: Icons.water_drop_rounded,
      iconBg: const Color(0xFFD8EEF5),
      iconColor: const Color(0xFF5BAFD4),
      route: '/water',
      keywords: ['hydration', 'drink', 'intake', 'liquid'],
    ),
    _SearchItem(
      title: l10n.searchItemVaccinationTitle,
      subtitle: l10n.searchItemVaccinationSubtitle,
      icon: Icons.vaccines_rounded,
      iconBg: const Color(0xFFE0F5D8),
      iconColor: const Color(0xFF6BD47F),
      route: '/vaccination',
      keywords: ['vaccine', 'immunize', 'shot', 'jab', 'schedule'],
    ),
    _SearchItem(
      title: l10n.searchItemDietChartTitle,
      subtitle: l10n.searchItemDietChartSubtitle,
      icon: Icons.restaurant_menu_rounded,
      iconBg: const Color(0xFFF5EED8),
      iconColor: AppColors.warn,
      route: '/diet',
      keywords: ['food', 'nutrition', 'introduce', 'solids', 'weaning'],
    ),
    _SearchItem(
      title: l10n.searchItemMemoriesTitle,
      subtitle: l10n.searchItemMemoriesSubtitle,
      icon: Icons.photo_album_rounded,
      iconBg: const Color(0xFFF5D8EE),
      iconColor: const Color(0xFFD46BAF),
      route: '/memories',
      keywords: ['photo', 'milestone', 'album', 'gallery', 'moment'],
    ),
    _SearchItem(
      title: l10n.searchItemSoundsTitle,
      subtitle: l10n.searchItemSoundsSubtitle,
      icon: Icons.music_note_rounded,
      iconBg: const Color(0xFFF0E4F5),
      iconColor: const Color(0xFFAA6BD4),
      route: '/sounds',
      keywords: ['music', 'white noise', 'lullaby', 'calm', 'soothe'],
    ),
    _SearchItem(
      title: l10n.searchItemTipsHelpTitle,
      subtitle: l10n.searchItemTipsHelpSubtitle,
      icon: Icons.lightbulb_outline_rounded,
      iconBg: const Color(0xFFFFF5D8),
      iconColor: AppColors.warn,
      route: '/tips',
      keywords: ['advice', 'parenting', 'guide', 'help', 'information'],
    ),
    _SearchItem(
      title: l10n.searchItemMythBustersTitle,
      subtitle: l10n.searchItemMythBustersSubtitle,
      icon: Icons.fact_check_rounded,
      iconBg: const Color(0xFFD8F5EE),
      iconColor: const Color(0xFF6BD4AF),
      route: '/myths',
      keywords: ['myth', 'fact', 'true', 'false', 'misconception'],
    ),
    _SearchItem(
      title: l10n.searchItemHelpfulVideosTitle,
      subtitle: l10n.searchItemHelpfulVideosSubtitle,
      icon: Icons.play_circle_outline_rounded,
      iconBg: const Color(0xFFF5D8D8),
      iconColor: AppColors.danger,
      route: '/videos',
      keywords: ['video', 'watch', 'tutorial', 'how to'],
    ),
    _SearchItem(
      title: l10n.searchItemReassuranceTitle,
      subtitle: l10n.searchItemReassuranceSubtitle,
      icon: Icons.self_improvement_rounded,
      iconBg: const Color(0xFFD8F0E8),
      iconColor: AppColors.success,
      route: '/reassurance',
      keywords: ['anxiety', 'worry', 'stress', 'reassure', 'calm'],
    ),
    _SearchItem(
      title: l10n.searchItemCommunityTitle,
      subtitle: l10n.searchItemCommunitySubtitle,
      icon: Icons.people_rounded,
      iconBg: const Color(0xFFE8F0F5),
      iconColor: AppColors.info,
      route: '/community',
      keywords: ['forum', 'parents', 'chat', 'social', 'share'],
    ),
    _SearchItem(
      title: l10n.searchItemRemindersTitle,
      subtitle: l10n.searchItemRemindersSubtitle,
      icon: Icons.alarm_rounded,
      iconBg: const Color(0xFFFFF3D8),
      iconColor: AppColors.warn,
      route: '/reminders',
      keywords: ['alert', 'notification', 'medicine', 'alarm', 'schedule'],
    ),
    _SearchItem(
      title: l10n.searchItemHealthRecordsTitle,
      subtitle: l10n.searchItemHealthRecordsSubtitle,
      icon: Icons.health_and_safety_outlined,
      iconBg: const Color(0xFFDDF1F4),
      iconColor: const Color(0xFF37B5C7),
      route: '/ehr',
      keywords: ['health', 'ehr', 'record', 'medical', 'chart', 'doctor', 'prescription'],
    ),
    _SearchItem(
      title: l10n.searchItemMilestonesTitle,
      subtitle: l10n.searchItemMilestonesSubtitle,
      icon: Icons.emoji_events_outlined,
      iconBg: const Color(0xFFFFF2E5),
      iconColor: const Color(0xFFF28A3A),
      route: '/milestones',
      keywords: ['milestone', 'growth', 'development', 'first', 'crawl', 'smile', 'sit', 'walk'],
    ),
    _SearchItem(
      title: l10n.searchItemProfileTitle,
      subtitle: l10n.searchItemProfileSubtitle,
      icon: Icons.person_rounded,
      iconBg: const Color(0xFFE8F5EE),
      iconColor: AppColors.success,
      route: '/profile',
      keywords: ['account', 'settings', 'name', 'photo'],
    ),
    _SearchItem(
      title: l10n.searchItemNotificationsTitle,
      subtitle: l10n.searchItemNotificationsSubtitle,
      icon: Icons.notifications_outlined,
      iconBg: const Color(0xFFF5EEE8),
      iconColor: AppColors.primary,
      route: '/notifications',
      keywords: ['alerts', 'messages', 'inbox'],
    ),
  ];
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  String _query = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  List<_SearchItem> _results(BuildContext context) {
    if (_query.trim().isEmpty) return [];
    return _searchIndex(context).where((item) => item.matches(_query)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _results(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: td(AppColors.bgLight, const Color(0xFF1C1613)),
      appBar: AppBar(
        backgroundColor: td(AppColors.bgLight, const Color(0xFF1C1613)),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: td(AppColors.textLight, const Color(0xFFF2E9DF)), size: 20),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            }
          },
        ),
        title: Container(
          height: 44,
          padding: EdgeInsets.only(right: 15),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            onChanged: (v) => setState(() => _query = v),
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: td(AppColors.textLight, const Color(0xFFF2E9DF)),
            ),
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              hintText: l10n.searchScreenHint,
              hintStyle: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 14,
                color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)),
              ),
              prefixIcon: Icon(Icons.search_rounded,
                  color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)), size: 20),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: Icon(Icons.close_rounded,
                          color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)), size: 18),
                      onPressed: () {
                        _controller.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        titleSpacing: 0,
      ),
      body: _query.trim().isEmpty
          ? _EmptyQueryState(
              onSuggestionTap: (s) {
                _controller.text = s;
                setState(() => _query = s);
              },
            )
          : results.isEmpty
              ? _NoResultsState(query: _query)
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  itemCount: results.length,
                  separatorBuilder: (_, __) => Divider(
                    color: td(AppColors.borderLight, const Color(0xFF3E332A)),
                    height: 1,
                    indent: 66,
                  ),
                  itemBuilder: (context, i) {
                    final item = results[i];
                    return _ResultTile(
                      item: item,
                      query: _query,
                      onTap: () => context.push(item.route),
                    );
                  },
                ),
    );
  }
}

class _ResultTile extends StatelessWidget {
  final _SearchItem item;
  final String query;
  final VoidCallback onTap;

  const _ResultTile({
    required this.item,
    required this.query,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: item.iconBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(item.icon, color: item.iconColor, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HighlightedText(
                    text: item.title,
                    query: query,
                    baseStyle: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: td(AppColors.textLight, const Color(0xFFF2E9DF)),
                    ),
                    highlightStyle: const TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right_rounded,
                color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)), size: 20),
          ],
        ),
      ),
    );
  }
}

class _HighlightedText extends StatelessWidget {
  final String text;
  final String query;
  final TextStyle baseStyle;
  final TextStyle highlightStyle;

  const _HighlightedText({
    required this.text,
    required this.query,
    required this.baseStyle,
    required this.highlightStyle,
  });

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty) return Text(text, style: baseStyle);

    final lower = text.toLowerCase();
    final q = query.toLowerCase();
    final idx = lower.indexOf(q);
    if (idx == -1) return Text(text, style: baseStyle);

    return RichText(
      text: TextSpan(
        children: [
          if (idx > 0)
            TextSpan(text: text.substring(0, idx), style: baseStyle),
          TextSpan(
              text: text.substring(idx, idx + query.length),
              style: highlightStyle),
          if (idx + query.length < text.length)
            TextSpan(text: text.substring(idx + query.length), style: baseStyle),
        ],
      ),
    );
  }
}

class _EmptyQueryState extends StatelessWidget {
  final ValueChanged<String>? onSuggestionTap;
  const _EmptyQueryState({this.onSuggestionTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.search_rounded,
                  color: AppColors.primary, size: 40),
            ),
            const SizedBox(height: 20),
            Text(
              AppLocalizations.of(context).searchEmptyStateTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: td(AppColors.textLight, const Color(0xFFF2E9DF)),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context).searchEmptyStateSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 28),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: <String>[
                AppLocalizations.of(context).searchSuggestionSleep,
                AppLocalizations.of(context).searchSuggestionFeed,
                AppLocalizations.of(context).searchSuggestionCry,
                AppLocalizations.of(context).searchSuggestionVaccine,
                AppLocalizations.of(context).searchSuggestionSounds,
                AppLocalizations.of(context).searchSuggestionTips,
              ]
                  .map((s) => _SuggestionChip(
                        label: s,
                        onTap: () => onSuggestionTap?.call(s),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _SuggestionChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: AppColors.primary.withOpacity(0.2), width: 1),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Nunito',
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

class _NoResultsState extends StatelessWidget {
  final String query;
  const _NoResultsState({required this.query});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.search_off_rounded,
                  color: AppColors.primary, size: 36),
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context).searchNoResultsForQuery(query),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: td(AppColors.textLight, const Color(0xFFF2E9DF)),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context).searchNoResultsHint,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)),
              ),
            ),
            const SizedBox(height: 24),
            TextButton.icon(
              onPressed: () => context.push('/tools'),
              icon: const Icon(Icons.apps_rounded,
                  color: AppColors.primary, size: 18),
              label: Text(
                AppLocalizations.of(context).searchBrowseAllToolsButton,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
