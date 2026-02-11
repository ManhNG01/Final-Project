
// ================================
// File: presentation/navigation/bottom_nav.dart
// ================================

import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const BottomNavBar({
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });

  static const Color primaryColor = Color(0xFF2B4BEE);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      decoration: BoxDecoration(
        color: const Color(0xFF101322).withOpacity(0.95),
        border: const Border(top: BorderSide(color: Colors.white10)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_items.length, (index) {
              final active = index == currentIndex;
              final item = _items[index];

              return GestureDetector(
                onTap: () => onTap?.call(index),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.icon, color: active ? primaryColor : Colors.grey, size: 22),
                    const SizedBox(height: 4),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 10,
                        color: active ? primaryColor : Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Container(width: 120, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10))),
        ],
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem(this.icon, this.label);
}

const _items = [
  _NavItem(Icons.home_filled, 'Home'),
  _NavItem(Icons.calendar_month, 'Schedule'),
  _NavItem(Icons.timer, 'Focus'),
  _NavItem(Icons.bar_chart, 'Stats'),
  _NavItem(Icons.settings, 'Settings'),
];

