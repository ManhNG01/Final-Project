import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const Color primaryColor = Color(0xFF2B4BEE);
  static const Color backgroundDark = Color(0xFF101322);

  // State for switches
  bool _dueDateReminders = true;
  bool _dailyBriefing = false;

  // -------------------------
  // Helpers
  // -------------------------

  void _showPlaceholder(String message) {
    // TODO: Replace this placeholder with the real implementation.
    // For example: open a new settings page, toggle a backend flag, or
    // show a bottom sheet with detailed configuration.
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // Header
              const Text(
                'Settings',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 32),

              _sectionTitle('Academic'),
              _itemChevron(
                icon: Icons.school_rounded,
                title: 'Academic Profile',
                onTap: () => _showPlaceholder('Academic Profile (placeholder)'),
              ),
              _divider(),
              _itemChevron(
                icon: Icons.calendar_today_rounded,
                title: 'Semester Schedule',
                onTap: () => _showPlaceholder('Semester Schedule (placeholder)'),
              ),

              const SizedBox(height: 40),

              _sectionTitle('Notifications'),
              _itemSwitch(
                icon: Icons.notifications_active_rounded,
                title: 'Due Date Reminders',
                subtitle: '24 hours before deadline',
                value: _dueDateReminders,
                onChanged: (v) {
                  setState(() => _dueDateReminders = v);
                  // Placeholder: persist this setting or schedule notifications
                  // TODO: Implement actual enabling/disabling of due date reminders.
                  _showPlaceholder('Due Date Reminders ${v ? 'enabled' : 'disabled'} (placeholder)');
                },
              ),
              _divider(),
              _itemSwitch(
                icon: Icons.timer_rounded,
                title: 'Daily Briefing',
                subtitle: 'Morning task overview',
                value: _dailyBriefing,
                onChanged: (v) {
                  setState(() => _dailyBriefing = v);
                  // Placeholder: persist this setting or schedule the briefing
                  // TODO: Implement actual daily briefing scheduling.
                  _showPlaceholder('Daily Briefing ${v ? 'enabled' : 'disabled'} (placeholder)');
                },
              ),

              const SizedBox(height: 40),

              _sectionTitle('App Preferences'),
              _itemChevronWithValue(
                icon: Icons.palette_rounded,
                title: 'Appearance',
                value: 'System',
                onTap: () => _showPlaceholder('Appearance (placeholder)'),
              ),
              _divider(),
              _itemChevron(
                icon: Icons.storage_rounded,
                title: 'Data & Storage',
                onTap: () => _showPlaceholder('Data & Storage (placeholder)'),
              ),
              _divider(),
              _itemChevronWithValue(
                icon: Icons.language_rounded,
                title: 'Default Language',
                value: 'English',
                onTap: () => _showPlaceholder('Default Language (placeholder)'),
              ),

              const SizedBox(height: 40),

              _sectionTitle('Support'),
              _itemExternal(
                icon: Icons.help_outline_rounded,
                title: 'Help Center',
                onTap: () => _showPlaceholder('Help Center (placeholder)'),
              ),
              _divider(),
              _itemChevron(
                icon: Icons.info_outline_rounded,
                title: 'Privacy Policy',
                onTap: () => _showPlaceholder('Privacy Policy (placeholder)'),
              ),

              const SizedBox(height: 60),

              // Footer
              Column(
                children: const [
                  Center(
                    child: Text(
                      'STUDENT TASK MANAGER',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 2,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 6),
                  Center(
                    child: Text(
                      'Version 2.4.1 (Build 1082)',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  // -------------------------
  // Widgets
  // -------------------------

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 16),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 11,
          letterSpacing: 2,
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _divider() {
    return const Divider(
      height: 1,
      thickness: 0.5,
      color: Colors.white12,
    );
  }

  Widget _itemChevron({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () => _showPlaceholder('$title (placeholder)'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.grey,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemExternal({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () => _showPlaceholder('$title (placeholder)'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(
              Icons.open_in_new_rounded,
              color: Colors.grey,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemChevronWithValue({
    required IconData icon,
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () => _showPlaceholder('$title (placeholder)'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.grey,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemSwitch({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    ValueChanged<bool>? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            // Use activeThumbColor instead of deprecated activeColor
            activeThumbColor: Colors.white,
            activeTrackColor: primaryColor,
            onChanged: onChanged ?? (_) {
              // Placeholder handler: this will be overridden by callers
              // TODO: implement the switch action
            },
          )
        ],
      ),
    );
  }
}
