import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  String? _username;
  String? get username => _username;

  static const String _themeKey = 'theme_key';
  static const String _usernameKey = 'username_key';

  ThemeProvider() {
    _loadPrefs();
  }

  void _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();

    final isDark = prefs.getBool(_themeKey) ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    _username = prefs.getString(_usernameKey);

    notifyListeners();
  }

  void toggleTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isOn);
  }

  Future<void> saveUsername(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;

    _username = trimmed;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usernameKey, trimmed);
  }
}