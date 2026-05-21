import 'package:shared_preferences/shared_preferences.dart';

class AuthController {
  static const String _keyEmail = 'user_email';
  static const String _keyLoggedIn = 'is_logged_in';

  static const String validEmail = 'Calvinyudha@gmail.com';
  static const String validPassword = 'pass123230048';

  static Future<bool> login(String email, String password) async {
    if (email == validEmail && password == validPassword) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyEmail, email);
      await prefs.setBool(_keyLoggedIn, true);
      return true;
    }
    return false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyEmail);
    await prefs.setBool(_keyLoggedIn, false);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyLoggedIn) ?? false;
  }

  static Future<String> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyEmail) ?? '';
  }
}
