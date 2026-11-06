import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/core/models/baby.dart';
import 'package:onebaby/l10n/generated/app_localizations.dart';

void main() {
  Future<AppLocalizations> loadL10n(WidgetTester tester, Locale locale) async {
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

  String isoDaysAgo(int days) =>
      DateTime.now().subtract(Duration(days: days)).toIso8601String();

  testWidgets('renders through a real BuildContext, English', (tester) async {
    final l10n = await loadL10n(tester, const Locale('en'));
    final baby = Baby(name: 'Test', birthDate: isoDaysAgo(200));
    expect(baby.ageDisplay(l10n), '6 months old');
  });

  testWidgets('renders in Hindi',
      (tester) async {
    final l10n = await loadL10n(tester, const Locale('hi'));
    final baby = Baby(name: 'Test', birthDate: isoDaysAgo(200));
    final result = baby.ageDisplay(l10n);
    expect(result, isNot('6 months old'));
    expect(result, contains('6'));
    expect(result, contains('महीने'));
  });

  testWidgets('age text in every locale',
      (tester) async {
    final scenarios = <String, Baby>{
      'days': Baby(name: 'A', birthDate: isoDaysAgo(3)),
      'weeks': Baby(name: 'A', birthDate: isoDaysAgo(20)),
      'months': Baby(name: 'A', birthDate: isoDaysAgo(200)),
      'years+months': Baby(name: 'A', birthDate: isoDaysAgo(400)),
    };
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      for (final entry in scenarios.entries) {
        final text = entry.value.ageDisplay(l10n);
        expect(text, isNotEmpty,
            reason: '$locale ${entry.key} produced empty text');
        expect(text, isNot(contains('{')),
            reason: '$locale ${entry.key} leaked an unsubstituted placeholder: "$text"');
      }
    }
  });

  testWidgets('no birth date gives empty text',
      (tester) async {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      expect(Baby(name: 'A').ageDisplay(l10n), '');
    }
  });
}
