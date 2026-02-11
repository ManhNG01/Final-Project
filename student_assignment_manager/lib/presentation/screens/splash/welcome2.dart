import 'package:flutter/material.dart';
import 'onboarding_indicator.dart';

class Welcome2Page extends StatelessWidget {
  const Welcome2Page({super.key});

  static const Color primaryColor = Color(0xFF2B4BEE);
  static const Color backgroundDark = Color(0xFF101322);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                ),
                const SizedBox(width: 40),
              ],
            ),

            const SizedBox(height: 32),

            const Icon(Icons.view_kanban_rounded, size: 120, color: Colors.white),

            const SizedBox(height: 32),

            const Text(
              "Visualize Your Progress",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
            ),

            const SizedBox(height: 12),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                "Switch between an intuitive Kanban board and a powerful Calendar. Drag tasks to update status and never miss a deadline again.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, height: 1.5),
              ),
            ),

            const Spacer(),

            const OnboardingIndicator(currentIndex: 1),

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
                  // Use pushReplacement so user can't go back to this screen
                  Navigator.pushReplacementNamed(context, "/welcome3");
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Next"),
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
