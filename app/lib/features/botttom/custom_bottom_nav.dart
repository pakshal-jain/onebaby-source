import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../l10n/generated/app_localizations.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.of(context).viewPadding.bottom;

    return Container(
      height: 74 + bottomInset,
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          _item(
            context,
            icon: Icons.home_rounded,
            label: l10n.bottomNavHome,
            index: 0,
          ),
          _item(
            context,
            icon: Icons.bar_chart_rounded,
            label: l10n.bottomNavCry,
            index: 1,
          ),
          _item(
            context,
            icon: Icons.playlist_add_check_rounded,
            label: l10n.bottomNavQuickLog,
            index: 2,
          ),
          _item(
            context,
            icon: Icons.notifications_active_rounded,
            label: l10n.bottomNavReminders,
            index: 3,
          ),
          _item(
            context,
            icon: Icons.person_rounded,
            label: l10n.bottomNavProfile,
            index: 4,
          ),
        ],
      ),
    );
  }

  Widget _item(
      BuildContext context, {
        required IconData icon,
        required String label,
        required int index,
        String? svgAsset,
      }) {
    final scheme = Theme.of(context).colorScheme;
    final selected = currentIndex == index;
    final color =
        selected ? scheme.primary : scheme.onSurfaceVariant;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(
            horizontal: 4,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              svgAsset != null
                  ? SvgPicture.asset(
                      svgAsset,
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                    )
                  : Icon(icon, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}