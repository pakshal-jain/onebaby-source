import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? color;
  final VoidCallback? onTap;
  final bool soft;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.onTap,
    this.soft = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = color ??
        (isDark ? AppColors.surfaceDark : AppColors.surfaceLight);

    final shadow = soft
        ? BoxShadow(
            color: const Color(0xFF6B4A35).withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        : BoxShadow(
            color: const Color(0xFF6B4A35).withOpacity(0.10),
            blurRadius: 14,
            offset: const Offset(0, 6),
          );

    final container = Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.white.withOpacity(0.90),
          width: 1.5,
        ),
        boxShadow: [shadow],
      ),
      padding: padding ?? const EdgeInsets.all(20),
      child: child,
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: container);
    }
    return container;
  }
}
