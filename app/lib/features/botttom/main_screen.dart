import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'custom_bottom_nav.dart';
import 'main_navigation_provider.dart';

import '../home/home_screen.dart';
import '../tracker/tracker_screen.dart';
import '../cry/cry_analyzer_screen.dart';
import '../reminders/reminders_screen.dart';
import '../profile/profile_screen.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(mainNavigationProvider);

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: const [
          HomeScreen(),
          CryAnalyzerScreen(),
          TrackerScreen(),
          RemindersScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          ref
              .read(mainNavigationProvider.notifier)
              .changeTab(index);
        },
      ),
    );
  }
}