import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/features/auth/screens/language_screen.dart';
import 'package:onebaby/features/auth/screens/phone_otp_screen.dart';
import 'package:onebaby/features/botttom/main_screen.dart';
import 'package:onebaby/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const secure = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');

  void mockSecureStorage(String? token) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secure, (call) async {
      switch (call.method) {
        case 'read':
          return token;
        case 'readAll':
          return <String, String>{};
        case 'containsKey':
          return token != null;
        default:
          return null;
      }
    });
  }

  Future<void> settle(WidgetTester tester, [int frames = 20]) async {
    for (var i = 0; i < frames; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  Future<void> pumpApp(WidgetTester tester, Size logical) async {
    tester.view.physicalSize = logical * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const OBabyApp(),
    ));
    await settle(tester);
  }

  Future<void> tearDownTree(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  }

  const sizes = {
    'portrait': Size(820, 1180),
    'landscape': Size(1180, 820),
  };

  for (final entry in sizes.entries) {
    group('iPad Air 11" ${entry.key}', () {
      testWidgets('signed out reaches phone screen',
          (tester) async {
        SharedPreferences.setMockInitialValues({});
        mockSecureStorage(null);
        await pumpApp(tester, entry.value);
        expect(tester.takeException(), isNull,
            reason: 'splash or language screen threw');
        expect(find.byType(LanguageScreen), findsOneWidget);

        await tester.tap(find.text('Continue'));
        await settle(tester, 12);
        expect(tester.takeException(), isNull,
            reason: 'the screen after Continue threw (this is the grey screen)');
        expect(find.byType(PhoneOtpScreen), findsOneWidget);
        await tearDownTree(tester);
      });

      testWidgets('new account opens main',
          (tester) async {
        SharedPreferences.setMockInitialValues({
          '@obaby:user':
              '{"_id":"u1","email":"","displayName":"","phone":"9999999999","countryCode":"91"}',
        });
        mockSecureStorage('fake-jwt');
        await pumpApp(tester, entry.value);
        expect(tester.takeException(), isNull,
            reason: '/main threw while building its five tabs with baby == null');
        expect(find.byType(MainScreen), findsOneWidget);
        await tearDownTree(tester);
      });
    });
  }
}
