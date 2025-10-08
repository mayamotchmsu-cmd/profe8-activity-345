import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeNotifier extends ChangeNotifier {
  static const String _key = 'selected_color_value';
  Color _color;
  static ThemeNotifier? _instance;

  static ThemeNotifier get instance {
    if (_instance == null) {
      _instance = ThemeNotifier(const Color(0xFF8B1D1D));
    }
    return _instance!;
  }

  ThemeNotifier(this._color);

  Color get color => _color;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(_key)) {
      final int value = prefs.getInt(_key) ?? _color.value;
      _color = Color(value);
      notifyListeners();
    }
  }

  Future<void> setColor(Color color) async {
    _color = color;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key, color.value);
  }

  Future<void> resetToDefault(Color defaultColor) async {
    _color = defaultColor;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  // Notification preference
  static const String _notifKey = 'notifications_enabled';

  Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notifKey, enabled);
  }

  Future<bool> getNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_notifKey) ?? true;
  }
}
