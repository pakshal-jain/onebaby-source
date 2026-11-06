import 'dart:async';

import 'package:flutter/cupertino.dart' show CupertinoLocalizations, DefaultCupertinoLocalizations;
import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'core/localization/locale_map.dart';
import 'core/router/router.dart';
import 'core/services/notification_service.dart';
import 'core/theme/colors.dart';
import 'core/theme/designer_tokens.dart';
import 'l10n/generated/app_localizations.dart';

final sharedPreferencesProvider =
    Provider<SharedPreferences>((ref) => throw UnimplementedError());

final themeProvider =
    StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ThemeNotifier(prefs);
});

class ThemeNotifier extends StateNotifier<ThemeMode> {
  final SharedPreferences _prefs;
  static const _key = 'obaby:theme';

  ThemeNotifier(this._prefs) : super(_fromPrefs(_prefs));

  static ThemeMode _fromPrefs(SharedPreferences prefs) {
    final saved = prefs.getString(_key);
    switch (saved) {
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      default:
        return ThemeMode.light;
    }
  }

  Future<void> setTheme(ThemeMode mode) async {
    state = mode;
    switch (mode) {
      case ThemeMode.dark:
        await _prefs.setString(_key, 'dark');
        break;
      case ThemeMode.system:
        await _prefs.setString(_key, 'system');
        break;
      default:
        await _prefs.setString(_key, 'light');
    }
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocaleNotifier(prefs);
});

class LocaleNotifier extends StateNotifier<Locale> {
  static const _key = '@obaby:lang';

  LocaleNotifier(this._prefs) : super(_fromPrefs(_prefs));
  final SharedPreferences _prefs;

  static Locale _fromPrefs(SharedPreferences prefs) =>
      localeForLanguageName(prefs.getString(_key));

  void setByLanguageName(String languageName) {
    state = localeForLanguageName(languageName);
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  tz.initializeTimeZones();
  await NotificationService().init();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const OBabyApp(),
    ),
  );
}

class OBabyApp extends ConsumerWidget {
  const OBabyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final locale = ref.watch(localeProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'One Baby',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,

      builder: (context, child) {
        final brightness = Theme.of(context).brightness;
        AppDark.on = brightness == Brightness.dark;
        return KeyedSubtree(
          key: ValueKey(brightness),
          child: child ?? const SizedBox.shrink(),
        );
      },

      routerConfig: router,

      locale: locale,
      localizationsDelegates: kLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}

const List<LocalizationsDelegate<dynamic>> kLocalizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  _FallbackMaterialLocalizationsDelegate(),
  _FallbackWidgetsLocalizationsDelegate(),
  _FallbackCupertinoLocalizationsDelegate(),
];

class _FallbackMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _FallbackMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(_FallbackMaterialLocalizationsDelegate old) => false;
}

class _FallbackCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _FallbackCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(_FallbackCupertinoLocalizationsDelegate old) => false;
}

class _FallbackWidgetsLocalizationsDelegate
    extends LocalizationsDelegate<WidgetsLocalizations> {
  const _FallbackWidgetsLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<WidgetsLocalizations> load(Locale locale) =>
      SynchronousFuture<WidgetsLocalizations>(
        _DirectionalWidgetsLocalizations(
          kRtlLocales.contains(locale.languageCode)
              ? TextDirection.rtl
              : TextDirection.ltr,
        ),
      );

  @override
  bool shouldReload(_FallbackWidgetsLocalizationsDelegate old) => false;
}

class _DirectionalWidgetsLocalizations extends DefaultWidgetsLocalizations {
  const _DirectionalWidgetsLocalizations(this.textDirection);

  @override
  final TextDirection textDirection;
}
