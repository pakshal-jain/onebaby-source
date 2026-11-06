import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:onebaby/features/sleep/sleep_analysis_screen.dart';

import '../../core/theme/designer_tokens.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

class _Tool {
  final String title;
  final String description;
  final IconData icon;
  final Color Function(ColorScheme) iconBgResolver;
  final Color Function(ColorScheme) iconColorResolver;
  final String route;

  const _Tool({
    required this.title,
    required this.description,
    required this.icon,
    required this.iconBgResolver,
    required this.iconColorResolver,
    required this.route,
  });
}

List<_Tool> _buildAllTools(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return [
    _Tool(
      title: l10n.toolCryAnalyzerTitle,
      description: l10n.toolCryAnalyzerDescription,
      icon: Icons.graphic_eq_rounded,
      iconBgResolver: (s) => td(const Color(0xFFFFE5D0), const Color(0xFF452F1E)),
      iconColorResolver: (s) => const Color(0xFFFF6A00),
      route: '/cry',
    ),
    _Tool(
      title: l10n.toolSleepPredictionTitle,
      description: l10n.toolSleepPredictionDescription,
      icon: Icons.bedtime_rounded,
      iconBgResolver: (s) => td(const Color(0xFFEAE1FF), const Color(0xFF332C4E)),
      iconColorResolver: (s) => const Color(0xFF7C5CFF),
      route: '/sleep',
    ),
    _Tool(
      title: l10n.toolTrackerTitle,
      description: l10n.toolTrackerDescription,
      icon: Icons.show_chart_rounded,
      iconBgResolver: (s) => td(const Color(0xFFE4F5E5), const Color(0xFF233123)),
      iconColorResolver: (s) => const Color(0xFF57B65C),
      route: '/tracker',
    ),
    _Tool(
      title: l10n.toolVaccinationTitle,
      description: l10n.toolVaccinationDescription,
      icon: Icons.vaccines_outlined,
      iconBgResolver: (s) => td(const Color(0xFFD7E3F6), const Color(0xFF273449)),
      iconColorResolver: (s) => const Color(0xFF2D9CFF),
      route: '/vaccination',
    ),
    _Tool(
      title: l10n.toolDietChartTitle,
      description: l10n.toolDietChartDescription,
      icon: Icons.restaurant_rounded,
      iconBgResolver: (s) => td(const Color(0xFFFFE5D0), const Color(0xFF452F1E)),
      iconColorResolver: (s) => const Color(0xFFFF8C3A),
      route: '/diet',
    ),
    _Tool(
      title: l10n.toolUsefulTipsTitle,
      description: l10n.toolUsefulTipsDescription,
      icon: Icons.lightbulb_outline_rounded,
      iconBgResolver: (s) => const Color(0xFFFFF5D8),
      iconColorResolver: (s) => const Color(0xFFF6B21A),
      route: '/tips',
    ),
    _Tool(
      title: l10n.toolMythbustersTitle,
      description: l10n.toolMythbustersDescription,
      icon: Icons.psychology_outlined,
      iconBgResolver: (s) => td(const Color(0xFFFCE9E6), const Color(0xFF432A26)),
      iconColorResolver: (s) => const Color(0xFFFF5D73),
      route: '/myths',
    ),
    _Tool(
      title: l10n.toolHealthRecordsTitle,
      description: l10n.toolHealthRecordsDescription,
      icon: Icons.health_and_safety_outlined,
      iconBgResolver: (s) => const Color(0xFFDDF1F4),
      iconColorResolver: (s) => const Color(0xFF37B5C7),
      route: '/ehr',
    ),
    _Tool(
      title: l10n.toolRemindersTitle,
      description: l10n.toolRemindersDescription,
      icon: Icons.notifications_active_rounded,
      iconBgResolver: (s) => td(const Color(0xFFEAE1FF), const Color(0xFF332C4E)),
      iconColorResolver: (s) => const Color(0xFF7A5BFF),
      route: '/reminders',
    ),
    _Tool(
      title: l10n.toolSoundsTitle,
      description: l10n.toolSoundsDescription,
      icon: Icons.music_note_rounded,
      iconBgResolver: (s) => const Color(0xFFF0E4F5),
      iconColorResolver: (s) => const Color(0xFF9B59B6),
      route: '/sounds',
    ),
    _Tool(
      title: l10n.toolCommunityChatTitle,
      description: l10n.toolCommunityChatDescription,
      icon: Icons.forum_outlined,
      iconBgResolver: (s) => td(const Color(0xFFE4F5E5), const Color(0xFF233123)),
      iconColorResolver: (s) => const Color(0xFF63B95E),
      route: '/community',
    ),
    _Tool(
      title: l10n.toolMemoriesTitle,
      description: l10n.toolMemoriesDescription,
      icon: Icons.photo_library_outlined,
      iconBgResolver: (s) => td(const Color(0xFFFCE9E6), const Color(0xFF432A26)),
      iconColorResolver: (s) => const Color(0xFFFF6A95),
      route: '/memories',
    ),
    _Tool(
      title: l10n.toolMilestonesTitle,
      description: l10n.toolMilestonesDescription,
      icon: Icons.emoji_events_outlined,
      iconBgResolver: (s) => const Color(0xFFFFF2E5),
      iconColorResolver: (s) => const Color(0xFFF28A3A),
      route: '/milestones',
    ),
  ];
}

class AllToolsScreen extends StatefulWidget {
  const AllToolsScreen({super.key});

  @override
  State<AllToolsScreen> createState() => _AllToolsScreenState();
}

class _AllToolsScreenState extends State<AllToolsScreen> {
  String _query = '';

  List<_Tool> _filtered(BuildContext context) {
    final allTools = _buildAllTools(context);
    if (_query.trim().isEmpty) return allTools;
    final q = _query.toLowerCase();
    return allTools
        .where((t) =>
            t.title.toLowerCase().contains(q) ||
            t.description.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final filtered = _filtered(context);
    final safeBottom = MediaQuery.of(context).padding.bottom;

    return CustomAppBar(
      onBack: () => context.canPop() ? context.pop() : context.go('/main'),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.dashboard_customize_rounded,
                        color: scheme.primary, size: 22),
                    const SizedBox(width: 8),
                    Text(
                      l10n.allToolsAvailableFeaturesTitle,
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: scheme.onSurface),
                    ),
                  ],
                ),
                Text(
                  l10n.allToolsCustomModulesCount(filtered.length),
                  style: TextStyle(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                      fontSize: 13),
                ),
              ],
            ),
          ),
        ),

        filtered.isEmpty
            ? SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 40),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                              color: scheme.primaryContainer,
                              shape: BoxShape.circle),
                          child: Icon(Icons.search_off_rounded,
                              color: scheme.primary, size: 34),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          l10n.allToolsNoModulesMatched(_query),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: scheme.onSurface),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : SliverPadding(
                padding: EdgeInsets.fromLTRB(0, 4, 0, 32 + safeBottom),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) =>
                        _ToolListRowCard(tool: filtered[index], scheme: scheme),
                    childCount: filtered.length,
                  ),
                ),
              ),
      ],
      title: l10n.allToolsScreenTitle,
      subtitle: l10n.allToolsScreenSubtitle,
      searchWidget: TextField(
        onChanged: (value) {
          setState(() {
            _query = value;
          });
        },
        decoration: InputDecoration(
          hintText: l10n.allToolsSearchHint,
          hintStyle: TextStyle(
              color: scheme.onSurfaceVariant.withOpacity(0.7), fontSize: 15),
          prefixIcon: Icon(Icons.search_rounded,
              color: scheme.onSurfaceVariant, size: 22),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}

class _ToolListRowCard extends StatelessWidget {
  final _Tool tool;
  final ColorScheme scheme;

  const _ToolListRowCard({required this.tool, required this.scheme});

  @override
  Widget build(BuildContext context) {
    final Color itemAccent = tool.iconColorResolver(scheme);
    final Color itemBg = tool.iconBgResolver(scheme);

    return GestureDetector(
      onTap: () => context.push(tool.route),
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
              decoration: BoxDecoration(
                  color: itemBg, borderRadius: BorderRadius.circular(16)),
              child: Icon(tool.icon, size: 28, color: itemAccent),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tool.title,
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: scheme.onSurface)),
                  const SizedBox(height: 4),
                  Text(tool.description,
                      style: TextStyle(
                          fontSize: 12.5,
                          color: scheme.onSurfaceVariant,
                          height: 1.35)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: scheme.onSurfaceVariant.withOpacity(0.6), size: 24),
          ],
        ),
      ),
    );
  }
}
