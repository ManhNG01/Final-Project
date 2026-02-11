import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../../navigation/bottom_nav.dart';
import '../calendar/calendar_screen.dart';
import '../pomodoro/pomodoro_screen.dart';
import '../statistics/statistics_screen.dart';
import '../settings/settings_screen.dart';

class HomeContainer extends StatefulWidget {
  const HomeContainer({super.key});

  @override
  State<HomeContainer> createState() => _HomeContainerState();
}

class _HomeContainerState extends State<HomeContainer> {
  int _currentIndex = 0;

  Widget _pageForIndex(int index) {
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const CalendarScreen();
      case 2:
        return const PomodoroScreen();
      case 3:
        return const StatisticsScreen();
      case 4:
        return const SettingsScreen();
      default:
        return const SizedBox.shrink();
    }
  }

  void _onTap(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    // Use Scaffold.bottomNavigationBar so Scaffold can handle insets and
    // ensure the FloatingActionButton floats above the bar.
    return Scaffold(
      body: _pageForIndex(_currentIndex),
      bottomNavigationBar: BottomNavBar(currentIndex: _currentIndex, onTap: _onTap),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              backgroundColor: const Color(0xFF2B4BEE),
              onPressed: () {},
              child: const Icon(Icons.add),
            )
          : null,
      // Use endFloat so the FAB hovers above the bottom nav instead of being
      // docked and potentially overlapped.
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
