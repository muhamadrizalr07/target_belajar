
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String _keyTextSize = 'text_size';
  static const String _keyDarkMode = 'dark_mode';

  Future<String> getTextSize() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyTextSize) ?? 'medium';
  }

  Future<void> saveTextSize(String size) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyTextSize, size);
  }

  Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyDarkMode) ?? false;
  }

  Future<void> saveDarkMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyDarkMode, isDark);
  }
}
