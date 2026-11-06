import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/l10n/generated/app_localizations.dart';

void main() {
  const noMaterialDelegate = {'brx', 'kok', 'ks', 'mai', 'mni', 'sa', 'sat', 'sd'};

  Widget harness({required Locale locale, required WidgetBuilder builder}) {
    return MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: builder),
    );
  }

  testWidgets('English localizations load and expose real strings',
      (tester) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(harness(
      locale: const Locale('en'),
      builder: (context) {
        l10n = AppLocalizations.of(context);
        return const SizedBox.shrink();
      },
    ));

    expect(l10n.appName, isNotEmpty);
    expect(l10n.babyDetailsTwinsLabel, isNotEmpty);
    expect(l10n.babyDetailsBloodGroupLabel, isNotEmpty);
  });

  testWidgets('the app ships a broad set of supported locales', (tester) async {
    expect(AppLocalizations.supportedLocales.length, greaterThan(30));
    final codes =
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
    for (final code in ['en', 'hi', 'fr', 'de', 'ja', 'zh', 'ar', 'ta']) {
      expect(codes, contains(code), reason: '$code should be supported');
    }
  });

  testWidgets('every supported locale loads without throwing', (tester) async {
    for (final locale in AppLocalizations.supportedLocales) {
      if (noMaterialDelegate.contains(locale.languageCode)) continue;
      AppLocalizations? loaded;
      await tester.pumpWidget(harness(
        locale: locale,
        builder: (context) {
          loaded = AppLocalizations.of(context);
          return const SizedBox.shrink();
        },
      ));
      expect(loaded, isNotNull, reason: '$locale failed to load');
      expect(loaded!.appName, isNotEmpty, reason: '$locale has an empty appName');
    }
  });

  test('locales without framework translations', () {
    const knownUnsupported = {'brx', 'kok', 'ks', 'mai', 'mni', 'sa', 'sat', 'sd'};

    const flutterSupported = {
      'af','am','ar','as','az','be','bg','bn','bs','ca','cs','cy','da','de',
      'el','en','es','et','eu','fa','fi','fil','fr','gl','gsw','gu','he','hi',
      'hr','hu','hy','id','is','it','ja','ka','kk','km','kn','ko','ky','lo',
      'lt','lv','mk','ml','mn','mr','ms','my','nb','ne','nl','no','or','pa',
      'pl','ps','pt','ro','ru','si','sk','sl','sq','sr','sv','sw','ta','te',
      'th','tl','tr','uk','ur','uz','vi','zh','zu',
    };

    final actualUnsupported = AppLocalizations.supportedLocales
        .map((l) => l.languageCode)
        .where((c) => !flutterSupported.contains(c))
        .toSet();

    expect(actualUnsupported, knownUnsupported,
        reason: 'The set of locales without Flutter widget translations '
            'changed, update the list.');
  });

  testWidgets('placeholder strings format in every locale', (tester) async {
    for (final locale in AppLocalizations.supportedLocales) {
      if (noMaterialDelegate.contains(locale.languageCode)) continue;
      late AppLocalizations l10n;
      await tester.pumpWidget(harness(
        locale: locale,
        builder: (context) {
          l10n = AppLocalizations.of(context);
          return const SizedBox.shrink();
        },
      ));

      final searchMsg = l10n.searchNoResultsForQuery('teething');
      expect(searchMsg, contains('teething'),
          reason: '$locale dropped the query placeholder');

      final rangeMsg =
          l10n.trackerGrowthRangeError('Weight', '0.5', '30.0', 'kg');
      for (final part in ['Weight', '0.5', '30.0', 'kg']) {
        expect(rangeMsg, contains(part),
            reason: '$locale dropped "$part" from the growth range error');
      }
    }
  });
}
