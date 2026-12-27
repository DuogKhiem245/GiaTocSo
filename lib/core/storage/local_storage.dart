// Lưu cấu hình trên máy bằng SharedPreferences.
// Gọi LocalStorage.init() một lần trong main() trước khi dùng.

import 'package:shared_preferences/shared_preferences.dart';

abstract final class LocalStorage {
  static late SharedPreferences _prefs;

  static Future<void> init() async =>
      _prefs = await SharedPreferences.getInstance();

  static String? getString(String key) => _prefs.getString(key);
  static Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);

  static bool? getBool(String key) => _prefs.getBool(key);
  static Future<void> setBool(String key, bool value) =>
      _prefs.setBool(key, value);

  // ---- Onboarding ----
  static const _onboardingSeen = 'onboarding_seen';

  /// Người dùng đã xem xong onboarding.
  static bool get onboardingSeen => getBool(_onboardingSeen) ?? false;
  static Future<void> setOnboardingSeen() => setBool(_onboardingSeen, true);
}
