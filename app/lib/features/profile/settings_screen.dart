import 'package:dio/dio.dart' show DioException;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:onebaby/shared/widgets/custome_app_bar.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../main.dart' show themeProvider;
import '../../core/api/api_client.dart';
import '../../core/storage/storage_service.dart';
import '../../l10n/generated/app_localizations.dart';
import '../auth/auth_provider.dart';

const String _kPrefsNotifications = 'obaby:settings_notifications';
const String _kPrefsMetric = 'obaby:settings_metric';

final _settingsProvider =
StateNotifierProvider<_SettingsNotifier, _SettingsState>((ref) {
  return _SettingsNotifier();
});

class _SettingsState {
  final bool darkMode;
  final bool notifications;
  final bool metricUnits;
  final bool loading;

  const _SettingsState({
    this.darkMode = false,
    this.notifications = true,
    this.metricUnits = true,
    this.loading = true,
  });

  _SettingsState copyWith({
    bool? darkMode,
    bool? notifications,
    bool? metricUnits,
    bool? loading,
  }) =>
      _SettingsState(
        darkMode: darkMode ?? this.darkMode,
        notifications: notifications ?? this.notifications,
        metricUnits: metricUnits ?? this.metricUnits,
        loading: loading ?? this.loading,
      );
}

class _SettingsNotifier extends StateNotifier<_SettingsState> {
  final _storage = StorageService();

  _SettingsNotifier() : super(const _SettingsState()) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final theme = prefs.getString('obaby:theme');
    final dark = theme == 'dark';

    final notifications = prefs.getBool(_kPrefsNotifications) ?? true;
    final metric = prefs.getBool(_kPrefsMetric) ?? true;

    state = _SettingsState(
      darkMode: dark,
      notifications: notifications,
      metricUnits: metric,
      loading: false,
    );
  }

  Future<void> setDarkMode(bool value) async {
    state = state.copyWith(darkMode: value);
    final prefs = await SharedPreferences.getInstance();
    if (value) {
      await prefs.setString('obaby:theme', 'dark');
    } else {
      await prefs.setString('obaby:theme', 'light');
    }
  }

  Future<void> setNotifications(bool value) async {
    state = state.copyWith(notifications: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kPrefsNotifications, value);
  }

  Future<void> setMetricUnits(bool value) async {
    state = state.copyWith(metricUnits: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kPrefsMetric, value);
  }
}

final _appVersionProvider = FutureProvider<String>((ref) async {
  try {
    final info = await PackageInfo.fromPlatform();
    return 'v${info.version} (${info.buildNumber})';
  } catch (_) {
    return 'v1.0.0';
  }
});

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    final settings = ref.watch(_settingsProvider);
    final versionAsync = ref.watch(_appVersionProvider);

    return CustomAppBar(
      imageAsset: 'assets/images/crying.png',
      subtitle: l10n.settingsAppBarSubtitle,
      slivers: [

        SliverToBoxAdapter(
          child: _SectionHeader(title: l10n.settingsSectionAppearance, icon: Icons.palette_rounded, iconColor: scheme.primary, scheme: scheme),
        ),
        SliverToBoxAdapter(
          child: _SettingsContainer(
            scheme: scheme,
            children: [
              _SwitchTile(
                scheme: scheme,
                icon: Icons.dark_mode_outlined,
                iconBg: scheme.surface,
                accentColor: scheme.primary,
                label: l10n.settingsDarkModeLabel,
                subtitle: l10n.settingsDarkModeSubtitle,
                value: settings.darkMode,
                showDivider: false,
                onChanged: (v) {
                  ref.read(_settingsProvider.notifier).setDarkMode(v);
                  ref.read(themeProvider.notifier).setTheme(
                        v ? ThemeMode.dark : ThemeMode.light,
                      );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: scheme.surfaceContainerHigh,
                      content: Text(
                        v ? l10n.settingsDarkModeOnToast : l10n.settingsDarkModeOffToast,
                        style: TextStyle(color: scheme.onSurface, fontFamily: 'Nunito', fontWeight: FontWeight.w600),
                      ),
                      duration: const Duration(seconds: 3),
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        SliverToBoxAdapter(
          child: _SectionHeader(title: l10n.settingsSectionLanguageRegion, icon: Icons.language_rounded, iconColor: scheme.secondary, scheme: scheme),
        ),
        SliverToBoxAdapter(
          child: _SettingsContainer(
            scheme: scheme,
            children: [
              _NavTile(
                scheme: scheme,
                icon: Icons.translate_rounded,
                iconBg: scheme.surface,
                accentColor: scheme.primary,
                label: l10n.settingsAppLanguageLabel,
                subtitle: l10n.settingsAppLanguageSubtitle,
                onTap: () => context.push('/language'),
              ),
            ],
          ),
        ),

        SliverToBoxAdapter(
          child: _SectionHeader(title: l10n.settingsSectionPreferences, icon: Icons.tune_rounded, iconColor: scheme.tertiary, scheme: scheme),
        ),
        SliverToBoxAdapter(
          child: _SettingsContainer(
            scheme: scheme,
            children: [
              _SwitchTile(
                scheme: scheme,
                icon: Icons.notifications_outlined,
                iconBg: scheme.surface,
                accentColor: scheme.primary,
                label: l10n.settingsNotificationsLabel,
                subtitle: l10n.settingsNotificationsSubtitle,
                value: settings.notifications,
                showDivider: true,
                onChanged: (v) => ref.read(_settingsProvider.notifier).setNotifications(v),
              ),
              _SwitchTile(
                scheme: scheme,
                icon: Icons.straighten_rounded,
                iconBg: scheme.surface,
                accentColor: scheme.primary,
                label: l10n.settingsMetricUnitsLabel,
                subtitle: l10n.settingsMetricUnitsSubtitle,
                value: settings.metricUnits,
                showDivider: false,
                onChanged: (v) => ref.read(_settingsProvider.notifier).setMetricUnits(v),
              ),
            ],
          ),
        ),

        SliverToBoxAdapter(
          child: _SectionHeader(title: l10n.settingsSectionAboutApp, icon: Icons.info_rounded, iconColor: scheme.primary, scheme: scheme),
        ),
        SliverToBoxAdapter(
          child: _SettingsContainer(
            scheme: scheme,
            children: [
              _InfoTile(
                scheme: scheme,
                icon: Icons.info_outline_rounded,
                iconBg: scheme.surface,
                accentColor: scheme.primary,
                label: l10n.settingsAppVersionLabel,
                subtitle: l10n.settingsAppVersionSubtitle,
                trailing: versionAsync.when(
                  data: (v) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: scheme.surface, borderRadius: BorderRadius.circular(12)),
                    child: Text(v, style: TextStyle(fontFamily: 'Nunito', fontSize: 12, fontWeight: FontWeight.bold, color: scheme.primary)),
                  ),
                  loading: () => SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 1.5, color: scheme.primary)),
                  error: (_, __) => Text(l10n.settingsAppVersionFallback, style: TextStyle(fontFamily: 'Nunito', fontSize: 13, color: scheme.onSurfaceVariant)),
                ),
                showDivider: true,
              ),
              _NavTile(
                scheme: scheme,
                icon: Icons.privacy_tip_outlined,
                iconBg: scheme.surface,
                accentColor: scheme.primary,
                label: l10n.settingsPrivacyPolicyLabel,
                subtitle: l10n.settingsPrivacyPolicySubtitle,
                onTap: () => _launchWebUrl(context, 'https://obaby-api.ubikon.in/privacy'),
                showDivider: true,
              ),
              _NavTile(
                scheme: scheme,
                icon: Icons.gavel_outlined,
                iconBg: scheme.surface,
                accentColor: scheme.primary,
                label: l10n.settingsTermsOfUseLabel,
                subtitle: l10n.settingsTermsOfUseSubtitle,
                onTap: () => _launchWebUrl(context, 'https://obaby-api.ubikon.in/terms'),
              ),
            ],
          ),
        ),

        SliverToBoxAdapter(
          child: _SectionHeader(title: l10n.settingsSectionDangerZone, icon: Icons.report_problem_rounded, iconColor: scheme.error, scheme: scheme, hideViewAll: true,
          ),
        ),
        SliverToBoxAdapter(
          child: _SettingsContainer(
            scheme: scheme,
            customBorderColor: scheme.error.withOpacity(0.3),
            children: [
              _NavTile(
                scheme: scheme,
                icon: Icons.logout,
                iconBg: scheme.surface,
                accentColor: scheme.primary,
                label: l10n.settingsLogoutLabel,
                subtitle: l10n.settingsLogoutSubtitle,
                onTap: () => _confirmLogoutAccount(context, ref, scheme),
              ),
            ],
          ),
        ),

        SliverToBoxAdapter(
          child: _SettingsContainer(
            scheme: scheme,
            customBorderColor: scheme.error.withOpacity(0.3),
            children: [
              _NavTile(
                scheme: scheme,
                icon: Icons.delete_forever_rounded,
                iconBg: scheme.errorContainer.withOpacity(.3),
                accentColor: scheme.error,
                label: l10n.settingsDeleteAccountLabel,
                subtitle: l10n.settingsDeleteAccountSubtitle,
                customTextColor: scheme.error,
                onTap: () => _confirmDeleteAccount(context, ref, scheme),
              ),
            ],
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ], title: l10n.settingsScreenTitle,

    );
  }

  Future<void> _launchWebUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    bool ok = false;
    try {
      ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(AppLocalizations.of(context).settingsCouldNotOpenUrl(url)),
        ),
      );
    }
  }

  Future<void> _confirmLogoutAccount(BuildContext context, WidgetRef ref, ColorScheme scheme) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: scheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          l10n.settingsLogoutDialogTitle,
          style: TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w900, color: scheme.onSurface),
        ),
        content: Text(
          l10n.settingsLogoutDialogBody,
          style: TextStyle(fontFamily: 'Nunito', color: scheme.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              l10n.settingsCancelButton,
              style: TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w700, color: scheme.primary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              l10n.settingsLogoutButton,
              style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await ref.read(authProvider.notifier).logout();
    resetSessionProviders(ref);
    if (context.mounted) context.go('/language');
  }
  Future<void> _confirmDeleteAccount(BuildContext context, WidgetRef ref, ColorScheme scheme) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: scheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          l10n.settingsDeleteAccountDialogTitle,
          style: TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w900, color: scheme.onSurface),
        ),
        content: Text(
          l10n.settingsDeleteAccountDialogBody,
          style: TextStyle(fontFamily: 'Nunito', color: scheme.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              l10n.settingsCancelButton,
              style: TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w700, color: scheme.primary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              l10n.settingsDeleteButton,
              style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    String? password;
    for (var attempt = 0; attempt < 2; attempt++) {
      try {
        await ApiClient().delete(
          '/api/auth/me',
          data: password != null ? {'password': password} : null,
        );
        break;
      } on DioException catch (e) {
        final status = e.response?.statusCode;
        if ((status == 400 || status == 401) && context.mounted) {
          password = await _askDeletePassword(
            context,
            scheme,
            wrongPassword: status == 401,
          );
          if (password == null) return;
          continue;
        }
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text(AppLocalizations.of(context).settingsDeleteAccountFailedError),
            ),
          );
        }
        return;
      } catch (_) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text(AppLocalizations.of(context).settingsDeleteAccountFailedError),
            ),
          );
        }
        return;
      }
    }

    await ref.read(authProvider.notifier).logout();
    resetSessionProviders(ref);
    if (context.mounted) context.go('/language');
  }

  Future<String?> _askDeletePassword(
    BuildContext context,
    ColorScheme scheme, {
    bool wrongPassword = false,
  }) {
    final controller = TextEditingController();
    final l10n = AppLocalizations.of(context);
    return showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: scheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          l10n.settingsConfirmPasswordDialogTitle,
          style: TextStyle(
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w900,
              color: scheme.onSurface),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              wrongPassword
                  ? l10n.settingsWrongPasswordError
                  : l10n.settingsConfirmPasswordBody,
              style:
                  TextStyle(fontFamily: 'Nunito', color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              obscureText: true,
              autofocus: true,
              decoration: InputDecoration(
                hintText: l10n.settingsPasswordFieldHint,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              l10n.settingsCancelButton,
              style: TextStyle(
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w700,
                  color: scheme.primary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
              elevation: 0,
              minimumSize: const Size(0, 40),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            onPressed: () =>
                Navigator.pop(context, controller.text.trim()),
            child: Text(
              l10n.settingsDeleteButton,
              style: const TextStyle(
                  fontFamily: 'Nunito', fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final ColorScheme scheme;
  final bool hideViewAll;

  const _SectionHeader({required this.title, required this.icon, required this.iconColor, required this.scheme, this.hideViewAll = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 20),
              const SizedBox(width: 8),
              Text(
                title.toUpperCase(),
                style: TextStyle(fontFamily: 'Nunito', fontSize: 12, fontWeight: FontWeight.w900, color: scheme.onSurfaceVariant, letterSpacing: 1.1),
              ),
            ],
          ),
          if (!hideViewAll)
            Text(AppLocalizations.of(context).settingsOptionsLabel, style: TextStyle(fontFamily: 'Nunito', color: scheme.onSurfaceVariant.withOpacity(0.5), fontWeight: FontWeight.w700, fontSize: 12)),
        ],
      ),
    );
  }
}

class _SettingsContainer extends StatelessWidget {
  final ColorScheme scheme;
  final List<Widget> children;
  final Color? customBorderColor;

  const _SettingsContainer({required this.scheme, required this.children, this.customBorderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(
        color: scheme.onSecondary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: children),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final ColorScheme scheme;
  final IconData icon;
  final Color iconBg;
  final Color accentColor;
  final String label;
  final String subtitle;
  final bool value;
  final bool showDivider;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.scheme,
    required this.icon,
    required this.iconBg,
    required this.accentColor,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.showDivider,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(16)),
              child: Icon(icon, size: 24, color: accentColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(fontFamily: 'Nunito', fontSize: 15, fontWeight: FontWeight.w700, color: scheme.onSurface)),
                  const SizedBox(height: 3),
                  Text(subtitle, style: TextStyle(fontFamily: 'Nunito', fontSize: 12, color: scheme.onSurfaceVariant, height: 1.3)),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: scheme.primary,
            ),
          ],
        ),
      ),
      if (showDivider) Divider(height: 1, thickness: 1, color: scheme.outlineVariant.withOpacity(0.3), indent: 80),
    ],
  );
}

class _NavTile extends StatelessWidget {
  final ColorScheme scheme;
  final IconData icon;
  final Color iconBg;
  final Color accentColor;
  final String label;
  final String subtitle;
  final bool showDivider;
  final Color? customTextColor;
  final VoidCallback onTap;

  const _NavTile({
    required this.scheme,
    required this.icon,
    required this.iconBg,
    required this.accentColor,
    required this.label,
    required this.subtitle,
    required this.onTap,
    this.showDivider = false,
    this.customTextColor,
  });

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(16)),
                child: Icon(icon, size: 24, color: accentColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: TextStyle(fontFamily: 'Nunito', fontSize: 15, fontWeight: FontWeight.w700, color: customTextColor ?? scheme.onSurface)),
                    const SizedBox(height: 3),
                    Text(subtitle, style: TextStyle(fontFamily: 'Nunito', fontSize: 12, color: scheme.onSurfaceVariant, height: 1.3)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant.withOpacity(0.6), size: 24),
            ],
          ),
        ),
      ),
      if (showDivider) Divider(height: 1, thickness: 1, color: scheme.outlineVariant.withOpacity(0.3), indent: 80),
    ],
  );
}

class _InfoTile extends StatelessWidget {
  final ColorScheme scheme;
  final IconData icon;
  final Color iconBg;
  final Color accentColor;
  final String label;
  final String subtitle;
  final Widget trailing;
  final bool showDivider;

  const _InfoTile({
    required this.scheme,
    required this.icon,
    required this.iconBg,
    required this.accentColor,
    required this.label,
    required this.subtitle,
    required this.trailing,
    required this.showDivider,
  });

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(16)),
              child: Icon(icon, size: 24, color: accentColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(fontFamily: 'Nunito', fontSize: 15, fontWeight: FontWeight.w700, color: scheme.onSurface)),
                  const SizedBox(height: 3),
                  Text(subtitle, style: TextStyle(fontFamily: 'Nunito', fontSize: 12, color: scheme.onSurfaceVariant, height: 1.3)),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
      if (showDivider) Divider(height: 1, thickness: 1, color: scheme.outlineVariant.withOpacity(0.3), indent: 80),
    ],
  );
}