import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/core/localization/locale_map.dart';
import 'package:onebaby/main.dart';
import 'package:onebaby/l10n/generated/app_localizations.dart';

void main() {
  const unsupported = ['brx', 'kok', 'ks', 'mai', 'mni', 'sa', 'sat', 'sd'];

  Widget appWith(String code, Widget home) => MaterialApp(
        locale: Locale(code),
        localizationsDelegates: kLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      );

  group('every offered language resolves framework localizations', () {
    for (final code in [...unsupported, 'en', 'hi', 'ur', 'ar']) {
      testWidgets('$code has MaterialLocalizations', (tester) async {
        MaterialLocalizations? ml;
        await tester.pumpWidget(appWith(
          code,
          Builder(builder: (context) {
            ml = Localizations.of<MaterialLocalizations>(
                context, MaterialLocalizations);
            return const SizedBox();
          }),
        ));
        expect(ml, isNotNull,
            reason: '$code resolved no MaterialLocalizations, every TextField '
                'in this locale throws');
      });
    }
  });

  group('a TextField renders in every offered language', () {
    for (final code in [...unsupported, 'en', 'ur']) {
      testWidgets(code, (tester) async {
        await tester.pumpWidget(appWith(
          code,
          const Scaffold(body: TextField()),
        ));
        expect(tester.takeException(), isNull,
            reason: 'the phone-login screen is the first screen after the '
                'language picker, and it is a TextField');
      });
    }
  });

  group('text direction', () {
    for (final code in ['sd', 'ks']) {
      testWidgets('$code is right-to-left', (tester) async {
        late TextDirection dir;
        await tester.pumpWidget(appWith(
          code,
          Builder(builder: (context) {
            dir = Directionality.of(context);
            return const SizedBox();
          }),
        ));
        expect(dir, TextDirection.rtl,
            reason: '$code is Arabic-script; the LTR default silently '
                'mis-rendered it');
      });
    }

    testWidgets('an LTR fallback locale stays left-to-right', (tester) async {
      late TextDirection dir;
      await tester.pumpWidget(appWith(
        'sa',
        Builder(builder: (context) {
          dir = Directionality.of(context);
          return const SizedBox();
        }),
      ));
      expect(dir, TextDirection.ltr);
    });
  });

  test('the fallback set still matches what the picker offers', () {
    final offered = kLanguageNameToLocale.values.map((l) => l.languageCode).toSet();
    for (final code in unsupported) {
      expect(offered, contains(code),
          reason: '$code is no longer offered');
    }
  });
}
