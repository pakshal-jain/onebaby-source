import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebaby/core/theme/designer_tokens.dart';

void main() {
  final wasOn = AppDark.on;
  tearDown(() => AppDark.on = wasOn);

  double luminance(Color c) => c.computeLuminance();

  double contrast(Color a, Color b) {
    final l1 = luminance(a), l2 = luminance(b);
    final hi = l1 > l2 ? l1 : l2, lo = l1 > l2 ? l2 : l1;
    return (hi + 0.05) / (lo + 0.05);
  }

  group('td()', () {
    test('picks colour by brightness', () {
      const light = Color(0xFFFFFFFF);
      const dark = Color(0xFF000000);

      AppDark.on = false;
      expect(td(light, dark), light);

      AppDark.on = true;
      expect(td(light, dark), dark);
    });

    test('follows theme changes', () {
      const light = Color(0xFFF5EEE6);
      const dark = Color(0xFF1C1613);

      AppDark.on = false;
      final before = td(light, dark);
      AppDark.on = true;
      final after = td(light, dark);

      expect(before, isNot(after),
          reason: 'a cached/const value would break theme switching');
    });
  });

  group('screen background tokens actually darken', () {
    final backgrounds = <String, Color Function()>{
      'AppBg.warmLightBeige': () => AppBg.warmLightBeige,
      'AppBg.softBeige': () => AppBg.softBeige,
      'AppBg.softCream': () => AppBg.softCream,
      'AppBg.ivoryWhite': () => AppBg.ivoryWhite,
      'HomeTokens.bg': () => HomeTokens.bg,
      'AuthTokens.bg': () => AuthTokens.bg,
      'CryTokens.bg': () => CryTokens.bg,
      'TrackerTokens.bg': () => TrackerTokens.bg,
      'EhrTokens.bg': () => EhrTokens.bg,
      'DietTokens.bg': () => DietTokens.bg,
      'ProfileTokens.bg': () => ProfileTokens.bg,
      'LanguageTokens.bg': () => LanguageTokens.bg,
      'VaccinationTokens.bg': () => VaccinationTokens.bg,
      'SleepTokens.bg': () => SleepTokens.bg,
      'MemoryTokens.bg': () => MemoryTokens.bg,
      'SoundsTokens.bg': () => SoundsTokens.bg,
      'TipsTokens.bg': () => TipsTokens.bg,
      'MythTokens.bg': () => MythTokens.bg,
      'ReminderTokens.bg': () => ReminderTokens.bg,
      'BabyInfoTokens.bg': () => BabyInfoTokens.bg,
    };

    backgrounds.forEach((name, get) {
      test('$name is light in light mode and dark in dark mode', () {
        AppDark.on = false;
        final light = get();
        AppDark.on = true;
        final dark = get();

        expect(luminance(light), greaterThan(0.5), reason: '$name light mode');
        expect(luminance(dark), lessThan(0.2), reason: '$name dark mode');
      });
    });
  });

  group('primary text tokens actually lighten', () {
    final texts = <String, Color Function()>{
      'AppText.cocoaBrown': () => AppText.cocoaBrown,
      'AppText.richBlack': () => AppText.richBlack,
      'AppText.charcoal': () => AppText.charcoal,
      'HomeTokens.section': () => HomeTokens.section,
      'CryTokens.heading': () => CryTokens.heading,
      'TrackerTokens.mainHeading': () => TrackerTokens.mainHeading,
      'ProfileTokens.allTitles': () => ProfileTokens.allTitles,
      'DietTokens.mainHeading': () => DietTokens.mainHeading,
      'EhrTokens.heading': () => EhrTokens.heading,
      'VaccinationTokens.allCardText': () => VaccinationTokens.allCardText,
      'LanguageTokens.textPrimary': () => LanguageTokens.textPrimary,
    };

    texts.forEach((name, get) {
      test('$name is dark in light mode and light in dark mode', () {
        AppDark.on = false;
        final light = get();
        AppDark.on = true;
        final dark = get();

        expect(luminance(light), lessThan(0.3), reason: '$name light mode');
        expect(luminance(dark), greaterThan(0.6), reason: '$name dark mode');
      });
    });
  });

  group('body text contrast', () {
    final pairs = <String, (Color Function(), Color Function())>{
      'Home section on Home bg': (() => HomeTokens.section, () => HomeTokens.bg),
      'Cry heading on Cry bg': (() => CryTokens.heading, () => CryTokens.bg),
      'Tracker heading on Tracker bg': (
        () => TrackerTokens.mainHeading,
        () => TrackerTokens.bg
      ),
      'Profile titles on Profile bg': (
        () => ProfileTokens.allTitles,
        () => ProfileTokens.bg
      ),
      'Diet heading on Diet bg': (
        () => DietTokens.mainHeading,
        () => DietTokens.bg
      ),
      'EHR heading on EHR bg': (() => EhrTokens.heading, () => EhrTokens.bg),
      'Vaccination card text on Vaccination card': (
        () => VaccinationTokens.allCardText,
        () => VaccinationTokens.card
      ),
      'Language primary on Language bg': (
        () => LanguageTokens.textPrimary,
        () => LanguageTokens.bg
      ),
      'Profile labels on Profile card': (
        () => ProfileTokens.labels,
        () => ProfileTokens.card
      ),
      'Sleep primary on Sleep card': (
        () => SleepTokens.primaryText,
        () => SleepTokens.card
      ),
    };

    pairs.forEach((name, pair) {
      test('$name meets AA in both modes', () {
        for (final dark in [false, true]) {
          AppDark.on = dark;
          final ratio = contrast(pair.$1(), pair.$2());
          expect(ratio, greaterThanOrEqualTo(4.5),
              reason: '$name in ${dark ? 'dark' : 'light'} mode '
                  'is ${ratio.toStringAsFixed(2)}:1');
        }
      });
    });
  });

  group('secondary text contrast', () {
    final pairs = <String, (Color Function(), Color Function())>{
      'Home body on Home bg': (() => HomeTokens.body, () => HomeTokens.bg),
      'Tracker body on Tracker bg': (
        () => TrackerTokens.body,
        () => TrackerTokens.bg
      ),
      'Diet secondary on Diet card': (
        () => DietTokens.secondary,
        () => DietTokens.card
      ),
      'Profile secondary on Profile card': (
        () => ProfileTokens.secondary,
        () => ProfileTokens.card
      ),
      'Cry secondary on Cry bg': (() => CryTokens.secondary, () => CryTokens.bg),
    };

    pairs.forEach((name, pair) {
      test('$name meets 3:1 in both modes', () {
        for (final dark in [false, true]) {
          AppDark.on = dark;
          final ratio = contrast(pair.$1(), pair.$2());
          expect(ratio, greaterThanOrEqualTo(3.0),
              reason: '$name in ${dark ? 'dark' : 'light'} mode '
                  'is ${ratio.toStringAsFixed(2)}:1');
        }
      });
    });
  });

  group('borders separate from their surface', () {
    test('border visible on card', () {
      for (final dark in [false, true]) {
        AppDark.on = dark;
        final ratio = contrast(AppBorder.sand, AppBg.ivoryWhite);
        expect(ratio, greaterThan(1.0),
            reason: 'border indistinguishable in ${dark ? 'dark' : 'light'}');
        expect(ratio, lessThan(4.5),
            reason: 'border too loud in ${dark ? 'dark' : 'light'}');
      }
    });
  });

  test('brand colours same in both modes', () {
    AppDark.on = false;
    final lightBaby = AppBrand.babyCaramel;
    final lightNavActive = HomeTokens.navActive;
    AppDark.on = true;

    expect(AppBrand.babyCaramel, lightBaby);
    expect(HomeTokens.navActive, lightNavActive);
  });
}
