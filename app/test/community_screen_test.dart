import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/community/community_screen.dart';
import 'package:onebaby/l10n/generated/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _retryFlow(WidgetTester tester, AppLocalizations l10n) async {
  expect(find.text(l10n.communityLoadError), findsOneWidget);
  final retry = find.text(l10n.communityRetryButton);
  expect(retry, findsOneWidget);

  await tester.tap(retry);
  await tester.pump();
  expect(find.byType(CircularProgressIndicator), findsWidgets);

  await tester.pumpAndSettle();
  expect(find.text(l10n.communityRetryButton), findsOneWidget);
  expect(tester.takeException(), isNull);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const secure = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secure, (call) async {
      return switch (call.method) {
        'readAll' => <String, String>{},
        'containsKey' => false,
        _ => null,
      };
    });
  });

  Future<AppLocalizations> pumpScreen(WidgetTester tester) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(builder: (context) {
          l10n = AppLocalizations.of(context);
          return const CommunityScreen();
        }),
      ),
    ));
    await tester.pumpAndSettle();
    return l10n;
  }

  for (final size in const [Size(390, 844), Size(820, 1180)]) {
    testWidgets('retry after failed load ($size)',
        (tester) async {
      tester.view.physicalSize = size * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await _retryFlow(tester, await pumpScreen(tester));
    });
  }

  testWidgets('block without author throws',
      (tester) async {
    final notifier = CommunityNotifier();
    await expectLater(notifier.block(''), throwsStateError);
    await tester.pumpAndSettle();
    notifier.dispose();
  });

  test('community strings in every locale', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l = lookupAppLocalizations(locale);
      for (final s in [
        l.communityRulesTitle,
        l.communityRulesBody,
        l.communityRulesAgree,
        l.communityPostRejected,
        l.communityRetryButton,
      ]) {
        expect(s.trim(), isNotEmpty, reason: '$locale');
      }
    }
  });
}
