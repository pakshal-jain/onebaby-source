import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GlowingBulb extends StatelessWidget {
  const GlowingBulb({
    super.key,
    required this.animation,
    required this.bulbSize,
    this.rayColor = const Color(0xFFFFC107),
  });

  final Animation<double> animation;

  final double bulbSize;

  final Color rayColor;

  double get _extent => bulbSize * 1.8;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _extent,
      height: _extent,
      child: AnimatedBuilder(
        animation: animation,
        child: SvgPicture.asset(
          'assets/images/designer/Final2_4-homepage__light-bulb-svgrepo-com.svg',
          width: bulbSize,
          height: bulbSize,
        ),
        builder: (context, child) {
          final t = Curves.easeInOut.transform(animation.value);
          return CustomPaint(
            painter: _RayPainter(t: t, color: rayColor),
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: rayColor.withValues(alpha: 0.15 + 0.35 * t),
                      blurRadius: 10 + 14 * t,
                      spreadRadius: 1 + 3 * t,
                    ),
                  ],
                ),
                child: child,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RayPainter extends CustomPainter {
  const _RayPainter({required this.t, required this.color});

  final double t;
  final Color color;

  static const int _count = 12;

  static const double _gapAtBase = math.pi / 3;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    final inner = r * 0.60;
    final outer = inner + r * (0.15 + 0.10 * t);

    final paint = Paint()
      ..color = color.withValues(alpha: 0.55 + 0.45 * t)
      ..strokeWidth = math.max(1.5, r * 0.07)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    const start = math.pi / 2 + _gapAtBase / 2;
    const sweep = math.pi * 2 - _gapAtBase;
    const step = sweep / (_count - 1);

    for (var i = 0; i < _count; i++) {
      final a = start + step * i;
      final d = Offset(math.cos(a), math.sin(a));
      canvas.drawLine(centre + d * inner, centre + d * outer, paint);
    }
  }

  @override
  bool shouldRepaint(_RayPainter old) => old.t != t || old.color != color;
}
