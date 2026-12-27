import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../models/app_settings.dart';
import '../repositories/settings_repository.dart';

/// Cài đặt của app, tự lưu trên máy mỗi khi đổi.
class SettingsViewModel extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.read(settingsRepositoryProvider).load();

  void setThemeMode(ThemeMode value) => _save(state.copyWith(themeMode: value));

  void setTextSize(AppTextSize value) => _save(state.copyWith(textSize: value));

  void setLanguage(AppLanguage value) => _save(state.copyWith(language: value));

  void setToggle(AppToggle toggle, bool on) => _save(
    state.copyWith(
      enabled: on
          ? {...state.enabled, toggle}
          : state.enabled.difference({toggle}),
    ),
  );

  void _save(AppSettings settings) {
    state = settings;
    ref.read(settingsRepositoryProvider).save(settings);
  }
}

final settingsViewModelProvider =
    NotifierProvider<SettingsViewModel, AppSettings>(SettingsViewModel.new);
