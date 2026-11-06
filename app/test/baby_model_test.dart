import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/core/models/baby.dart';
import 'package:onebaby/l10n/generated/app_localizations.dart';

String isoDaysAgo(int days) =>
    DateTime.now().subtract(Duration(days: days)).toIso8601String();

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  group('Baby.fromJson', () {
    test('reads the id from either _id or id', () {
      expect(Baby.fromJson({'_id': 'abc', 'name': 'A'}).id, 'abc');
      expect(Baby.fromJson({'id': 'xyz', 'name': 'A'}).id, 'xyz');
    });

    test('accepts dateOfBirth as an alias for birthDate', () {
      final b = Baby.fromJson({'name': 'A', 'dateOfBirth': '2026-01-01'});
      expect(b.birthDate, '2026-01-01');
    });

    test('coerces int measurements to double', () {
      final b = Baby.fromJson({
        'name': 'A',
        'weight': 7,
        'height': 68,
        'head': 43,
      });
      expect(b.weightKg, 7.0);
      expect(b.heightCm, 68.0);
      expect(b.headCm, 43.0);
    });

    test('missing name defaults to empty', () {
      expect(Baby.fromJson({}).name, '');
    });

    group('isTwin (backend may not support it yet)', () {
      test('reads a real bool', () {
        expect(Baby.fromJson({'name': 'A', 'isTwin': true}).isTwin, isTrue);
        expect(Baby.fromJson({'name': 'A', 'isTwin': false}).isTwin, isFalse);
      });

      test('null when absent', () {
        expect(Baby.fromJson({'name': 'A'}).isTwin, isNull);
      });

      test('rejects non-bool junk instead of coercing it', () {
        expect(Baby.fromJson({'name': 'A', 'isTwin': 'true'}).isTwin, isNull);
        expect(Baby.fromJson({'name': 'A', 'isTwin': 1}).isTwin, isNull);
      });
    });

    group('bloodGroup', () {
      test('reads a real value', () {
        expect(Baby.fromJson({'name': 'A', 'bloodGroup': 'O+'}).bloodGroup, 'O+');
      });

      test('blank values are null', () {
        expect(Baby.fromJson({'name': 'A'}).bloodGroup, isNull);
        expect(Baby.fromJson({'name': 'A', 'bloodGroup': ''}).bloodGroup, isNull);
        expect(Baby.fromJson({'name': 'A', 'bloodGroup': '   '}).bloodGroup, isNull);
      });
    });
  });

  group('Baby.toJson', () {
    test('round-trips through fromJson', () {
      final original = Baby(
        name: 'Mila',
        birthDate: '2026-01-15T00:00:00.000',
        gender: 'girl',
        weightKg: 6.4,
        heightCm: 64,
        headCm: 41,
        isTwin: true,
        bloodGroup: 'AB-',
      );

      final restored = Baby.fromJson(original.toJson());

      expect(restored.name, original.name);
      expect(restored.birthDate, original.birthDate);
      expect(restored.gender, original.gender);
      expect(restored.weightKg, original.weightKg);
      expect(restored.heightCm, original.heightCm);
      expect(restored.headCm, original.headCm);
      expect(restored.isTwin, isTrue);
      expect(restored.bloodGroup, 'AB-');
    });

    test('sends the optional fields as null when unset', () {
      final json = Baby(name: 'A').toJson();
      expect(json.containsKey('isTwin'), isTrue);
      expect(json['isTwin'], isNull);
      expect(json['bloodGroup'], isNull);
    });
  });

  group('copyWith', () {
    final base = Baby(name: 'A', isTwin: true, bloodGroup: 'O+', weightKg: 5);

    test('leaves untouched fields alone', () {
      final out = base.copyWith(name: 'B');
      expect(out.name, 'B');
      expect(out.isTwin, isTrue);
      expect(out.bloodGroup, 'O+');
      expect(out.weightKg, 5);
    });

    test('a null argument does NOT clear a field', () {
      final out = base.copyWith(bloodGroup: null, isTwin: null);
      expect(out.bloodGroup, 'O+');
      expect(out.isTwin, isTrue);
    });

    test('clearBloodGroup', () {
      final out = base.copyWith(clearBloodGroup: true);
      expect(out.bloodGroup, isNull);
      expect(out.isTwin, isTrue, reason: 'unrelated field untouched');
    });

    test('clearIsTwin', () {
      final out = base.copyWith(clearIsTwin: true);
      expect(out.isTwin, isNull);
      expect(out.bloodGroup, 'O+', reason: 'unrelated field untouched');
    });

    test('keeps explicit false', () {
      final out = base.copyWith(isTwin: false);
      expect(out.isTwin, isFalse);
    });

    test('clear flag wins over value', () {
      final out = base.copyWith(bloodGroup: 'A-', clearBloodGroup: true);
      expect(out.bloodGroup, isNull);
    });
  });

  group('age getters', () {
    test('null without birth date', () {
      final b = Baby(name: 'A');
      expect(b.ageInDays, isNull);
      expect(b.ageInMonths, isNull);
      expect(b.ageDisplay(l10n), '');
      expect(b.ageBucket, 'unknown');
    });

    test('invalid birth date', () {
      final b = Baby(name: 'A', birthDate: 'not-a-date');
      expect(b.ageInDays, isNull);
      expect(b.ageDisplay(l10n), '');
      expect(b.ageBucket, 'unknown');
    });

    test('ageDisplay uses days under a week', () {
      expect(Baby(name: 'A', birthDate: isoDaysAgo(3)).ageDisplay(l10n), '3 days old');
    });

    test('ageDisplay uses weeks from 7 to 29 days', () {
      expect(Baby(name: 'A', birthDate: isoDaysAgo(20)).ageDisplay(l10n), '2 weeks old');
    });

    test('ageDisplay uses months from 30 days up to a year', () {
      expect(Baby(name: 'A', birthDate: isoDaysAgo(200)).ageDisplay(l10n), '6 months old');
    });

    test('ageDisplay uses years past twelve months', () {
      expect(Baby(name: 'A', birthDate: isoDaysAgo(400)).ageDisplay(l10n), '1 yr 1 mo old');
    });

    test('ageDisplay whole years', () {
      final twelveMonths = Baby(name: 'A', birthDate: isoDaysAgo(366));
      expect(twelveMonths.ageInMonths, 12);
      expect(twelveMonths.ageDisplay(l10n), '1 year old');
    });

    test('ageDisplay singular', () {
      expect(Baby(name: 'A', birthDate: isoDaysAgo(1)).ageDisplay(l10n), '1 day old');
      expect(Baby(name: 'A', birthDate: isoDaysAgo(7)).ageDisplay(l10n), '1 week old');
      expect(Baby(name: 'A', birthDate: isoDaysAgo(31)).ageDisplay(l10n), '1 month old');
    });

    test('ageBucket walks newborn → young → mid → older', () {
      expect(Baby(name: 'A', birthDate: isoDaysAgo(10)).ageBucket, 'newborn');
      expect(Baby(name: 'A', birthDate: isoDaysAgo(60)).ageBucket, 'young');
      expect(Baby(name: 'A', birthDate: isoDaysAgo(120)).ageBucket, 'mid');
      expect(Baby(name: 'A', birthDate: isoDaysAgo(300)).ageBucket, 'older');
    });

    test('ageBucket falls back to unknown past twelve months', () {
      expect(Baby(name: 'A', birthDate: isoDaysAgo(500)).ageBucket, 'unknown');
    });
  });

  group('kBloodGroups', () {
    test('covers the eight ABO/Rh combinations exactly once', () {
      expect(kBloodGroups, hasLength(8));
      expect(kBloodGroups.toSet(), hasLength(8), reason: 'no duplicates');
      for (final g in ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-']) {
        expect(kBloodGroups, contains(g));
      }
    });

    test('every entry survives a model round-trip', () {
      for (final g in kBloodGroups) {
        final restored = Baby.fromJson(Baby(name: 'A', bloodGroup: g).toJson());
        expect(restored.bloodGroup, g);
      }
    });
  });
}
