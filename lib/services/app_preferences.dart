import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  AppPreferences._();

  static const String _darkModeKey =
      'dark_mode';

  static const String _notificationsKey =
      'notifications';

  static const String _biometricKey =
      'biometric_login';

  // ============================================================
  // DARK MODE
  // ============================================================

  static Future<bool> getDarkMode() async {
    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(
          _darkModeKey,
        ) ??
        false;
  }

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

  // ============================================================
  // NOTIFICATIONS
  // ============================================================

  static Future<bool>
      getNotifications() async {
    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(
          _notificationsKey,
        ) ??
        true;
  }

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

  // ============================================================
  // BIOMETRIC
  // ============================================================

  static Future<bool>
      getBiometricLogin() async {
    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(
          _biometricKey,
        ) ??
        false;
  }

  static Future<void>
      setBiometricLogin(
    bool value,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      _biometricKey,
      value,
    );
  }

  // ============================================================
  // CLEAR
  // ============================================================

  static Future<void> clear() async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove(
      _darkModeKey,
    );

    await prefs.remove(
      _notificationsKey,
    );

    await prefs.remove(
      _biometricKey,
    );
  }
}