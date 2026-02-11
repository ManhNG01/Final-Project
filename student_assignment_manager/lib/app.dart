import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_assignment_manager/presentation/screens/splash/welcome.dart';
import 'package:student_assignment_manager/presentation/screens/splash/welcome2.dart';
import 'package:student_assignment_manager/presentation/screens/splash/welcome3.dart';
import 'package:student_assignment_manager/presentation/screens/home/home_container.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<bool> _isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('onboarding_complete') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF2B4BEE), brightness: Brightness.dark);

    return MaterialApp(
      title: 'Student Assignment Manager',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF101322),
        colorScheme: colorScheme,
        brightness: colorScheme.brightness,
        useMaterial3: true,
      ),

      // Decide the initial screen dynamically based on whether the
      // user completed onboarding. Use a FutureBuilder in the `home` to pick the
      // correct initial widget.
      home: FutureBuilder<bool>(
        future: _isOnboardingCompleted(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            // Show a simple splash while we load preferences
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }

          final completed = snapshot.data ?? false;
          if (completed) {
            return const HomeContainer();
          }

          return const WelcomePage();
        },
      ),

      routes: {
        '/welcome': (context) => const WelcomePage(),
        '/welcome2': (context) => const Welcome2Page(),
        '/welcome3': (context) => const Welcome3Page(),
        '/home': (context) => const HomeContainer(),
      },
    );
  }
}
