import 'dart:math';
import 'package:flutter/material.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  static const Color primaryColor = Color(0xFF2B4BEE);
  static const Color backgroundDark = Color(0xFF101322);

  int _timeIndex = 0; // 0=Week,1=Month,2=Year

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  children: [
                    _buildTimeframeToggle(),
                    _buildKpiCards(),
                    _buildPieSection(),
                    _buildBarChartSection(),
                    _buildInsights(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Header ----------------

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: const [
          SizedBox(
            width: 40,
            height: 40,
            child: Center(
              child: Icon(Icons.analytics, color: primaryColor),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Statistics',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(width: 40), // giữ cân đối – không có icon bên phải
        ],
      ),
    );
  }

  // ---------------- Segmented control ----------------

  Widget _buildTimeframeToggle() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Container(
        height: 44,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white12,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            _segmentItem('Week', 0),
            _segmentItem('Month', 1),
            _segmentItem('Year', 2),
          ],
        ),
      ),
    );
  }

  Widget _segmentItem(String text, int index) {
    final active = _timeIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _timeIndex = index),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: active ? primaryColor : Colors.white54,
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- KPI ----------------

  Widget _buildKpiCards() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: const [
          Expanded(
            child: _KpiCard(
              icon: Icons.task_alt,
              label: 'Tasks',
              value: '42',
              trend: '+12%',
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _KpiCard(
              icon: Icons.timer,
              label: 'Hours',
              value: '128h',
              trend: '+5%',
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _KpiCard(
              icon: Icons.grade,
              label: 'Grade',
              value: '3.8',
              trend: '+0.1',
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- Pie chart ----------------

  Widget _buildPieSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1D27),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task Distribution',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Center(
              child: SizedBox(
                width: 180,
                height: 180,
                child: Stack(
                  alignment: Alignment.center,
                  children: const [
                    _PieChart(),
                    _PieCenter(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            _legendRow(
              const Color(0xFF2B4BEE),
              'Computer Science',
              '15 (35%)',
            ),
            _legendRow(
              const Color(0xFF4E6BFF),
              'Mathematics',
              '11 (25%)',
            ),
            _legendRow(
              const Color(0xFF7C91FF),
              'Physics',
              '8 (20%)',
            ),
            _legendRow(
              const Color(0xFFAAB8FF),
              'Literature',
              '8 (20%)',
            ),
          ],
        ),
      ),
    );
  }

  Widget _legendRow(Color color, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration:
            BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white60,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // ---------------- Bar chart ----------------

  Widget _buildBarChartSection() {
    final values = [0.6, 0.85, 0.45, 0.7, 1.0, 0.3, 0.2];
    final labels = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1D27),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Expanded(
                  child: Text(
                    'Study Rhythm',
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '32.5h',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: primaryColor),
                    ),
                    Text(
                      'Weekly Total',
                      style:
                      TextStyle(fontSize: 10, color: Colors.white54),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(values.length, (i) {
                  final active = labels[i] == 'WED';
                  return Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: FractionallySizedBox(
                              heightFactor: values[i],
                              child: Container(
                                margin:
                                const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                  color: active
                                      ? primaryColor
                                      : primaryColor.withOpacity(0.4),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          labels[i],
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color:
                            active ? primaryColor : Colors.white54,
                          ),
                        )
                      ],
                    ),
                  );
                }),
              ),
            )
          ],
        ),
      ),
    );
  }

  // ---------------- Insights ----------------

  Widget _buildInsights() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 12),
            child: Text(
              'WEEKLY INSIGHTS',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 2,
                fontWeight: FontWeight.bold,
                color: Colors.white54,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: primaryColor.withOpacity(0.2)),
            ),
            child: Row(
              children: const [
                CircleAvatar(
                  backgroundColor: primaryColor,
                  child: Icon(Icons.lightbulb, color: Colors.white),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Productivity Peak',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'You are 24% more focused on Friday mornings.',
                        style:
                        TextStyle(fontSize: 12, color: Colors.white60),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: const [
                CircleAvatar(
                  backgroundColor: Colors.white12,
                  child: Icon(Icons.schedule, color: Colors.white54),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Upcoming Deadline',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Math Final is in 4 days. Plan extra study blocks.',
                        style:
                        TextStyle(fontSize: 12, color: Colors.white60),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===============================================================
// Widgets
// ===============================================================

class _KpiCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String trend;

  const _KpiCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.trend,
  });

  static const Color primaryColor = Color(0xFF2B4BEE);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1D27),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: primaryColor),
              const SizedBox(width: 6),
              Text(
                label.toUpperCase(),
                style: const TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.2,
                  color: Colors.white54,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.trending_up,
                  size: 14, color: Color(0xFF0BDA65)),
              const SizedBox(width: 4),
              Text(
                trend,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF0BDA65),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class _PieCenter extends StatelessWidget {
  const _PieCenter();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: const Color(0xFF1C1D27),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white10),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '42',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 2),
          Text(
            'TOTAL',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 2,
              color: Colors.white54,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}

class _PieChart extends StatelessWidget {
  const _PieChart();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(180, 180),
      painter: _PiePainter(),
    );
  }
}

class _PiePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    final values = [0.35, 0.25, 0.20, 0.20];
    final colors = [
      const Color(0xFF2B4BEE),
      const Color(0xFF4E6BFF),
      const Color(0xFF7C91FF),
      const Color(0xFFAAB8FF),
    ];

    double start = -pi / 2;

    for (int i = 0; i < values.length; i++) {
      final sweep = values[i] * 2 * pi;
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 28
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - 14),
        start,
        sweep,
        false,
        paint,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
