import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/services/app_update_service.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _floatController;

  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.0, 0.5, curve: Curves.easeIn)),
    );

    _mainController.forward();
    _checkForUpdate();
  }

  Future<void> _checkForUpdate() async {
    final status = await AppUpdateService().check();
    if (!mounted) return;
    if (status.required || status.available) {
      ref.read(appUpdateStatusProvider.notifier).state = status;
    }
  }

  @override
  void dispose() {
    _mainController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: td(const Color(0xFFF5EEE6), const Color(0xFF1C1613)),
      body: Stack(
        children: [
          _PositionedBlob(
            top: -50,
            right: -30,
            size: 280,
            color: const Color(0xFFB8744B).withOpacity(0.06),
            animation: _floatController,
            offsetModifier: 1.0,
          ),
          _PositionedBlob(
            bottom: -20,
            left: -40,
            size: 220,
            color: const Color(0xFF3A2A24).withOpacity(0.04),
            animation: _floatController,
            offsetModifier: -0.8,
          ),

          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: RepaintBoundary(
                child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedBuilder(
                      animation: _floatController,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, sin(_floatController.value * 2 * pi) * 12),
                          child: child,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(36),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF3A2A24).withOpacity(0.12),
                              blurRadius: 40,
                              spreadRadius: 4,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(36),
                          child: Image.asset(
                            'assets/images/designer/final1_0-logo__finalapplogo.png',
                            width: 150,
                            height: 150,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Image.asset(
                              'assets/images/onebabyfrontpage.png',
                              width: 150,
                              height: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 36),

                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: l10n.splashWordmarkOne,
                            style: GoogleFonts.poppins(
                              fontSize: 44,
                              fontWeight: FontWeight.w800,
                              color: td(const Color(0xFF3A2A24), const Color(0xFFF2E9DF)),
                              letterSpacing: -1,
                            ),
                          ),
                          TextSpan(
                            text: l10n.splashWordmarkBaby,
                            style: GoogleFonts.poppins(
                              fontSize: 44,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFFB8744B),
                              letterSpacing: -1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    Text(
                      l10n.splashTagline,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: td(const Color(0xFF8C7766), const Color(0xFFA99A8B)),
                        letterSpacing: 4,
                      ),
                    ),
                  ],
                ),
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: RepaintBoundary(
                child: Center(
                child: SizedBox(
                  width: 140,
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          minHeight: 4,
                          backgroundColor: td(const Color(0xFFE9DED1), const Color(0xFF3E332A)),
                          valueColor: AlwaysStoppedAnimation<Color>(
                              const Color(0xFFB8744B)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.splashLoading,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF8C7766),
                        ),
                      ),
                    ],
                  ),
                ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PositionedBlob extends StatelessWidget {
  final double? top, bottom, left, right;
  final double size;
  final Color color;
  final Animation<double> animation;
  final double offsetModifier;

  const _PositionedBlob({
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.size,
    required this.color,
    required this.animation,
    required this.offsetModifier,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(
              cos(animation.value * 2 * pi) * 25 * offsetModifier,
              sin(animation.value * 2 * pi) * 25 * offsetModifier,
            ),
            child: child,
          );
        },
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
        ),
      ),
    );
  }
}