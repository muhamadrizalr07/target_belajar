
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _keyUserName = 'user_name';
  static const String _keySessionActive = 'session_active';

  Future<void> login(String name, bool rememberMe) async {
    final prefs = await SharedPreferences.getInstance();

    if (rememberMe) {
      await prefs.setString(_keyUserName, name);
      await prefs.setBool(_keySessionActive, true);
    } else {
      await prefs.remove(_keyUserName);
      await prefs.remove(_keySessionActive);
    }
  }

  Future<bool> checkSession() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySessionActive) ?? false;
  }

  Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_keyUserName);
    await prefs.remove(_keySessionActive);
  }
}
