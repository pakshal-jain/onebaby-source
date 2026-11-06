import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/api/api_client.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../shared/widgets/glowing_bulb.dart';
import '../../core/models/baby.dart';
import '../auth/baby_provider.dart';
import '../growth/growth_chart_screen.dart';
import '../sleep/sleep_window_engine.dart';
import 'package:fl_chart/fl_chart.dart';

class TodaySummary {
  final int feedCount;
  final int sleepMinutes;
  final int sleepCount;
  final int diaperCount;
  final int pumpCount;

  const TodaySummary({
    required this.feedCount,
    required this.sleepMinutes,
    this.sleepCount = 0,
    required this.diaperCount,
    this.pumpCount = 0,
  });

  double get sleepHours => sleepMinutes / 60.0;

  String get sleepDisplay {
    if (sleepMinutes <= 0) return '—';
    if (sleepMinutes >= 60) return '${sleepHours.toStringAsFixed(1)}h';
    return '${sleepMinutes}m';
  }

  String get feedDisplay => feedCount > 0 ? '${feedCount}×' : '—';
  String get diaperDisplay => diaperCount > 0 ? '${diaperCount}×' : '—';
}

final todaySummaryProvider =
    FutureProvider.autoDispose<TodaySummary>((ref) async {
  try {
    final now = DateTime.now();
    final startOfDay =
        DateTime(now.year, now.month, now.day).millisecondsSinceEpoch;

    final list = <Map>[];
    final seenTs = <int>{};
    try {
      final api = ApiClient();
      final res = await api
          .get('/api/tracker', params: {'since': startOfDay.toString()});
      final List remote = res is Map
          ? (res['entries'] as List? ?? const [])
          : (res is List ? res : const []);
      for (final raw in remote) {
        if (raw is! Map) continue;
        list.add(raw);
        final ts = (raw['ts'] as num?)?.toInt();
        if (ts != null) seenTs.add(ts);
      }
    } catch (_) {}
    try {
      final prefs = await SharedPreferences.getInstance();
      final rawLocal = prefs.getString('obaby:tracker');
      if (rawLocal != null) {
        for (final raw in (jsonDecode(rawLocal) as List)) {
          if (raw is! Map) continue;
          final ts = (raw['ts'] as num?)?.toInt();
          if (ts != null && !seenTs.contains(ts)) {
            list.add(raw);
            seenTs.add(ts);
          }
        }
      }
    } catch (_) {}

    int feedCount = 0;
    int sleepMinutes = 0;
    int sleepCount = 0;
    int diaperCount = 0;
    int pumpCount = 0;

    for (final raw in list) {
      if (raw is! Map) continue;
      try {
        final e = Map<String, dynamic>.from(raw);
        final ts = (e['ts'] as num?)?.toInt() ?? 0;
        if (ts > 0 && ts < startOfDay) continue;
        final type = (e['type'] ?? '').toString();
        if (type == 'feed' || type == 'breastfeed' || type.startsWith('feed')) {
          feedCount++;
        }
        if (type == 'sleep') {
          sleepCount++;
          final payload = e['payload'];
          if (payload is Map) {
            final p = Map<String, dynamic>.from(payload);
            final dur =
                (p['durationMinutes'] ?? p['durationMin'] ?? 0) as num? ?? 0;
            sleepMinutes += dur.toInt();
          }
        }
        if (type == 'diaper') diaperCount++;
        if (type == 'pump') pumpCount++;
      } catch (_) {
        continue;
      }
    }

    return TodaySummary(
      feedCount: feedCount,
      sleepMinutes: sleepMinutes,
      sleepCount: sleepCount,
      diaperCount: diaperCount,
      pumpCount: pumpCount,
    );
  } catch (_) {
    return const TodaySummary(
      feedCount: 0,
      sleepMinutes: 0,
      diaperCount: 0,
    );
  }
});

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin {
  int selectedIndex = 0;
  late final PageController _pageController;
  int _currentPage = 0;

  Timer? _autoScrollTimer;
  static const _autoScrollInterval = Duration(seconds: 4);
  static const _slideCount = 3;

  late final AnimationController _bgPulseController;

  late final AnimationController _bulbController;

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    _bgPulseController.dispose();
    _bulbController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    _pageController = PageController(viewportFraction: 1.0);

    _bgPulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    _bulbController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = Timer.periodic(_autoScrollInterval, (_) {
      if (!mounted || !_pageController.hasClients) return;
      final next = (_currentPage + 1) % _slideCount;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void _pauseAutoScroll() => _autoScrollTimer?.cancel();

  Widget _buildCryComposite(
      Map<String, dynamic> slide, double w, BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(slide['route']),
      child: Container(
        padding: EdgeInsets.all(w * 0.05),
        decoration: BoxDecoration(
          color: slide['bgColor'],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: w * 0.44),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        slide['title'],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: w * 0.06,
                          fontWeight: FontWeight.w900,
                          color: slide['textColor'],
                        ),
                      ),
                      SizedBox(height: w * 0.02),
                      Text(
                        slide['subtitle'],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: w * 0.035,
                          height: 1.4,
                          color: (slide['textColor'] as Color).withOpacity(.75),
                        ),
                      ),
                      SizedBox(height: w * 0.04),
                      _PulsingCta(
                        label: slide['btnText'] ?? 'Try Now',
                        bgColor: slide['btnColor'],
                        size: w * 0.03,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: w * 0.02),
            Expanded(
              flex: 4,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.92, end: 1.0),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOutBack,
                builder: (_, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Image.asset(
                    slide['image'],
                    height: w * 0.35,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.child_care,
                      size: w * 0.15,
                      color: (slide['textColor'] as Color).withOpacity(.2),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _buildSlides(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      {
        'title': l10n.homeSlideCryAnalyzerTitle,
        'subtitle': l10n.homeSlideCryAnalyzerSubtitle,
        'btnText': l10n.homeSlideCryAnalyzerButton,
        'route': '/cry',
        'bgColor': td(const Color(0xFFDAB998), const Color(0xFF3E2F21)),
        'btnColor': td(const Color(0xFF3A2A24), const Color(0xFF5C4437)),
        'textColor': td(const Color(0xFF111111), const Color(0xFFF2E9DF)),
        'descColor': td(const Color(0xFF2C2C2C), const Color(0xFFF2E9DF)),
        'image': 'assets/images/designer/Final2_4-homepage_IMPORTANT4swipes__babycrying.png',
        'useFullCard': false,
      },
      {
        'title': l10n.homeSlideHealthRecordTitle,
        'route': '/ehr',
        'fullCard': 'assets/images/designer/Final2_4-homepage_IMPORTANT4swipes__2ndcard.png',
        'useFullCard': true,
      },
      {
        'title': l10n.homeSlideTrackerTitle,
        'route': '/tracker',
        'fullCard': 'assets/images/designer/Final2_4-homepage_IMPORTANT4swipes__3rdcard.png',
        'useFullCard': true,
      },
    ];
  }

  List<Map<String, dynamic>> _buildSmartTools(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      {
        "title": l10n.homeQuickToolDietChart,
        "icon": Icons.restaurant_rounded,
        "iconColor": const Color(0xFFFF8C3A),
        "route": '/diet'
      },
      {
        "title": l10n.homeQuickToolSounds,
        "icon": Icons.music_note_rounded,
        "assetPath": 'assets/images/designer/Final2_4-homepage__music.svg',
        "iconColor": const Color(0xFF9B59B6),
        "route": '/sounds'
      },
      {
        "title": l10n.homeQuickToolVaccination,
        "icon": Icons.vaccines_outlined,
        "assetPath": 'assets/images/designer/Final2_4-homepage__syringe-vaccine-svgrepo-com.svg',
        "iconColor": const Color(0xFF2D9CFF),
        "route": '/vaccination'
      },
      {
        "title": l10n.homeQuickToolCommunity,
        "icon": Icons.forum_outlined,
        "iconColor": const Color(0xFF63B95E),
        "route": '/community'
      },
      {
        "title": l10n.homeQuickToolMilestones,
        "icon": Icons.emoji_events_outlined,
        "iconColor": const Color(0xFFF28A3A),
        "route": '/milestones'
      },
      {
        "title": l10n.homeQuickToolMemories,
        "icon": Icons.photo_library_outlined,
        "iconColor": const Color(0xFFFF6A95),
        "route": '/memories'
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final slides = _buildSlides(context);
    final smartTools = _buildSmartTools(context);
    final baby = ref.watch(babyProvider);
    final summaryAsync = ref.watch(todaySummaryProvider);
    final summary = summaryAsync.asData?.value ??
        const TodaySummary(feedCount: 0, sleepMinutes: 0, diaperCount: 0);
    final growthAsync = ref.watch(growthProvider);
    final whoRefAsync = ref.watch(whoReferenceProvider);

    return Scaffold(
      backgroundColor: scheme.surface,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;

                  return Row(
                    children: [
                      Expanded(
                        child: RichText(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'One ',
                                style: TextStyle(
                                  fontSize: w * 0.085,
                                  fontWeight: FontWeight.w800,
                                  color: td(const Color(0xFF3A2A24),
                                      const Color(0xFFF2E9DF)),
                                  letterSpacing: -0.5,
                                ),
                              ),
                              TextSpan(
                                text: 'Baby',
                                style: TextStyle(
                                  fontSize: w * 0.085,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFFB07A4A),
                                  letterSpacing: -0.5,
                                ),
                              ),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.top,
                                child: Transform.translate(
                                  offset: Offset(0, -w * 0.038),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 3),
                                    child: Icon(
                                      Icons.favorite_rounded,
                                      size: w * 0.05,
                                      color: const Color(0xFFB07A4A),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(width: w * 0.02),

                      InkWell(
                        onTap: () => context.push('/search'),
                        child: _circleIconButton(
                          icon: Icons.search_rounded,
                          context: context,
                        ),
                      ),

                      SizedBox(width: w * 0.025),

                      Stack(
                        children: [
                          InkWell(
                            onTap: () => context.push('/notifications'),
                            child: _circleIconButton(
                              icon: Icons.notifications_none_rounded,
                              context: context,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 10),

              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;

                  return Row(
                    children: [
                      Container(
                        width: w * 0.18,
                        height: w * 0.18,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: scheme.primary.withOpacity(0.1),
                            width: 2,
                          ),
                          image: DecorationImage(
                            image: _babyAvatarImage(baby),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      SizedBox(width: w * 0.035),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.homeGreetingHello,
                              style: TextStyle(
                                fontSize: w * 0.035,
                                color: td(const Color(0xFF6B6B6B),
                                    const Color(0xFFB4A79A)),
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              baby?.name ?? l10n.homeDefaultBabyName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: w * 0.065,
                                fontWeight: FontWeight.w700,
                                color: td(const Color(0xFF111111),
                                    const Color(0xFFF2E9DF)),
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          baby?.ageDisplay(l10n).isNotEmpty == true
                              ? baby!.ageDisplay(l10n)
                              : l10n.homeWelcomeGreeting,
                          maxLines: 2,
                          textAlign: TextAlign.right,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: w * 0.035,
                            color: td(const Color(0xFF5F5F5F),
                                const Color(0xFFC4B5A6)),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),

              Builder(
                builder: (context) {
                  final fullW = MediaQuery.sizeOf(context).width;
                  final bannerH = fullW / 1.85;
                  return SizedBox(
                    height: bannerH,
                    child: OverflowBox(
                      minWidth: fullW,
                      maxWidth: fullW,
                      minHeight: bannerH,
                      maxHeight: bannerH,
                      child: Listener(
                        onPointerDown: (_) => _pauseAutoScroll(),
                        onPointerUp: (_) => _startAutoScroll(),
                        onPointerCancel: (_) => _startAutoScroll(),
                        child: PageView.builder(
                    controller: _pageController,
                    itemCount: slides.length,
                    clipBehavior: Clip.hardEdge,
                    padEnds: true,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                  itemBuilder: (context, index) {
                    final slide = slides[index];
                    final useFullCard = slide['useFullCard'] == true;

                    return LayoutBuilder(
                      builder: (context, constraints) {
                        final w = constraints.maxWidth;

                        return AnimatedBuilder(
                          animation: _pageController,
                          builder: (ctx, child) {
                            double t = 0;
                            if (_pageController.hasClients &&
                                _pageController.position.hasContentDimensions) {
                              t = (_pageController.page ?? 0) - index;
                            } else {
                              t = (_currentPage - index).toDouble();
                            }
                            final scale = (1 - (t.abs() * 0.08)).clamp(0.88, 1.0);
                            final opacity = (1 - (t.abs() * 0.35)).clamp(0.55, 1.0);
                            return Transform.scale(
                              scale: scale,
                              child: Opacity(opacity: opacity, child: child),
                            );
                          },
                          child: useFullCard
                              ? GestureDetector(
                                  onTap: () => context.push(slide['route']),
                                  child: Image.asset(
                                    slide['fullCard'],
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                )
                              : _buildCryComposite(slide, w, context),
                        );
                      },
                    );
                  },
                  ),
                        ),
                      ),
                    );
                  },
                ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(slides.length, (index) {
                  final isActive = _currentPage == index;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutCubic,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 6,
                    width: isActive ? 26 : 6,
                    decoration: BoxDecoration(
                      color: isActive ? scheme.primary : scheme.outlineVariant,
                      borderRadius: BorderRadius.circular(3),
                      boxShadow: isActive
                          ? [
                              BoxShadow(
                                color: scheme.primary.withOpacity(0.5),
                                blurRadius: 6,
                                spreadRadius: 0,
                              ),
                            ]
                          : null,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 6),
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;

                  return Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3EEFC),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 12,
                          child: Padding(
                            padding: EdgeInsets.all(w * 0.03),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.homeSleepPredictionTitle,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: w * 0.06,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.5,
                                    color: const Color(0xFF1A237E),
                                  ),
                                ),

                                SizedBox(height: w * 0.02),

                                Builder(builder: (context) {
                                  final win = ref
                                      .watch(nextSleepWindowProvider)
                                      .valueOrNull;
                                  final live = win != null &&
                                      win.hasData &&
                                      DateTime.now().isBefore(win.windowEnd);
                                  return Text(
                                    live
                                        ? sleepWindowBannerLabel(context, win)
                                        : AppLocalizations.of(context)
                                            .homeSleepPredictionPromptDefault,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: w * 0.03,
                                      height: 1.4,
                                      fontWeight:
                                          live ? FontWeight.w700 : FontWeight.w400,
                                      color: const Color(0xFF1A237E)
                                          .withOpacity(live ? 0.75 : 0.6),
                                    ),
                                  );
                                }),

                                SizedBox(height: w * 0.03),

                                InkWell(
                                  borderRadius: BorderRadius.circular(30),
                                  onTap: () => context.push('/sleep'),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: w * 0.03,
                                      vertical: w * 0.018,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF4572C0),
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF4572C0)
                                              .withOpacity(0.25),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            l10n.homeViewSleepPredictionButton,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: w * 0.028,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: w * 0.015),
                                        Icon(
                                          Icons.arrow_forward,
                                          color: Colors.white,
                                          size: w * 0.04,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(width: w * 0.02),

                        Expanded(
                          flex: 8,
                          child: Hero(
                            tag: 'sleep_predictor',
                            child: ClipRRect(
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(20),
                                bottomRight: Radius.circular(20),
                              ),
                              child: Image.asset(
                                'assets/images/sleep_baby.png',
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => Icon(
                                  Icons.nightlight_round_rounded,
                                  color: const Color(0xFF1A237E).withOpacity(0.1),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),

              _sectionHeader(
                title: l10n.homeSmartToolsSectionTitle,
                onTap: () {
                  context.push('/tools');
                },
                context: context,
              ),

              const SizedBox(height: 14),

              for (var row = 0; row < 2; row++) ...[
                Row(
                  children: smartTools
                      .skip(row * 3)
                      .take(3)
                      .map((tool) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: _ToolItem(
                          title: tool['title'],
                          emoji: '',
                          icon: tool['icon'] ?? Icons.extension,
                          assetPath: tool['assetPath'],
                          iconColor: tool['iconColor'],
                          context: context,
                          onTap: () => context.push(tool['route']),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                if (row == 0) const SizedBox(height: 12),
              ],
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                decoration: BoxDecoration(
                  color: td(Colors.white, const Color(0xFF2A211B)),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                      color: td(const Color(0xFFEFE7DD),
                          const Color(0xFF3E332A))),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.homeTodaysRhythmTitle,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: td(const Color(0xFF2B2B2B), const Color(0xFFF2E9DF)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    LayoutBuilder(
                      builder: (context, c) {
                        final bw = c.maxWidth;
                        return Column(
                          children: [
                            SizedBox(
                              height: 46,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  _RhythmMarker(left: bw * 0.06, emoji: '☀️', stemColor: const Color(0xFFE8B931)),
                                  _RhythmMarker(left: bw * 0.27, emoji: '🍼', stemColor: const Color(0xFFE05C6E)),
                                  _RhythmMarker(left: bw * 0.55, emoji: '🌙', stemColor: const Color(0xFF7C9FE8)),
                                  _RhythmMarker(left: bw * 0.84, emoji: '🥗', stemColor: const Color(0xFF4CAF50)),
                                ],
                              ),
                            ),
                            Container(
                              height: 18,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(9),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: const [
                                    Expanded(flex: 25, child: ColoredBox(color: Color(0xFFF0CE8E))),
                                    Expanded(flex: 12, child: ColoredBox(color: Color(0xFFF2AFAF))),
                                    Expanded(flex: 13, child: ColoredBox(color: Color(0xFFF7D4D8))),
                                    Expanded(flex: 22, child: ColoredBox(color: Color(0xFFAFC8F5))),
                                    Expanded(flex: 13, child: ColoredBox(color: Color(0xFFD6E8D4))),
                                    Expanded(flex: 15, child: ColoredBox(color: Color(0xFFB8D8B0))),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(AppLocalizations.of(context).homeTimeAxis12Am, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: td(const Color(0xFF6B6B6B), const Color(0xFFB4A79A)))),
                                Text(AppLocalizations.of(context).homeTimeAxis6Am, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: td(const Color(0xFF6B6B6B), const Color(0xFFB4A79A)))),
                                Text(AppLocalizations.of(context).homeTimeAxis12Pm, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: td(const Color(0xFF6B6B6B), const Color(0xFFB4A79A)))),
                                Text(AppLocalizations.of(context).homeTimeAxis6Pm, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: td(const Color(0xFF6B6B6B), const Color(0xFFB4A79A)))),
                                Text(AppLocalizations.of(context).homeTimeAxis12Am, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: td(const Color(0xFF6B6B6B), const Color(0xFFB4A79A)))),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              _HomeGrowthPreview(
                baby: baby,
                growthAsync: growthAsync,
                whoRefAsync: whoRefAsync,
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: td(Colors.white, const Color(0xFF2A211B)),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                      color: td(const Color(0xFFEFE7DD),
                          const Color(0xFF3E332A))),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle(
                      l10n.homeQuickLogSectionTitle,
                      context: context,
                    ),

                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _QuickLogCard(
                            title: l10n.homeQuickLogFeedTitle,
                            type: "feed",
                            value: summary.feedCount > 0
                                ? '${summary.feedCount}'
                                : '—',
                            subtitle: l10n.homeQuickLogTimesCount(summary.feedCount),
                            emoji: "🍼",
                            iconColor: const Color(0xFFE89A4F),
                            context: context,
                            onTap: _quickFeedSheet,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _QuickLogCard(
                            title: l10n.homeQuickLogSleepTitle,
                            type: "sleep",
                            value: summary.sleepDisplay,
                            subtitle: l10n.homeQuickLogNapsCount(summary.sleepCount),
                            emoji: "🌙",
                            image: 'assets/images/sleep_baby.png',
                            icon: Icons.bedtime_outlined,
                            iconColor: const Color(0xFF8B7AB8),
                            context: context,
                            onTap: () => context
                                .push('/tracker', extra: true)
                                .then((_) => ref.invalidate(todaySummaryProvider)),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: _QuickLogCard(
                            title: l10n.homeQuickLogPumpTitle,
                            type: "pump",
                            value: summary.pumpCount > 0
                                ? '${summary.pumpCount}'
                                : '—',
                            subtitle: l10n.homeQuickLogTimesCount(summary.pumpCount),
                            emoji: "🥛",
                            image: 'assets/images/pump.png',
                            icon: Icons.water_drop_outlined,
                            iconColor: const Color(0xFF6FA88E),
                            context: context,
                            onTap: _quickPumpSheet,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _QuickLogCard(
                            title: l10n.homeQuickLogDiaperTitle,
                            type: "diaper",
                            value: summary.diaperDisplay,
                            subtitle: l10n.homeQuickLogTimesCount(summary.diaperCount),
                            emoji: "🧷",
                            image: 'assets/images/diaper.png',
                            icon: Icons.baby_changing_station,
                            iconColor: const Color(0xFF7B8FBE),
                            context: context,
                            onTap: _quickDiaperSheet,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;

                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.045,
                      vertical: w * 0.02,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.primary.withOpacity(.2),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        GlowingBulb(
                          animation: _bulbController,
                          bulbSize: w * 0.14,
                        ),

                        SizedBox(width: w * 0.03),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.of(context).homeTipOfTheDayTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: w * 0.04,
                                  fontWeight: FontWeight.w600,
                                  color: td(const Color(0xFF222222),
                                      const Color(0xFFF2E9DF)),
                                  letterSpacing: 0.4,
                                ),
                              ),

                              SizedBox(height: w * 0.012),

                              Builder(builder: (context) {
                                final tips = _dailyTips(context);
                                final tip = tips[DateTime.now()
                                        .difference(DateTime(DateTime.now().year))
                                        .inDays %
                                    tips.length];
                                return Text(
                                  tip,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: w * 0.032,
                                    height: 1.4,
                                    color: td(const Color(0xFF444444),
                                        const Color(0xFFD6C8B9)),
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

    );
  }

  Future<void> _quickLog({
    required String type,
    required String label,
    String note = '',
    Map<String, dynamic> payload = const {},
  }) async {
    final prefs = await SharedPreferences.getInstance();
    List<dynamic> list = [];
    try {
      final raw = prefs.getString('obaby:tracker');
      if (raw != null) list = jsonDecode(raw) as List;
    } catch (_) {}
    final ts = DateTime.now().millisecondsSinceEpoch;
    list.insert(0, {
      'id': '$ts',
      'ts': ts,
      'type': type,
      'label': label,
      'note': note,
      'payload': payload,
    });
    if (list.length > 200) list = list.sublist(0, 200);
    await prefs.setString('obaby:tracker', jsonEncode(list));

    try {
      await ApiClient().post('/api/tracker', data: {
        'type': type,
        'label': label,
        'emoji': '',
        'payload': {...payload, if (note.isNotEmpty) 'note': note},
        'ts': ts,
      });
    } catch (_) {}

    ref.invalidate(todaySummaryProvider);
    if (mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(note.isNotEmpty
            ? l10n.homeEntryLoggedWithNote(label, note)
            : l10n.homeEntryLogged(label)),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Theme.of(context).colorScheme.primary,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ));
    }
  }

  Widget _sheetShell(BuildContext ctx, String title, List<Widget> children) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
            20, 16, 20, 20 + MediaQuery.of(ctx).viewInsets.bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 18,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 14),
            ...children,
            const SizedBox(height: 6),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  context.push('/tracker').then(
                      (_) => ref.invalidate(todaySummaryProvider));
                },
                child: Text(AppLocalizations.of(ctx).homeOpenFullTrackerButton,
                    style: const TextStyle(
                        fontFamily: 'Nunito', fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sheetOption(BuildContext ctx, String emoji, String label,
      VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: Text(emoji, style: const TextStyle(fontSize: 24)),
      title: Text(label,
          style: const TextStyle(
              fontFamily: 'Nunito', fontWeight: FontWeight.w700)),
      trailing: const Icon(Icons.add_circle_outline_rounded,
          color: Color(0xFFB07A4A)),
      onTap: onTap,
    );
  }

  void _quickFeedSheet() {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => _sheetShell(ctx, l10n.homeLogAFeedSheetTitle, [
        _sheetOption(ctx, '🤱', l10n.homeFeedOptionBreastLeft, () {
          Navigator.pop(ctx);
          _quickLog(type: 'feed_breast_l', label: l10n.homeFeedLabelBreastLeft);
        }),
        _sheetOption(ctx, '🤱', l10n.homeFeedOptionBreastRight, () {
          Navigator.pop(ctx);
          _quickLog(type: 'feed_breast_r', label: l10n.homeFeedLabelBreastRight);
        }),
        _sheetOption(ctx, '🍼', l10n.homeFeedOptionBottle, () {
          Navigator.pop(ctx);
          _quickAmountSheet(
            title: l10n.homeBottleFeedSheetTitle,
            hint: '120',
            suffix: 'ml',
            onSave: (v) => _quickLog(
                type: 'feed_bottle',
                label: l10n.homeFeedLabelBottle,
                note: '$v ml',
                payload: {'ml': v}),
          );
        }),
        _sheetOption(ctx, '🥣', l10n.homeFeedOptionSolid, () {
          Navigator.pop(ctx);
          _quickTextSheet(
            title: l10n.homeSolidFoodSheetTitle,
            hint: l10n.homeSolidFoodHint,
            onSave: (s) => _quickLog(
                type: 'feed_solid', label: l10n.homeFeedLabelSolid, note: s),
          );
        }),
      ]),
    );
  }

  void _quickPumpSheet() {
    final l10n = AppLocalizations.of(context);
    _quickAmountSheet(
      title: l10n.homeLogPumpingSheetTitle,
      hint: '80',
      suffix: 'ml',
      onSave: (v) => _quickLog(
          type: 'pump', label: l10n.homePumpLabel, note: '$v ml', payload: {'ml': v}),
    );
  }

  void _quickDiaperSheet() {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => _sheetShell(ctx, l10n.homeLogDiaperSheetTitle, [
        for (final kind in [
          ('💧', l10n.homeDiaperKindWet),
          ('💩', l10n.homeDiaperKindDirty),
          ('🌀', l10n.homeDiaperKindMixed),
        ])
          _sheetOption(ctx, kind.$1, kind.$2, () {
            Navigator.pop(ctx);
            _quickLog(type: 'diaper', label: l10n.homeDiaperLabel, note: kind.$2);
          }),
      ]),
    );
  }

  void _quickAmountSheet({
    required String title,
    required String hint,
    required String suffix,
    required void Function(int) onSave,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (_) => _QuickAmountSheet(
        title: title,
        hint: hint,
        suffix: suffix,
        onSave: onSave,
        onOpenTracker: () {
          context.push('/tracker').then(
                (_) => ref.invalidate(todaySummaryProvider),
          );
        },
      ),
    );
  }

  void _quickTextSheet({
    required String title,
    required String hint,
    required void Function(String) onSave,
  }) {
    final ctrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => _sheetShell(ctx, title, [
        TextField(
          controller: ctrl,
          autofocus: true,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14)),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () {
              final s = ctrl.text.trim();
              if (s.isEmpty) return;
              Navigator.pop(ctx);
              onSave(s);
            },
            child: Text(AppLocalizations.of(ctx).homeGenericSaveButton),
          ),
        ),
      ]),
    ).whenComplete(() => ctrl.dispose());
  }

  ImageProvider _babyAvatarImage(dynamic baby) {
    final photo = baby?.photo as String?;
    if (photo != null && photo.startsWith('data:') && photo.contains(',')) {
      try {
        return MemoryImage(base64Decode(photo.split(',').last));
      } catch (_) {
      }
    }
    return const AssetImage(
        'assets/images/designer/final1_0-logo__appicon.png');
  }

  List<String> _dailyTips(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      l10n.homeTipDailyRoutine,
      l10n.homeTipTummyTime,
      l10n.homeTipHungerCues,
      l10n.homeTipDimRoom,
      l10n.homeTipTalkSing,
      l10n.homeTipBurping,
      l10n.homeTipWakeWindows,
      l10n.homeTipSkinToSkin,
      l10n.homeTipSterilise,
      l10n.homeTipWetDiapers,
      l10n.homeTipCereal,
      l10n.homeTipReadDaily,
      l10n.homeTipOneFoodAtATime,
      l10n.homeTipBareCrib,
    ];
  }

  Widget _sectionTitle(
    String text, {
    required BuildContext context,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        letterSpacing: 1.5,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _sectionHeader({
    required String title,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _sectionTitle(title, context: context),
        GestureDetector(
          onTap: onTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppLocalizations.of(context).homeSectionViewAll,
                style: const TextStyle(
                  color: Color(0xFFE45A47),
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 14,
                color: Color(0xFFE45A47),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _circleIconButton({
    required IconData icon,
    required BuildContext context,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(
          100,
        ),
      ),
      child: Icon(
        icon,
        color: scheme.primary,
      ),
    );
  }

  Widget _summaryStat({
    required BuildContext context,
    required String emoji,
    required String label,
    required String value,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(emoji, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: scheme.primary,
            height: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: scheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    bool selected = false,
    required BuildContext context,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color:
              selected ? scheme.secondary : scheme.onSurface.withOpacity(0.4),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color:
                selected ? scheme.secondary : scheme.onSurface.withOpacity(0.4),
          ),
        ),
      ],
    );
  }
}

class _QuickLogCard extends StatelessWidget {
  final String title;
  final String type;
  final String? value;
  final String? subtitle;
  final String? image;
  final String emoji;
  final IconData? icon;
  final Color? iconColor;
  final Widget? customIcon;
  final BuildContext context;
  final VoidCallback? onTap;

  const _QuickLogCard({
    required this.title,
    required this.type,
    required this.emoji,
    this.value,
    this.subtitle,
    this.image,
    required this.context,
    this.icon,
    this.iconColor,
    this.customIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    Color getCardColor() {
      switch (type) {
        case "feed":
          return scheme.primaryContainer.withOpacity(0.3);
        case "diaper":
          return scheme.tertiaryContainer.withOpacity(0.3);
        case "sleep":
          return scheme.secondaryContainer.withOpacity(0.3);
        case "pump":
          return scheme.primaryContainer.withOpacity(0.2);
        default:
          return scheme.surfaceContainerHighest.withOpacity(0.2);
      }
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;

          return Container(
            padding: EdgeInsets.symmetric(
              horizontal: w * 0.04,
              vertical: w * 0.025,
            ),
            decoration: BoxDecoration(
              color: scheme.primary.withOpacity(.1),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(w * 0.04),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFD5B28E),
                  ),
                  child: image != null
                      ? Image.asset(image!, height: w * 0.14)
                      : customIcon != null
                          ? customIcon!
                          : icon != null
                              ? Icon(icon, size: w * 0.14, color: Colors.white)
                              : Text(emoji,
                                  style: TextStyle(fontSize: w * 0.14)),
                ),
                SizedBox(width: w * 0.035),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: w * 0.058,
                          fontWeight: FontWeight.w700,
                          color: td(const Color(0xFF222222),
                              const Color(0xFFF2E9DF)),
                        ),
                      ),
                      if (value != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          value!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: w * 0.046,
                            fontWeight: FontWeight.w600,
                            color: td(const Color(0xFF222222),
                                const Color(0xFFF2E9DF)),
                          ),
                        ),
                      ],
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: w * 0.034,
                            fontWeight: FontWeight.w500,
                            color: td(const Color(0xFF666666),
                                const Color(0xFFB4A79A)),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );  }
}

class _ToolItem extends StatelessWidget {
  final String title;
  final String emoji;
  final IconData? icon;
  final String? assetPath;
  final Color? iconColor;
  final BuildContext context;
  final VoidCallback? onTap;

  const _ToolItem({
    required this.title,
    required this.emoji,
    required this.context,
    required this.onTap,
    this.icon,
    this.assetPath,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    Color getToolColor() {
      if (title.contains("Cry")) {
        return scheme.errorContainer.withOpacity(0.3);
      } else if (title.contains("Sleep")) {
        return scheme.secondaryContainer.withOpacity(0.3);
      } else if (title.contains("Tracker")) {
        return scheme.tertiaryContainer.withOpacity(0.3);
      } else if (title.contains("Vaccination")) {
        return scheme.primaryContainer.withOpacity(0.3);
      } else if (title.contains("Diet")) {
        return scheme.primaryContainer.withOpacity(0.2);
      } else if (title.contains("Soothing")) {
        return scheme.secondaryContainer.withOpacity(0.2);
      } else if (title.contains("Memories")) {
        return scheme.errorContainer.withOpacity(0.2);
      } else if (title.contains("Health")) {
        return scheme.primaryContainer.withOpacity(0.25);
      } else {
        return scheme.surfaceContainerHighest.withOpacity(0.2);
      }
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsetsGeometry.all(10),
        decoration: BoxDecoration(
          color: td(Colors.white, const Color(0xFF2A211B)),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Center(
              child: assetPath != null
                  ? (assetPath!.endsWith('.svg')
                      ? SvgPicture.asset(
                          assetPath!,
                          width: 28,
                          height: 28,
                          colorFilter: iconColor != null
                              ? ColorFilter.mode(iconColor!, BlendMode.srcIn)
                              : null,
                        )
                      : Image.asset(
                          assetPath!,
                          width: 28,
                          height: 28,
                          fit: BoxFit.contain,
                        ))
                  : icon != null
                      ? Icon(
                          icon,
                          size: 28,
                          color: iconColor ?? scheme.primary,
                        )
                      : Text(
                          emoji,
                          style: const TextStyle(fontSize: 28),
                        ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _PulsingCta extends StatefulWidget {
  final String label;
  final Color bgColor;
  final double size;
  const _PulsingCta({
    required this.label,
    required this.bgColor,
    required this.size,
  });

  @override
  State<_PulsingCta> createState() => _PulsingCtaState();
}

class _PulsingCtaState extends State<_PulsingCta>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _scale = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: widget.bgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: widget.bgColor.withOpacity(0.35),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                widget.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.arrow_forward_rounded,
              color: Colors.white,
              size: 15,
            ),
          ],
        ),
      ),
    );
  }
}

class _WatercolorHillPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = const Color(0xFFD0DECE)
      ..style = PaintingStyle.fill;
    final path1 = Path()
      ..moveTo(0, size.height * 0.6)
      ..quadraticBezierTo(size.width * 0.25, size.height * 0.2,
          size.width * 0.5, size.height * 0.45)
      ..quadraticBezierTo(
          size.width * 0.75, size.height * 0.7, size.width, size.height * 0.4)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path1, paint1);

    final paint2 = Paint()
      ..color = const Color(0xFFB8CFB8).withOpacity(0.6)
      ..style = PaintingStyle.fill;
    final path2 = Path()
      ..moveTo(0, size.height * 0.8)
      ..quadraticBezierTo(size.width * 0.3, size.height * 0.5, size.width * 0.6,
          size.height * 0.7)
      ..quadraticBezierTo(
          size.width * 0.85, size.height * 0.85, size.width, size.height * 0.6)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _BottleIcon extends StatelessWidget {
  final Color color;
  final double size;
  const _BottleIcon({required this.color, this.size = 28});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _BottlePainter(color)),
      );
}

class _BottlePainter extends CustomPainter {
  final Color color;
  _BottlePainter(this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final nippleRect = Rect.fromLTWH(w * 0.42, h * 0.06, w * 0.16, h * 0.08);
    canvas.drawArc(nippleRect, math.pi, math.pi, false, stroke);

    final cap = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.32, h * 0.14, w * 0.68, h * 0.26),
      const Radius.circular(2),
    );
    canvas.drawRRect(cap, fill);

    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.30, h * 0.28, w * 0.70, h * 0.94),
      const Radius.circular(6),
    );
    canvas.drawRRect(body, stroke);

    final mark = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    for (int i = 0; i < 3; i++) {
      final y = h * (0.45 + i * 0.13);
      canvas.drawLine(Offset(w * 0.36, y), Offset(w * 0.46, y), mark);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _DiaperIcon extends StatelessWidget {
  final Color color;
  final double size;
  const _DiaperIcon({required this.color, this.size = 28});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _DiaperPainter(color)),
      );
}

class _DiaperPainter extends CustomPainter {
  final Color color;
  _DiaperPainter(this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(w * 0.12, h * 0.32)
      ..lineTo(w * 0.88, h * 0.32)
      ..lineTo(w * 0.74, h * 0.74)
      ..quadraticBezierTo(
        w * 0.5, h * 0.86,
        w * 0.26, h * 0.74,
      )
      ..close();
    canvas.drawPath(path, stroke);

    final leftTab = Path()
      ..moveTo(w * 0.12, h * 0.36)
      ..lineTo(w * 0.04, h * 0.40)
      ..lineTo(w * 0.04, h * 0.50)
      ..lineTo(w * 0.12, h * 0.46);
    canvas.drawPath(leftTab, stroke);

    final rightTab = Path()
      ..moveTo(w * 0.88, h * 0.36)
      ..lineTo(w * 0.96, h * 0.40)
      ..lineTo(w * 0.96, h * 0.50)
      ..lineTo(w * 0.88, h * 0.46);
    canvas.drawPath(rightTab, stroke);

    final band = Paint()
      ..color = color.withOpacity(0.5)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
        Offset(w * 0.18, h * 0.42), Offset(w * 0.82, h * 0.42), band);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _CryWaveformPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final centerY = h * 0.55;
    final amplitude = h * 0.08;
    final path = Path();
    path.moveTo(0, centerY);

    final segments = 6;
    final segW = w / segments;
    for (int i = 0; i < segments; i++) {
      final x1 = segW * (i + 0.5);
      final y1 = centerY + (i.isEven ? -amplitude : amplitude);
      final x2 = segW * (i + 1);
      final y2 = centerY;
      path.quadraticBezierTo(x1, y1, x2, y2);
    }

    canvas.drawPath(path, paint);

    final paint2 = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final path2 = Path();
    path2.moveTo(0, centerY + amplitude * 0.5);
    for (int i = 0; i < segments; i++) {
      final x1 = segW * (i + 0.5);
      final y1 = centerY +
          amplitude * 0.5 +
          (i.isEven ? amplitude * 0.4 : -amplitude * 0.4);
      final x2 = segW * (i + 1);
      final y2 = centerY + amplitude * 0.5;
      path2.quadraticBezierTo(x1, y1, x2, y2);
    }
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _PumpIcon extends StatelessWidget {
  final Color color;
  final double size;
  const _PumpIcon({required this.color, this.size = 28});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _PumpPainter(color)),
      );
}

class _PumpPainter extends CustomPainter {
  final Color color;
  _PumpPainter(this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final trigger = Path()
      ..moveTo(w * 0.10, h * 0.34)
      ..lineTo(w * 0.10, h * 0.50)
      ..lineTo(w * 0.32, h * 0.42);
    canvas.drawPath(trigger, stroke);

    final nozzle = Path()
      ..moveTo(w * 0.32, h * 0.18)
      ..lineTo(w * 0.58, h * 0.18)
      ..lineTo(w * 0.58, h * 0.30);
    canvas.drawPath(nozzle, stroke);

    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.34, h * 0.30, w * 0.82, h * 0.92),
      const Radius.circular(6),
    );
    canvas.drawRRect(body, stroke);

    final dropPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.68, h * 0.10), 1.4, dropPaint);
    canvas.drawCircle(Offset(w * 0.78, h * 0.14), 1.0, dropPaint);
    canvas.drawCircle(Offset(w * 0.88, h * 0.20), 1.6, dropPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _RhythmMarker extends StatelessWidget {
  final double left;
  final String emoji;
  final Color stemColor;
  const _RhythmMarker({
    required this.left,
    required this.emoji,
    required this.stemColor,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left - 9,
      bottom: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          Container(
            width: 2,
            height: 8,
            decoration: BoxDecoration(
              color: stemColor.withOpacity(0.55),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeGrowthPreview extends StatelessWidget {
  const _HomeGrowthPreview({
    required this.baby,
    required this.growthAsync,
    required this.whoRefAsync,
  });

  final Baby? baby;
  final AsyncValue<Map<GrowthMetric, List<GrowthPoint>>> growthAsync;
  final AsyncValue<WhoReference> whoRefAsync;

  static const _metric = GrowthMetric.weight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final referenceAsync = whoRefAsync;

    final cardColor = td(Colors.white, const Color(0xFF2A211B));
    final borderColor =
        td(const Color(0xFFEFE7DD), const Color(0xFF3E332A));
    final titleColor = td(const Color(0xFF2B2B2B), const Color(0xFFF2E9DF));
    final subColor = td(const Color(0xFF6B6B6B), const Color(0xFFB4A79A));

    Widget shell(Widget child) => GestureDetector(
          onTap: () => context.push('/growth-chart'),
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.growthChartTitle,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: titleColor,
                        ),
                      ),
                    ),
                    Text(
                      l10n.homeSectionViewAll,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _metric.color,
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        size: 18, color: _metric.color),
                  ],
                ),
                const SizedBox(height: 10),
                child,
              ],
            ),
          ),
        );

    final birth =
        baby?.birthDate != null ? DateTime.tryParse(baby!.birthDate!) : null;
    if (birth == null) {
      return shell(_hint(l10n.growthChartNoBirthDate, subColor));
    }

    final data = growthAsync.valueOrNull;
    if (growthAsync.isLoading && data == null) {
      return shell(const SizedBox(
        height: 140,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ));
    }
    if (growthAsync.hasError && data == null) {
      return shell(_hint(l10n.growthChartLoadError, subColor));
    }

    final points = data?[_metric] ?? const <GrowthPoint>[];
    if (points.isEmpty) {
      return shell(_hint(l10n.growthChartEmpty, subColor));
    }

    final sex = whoSexKey(baby?.gender);
    final maxMonths = _rangeForPoints(points);

    final visible =
        points.where((p) => p.ageMonths <= maxMonths).toList(growable: false);

    if (visible.isEmpty) {
      return shell(_hint(l10n.growthChartEmpty, subColor));
    }

    final bands = referenceAsync.valueOrNull?.bands(_metric, sex, maxMonths) ??
        const <List<FlSpot>>[];

    return shell(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${_metric.label(l10n)} · ${l10n.growthChartLatestValue(_trim(visible.last.value), _metric.unit(l10n))}',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: subColor,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 150,
            child: _HomeGrowthChart(
              points: visible,
              bands: bands,
              maxMonths: maxMonths,
              color: _metric.color,
              axisColor: subColor,
              gridColor: td(const Color(0xFFEFE7DD), const Color(0xFF3E332A)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hint(String text, Color color) => SizedBox(
        height: 120,
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 1.35,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ),
      );

  static double _rangeForPoints(List<GrowthPoint> points) {
    final maxAge =
        points.map((p) => p.ageMonths).fold<double>(0, (a, b) => a > b ? a : b);
    if (maxAge <= 12) return 12;
    if (maxAge <= 24) return 24;
    return 60;
  }
}

String _trim(double v) {
  final s = v.toStringAsFixed(1);
  return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
}

class _HomeGrowthChart extends StatelessWidget {
  final List<GrowthPoint> points;
  final List<List<FlSpot>> bands;
  final double maxMonths;
  final Color color;
  final Color axisColor;
  final Color gridColor;

  const _HomeGrowthChart({
    required this.points,
    required this.bands,
    required this.maxMonths,
    required this.color,
    required this.axisColor,
    required this.gridColor,
  });

  static bool _curveSafe(List<GrowthPoint> points) {
    if (points.length < 3) return false;
    for (var i = 1; i < points.length; i++) {
      if (points[i].ageMonths <= points[i - 1].ageMonths) return false;
    }
    return true;
  }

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
    final pad = span < 0.001 ? (rawMax.abs() * 0.1 + 1) : span * 0.08;
    final minY = (rawMin - pad).clamp(0, double.infinity).toDouble();
    final maxY = rawMax + pad;
    final xInterval = maxMonths <= 12 ? 3.0 : (maxMonths <= 24 ? 6.0 : 12.0);

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: maxMonths,
        minY: minY,
        maxY: maxY <= minY ? minY + 1 : maxY,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          verticalInterval: xInterval,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: gridColor, strokeWidth: 1),
          getDrawingVerticalLine: (_) =>
              FlLine(color: gridColor.withOpacity(0.5), strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        lineTouchData: const LineTouchData(enabled: false),
        titlesData: FlTitlesData(
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 22,
              interval: xInterval,
              getTitlesWidget: (v, _) => Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l10n.growthChartAxisMonthShort(v.toInt()),
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: axisColor,
                  ),
                ),
              ),
            ),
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
            spots: [for (final p in points) FlSpot(p.ageMonths, p.value)],
            isCurved: _curveSafe(points),
            preventCurveOverShooting: true,
            color: color,
            barWidth: 2.5,
            dotData: FlDotData(
              show: true,
              getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                radius: 3,
                color: color,
                strokeWidth: 1.5,
                strokeColor: Colors.white,
              ),
            ),
            belowBarData: BarAreaData(
              show: bands.isEmpty,
              color: color.withOpacity(0.12),
            ),
          ),
        ],
        betweenBarsData: [
          if (bands.length > 3)
            BetweenBarsData(
              fromIndex: 0,
              toIndex: 1,
              color: color.withOpacity(0.22),
            ),
        ],
      ),
    );
  }
}

class _QuickAmountSheet extends StatefulWidget {
  final String title;
  final String hint;
  final String suffix;
  final void Function(int) onSave;
  final VoidCallback onOpenTracker;

  const _QuickAmountSheet({
    required this.title,
    required this.hint,
    required this.suffix,
    required this.onSave,
    required this.onOpenTracker,
  });

  @override
  State<_QuickAmountSheet> createState() =>
      _QuickAmountSheetState();
}

class _QuickAmountSheetState extends State<_QuickAmountSheet> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          16,
          20,
          20 + keyboardInset,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _controller,
                autofocus: true,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: widget.hint,
                  suffixText: widget.suffix,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _save,
                  child: Text(
                    AppLocalizations.of(context)
                        .homeGenericSaveButton,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    widget.onOpenTracker();
                  },
                  child: Text(
                    AppLocalizations.of(context)
                        .homeOpenFullTrackerButton,
                    style: const TextStyle(
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _save() {
    final value = int.tryParse(_controller.text.trim());

    if (value == null || value <= 0 || value > 500) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).homeAmountVolumeError,
          ),
        ),
      );
      return;
    }

    Navigator.of(context).pop();
    widget.onSave(value);
  }
}
