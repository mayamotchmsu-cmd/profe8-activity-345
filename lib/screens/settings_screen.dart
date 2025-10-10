import 'package:flutter/material.dart';
import '../theme/theme_notifier.dart';
import '../theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Activity 4: Settings UI demo with pastel color options
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Color _selectedColor = const Color(0xFFFFF0F5); // lavender blush
  bool _notificationsEnabled = true;

  final List<Color> _pastelColors = const [
    Color(0xFFFFF0F5), // LavenderBlush
    Color(0xFFFFF8E1), // Pastel Yellow
    Color(0xFFE8F5E9), // Pastel Green
    Color(0xFFE3F2FD), // Pastel Blue
    Color(0xFFF3E5F5), // Pastel Purple
  ];

  @override
  void initState() {
    super.initState();
    // Load saved values
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        final color = ThemeNotifier.instance.color;
        final notif = await ThemeNotifier.instance.getNotificationsEnabled();
        setState(() {
          _selectedColor = color;
          _notificationsEnabled = notif;
        });
      } catch (_) {}
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Appearance',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text('Select a pastel theme color:'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: _pastelColors.map((color) {
                final isSelected = color == _selectedColor;
                return GestureDetector(
                  onTap: () async {
                    setState(() {
                      _selectedColor = color;
                    });
                    // Persist and apply app-wide
                    try {
                      // ignore: avoid_dynamic_calls
                      await ThemeNotifier.instance.setColor(color);
                    } catch (_) {}
                  },
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(8),
                      border: isSelected
                          ? Border.all(width: 3, color: Colors.black26)
                          : null,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Preview',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: _selectedColor,
                child: const Text(
                  'This is a preview area using the selected pastel color',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Enable notifications'),
                Switch(
                  value: _notificationsEnabled,
                  onChanged: (v) async {
                    setState(() => _notificationsEnabled = v);
                    await ThemeNotifier.instance.setNotificationsEnabled(v);
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () async {
                await ThemeNotifier.instance.resetToDefault(
                  AppTheme.primaryColor,
                );
                setState(() {
                  _selectedColor = AppTheme.primaryColor;
                });
              },
              child: const Text('Reset to default'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('is_dark_theme');
                await prefs.remove('todo_items_json');
                await prefs.remove('cart_items_json');
                // Also reset in-memory providers
                ThemeNotifier.instance.resetToDefault(AppTheme.primaryColor);
                setState(() {
                  _selectedColor = AppTheme.primaryColor;
                });
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Stored data cleared')));
              },
              child: const Text('Reset stored data'),
            ),
          ],
        ),
      ),
    );
  }
}
