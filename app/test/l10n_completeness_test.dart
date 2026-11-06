import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final dir = Directory('lib/l10n');
  final template = File('lib/l10n/app_en.arb');

  Map<String, dynamic> readArb(File f) =>
      jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;

  bool isMessageKey(String k) => !k.startsWith('@');

  Set<String> placeholdersIn(String value) => RegExp(r'\{(\w+)\}')
      .allMatches(value)
      .map((m) => m.group(1)!)
      .toSet();

  late Map<String, dynamic> en;
  late List<String> enKeys;
  late List<File> localeFiles;

  setUpAll(() {
    expect(template.existsSync(), isTrue,
        reason: 'lib/l10n/app_en.arb is the template and must exist');
    en = readArb(template);
    enKeys = en.keys.where(isMessageKey).toList();
    localeFiles = dir
        .listSync()
        .whereType<File>()
        .where((f) =>
            f.path.endsWith('.arb') && !f.path.endsWith('app_en.arb'))
        .toList();
  });

  test('the template itself is non-trivial and parses', () {
    expect(enKeys.length, greaterThan(500),
        reason: 'sanity: app_en.arb should hold the full UI string set');
  });

  test('every locale file is valid JSON', () {
    for (final f in localeFiles) {
      expect(() => readArb(f), returnsNormally,
          reason: '${f.uri.pathSegments.last} is not parseable JSON');
    }
  });

  test('every locale declares @@locale matching its filename', () {
    for (final f in localeFiles) {
      final name = f.uri.pathSegments.last;
      final expected =
          name.substring('app_'.length, name.length - '.arb'.length);
      expect(readArb(f)['@@locale'], expected,
          reason: '$name declares the wrong @@locale');
    }
  });

  test('no locale is missing a key that English defines', () {
    final problems = <String>[];
    for (final f in localeFiles) {
      final arb = readArb(f);
      final missing = enKeys.where((k) => !arb.containsKey(k)).toList();
      if (missing.isNotEmpty) {
        problems.add('${f.uri.pathSegments.last}: missing ${missing.length} '
            '(${missing.take(5).join(', ')}${missing.length > 5 ? ', …' : ''})');
      }
    }
    expect(problems, isEmpty,
        reason: 'Locales missing keys render blank at runtime:\n'
            '${problems.join('\n')}');
  });

  test('no locale carries a key English no longer defines', () {
    final enKeySet = enKeys.toSet();
    final problems = <String>[];
    for (final f in localeFiles) {
      final extra = readArb(f)
          .keys
          .where(isMessageKey)
          .where((k) => !enKeySet.contains(k))
          .toList();
      if (extra.isNotEmpty) {
        problems.add('${f.uri.pathSegments.last}: stale ${extra.length} '
            '(${extra.take(5).join(', ')}${extra.length > 5 ? ', …' : ''})');
      }
    }
    expect(problems, isEmpty,
        reason: 'Dead keys left after a UI string was removed:\n'
            '${problems.join('\n')}');
  });

  test('no translated string is empty', () {
    final problems = <String>[];
    for (final f in localeFiles) {
      final arb = readArb(f);
      for (final k in enKeys) {
        final v = arb[k];
        if (v is String && v.trim().isEmpty) {
          problems.add('${f.uri.pathSegments.last}: $k');
        }
      }
    }
    expect(problems, isEmpty,
        reason: 'Empty translations show as blank UI:\n${problems.join('\n')}');
  });

  test('every translation keeps the placeholders English declares', () {
    final problems = <String>[];
    for (final f in localeFiles) {
      final arb = readArb(f);
      for (final k in enKeys) {
        final enValue = en[k];
        final locValue = arb[k];
        if (enValue is! String || locValue is! String) continue;
        final expected = placeholdersIn(enValue);
        if (expected.isEmpty) continue;
        final actual = placeholdersIn(locValue);
        final dropped = expected.difference(actual);
        final invented = actual.difference(expected);
        if (dropped.isNotEmpty || invented.isNotEmpty) {
          problems.add('${f.uri.pathSegments.last}: $k '
              '${dropped.isNotEmpty ? 'dropped $dropped ' : ''}'
              '${invented.isNotEmpty ? 'invented $invented' : ''}');
        }
      }
    }
    expect(problems, isEmpty,
        reason: 'Placeholder mismatches throw when formatted:\n'
            '${problems.join('\n')}');
  });

  test('new keys in every locale', () {
    const recentKeys = [
      'babyDetailsTwinsLabel',
      'babyDetailsBloodGroupLabel',
      'cryAnalyzerQuickLogFailedError',
      'cryAnalyzerClipTooLargeError',
      'cryAnalyzerServiceUnavailableError',
      'cryAnalyzerRedFlagCallButton',
      'cryAnalyzerCouldNotOpenDialerError',
      'dietChartAgeFieldLabel',
      'userProfilePhoneLabel',
    ];
    for (final k in recentKeys) {
      expect(en.containsKey(k), isTrue, reason: '$k missing from the template');
      for (final f in localeFiles) {
        expect(readArb(f).containsKey(k), isTrue,
            reason: '$k missing from ${f.uri.pathSegments.last}');
      }
    }
  });

  test('removed keys are gone', () {
    const removedKeys = [
      'cryAnalyzerFeatureAiAnalysisTitle',
      'cryAnalyzerFeatureAiAnalysisSubtitle',
    ];
    for (final k in removedKeys) {
      expect(en.containsKey(k), isFalse, reason: '$k still in the template');
      for (final f in localeFiles) {
        expect(readArb(f).containsKey(k), isFalse,
            reason: '$k still in ${f.uri.pathSegments.last}');
      }
    }
  });
}
