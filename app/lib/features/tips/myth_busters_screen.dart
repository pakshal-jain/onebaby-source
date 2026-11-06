
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:onebaby/features/tips/diet_chart_screen.dart';

import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

class _Myth {
  final String myth;
  final String fact;
  final String category;

  const _Myth(this.myth, this.fact, this.category);
}

List<_Myth> _kMyths(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return [
    _Myth(l10n.mythBuster1Myth, l10n.mythBuster1Fact, l10n.mythCategoryFeeding),
    _Myth(l10n.mythBuster2Myth, l10n.mythBuster2Fact, l10n.mythCategoryFeeding),
    _Myth(l10n.mythBuster3Myth, l10n.mythBuster3Fact, l10n.mythCategoryFeeding),
    _Myth(l10n.mythBuster4Myth, l10n.mythBuster4Fact, l10n.mythCategoryCrying),
    _Myth(l10n.mythBuster5Myth, l10n.mythBuster5Fact, l10n.mythCategoryCrying),
    _Myth(l10n.mythBuster6Myth, l10n.mythBuster6Fact, l10n.mythCategorySleep),
    _Myth(l10n.mythBuster7Myth, l10n.mythBuster7Fact, l10n.mythCategorySleep),
    _Myth(l10n.mythBuster8Myth, l10n.mythBuster8Fact, l10n.mythCategoryHealth),
    _Myth(l10n.mythBuster9Myth, l10n.mythBuster9Fact, l10n.mythCategoryHealth),
    _Myth(l10n.mythBuster10Myth, l10n.mythBuster10Fact, l10n.mythCategoryDevelopment),
    _Myth(l10n.mythBuster11Myth, l10n.mythBuster11Fact, l10n.mythCategoryDevelopment),
    _Myth(l10n.mythBuster12Myth, l10n.mythBuster12Fact, l10n.mythCategoryDevelopment),
    _Myth(l10n.mythBuster13Myth, l10n.mythBuster13Fact, l10n.mythCategoryFeeding),
    _Myth(l10n.mythBuster14Myth, l10n.mythBuster14Fact, l10n.mythCategoryFeeding),
    _Myth(l10n.mythBuster15Myth, l10n.mythBuster15Fact, l10n.mythCategoryFeeding),
    _Myth(l10n.mythBuster16Myth, l10n.mythBuster16Fact, l10n.mythCategoryHealth),
    _Myth(l10n.mythBuster17Myth, l10n.mythBuster17Fact, l10n.mythCategoryHealth),
    _Myth(l10n.mythBuster18Myth, l10n.mythBuster18Fact, l10n.mythCategoryHealth),
    _Myth(l10n.mythBuster19Myth, l10n.mythBuster19Fact, l10n.mythCategoryDevelopment),
    _Myth(l10n.mythBuster20Myth, l10n.mythBuster20Fact, l10n.mythCategoryDevelopment),
  ];
}

class MythBustersScreen extends StatelessWidget {
  const MythBustersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final myths = _kMyths(context);

    return CustomAppBar(
      title: l10n.mythBustersTitle,
      subtitle: l10n.mythBustersSubtitle,
      onBack: () => context.canPop() ? context.pop() : context.go('/main'),
      slivers: [
        SliverToBoxAdapter(
          child: Center(
            child: Image.asset(
              'assets/images/myth_asset.png',
              height: 150,
            
            ),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, i) => _MythCard(
                myth: myths[i],
                index: i + 1,
                scheme: scheme,
              ),
              childCount: myths.length,
            ),
          ),
        ),
      ],
    );
  }
}

class _MythCard extends StatefulWidget {
  final _Myth myth;
  final int index;
  final ColorScheme scheme;

  const _MythCard({
    required this.myth,
    required this.index,
    required this.scheme,
  });

  @override
  State<_MythCard> createState() => _MythCardState();
}

class _MythCardState extends State<_MythCard> with SingleTickerProviderStateMixin {
  bool _revealed = false;
  late AnimationController _controller;
  late Animation<double> _heightFactor;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _heightFactor = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _revealed = !_revealed;
      if (_revealed) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = widget.scheme;
    final successBaseColor = scheme.primary;
    final successContainerColor = kGreen  ;

    return GestureDetector(
      onTap: _toggle,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: scheme.onSecondary,
          borderRadius: BorderRadius.circular(18),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.015),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: scheme.errorContainer.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          AppLocalizations.of(context).mythBustersMythBadge,
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            color: scheme.error,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '#${widget.index}',
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: scheme.onSurfaceVariant.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: scheme.secondaryContainer.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            widget.myth.category,
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: scheme.onSecondaryContainer,
                            ),
                          ),
                        ),
                        Text(
                          widget.myth.myth,
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: scheme.onSurface,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: _revealed ? 0.5 : 0,
                    duration: const Duration(milliseconds: 280),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: _revealed ? successBaseColor : scheme.onSurfaceVariant,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),

            AnimatedBuilder(
              animation: _heightFactor,
              builder: (context, child) {
                return ClipRect(
                  child: Align(
                    alignment: Alignment.topCenter,
                    heightFactor: _heightFactor.value,
                    child: child,
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 1.2,
                    color: successBaseColor.withOpacity(0.25),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [

                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: successContainerColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                AppLocalizations.of(context).mythBustersFactBadge,
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  color: scheme.onPrimaryContainer,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Icon(Icons.verified_user,color: successContainerColor,),

                          ],
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            widget.myth.fact,
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 13,
                              color: scheme.onSurfaceVariant,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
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