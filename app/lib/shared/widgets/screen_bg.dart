import 'package:flutter/material.dart';

import '../../core/theme/designer_tokens.dart';

class ScreenBg extends StatelessWidget {
  final Widget child;
  final String variant;
  final List<Color>? customColors;

  const ScreenBg({
    super.key,
    required this.child,
    this.variant = 'cream',
    this.customColors,
  });

  static const List<Color> _darkGradient = [
    Color(0xFF1C1613),
    Color(0xFF141019),
  ];

  static List<Color> _palette(String variant) {
    if (AppDark.on) return _darkGradient;
    switch (variant) {
      case 'mist':
        return const [Color(0xFFF5F3F8), Color(0xFFEDEAF3)];
      case 'sage':
        return const [Color(0xFFF4F7F3), Color(0xFFECF1EC)];
      case 'sky':
        return const [Color(0xFFF1F4F8), Color(0xFFE7EDF4)];
      case 'blush':
        return const [Color(0xFFFBE6EC), Color(0xFFEFE4F4)];
      case 'peach':
        return const [Color(0xFFF9F3EC), Color(0xFFF4E9DC)];
      case 'rose':
        return const [Color(0xFFFCE4EC), Color(0xFFFFF1E6)];
      case 'sand':
        return const [Color(0xFFF7E7D4), Color(0xFFF1D9C2)];
      case 'night':
        return const [Color(0xFFEDE9F0), Color(0xFFE3DDEA)];
      case 'auth':
        return const [Color(0xFFF7E7D4), Color(0xFFF1D9C2)];
      case 'cream':
      default:
        return const [Color(0xFFF7E8D7), Color(0xFFF0DCCA)];
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = (customColors != null && !AppDark.on)
        ? customColors!
        : _palette(variant);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors,
        ),
      ),
      child: child,
    );
  }
}
