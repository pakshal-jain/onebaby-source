import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/cry/cry_analyzer_screen.dart';
import 'package:onebaby/l10n/generated/app_localizations.dart';

void main() {
  Future<AppLocalizations> loadEn(WidgetTester tester) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: (context) {
        l10n = AppLocalizations.of(context);
        return const SizedBox();
      }),
    ));
    return l10n;
  }

  testWidgets('the four v1 classes resolve to their labels', (tester) async {
    final l10n = await loadEn(tester);
    expect(localizedCryLabel(l10n, 'hungry', 'x'), 'Hungry');
    expect(localizedCryLabel(l10n, 'sleepy', 'x'), 'Sleepy');
    expect(localizedCryLabel(l10n, 'pain_discomfort', 'x'), 'Pain or discomfort');
    expect(localizedCryLabel(l10n, 'attention', 'x'), 'Seeking attention');
    expect(localizedCryLabel(l10n, 'uncertain', 'x'), 'Not sure yet');
  });

  testWidgets('legacy keys map to v1 classes', (tester) async {
    final l10n = await loadEn(tester);
    for (final k in ['discomfort', 'burp', 'colic', 'pain', 'teething', 'illness']) {
      expect(localizedCryLabel(l10n, k, 'FALLBACK'), 'Pain or discomfort',
          reason: '$k should fold into Pain or discomfort');
    }
    expect(localizedCryLabel(l10n, 'overstimulated', 'FALLBACK'), 'Seeking attention');
  });

  testWidgets('unknown key uses fallback', (tester) async {
    final l10n = await loadEn(tester);
    expect(localizedCryLabel(l10n, 'something_new', 'Server text'), 'Server text');
  });

  testWidgets('classes never return raw key', (tester) async {
    final l10n = await loadEn(tester);
    for (final k in ['hungry', 'sleepy', 'pain_discomfort', 'attention']) {
      final label = localizedCryLabel(l10n, k, k);
      expect(label, isNot(k), reason: '$k must render a human label, not the key');
      expect(label, isNotEmpty);
    }
  });
}
