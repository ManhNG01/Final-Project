// TODO: Implement HomeScreen

// ================================
// File: presentation/screens/home/home_screen.dart
// ================================

import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color primaryColor = Color(0xFF2B4BEE);
  static const Color cardColor = Color(0xFF1C1D27);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 140),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _topBar(),
            _greeting(),
            _progressCard(),
            _deadlinesSection(),
            _focusCard(),
          ],
        ),
      ),
    );
  }

  Widget _topBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const CircleAvatar(radius: 20, backgroundColor: Colors.white24),
          const SizedBox(width: 12),
          const Expanded(
            child: Text('Dashboard', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.search, color: Colors.white70)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications, color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _greeting() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Hello, Alex', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
        SizedBox(height: 4),
        Text('You have 2 high priority tasks today.', style: TextStyle(color: Colors.white60)),
      ]),
    );
  }

  Widget _progressCard() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text("Today's Progress", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('4 of 6 tasks completed', style: TextStyle(color: Colors.white60)),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
                  onPressed: () {},
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('View My Day'),
                ),
              ]),
            ),
            const SizedBox(width: 16),
            Stack(alignment: Alignment.center, children: const [
              SizedBox(width: 70, height: 70, child: CircularProgressIndicator(value: 0.66, strokeWidth: 6)),
              Text('66%', style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold)),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _deadlinesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 12),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
          Text('Upcoming Deadlines', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          Text('See all', style: TextStyle(color: primaryColor)),
        ]),
        const SizedBox(height: 12),
        _deadlineCard('History Essay', 'Due in 2 hours', Colors.red),
        _deadlineCard('Physics Lab Report', 'Tomorrow 10:00 AM', Colors.grey),
        _deadlineCard('Logic Quiz', 'Friday, Oct 25', Colors.grey),
      ]),
    );
  }

  Widget _deadlineCard(String title, String subtitle, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 4)),
      ),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 12)),
          ]),
        ),
        Container(width: 48, height: 48, decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(8))),
      ]),
    );
  }

  Widget _focusCard() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: primaryColor.withOpacity(0.4)),
        ),
        child: Row(children: [
          const Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Ready to study?', style: TextStyle(color: primaryColor, fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text('Start a 25-minute focus session to crush your tasks.', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(color: primaryColor, shape: BoxShape.circle),
            child: const Icon(Icons.play_arrow, color: Colors.white),
          ),
        ]),
      ),
    );
  }
}
