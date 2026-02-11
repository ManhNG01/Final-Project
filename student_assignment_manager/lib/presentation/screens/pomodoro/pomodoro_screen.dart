import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class PomodoroScreen extends StatefulWidget {
  const PomodoroScreen({super.key});

  @override
  State<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends State<PomodoroScreen> {
  static const Color primaryColor = Color(0xFF2B4BEE);
  static const Color backgroundDark = Color(0xFF101322);

  static const int totalSeconds = 25 * 60;

  int _remaining = totalSeconds;
  bool _running = false;
  Timer? _timer;

  // mock
  final String _taskTitle = 'Organic Chemistry Lab Report';
  final int _sessionIndex = 1;
  final int _totalSessions = 4;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggle() {
    _running ? _pause() : _start();
  }

  void _start() {
    _timer?.cancel();
    setState(() => _running = true);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      if (_remaining == 0) {
        _pause();
      } else {
        setState(() => _remaining--);
      }
    });
  }

  void _pause() {
    _timer?.cancel();
    setState(() => _running = false);
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _running = false;
      _remaining = totalSeconds;
    });
  }

  String _two(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final progress = 1 - (_remaining / totalSeconds);

    return Scaffold(
      backgroundColor: backgroundDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            radius: 1,
            colors: [
              Color(0xFF1A1D3D),
              Color(0xFF101322),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildTaskHeader(),
                    const SizedBox(height: 12),

                    // 🔹 Placeholder button
                    _buildTimePickerButton(),

                    const SizedBox(height: 24),
                    _buildTimer(progress),
                    const SizedBox(height: 32),
                    _buildSessionIndicator(),
                    const SizedBox(height: 32),
                    _buildControls(),
                  ],
                ),
              ),
              _buildQuote(),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- Top bar ----------------

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: const [
          SizedBox(
            width: 40,
            child: Icon(
              Icons.access_time_rounded,
              color: primaryColor,
              size: 26,
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                'FOCUS MODE',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(width: 40), // không có icon bên phải
        ],
      ),
    );
  }

  // ---------------- Task header ----------------

  Widget _buildTaskHeader() {
    return Column(
      children: [
        const Text(
          'CURRENT TASK',
          style: TextStyle(
            color: primaryColor,
            fontSize: 12,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _taskTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ---------------- Time picker placeholder ----------------

  Widget _buildTimePickerButton() {
    return GestureDetector(
      onTap: () {
        // TODO: open time picker (placeholder)
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Time picker is coming soon!')),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white12),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.timer_outlined,
              size: 18,
              color: Colors.white70,
            ),
            SizedBox(width: 8),
            Text(
              'Pick Your Time',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Timer ----------------

  Widget _buildTimer(double progress) {
    final minutes = _remaining ~/ 60;
    final seconds = _remaining % 60;

    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 280,
          height: 280,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.2),
                blurRadius: 80,
                spreadRadius: 20,
              )
            ],
          ),
        ),
        SizedBox(
          width: 340,
          height: 340,
          child: CustomPaint(
            painter: _RingPainter(progress: progress),
          ),
        ),
        Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            color: backgroundDark.withOpacity(0.5),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white10, width: 4),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _two(minutes),
                    style: const TextStyle(
                      fontSize: 80,
                      fontWeight: FontWeight.bold,
                      height: 1,
                    ),
                  ),
                  const Text(
                    ':',
                    style: TextStyle(
                      fontSize: 80,
                      color: Colors.white38,
                      height: 1,
                    ),
                  ),
                  Text(
                    _two(seconds),
                    style: const TextStyle(
                      fontSize: 80,
                      fontWeight: FontWeight.bold,
                      height: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'REMAINING',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 12,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------- Session indicator ----------------

  Widget _buildSessionIndicator() {
    final sessionPercent = _sessionIndex / _totalSessions;

    return SizedBox(
      width: 280,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Session 1 of 4',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),
              Text(
                '75% Complete',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: sessionPercent,
              backgroundColor: Colors.white10,
              color: primaryColor,
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- Controls ----------------

  Widget _buildControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _roundButton(icon: Icons.replay, onTap: _reset),
        const SizedBox(width: 32),
        GestureDetector(
          onTap: _toggle,
          child: Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor,
              boxShadow: [
                BoxShadow(
                  color: primaryColor,
                  blurRadius: 30,
                  spreadRadius: -10,
                ),
              ],
            ),
            child: Icon(
              _running ? Icons.pause : Icons.play_arrow,
              size: 44,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 32),
        _roundButton(icon: Icons.skip_next, onTap: () {}),
      ],
    );
  }

  Widget _roundButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.05),
          border: Border.all(color: Colors.white10),
        ),
        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }

  // ---------------- Quote ----------------

  Widget _buildQuote() {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Text(
        '"Success is the sum of small efforts, repeated day in and day out."',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white38,
          fontSize: 14,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}

// ================= Painter =================

class _RingPainter extends CustomPainter {
  final double progress;

  _RingPainter({required this.progress});

  static const Color primaryColor = Color(0xFF2B4BEE);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 4;

    final basePaint = Paint()
      ..color = Colors.white10
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final progressPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, basePaint);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      2 * pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
