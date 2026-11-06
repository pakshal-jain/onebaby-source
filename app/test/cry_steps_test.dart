import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/cry/cry_analyzer_screen.dart';
import 'package:onebaby/l10n/generated/app_localizations.dart';

void main() {
  Future<AppLocalizations> load(WidgetTester tester, Locale locale) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: (context) {
        l10n = AppLocalizations.of(context);
        return const SizedBox();
      }),
    ));
    return l10n;
  }

  const classes = ['hungry', 'sleepy', 'pain_discomfort', 'attention', 'uncertain'];

  testWidgets('each class has its own practical English steps', (tester) async {
    final l10n = await load(tester, const Locale('en'));
    expect(localizedCrySteps(l10n, 'hungry').first, startsWith('Offer a feed'));
    expect(localizedCrySteps(l10n, 'sleepy').first, startsWith('Dim the lights'));
    expect(localizedCrySteps(l10n, 'pain_discomfort').first, startsWith('Check the diaper'));
    expect(localizedCrySteps(l10n, 'attention').first, startsWith('Pick your baby up'));
    expect(localizedCrySteps(l10n, 'uncertain').first, startsWith('Hold your baby close'));
    for (final k in classes) {
      for (final s in localizedCrySteps(l10n, k)) {
        expect(s.toLowerCase(), isNot(matches(RegExp(r'burst|pitch|intensity|acoustic'))),
            reason: '$k step reads like analysis, not advice: $s');
      }
    }
  });

  testWidgets('legacy and unknown keys', (tester) async {
    final l10n = await load(tester, const Locale('en'));
    final pain = localizedCrySteps(l10n, 'pain_discomfort');
    for (final k in ['discomfort', 'burp', 'colic', 'pain', 'teething', 'illness']) {
      expect(localizedCrySteps(l10n, k), pain, reason: k);
    }
    expect(localizedCrySteps(l10n, 'overstimulated'), localizedCrySteps(l10n, 'attention'));
    expect(localizedCrySteps(l10n, 'something_new'), localizedCrySteps(l10n, 'uncertain'));
  });

  test('steps in every locale', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      for (final k in classes) {
        final steps = localizedCrySteps(l10n, k);
        expect(steps.length, 3, reason: '$locale $k');
        expect(steps.every((s) => s.trim().isNotEmpty), isTrue, reason: '$locale $k');
        expect(steps.toSet().length, 3, reason: '$locale $k has duplicate steps');
      }
    }
  });
}
