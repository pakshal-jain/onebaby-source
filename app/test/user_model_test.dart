import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/core/models/user.dart';

void main() {
  group('AppUser.fromJson', () {
    test('reads the id from either _id or id', () {
      expect(AppUser.fromJson({'_id': 'abc'}).id, 'abc');
      expect(AppUser.fromJson({'id': 'xyz'}).id, 'xyz');
    });

    test('empty payload defaults', () {
      final u = AppUser.fromJson({});
      expect(u.id, '');
      expect(u.email, '');
      expect(u.displayName, '');
      expect(u.phone, isNull);
      expect(u.isAdmin, isFalse);
    });

    test('accepts name as an alias for displayName', () {
      expect(AppUser.fromJson({'name': 'Rinny'}).displayName, 'Rinny');
      expect(
        AppUser.fromJson({'displayName': 'A', 'name': 'B'}).displayName,
        'A',
      );
    });

    test('email stays empty for a phone-only account', () {
      final u = AppUser.fromJson({'_id': '1', 'phone': '9876543210'});
      expect(u.email, '');
    });

    group('phone parsing tolerates the server spelling', () {
      test('reads phone / mobile / phoneNumber', () {
        expect(AppUser.fromJson({'phone': '111'}).phone, '111');
        expect(AppUser.fromJson({'mobile': '222'}).phone, '222');
        expect(AppUser.fromJson({'phoneNumber': '333'}).phone, '333');
      });

      test('reads countryCode / country_code', () {
        expect(AppUser.fromJson({'countryCode': '91'}).countryCode, '91');
        expect(AppUser.fromJson({'country_code': '44'}).countryCode, '44');
      });

      test('numeric phone', () {
        final u = AppUser.fromJson({'phone': 9876543210, 'countryCode': 91});
        expect(u.phone, '9876543210');
        expect(u.countryCode, '91');
      });

      test('leaves phone null for a legacy email account', () {
        expect(AppUser.fromJson({'email': 'a@b.com'}).phone, isNull);
      });
    });
  });

  group('phoneDisplay', () {
    test('formats country code and number', () {
      final u = AppUser(
        id: '1',
        email: '',
        displayName: '',
        phone: '9876543210',
        countryCode: '91',
      );
      expect(u.phoneDisplay, '+91 9876543210');
    });

    test('phone without country code', () {
      final u = AppUser(
        id: '1',
        email: '',
        displayName: '',
        phone: '9876543210',
      );
      expect(u.phoneDisplay, '9876543210');
      expect(
        AppUser(id: '1', email: '', displayName: '', phone: '999', countryCode: '')
            .phoneDisplay,
        '999',
      );
    });

    test('empty without phone', () {
      expect(
        AppUser(id: '1', email: 'a@b.com', displayName: 'A').phoneDisplay,
        '',
      );
      expect(
        AppUser(id: '1', email: '', displayName: '', phone: '').phoneDisplay,
        '',
      );
    });
  });

  group('toJson', () {
    test('round-trips a phone-only account', () {
      final original = AppUser(
        id: 'u1',
        email: '',
        displayName: 'Parent',
        phone: '9876543210',
        countryCode: '91',
      );

      final restored = AppUser.fromJson(original.toJson());

      expect(restored.id, 'u1');
      expect(restored.displayName, 'Parent');
      expect(restored.phone, '9876543210');
      expect(restored.countryCode, '91');
      expect(restored.phoneDisplay, '+91 9876543210');
    });

    test('survives the prefs cache round-trip with no phone', () {
      final restored =
          AppUser.fromJson(AppUser(id: 'u1', email: 'a@b.com', displayName: 'A').toJson());
      expect(restored.phone, isNull);
      expect(restored.phoneDisplay, '');
    });
  });

  group('server shape', () {
    test('admin role not parsed', () {
      final serverPayload = {'id': 'u1', 'email': 'admin@obaby.app', 'role': 'admin'};
      expect(AppUser.fromJson(serverPayload).isAdmin, isFalse);
    });

    test('avatarUrl dropped', () {
      final serverPayload = {'id': 'u1', 'avatarUrl': 'https://x/y.png'};
      expect(AppUser.fromJson(serverPayload).photoUrl, isNull);
    });

    test('isAdmin flag', () {
      expect(AppUser.fromJson({'id': 'u1', 'isAdmin': true}).isAdmin, isTrue);
    });
  });
}
