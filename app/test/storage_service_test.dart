import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:onebaby/core/storage/storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Map<String, String> keychain;

  setUp(() async {
    keychain = <String, String>{};

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
      (MethodCall call) async {
        final args = (call.arguments as Map?) ?? const {};
        switch (call.method) {
          case 'write':
            keychain[args['key'] as String] = args['value'] as String;
            return null;
          case 'read':
            return keychain[args['key'] as String];
          case 'delete':
            keychain.remove(args['key'] as String);
            return null;
          case 'readAll':
            return Map<String, String>.from(keychain);
          case 'deleteAll':
            keychain.clear();
            return null;
          case 'containsKey':
            return keychain.containsKey(args['key'] as String);
          default:
            return null;
        }
      },
    );

    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
      null,
    );
  });

  group('token round-trip', () {
    test('saveToken uses secure storage',
        () async {
      await StorageService().saveToken('tok-abc');

      expect(await StorageService().getToken(), 'tok-abc');
      expect(keychain.values, contains('tok-abc'),
          reason: 'token must live in the Keychain/Keystore');

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getKeys().any((k) => k.contains('authToken')), isFalse,
          reason: 'the token must never be mirrored into plain prefs');
    });

    test('removeToken deletes it', () async {
      await StorageService().saveToken('tok-abc');
      await StorageService().removeToken();
      expect(await StorageService().getToken(), isNull);
    });
  });

  group('clearing a session actually clears the token', () {
    test('clearSession() removes the token from secure storage', () async {
      await StorageService().saveToken('tok-abc');
      await StorageService().saveUser({'id': '1', 'name': 'A'});

      await StorageService().clearSession();

      expect(await StorageService().getToken(), isNull,
          reason: 'the 401 path must not leave a usable token behind');
      expect(await StorageService().getUser(), isNull);
      expect(keychain, isEmpty);
    });

    test('clearAllExceptDeviceSettings() removes the token', () async {
      await StorageService().saveToken('tok-abc');
      await StorageService().saveUser({'id': '1', 'name': 'A'});

      await StorageService().clearAllExceptDeviceSettings();

      expect(await StorageService().getToken(), isNull,
          reason: 'logout() must clear this');
      expect(await StorageService().getUser(), isNull);
    });

    test('clearAll() removes the token', () async {
      await StorageService().saveToken('tok-abc');
      await StorageService().clearAll();
      expect(await StorageService().getToken(), isNull);
    });

    test('logout clears user',
        () async {
      await StorageService().saveToken('user-one-token');
      await StorageService().saveUser({'id': '1', 'name': 'User One'});

      await StorageService().clearAllExceptDeviceSettings();

      expect(await StorageService().getToken(), isNull,
          reason: 'a non-null token here re-authenticates the previous user '
              'against /api/auth/me with their baby health records');
    });
  });

  group('device settings survive logout', () {
    test('keeps theme and language', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        '@obaby:theme': 'dark',
        '@obaby:lang': 'hi',
      });

      await StorageService().saveToken('tok-abc');
      await StorageService().saveUser({'id': '1', 'name': 'A'});

      await StorageService().clearAllExceptDeviceSettings();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('@obaby:theme'), 'dark',
          reason: 'theme belongs to the phone, not the account');
      expect(prefs.getString('@obaby:lang'), 'hi');
      expect(await StorageService().getUser(), isNull);
      expect(await StorageService().getToken(), isNull);
    });
  });
}
