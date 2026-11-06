
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../auth/auth_provider.dart';
import '../auth/baby_provider.dart';
import '../growth/growth_chart_screen.dart'
    show GrowthMetric, GrowthMetricX, isPlausibleGrowthValue, logGrowthMeasurement;
import '../../core/services/image_compress.dart';
import '../../core/theme/designer_tokens.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

enum _MetricKind { weight, height, head }

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  Future<void> _pickPhoto() async {
    final baby = ref.read(babyProvider);
    if (baby == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).profileSetUpBabyDetailsFirst)),
      );
      return;
    }
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );
      if (picked == null) return;
      final bytes = await compressImageBytes(await File(picked.path).readAsBytes());
      final dataUri = 'data:image/jpeg;base64,${base64Encode(bytes)}';
      await ref.read(babyProvider.notifier).save(
            baby.copyWith(photo: dataUri),
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).profilePhotoUpdated)),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).profilePhotoUpdateFailed)),
        );
      }
    }
  }

  Future<void> _editMetric({required _MetricKind kind}) async {
    final baby = ref.read(babyProvider);
    if (baby == null) return;

    final l10n = AppLocalizations.of(context);
    final (label, unit, hint, current) = switch (kind) {
      _MetricKind.weight => (l10n.profileMetricWeight, 'kg', l10n.profileWeightHint, baby.weightKg),
      _MetricKind.height => (l10n.profileMetricHeight, 'cm', l10n.profileHeightHint, baby.heightCm),
      _MetricKind.head =>
        (l10n.profileMetricHeadCircumference, 'cm', l10n.profileHeadHint, baby.headCm),
    };

    final controller = TextEditingController(text: current?.toString() ?? '');
    String weightUnit = 'kg';
    const lbsPerKg = 2.2046226218;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(l10n.profileUpdateMetricTitle(label)),
          content: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              hintText: hint,
              suffixIcon: kind == _MetricKind.weight
                  ? Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: weightUnit,
                          isDense: true,
                          items: [
                            DropdownMenuItem(value: 'kg', child: Text(l10n.babyDetailsUnitKg)),
                            DropdownMenuItem(value: 'lbs', child: Text(l10n.babyDetailsUnitLbs)),
                          ],
                          onChanged: (v) =>
                              setDialogState(() => weightUnit = v ?? 'kg'),
                        ),
                      ),
                    )
                  : null,
              suffixText: kind == _MetricKind.weight ? null : unit,
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.trackerCancelButton)),
            TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.trackerSaveButton)),
          ],
        ),
      ),
    );

    if (confirmed == true) {
      var v = double.tryParse(controller.text.trim());
      if (v != null) {
        if (kind == _MetricKind.weight && weightUnit == 'lbs') {
          v = double.parse((v / lbsPerKg).toStringAsFixed(2));
        }
        final growthMetric = switch (kind) {
          _MetricKind.weight => GrowthMetric.weight,
          _MetricKind.height => GrowthMetric.height,
          _MetricKind.head => GrowthMetric.head,
        };

        if (!isPlausibleGrowthValue(growthMetric, v)) {
          final (lo, hi) = growthMetric.plausibleRange;
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Theme.of(context).colorScheme.error,
                content: Text(l10n.trackerGrowthRangeError(label, '$lo', '$hi', unit)),
              ),
            );
          }
          controller.dispose();
          return;
        }

        final updated = switch (kind) {
          _MetricKind.weight => baby.copyWith(weightKg: v),
          _MetricKind.height => baby.copyWith(heightCm: v),
          _MetricKind.head => baby.copyWith(headCm: v),
        };
        await ref.read(babyProvider.notifier).save(updated);

        if (mounted) {
          try {
            await logGrowthMeasurement(ref,
                metric: growthMetric, value: v, unit: unit);
          } catch (_) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  content: Text(l10n.trackerLogSyncFailedError),
                ),
              );
            }
          }
        }
      }
    }
    controller.dispose();
  }

  Future<void> _confirmSignOut() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.profileSignOutTitle),
        content: Text(l10n.profileSignOutConfirmBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.trackerCancelButton)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(
                foregroundColor: Theme.of(ctx).colorScheme.error),
            child: Text(l10n.profileSignOutButton),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(authProvider.notifier).logout();
      resetSessionProviders(ref);
      if (mounted) context.go('/language');
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final auth = ref.watch(authProvider);
    final baby = ref.watch(babyProvider);
    final user = auth.user;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _HeroBanner(
                  user: user,
                  baby: baby,
                  onPickPhoto: _pickPhoto,
                ),
              ),

              SizedBox(
                height: 20,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _StatTile(
                        tone: td(const Color(0xFFF6E7D0), const Color(0xFF3B3222)),
                        icon: Icons.monitor_weight_outlined,
                        svgAsset:
                            'assets/images/designer/Final2_17-profiletab__health-first-weight-scale-svgrepo-com.svg',
                        value: baby?.weightKg?.toStringAsFixed(1) ?? '—',
                        unit: 'kg',
                        label: l10n.profileWeightLabel,
                        onTap: () => _editMetric(kind: _MetricKind.weight),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatTile(
                        tone: td(const Color(0xFFDDE7D5), const Color(0xFF2A3326)),
                        icon: Icons.height_rounded,
                        svgAsset:
                            'assets/images/designer/Final2_17-profiletab__ruler-svgrepo-com.svg',
                        value: baby?.heightCm?.toStringAsFixed(1) ?? '—',
                        unit: 'cm',
                        label: l10n.profileHeightLabel,
                        onTap: () => _editMetric(kind: _MetricKind.height),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatTile(
                        tone: td(const Color(0xFFDDDCEF), const Color(0xFF33314A)),
                        icon: Icons.radio_button_unchecked_rounded,
                        svgAsset:
                            'assets/images/designer/Final2_17-profiletab__measuring-tape-miscellaneous-svgrepo-com.svg',
                        value: baby?.headCm?.toStringAsFixed(1) ?? '—',
                        unit: 'cm',
                        label: l10n.profileHeadCircLabel,
                        onTap: () => _editMetric(kind: _MetricKind.head),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: InkWell(
                  onTap: () => context.push('/growth-chart'),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: scheme.onSecondary,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: scheme.outlineVariant.withOpacity(0.35)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.show_chart_rounded,
                            size: 20, color: scheme.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            l10n.growthChartTitle,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: ProfileTokens.labels,
                            ),
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded,
                            color: ProfileTokens.secondary),
                      ],
                    ),
                  ),
                ),
              ),
              if (baby?.bloodGroup != null || baby?.isTwin != null) ...[
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      if (baby?.bloodGroup != null)
                        Expanded(
                          child: _StatTile(
                            tone: td(const Color(0xFFF3D9D9),
                                const Color(0xFF3B2626)),
                            icon: Icons.bloodtype_outlined,
                            value: baby!.bloodGroup!,
                            unit: '',
                            label: l10n.babyDetailsBloodGroupLabel,
                            onTap: () => context.push('/baby-details'),
                          ),
                        ),
                      if (baby?.bloodGroup != null && baby?.isTwin != null)
                        const SizedBox(width: 12),
                      if (baby?.isTwin != null)
                        Expanded(
                          child: _StatTile(
                            tone: td(const Color(0xFFE6E0F3),
                                const Color(0xFF302A42)),
                            icon: Icons.child_friendly_outlined,
                            value: baby!.isTwin!
                                ? l10n.babyDetailsTwinsYes
                                : l10n.babyDetailsTwinsNo,
                            unit: '',
                            label: l10n.babyDetailsTwinsLabel,
                            onTap: () => context.push('/baby-details'),
                          ),
                        ),
                      if (baby?.bloodGroup == null || baby?.isTwin == null) ...[
                        const SizedBox(width: 12),
                        const Spacer(),
                      ],
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 32),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _ListRow(
                      icon: Icons.person_outline_rounded,
                      svgAsset:
                          'assets/images/designer/Final2_17-profiletab__profile-circle-svgrepo-com.svg',
                      iconColor: td(const Color(0xFF000000), const Color(0xFFF2E9DF)),
                      iconBg: td(const Color(0xFFF4DDD8), const Color(0xFF43302C)),
                      label: l10n.profileEditBabyDetails,
                      subtitle: l10n.profileEditBabyDetailsSubtitle,
                      onTap: () => context.push('/baby-details'),
                    ),
                    _buildDivider(scheme),
                    _ListRow(
                      icon: Icons.notifications_outlined,
                      svgAsset:
                          'assets/images/designer/Final2_17-profiletab__bell-part-2-svgrepo-com_(2).svg',
                      iconColor: td(const Color(0xFF000000), const Color(0xFFF2E9DF)),
                      iconBg: td(const Color(0xFFF6E7C9), const Color(0xFF3B3319)),
                      label: l10n.profileNotifications,
                      subtitle: l10n.profileNotificationsSubtitle,
                      onTap: () => context.push('/notifications'),
                    ),
                    _buildDivider(scheme),
                    _ListRow(
                      icon: Icons.language_rounded,
                      svgAsset:
                          'assets/images/designer/Final2_17-profiletab__world-svgrepo-com.svg',
                      iconColor: td(const Color(0xFF000000), const Color(0xFFF2E9DF)),
                      iconBg: td(const Color(0xFFDDDCEF), const Color(0xFF33314A)),
                      keepSvgColors: true,
                      label: l10n.profileLanguage,
                      subtitle: l10n.profileLanguageSubtitle,
                      onTap: () => context.push('/language'),
                    ),
                    _buildDivider(scheme),
                    _ListRow(
                      icon: Icons.settings_outlined,
                      svgAsset:
                          'assets/images/designer/Final2_17-profiletab__settings-svgrepo-com.svg',
                      iconColor: td(const Color(0xFF000000), const Color(0xFFF2E9DF)),
                      iconBg: td(const Color(0xFFD9E8D2), const Color(0xFF2A3326)),
                      label: l10n.profileSettings,
                      subtitle: l10n.profileSettingsSubtitle,
                      onTap: () => context.push('/settings'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider(ColorScheme scheme) {
    return Divider(
      height: 10,
      thickness: 0.5,
      color: scheme.outlineVariant.withOpacity(.2),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  final dynamic user;
  final dynamic baby;
  final VoidCallback onPickPhoto;

  const _HeroBanner({
    required this.user,
    required this.baby,
    required this.onPickPhoto,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final babyName = (baby?.name?.isNotEmpty == true)
        ? baby!.name as String
        : (user?.displayName?.isNotEmpty == true
            ? user!.displayName as String
            : AppLocalizations.of(context).babyDetailsDefaultBabyName);

    final ageText = baby?.ageDisplay(AppLocalizations.of(context)) ?? '';
    final email = (user?.email ?? '') as String;
    final photoUrl = (baby?.photo ?? '') as String;

    Uint8List? photoBytes;
    if (photoUrl.startsWith('data:') && photoUrl.contains(',')) {
      try {
        photoBytes = base64Decode(photoUrl.split(',').last);
      } catch (_) {
        photoBytes = null;
      }
    }

    return Row(
      children: [
        GestureDetector(
          onTap: onPickPhoto,
          child: SizedBox(
            width: 100,
            height: 100,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: photoBytes != null
                  ? Image.memory(
                      photoBytes,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Image.asset(
                        'assets/images/designer/final1_0-logo__finalapplogo.png',
                        fit: BoxFit.cover,
                      ),
                    )
                  : Image.asset(
                      'assets/images/designer/final1_0-logo__finalapplogo.png',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Image.asset(
                        'assets/images/setting_profile (1).png',
                        fit: BoxFit.cover,
                      ),
                    ),
            ),
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                babyName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 26,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                ageText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _defaultAvatar(ColorScheme scheme) {
    return Container(
      color: scheme.primary.withOpacity(0.2),
      child: Icon(Icons.child_care_rounded,
          size: 62, color: scheme.onPrimary.withOpacity(0.9)),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final ColorScheme scheme;

  const _SectionHeader({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: scheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final Color tone;
  final IconData icon;
  final String? svgAsset;
  final String value;
  final String unit;
  final String label;
  final VoidCallback onTap;

  const _StatTile({
    required this.tone,
    required this.icon,
    this.svgAsset,
    required this.value,
    required this.unit,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: scheme.onSecondary,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 45,
              height: 45,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: tone.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: svgAsset != null
                  ? SvgPicture.asset(
                      svgAsset!,
                      width: 26,
                      height: 26,
                    )
                  : Icon(icon,
                      size: 26,
                      color: td(const Color(0xFF333333), const Color(0xFFEDE3D8))),
            ),
            const SizedBox(height: 12),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: value,
                    style:
                        TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
                  ),
                  if (unit.isNotEmpty)
                    TextSpan(
                      text: ' $unit',
                      style: TextStyle(
                          fontSize: 14, color: scheme.onSurfaceVariant),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ListCard extends StatelessWidget {
  final List<Widget> children;
  const _ListCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.outlineVariant.withOpacity(0.4)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: children),
      ),
    );
  }
}

class _ListRow extends StatelessWidget {
  final IconData icon;
  final String? svgAsset;
  final Color iconColor;
  final Color iconBg;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  final bool keepSvgColors;

  const _ListRow({
    required this.icon,
    this.svgAsset,
    required this.iconColor,
    required this.iconBg,
    required this.label,
    required this.subtitle,
    required this.onTap,
    this.keepSvgColors = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
              ),
              child: svgAsset != null
                  ? SvgPicture.asset(
                      svgAsset!,
                      colorFilter: keepSvgColors
                          ? null
                          : ColorFilter.mode(iconColor, BlendMode.srcIn),
                    )
                  : Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: ProfileTokens.labels,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: ProfileTokens.secondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: ProfileTokens.secondary),
          ],
        ),
      ),
    );
  }
}
