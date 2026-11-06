import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:onebaby/core/theme/colors.dart';
import 'package:onebaby/features/milestones/milestones_screen.dart';
import 'package:onebaby/l10n/generated/app_localizations.dart';

void main() {
  testWidgets('real milestones screen lays titles out horizontally',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light(),
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const MilestonesScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final exception = tester.takeException();
    expect(exception, isNull, reason: 'layout exception: $exception');

    final title = find.text('First Smile');
    expect(title, findsOneWidget);
    final titleSize = tester.getSize(title);
    expect(titleSize.width, greaterThan(60),
        reason:
            'Title collapsed to vertical column (width ${titleSize.width})');

    expect(find.text('Mark as done'), findsWidgets);
  });
}
