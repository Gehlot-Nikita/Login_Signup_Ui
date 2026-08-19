import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  PreferencesService._();

  static const String _darkModeKey = 'dark_mode';
  static const String _notificationsKey = 'notifications';
  static const String _biometricKey = 'biometric';
  static const String _languageKey = 'language';

  // ============================================================
  // DARK MODE
  // ============================================================

  static Future<void> setDarkMode(
    bool value,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      _darkModeKey,
      value,
    );
  }

  static Future<bool> getDarkMode() async {
    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(
          _darkModeKey,
        ) ??
        false;
  }

  // ============================================================
  // NOTIFICATIONS
  // ============================================================

  static Future<void> setNotifications(
    bool value,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      _notificationsKey,
      value,
    );
  }

  static Future<bool> getNotifications() async {
    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(
          _notificationsKey,
        ) ??
        true;
  }

  // ============================================================
  // BIOMETRIC
  // ============================================================

  static Future<void> setBiometric(
    bool value,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      _biometricKey,
      value,
    );
  }

  static Future<bool> getBiometric() async {
    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(
          _biometricKey,
        ) ??
        false;
  }

  // ============================================================
  // LANGUAGE
  // ============================================================

  static Future<void> setLanguage(
    String value,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setString(
      _languageKey,
      value,
    );
  }

  static Future<String> getLanguage() async {
    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getString(
          _languageKey,
        ) ??
        'English';
  }
}


   