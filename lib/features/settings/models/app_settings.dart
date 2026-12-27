import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

enum AppTextSize {
  normal(1),
  large(1.15),
  extraLarge(1.3);

  const AppTextSize(this.scale);

  /// Nhân thêm vào cỡ chữ của máy.
  final double scale;
}

enum AppLanguage {
  system(null),
  vietnamese(Locale('vi')),
  english(Locale('en'));

  const AppLanguage(this.locale);

  /// Null là theo ngôn ngữ của máy.
  final Locale? locale;
}

/// Các công tắc bật/tắt trong Cài đặt và Bảo mật, kèm giá trị ban đầu.
enum AppToggle {
  showLunar(true),
  remindAnniversary(true),
  remindBirthday(true),
  remindEvent(true),
  activityNotice(false),
  twoStep(true),
  biometric(false),
  showBirthday(true),
  showContact(false),
  showAddress(false),
  adminOnlyProfile(false);

  const AppToggle(this.initial);

  final bool initial;
}

class AppSettings {
  const AppSettings({
    required this.themeMode,
    required this.textSize,
    required this.language,
    required this.enabled,
  });

  final ThemeMode themeMode;
  final AppTextSize textSize;
  final AppLanguage language;

  /// Các công tắc đang bật.
  final Set<AppToggle> enabled;

  AppSettings copyWith({
    ThemeMode? themeMode,
    AppTextSize? textSize,
    AppLanguage? language,
    Set<AppToggle>? enabled,
  }) => AppSettings(
    themeMode: themeMode ?? this.themeMode,
    textSize: textSize ?? this.textSize,
    language: language ?? this.language,
    enabled: enabled ?? this.enabled,
  );
}
