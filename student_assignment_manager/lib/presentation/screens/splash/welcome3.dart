import 'package:flutter/material.dart';
import 'onboarding_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Welcome3Page extends StatelessWidget {
  const Welcome3Page({super.key});

  static const Color primaryColor = Color(0xFF2B4BEE);
  static const Color backgroundDark = Color(0xFF101322);

  Future<void> _completeOnboardingAndGoHome(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_complete', true);
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                ),
                const Spacer(),
              ],
            ),

            const SizedBox(height: 40),

            const Icon(Icons.timer_rounded, size: 140, color: Colors.white),

            const SizedBox(height: 32),

            const Text(
              "Focus & Succeed",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
            ),

            const SizedBox(height: 12),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                "Master your time with our built-in Pomodoro timer and track your academic progress with detailed productivity insights.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, height: 1.5),
              ),
            ),

            const Spacer(),

            const OnboardingIndicator(currentIndex: 2),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  _completeOnboardingAndGoHome(context);
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Get Started"),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
