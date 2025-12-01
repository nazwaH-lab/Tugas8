import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  String _username = "";

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  String get username => _username;

  static const String _themeKey = 'theme_key';
  static const String _usernameKey = 'username_key';

  ThemeProvider() {
    _loadTheme();
    _loadUsername();
  }

  void _loadTheme() async {
    final pref = await SharedPreferences.getInstance();
    final isDark = pref.getBool(_themeKey) ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void toggleTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final pref = await SharedPreferences.getInstance();
    pref.setBool(_themeKey, isOn);
  }

  void _loadUsername() async {
    final pref = await SharedPreferences.getInstance();
    _username = pref.getString(_usernameKey) ?? "";
    notifyListeners();
  }

  Future<void> saveUsername(String name) async {
    final pref = await SharedPreferences.getInstance();
    _username = name;
    await pref.setString(_usernameKey, name);
    notifyListeners();
  }
}
