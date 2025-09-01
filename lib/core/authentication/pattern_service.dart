// pattern_service.dart

import 'package:shared_preferences/shared_preferences.dart';

class PatternService {
  static Future<String?> loadSavedPattern() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('login_pattern');
  }

  static Future<void> savePattern(String pattern) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('login_pattern', pattern);
  }
}
