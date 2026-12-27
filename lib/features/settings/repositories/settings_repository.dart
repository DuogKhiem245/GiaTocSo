import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/storage/local_storage.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../models/app_settings.dart';

/// Đọc và lưu cài đặt trên máy.
class SettingsRepository {
  AppSettings load() => AppSettings(
    themeMode: _enum(ThemeMode.values, 'theme_mode', ThemeMode.system),
    textSize: _enum(AppTextSize.values, 'text_size', AppTextSize.normal),
    language: _enum(AppLanguage.values, 'language', AppLanguage.system),
    enabled: {
      for (final toggle in AppToggle.values)
        if (LocalStorage.getBool(toggle.name) ?? toggle.initial) toggle,
    },
  );

  void save(AppSettings settings) {
    LocalStorage.setString('theme_mode', settings.themeMode.name);
    LocalStorage.setString('text_size', settings.textSize.name);
    LocalStorage.setString('language', settings.language.name);
    for (final toggle in AppToggle.values) {
      LocalStorage.setBool(toggle.name, settings.enabled.contains(toggle));
    }
  }

  static T _enum<T extends Enum>(List<T> values, String key, T fallback) =>
      values.asNameMap()[LocalStorage.getString(key)] ?? fallback;
}

final settingsRepositoryProvider = Provider((ref) => SettingsRepository());
