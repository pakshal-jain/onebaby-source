
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/generated/app_localizations.dart';

List<String> _kMessages(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return [
    l10n.reassuranceMsgOverwhelmed,
    l10n.reassuranceMsgNotPerfect,
    l10n.reassuranceMsgAskForHelp,
    l10n.reassuranceMsgBabyKnowsLove,
    l10n.reassuranceMsgPhaseWillPass,
    l10n.reassuranceMsgRestWhenYouCan,
    l10n.reassuranceMsgYouAreEnough,
    l10n.reassuranceMsgTrustInstincts,
    l10n.reassuranceMsgOkayToCry,
    l10n.reassuranceMsgNotAlone,
    l10n.reassuranceMsgWorriedMeansGoodParent,
    l10n.reassuranceMsgProgressOverPerfection,
  ];
}

class _HelplineItem {
  final String name;
  final String number;
  final String description;

  const _HelplineItem(this.name, this.number, this.description);
}

List<_HelplineItem> _kHelplines(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return [
    _HelplineItem(
      l10n.reassuranceHelplineVandrevalaName,
      '1860-2662-345',
      l10n.reassuranceHelplineVandrevalaDescription,
    ),
    _HelplineItem(
      l10n.reassuranceHelplineICallName,
      '9152987821',
      l10n.reassuranceHelplineICallDescription,
    ),
    _HelplineItem(
      l10n.reassuranceHelplineSnehiName,
      '044-24640050',
      l10n.reassuranceHelplineSnehiDescription,
    ),
  ];
}

enum _BreathPhase { inhale, hold, exhale, rest }

extension _BreathPhaseExt on _BreathPhase {
  String label(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    switch (this) {
      case _BreathPhase.inhale:
        return l10n.reassuranceBreathPhaseBreatheIn;
      case _BreathPhase.hold:
        return l10n.reassuranceBreathPhaseHold;
      case _BreathPhase.exhale:
        return l10n.reassuranceBreathPhaseBreatheOut;
      case _BreathPhase.rest:
        return l10n.reassuranceBreathPhaseRest;
    }
  }

  int get seconds {
    switch (this) {
      case _BreathPhase.inhale:
        return 4;
      case _BreathPhase.hold:
        return 4;
      case _BreathPhase.exhale:
        return 4;
      case _BreathPhase.rest:
        return 2;
    }
  }

  Color color(ColorScheme dynamicTokens) {
    switch (this) {
      case _BreathPhase.inhale:
        return dynamicTokens.primary;
      case _BreathPhase.hold:
        return dynamicTokens.tertiary;
      case _BreathPhase.exhale:
        return dynamicTokens.secondary;
      case _BreathPhase.rest:
        return dynamicTokens.outline;
    }
  }
}

class ReassuranceScreen extends StatefulWidget {
  const ReassuranceScreen({super.key});

  @override
  State<ReassuranceScreen> createState() => _ReassuranceScreenState();
}

class _ReassuranceScreenState extends State<ReassuranceScreen>
    with TickerProviderStateMixin {
  int _messageIndex = 0;
  late AnimationController _messageFadeCtrl;
  late Animation<double> _messageFade;
  Timer? _messageTimer;

  bool _breathingActive = false;
  _BreathPhase _breathPhase = _BreathPhase.inhale;
  int _breathCountdown = 4;
  Timer? _breathTimer;
  late AnimationController _breathCircleCtrl;
  int _breathCycles = 0;

  @override
  void initState() {
    super.initState();

    _messageFadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _messageFade = CurvedAnimation(parent: _messageFadeCtrl, curve: Curves.easeInOut);
    _messageFadeCtrl.forward();

    _breathCircleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _startMessageTimer();
  }

  void _startMessageTimer() {
    _messageTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _nextMessage();
    });
  }

  void _nextMessage() {
    _messageFadeCtrl.reverse().then((_) {
      if (mounted) {
        setState(() {
          _messageIndex = (_messageIndex + 1) % _kMessages(context).length;
        });
        _messageFadeCtrl.forward();
      }
    });
  }

  void _onMessageTap() {
    _messageTimer?.cancel();
    _nextMessage();
    _startMessageTimer();
  }

  void _toggleBreathing() {
    if (_breathingActive) {
      _stopBreathing();
    } else {
      _startBreathing();
    }
  }

  void _startBreathing() {
    setState(() {
      _breathingActive = true;
      _breathPhase = _BreathPhase.inhale;
      _breathCountdown = _BreathPhase.inhale.seconds;
      _breathCycles = 0;
    });
    _breathCircleCtrl.duration = Duration(seconds: _BreathPhase.inhale.seconds);
    _breathCircleCtrl.forward();
    _breathTimer = Timer.periodic(const Duration(seconds: 1), _breathTick);
  }

  void _stopBreathing() {
    _breathTimer?.cancel();
    _breathCircleCtrl.stop();
    _breathCircleCtrl.reset();
    setState(() {
      _breathingActive = false;
      _breathPhase = _BreathPhase.inhale;
      _breathCountdown = _BreathPhase.inhale.seconds;
      _breathCycles = 0;
    });
  }

  void _breathTick(Timer t) {
    if (!mounted) return;
    setState(() {
      _breathCountdown--;
      if (_breathCountdown <= 0) {
        _advancePhase();
      }
    });
  }

  void _advancePhase() {
    final phases = _BreathPhase.values;
    final currentIndex = phases.indexOf(_breathPhase);
    final nextIndex = (currentIndex + 1) % phases.length;
    _breathPhase = phases[nextIndex];
    _breathCountdown = _breathPhase.seconds;

    if (_breathPhase == _BreathPhase.inhale) {
      _breathCycles++;
    }

    _breathCircleCtrl.reset();
    _breathCircleCtrl.duration = Duration(seconds: _breathPhase.seconds);

    if (_breathPhase == _BreathPhase.exhale) {
      _breathCircleCtrl.reverse(from: 1.0);
    } else if (_breathPhase == _BreathPhase.hold || _breathPhase == _BreathPhase.rest) {
    } else {
      _breathCircleCtrl.forward();
    }
  }

  @override
  void dispose() {
    _messageFadeCtrl.dispose();
    _messageTimer?.cancel();
    _breathCircleCtrl.dispose();
    _breathTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final safeBottom = MediaQuery.of(context).padding.bottom;
    final messages = _kMessages(context);
    final helplines = _kHelplines(context);

    return Scaffold(
      backgroundColor: scheme.surface,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          ReassuranceSimpleHeader(scheme: scheme),

          SliverPadding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 32 + safeBottom),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _HeroMessageCard(
                  message: messages[_messageIndex],
                  fadeAnimation: _messageFade,
                  scheme: scheme,
                  onTap: _onMessageTap,
                ),
                const SizedBox(height: 24),

                _BreathingWidget(
                  active: _breathingActive,
                  phase: _breathPhase,
                  countdown: _breathCountdown,
                  cycles: _breathCycles,
                  circleController: _breathCircleCtrl,
                  scheme: scheme,
                  onToggle: _toggleBreathing,
                ),
                const SizedBox(height: 28),

                _SectionTitle(title: l10n.reassuranceSupportHelplinesTitle, scheme: scheme),
                const SizedBox(height: 12),
                ...helplines.map(
                      (h) => _HelplineCard(
                    helpline: h,
                    scheme: scheme,
                  ),
                ),
                const SizedBox(height: 24),

                _SectionTitle(title: l10n.reassuranceMoreRemindersTitle, scheme: scheme),
                const SizedBox(height: 12),
                _AffirmationsList(
                  messages: messages,
                  scheme: scheme,
                ),
              ]),
            ),
          )
        ],
      ),
    );
  }
}

class ReassuranceSimpleHeader extends StatelessWidget {
  final ColorScheme scheme;

  const ReassuranceSimpleHeader({super.key, required this.scheme});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 135.0,
      backgroundColor: scheme.surface,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Center(
          child: GestureDetector(
            onTap: () => context.canPop() ? context.pop() : context.go('/main'),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: scheme.surfaceContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: scheme.onSurface,
                size: 16,
              ),
            ),
          ),
        ),
      ),
      leadingWidth: 56,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        titlePadding: const EdgeInsets.only(bottom: 14),
        title: Text(
          AppLocalizations.of(context).reassuranceAppBarTitle,
          style: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: scheme.onSurface,
          ),
        ),
      ),
    );
  }
}

class _HeroMessageCard extends StatelessWidget {
  final String message;
  final Animation<double> fadeAnimation;
  final ColorScheme scheme;
  final VoidCallback onTap;

  const _HeroMessageCard({
    required this.message,
    required this.fadeAnimation,
    required this.scheme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [scheme.primaryContainer.withOpacity(0.4), scheme.primaryContainer.withOpacity(0.15)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: scheme.primary.withOpacity(0.2), width: 1.5),
        ),
        child: Column(
          children: [
            Text(
              AppLocalizations.of(context).reassuranceReminderForYouLabel,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: scheme.primary,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 14),
            FadeTransition(
              opacity: fadeAnimation,
              child: Text(
                '"$message"',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: scheme.onSurface,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.touch_app_rounded, color: scheme.primary, size: 14),
                const SizedBox(width: 4),
                Text(
                  AppLocalizations.of(context).reassuranceTapForNextLabel,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: scheme.primary.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BreathingWidget extends StatelessWidget {
  final bool active;
  final _BreathPhase phase;
  final int countdown;
  final int cycles;
  final AnimationController circleController;
  final ColorScheme scheme;
  final VoidCallback onToggle;

  const _BreathingWidget({
    required this.active,
    required this.phase,
    required this.countdown,
    required this.cycles,
    required this.circleController,
    required this.scheme,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final currentPhaseColor = phase.color(scheme);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.self_improvement_rounded, color: scheme.primary, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context).reassuranceBreathingExerciseTitle,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: scheme.onSurface,
                      ),
                    ),
                    Text(
                      AppLocalizations.of(context).reassuranceBoxBreathingSubtitle,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          AnimatedBuilder(
            animation: circleController,
            builder: (_, __) {
              final scale = active
                  ? (phase == _BreathPhase.exhale
                  ? 0.5 + (1.0 - circleController.value) * 0.5
                  : phase == _BreathPhase.inhale
                  ? 0.5 + circleController.value * 0.5
                  : phase == _BreathPhase.hold
                  ? 1.0
                  : 0.5)
                  : 0.65;

              return SizedBox(
                height: 160,
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 160 * scale + 20,
                        height: 160 * scale + 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: (active ? currentPhaseColor : scheme.outlineVariant).withOpacity(0.12),
                        ),
                      ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 160 * scale,
                        height: 160 * scale,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: active
                                ? [currentPhaseColor.withOpacity(0.85), currentPhaseColor.withOpacity(0.45)]
                                : [scheme.outlineVariant.withOpacity(0.6), scheme.outlineVariant.withOpacity(0.2)],
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (active) ...[
                              Text(
                                phase.label(context),
                                style: const TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$countdown',
                                style: const TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                            ] else
                              Text(
                                AppLocalizations.of(context).reassuranceReadyLabel,
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          if (active && cycles > 0) ...[
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context).reassuranceCyclesCompleted(cycles),
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _BreathPhaseChip(
                label: AppLocalizations.of(context).reassuranceBreathChipIn,
                seconds: _BreathPhase.inhale.seconds,
                active: active && phase == _BreathPhase.inhale,
                color: _BreathPhase.inhale.color(scheme),
                scheme: scheme,
              ),
              Icon(Icons.arrow_forward_ios_rounded, size: 12, color: scheme.outlineVariant),
              _BreathPhaseChip(
                label: AppLocalizations.of(context).reassuranceBreathChipHold,
                seconds: _BreathPhase.hold.seconds,
                active: active && phase == _BreathPhase.hold,
                color: _BreathPhase.hold.color(scheme),
                scheme: scheme,
              ),
              Icon(Icons.arrow_forward_ios_rounded, size: 12, color: scheme.outlineVariant),
              _BreathPhaseChip(
                label: AppLocalizations.of(context).reassuranceBreathChipOut,
                seconds: _BreathPhase.exhale.seconds,
                active: active && phase == _BreathPhase.exhale,
                color: _BreathPhase.exhale.color(scheme),
                scheme: scheme,
              ),
            ],
          ),
          const SizedBox(height: 24),

          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
              decoration: BoxDecoration(
                color: active ? scheme.error : scheme.primary,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                active
                    ? AppLocalizations.of(context).reassuranceStopExerciseButton
                    : AppLocalizations.of(context).reassuranceStartBreathingButton,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: active ? scheme.onError : scheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BreathPhaseChip extends StatelessWidget {
  final String label;
  final int seconds;
  final bool active;
  final Color color;
  final ColorScheme scheme;

  const _BreathPhaseChip({
    required this.label,
    required this.seconds,
    required this.active,
    required this.color,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? color.withOpacity(0.12) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: active ? color : scheme.outlineVariant.withOpacity(0.5),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: active ? color : scheme.onSurfaceVariant,
            ),
          ),
          Text(
            '${seconds}s',
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: active ? color : scheme.onSurfaceVariant.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelplineCard extends StatelessWidget {
  final _HelplineItem helpline;
  final ColorScheme scheme;

  const _HelplineCard({
    required this.helpline,
    required this.scheme,
  });

  Future<void> _call(BuildContext context) async {
    final number = helpline.number.replaceAll('-', '');
    final uri = Uri.parse('tel:$number');
    bool ok = false;
    try {
      ok = await launchUrl(uri);
    } catch (_) {}
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(AppLocalizations.of(context).reassuranceCouldNotOpenDialer(helpline.number)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: scheme.errorContainer.withOpacity(0.4),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.phone_rounded, color: scheme.error, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  helpline.name,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  helpline.number,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  helpline.description,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 11,
                    color: scheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _call(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: scheme.error,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                AppLocalizations.of(context).reassuranceCallButton,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  color: scheme.onError,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AffirmationsList extends StatelessWidget {
  final List<String> messages;
  final ColorScheme scheme;

  const _AffirmationsList({
    required this.messages,
    required this.scheme,
  });

  static const _icons = [
    Icons.favorite_rounded,
    Icons.star_rounded,
    Icons.local_florist_rounded,
    Icons.wb_sunny_rounded,
    Icons.volunteer_activism_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(messages.length, (i) {
        final icon = _icons[i % _icons.length];
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: scheme.onSecondary,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Icon(icon, color: scheme.primary.withOpacity(0.6), size: 16),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  messages[i],
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final ColorScheme scheme;

  const _SectionTitle({required this.title, required this.scheme});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: 'Nunito',
        fontSize: 17,
        fontWeight: FontWeight.w900,
        color: scheme.onSurface,
      ),
    );
  }
}