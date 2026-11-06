import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/colors.dart';
import '../../features/community/community_screen.dart';
import '../../features/cry/cry_analyzer_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/reminders/reminders_screen.dart';
import '../../features/sleep/sleep_prediction_screen.dart';
import '../../l10n/generated/app_localizations.dart';

class ShellScaffold extends StatefulWidget {
  const ShellScaffold({super.key});

  @override
  State<ShellScaffold> createState() =>
      _ShellScaffoldState();
}

class _ShellScaffoldState
    extends State<ShellScaffold> {
  int _selectedIndex = 0;

  late final List<Widget> _screens = [
    const HomeScreen(),
    const CryAnalyzerScreen(),
    const SleepPredictionScreen(),
    const RemindersScreen(),
    const ProfileScreen(),
  ];

  Future<bool> _showExitDialog() async {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          backgroundColor:
          colorScheme.surface,
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(28),
          ),
          title: Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration:
                BoxDecoration(
                  shape:
                  BoxShape.circle,
                  color: colorScheme
                      .primary
                      .withOpacity(.12),
                ),
                child: Icon(
                  Icons.exit_to_app,
                  color: colorScheme
                      .primary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  l10n.shellExitAppTitle,
                  style: theme
                      .textTheme
                      .titleLarge
                      ?.copyWith(
                    fontWeight:
                    FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            l10n.shellExitAppBody,
            style: theme
                .textTheme
                .bodyMedium
                ?.copyWith(
              color: colorScheme
                  .onSurfaceVariant,
            ),
          ),
          actions: [
            OutlinedButton(
              onPressed: () =>
                  Navigator.pop(
                    context,
                    false,
                  ),
              child:
              Text(l10n.shellCancelButton),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.pop(
                    context,
                    true,
                  ),
              child: Text(l10n.shellExitButton),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    final bg = isDark
        ? AppColors.surfaceDark
        : AppColors.surfaceLight;

    final activeColor =
        AppColors.primary;

    final inactiveColor =
        AppColors.textSecondaryLight;

    final l10n = AppLocalizations.of(context);

    final labels = [
      l10n.shellNavHome,
      l10n.shellNavCry,
      l10n.shellNavSleep,
      l10n.shellNavRemind,
      l10n.shellNavProfile,
    ];

    const icons = [
      Icons.home_rounded,
      Icons.mic_rounded,
      Icons.bedtime_rounded,
      Icons.alarm_rounded,
      Icons.person_rounded,
    ];

    return BackButtonListener(
      onBackButtonPressed:
          () async {
        if (_selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0;
          });
          return true;
        }

        final shouldExit =
        await _showExitDialog();

        if (shouldExit) {
          SystemNavigator.pop();
        }

        return true;
      },
      child: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: _screens,
        ),

        bottomNavigationBar:
        Container(
          decoration:
          BoxDecoration(
            color: bg,
            border: Border(
              top: BorderSide(
                color:
                AppColors.hairline,
                width: 1,
              ),
            ),
            boxShadow: const [
              BoxShadow(
                color:
                Color(0x1A000000),
                blurRadius: 10,
                offset:
                Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 65,
              child: Row(
                children:
                List.generate(
                  5,
                      (i) {
                    final isActive =
                        i ==
                            _selectedIndex;

                    return Expanded(
                      child:
                      InkWell(
                        onTap: () {
                          setState(() {
                            _selectedIndex =
                                i;
                          });
                        },
                        child:
                        Column(
                          mainAxisAlignment:
                          MainAxisAlignment
                              .center,
                          children: [
                            AnimatedContainer(
                              duration:
                              const Duration(
                                milliseconds:
                                250,
                              ),
                              width: 48,
                              height: 32,
                              decoration: isActive
                                  ? BoxDecoration(
                                color: activeColor
                                    .withOpacity(
                                    .12),
                                borderRadius:
                                BorderRadius.circular(
                                    999),
                              )
                                  : null,
                              child:
                              Icon(
                                icons[
                                i],
                                size: isActive
                                    ? 24
                                    : 22,
                                color: isActive
                                    ? activeColor
                                    : inactiveColor,
                              ),
                            ),
                            const SizedBox(
                                height:
                                3),
                            Text(
                              labels[
                              i],
                              style:
                              TextStyle(
                                fontFamily:
                                'Nunito',
                                fontSize:
                                10,
                                fontWeight: isActive
                                    ? FontWeight
                                    .w800
                                    : FontWeight
                                    .w600,
                                color: isActive
                                    ? activeColor
                                    : inactiveColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}