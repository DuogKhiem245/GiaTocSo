// Bộ màu của app gắn vào ThemeData.extensions, tự đổi theo sáng/tối.
// Dùng: context.colors.surface

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show ThemeExtension;

import 'app_colors.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.primary,
    required this.primaryContainer,
    required this.primaryHover,
    required this.accent,
    required this.accentContainer,
    required this.background,
    required this.surface,
    required this.surfaceSubtle,
    required this.border,
    required this.borderStrong,
    required this.success,
    required this.successContainer,
    required this.error,
    required this.errorContainer,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.onPrimary,
  });

  final Color primary;
  final Color primaryContainer;
  final Color primaryHover;
  final Color accent;
  final Color accentContainer;
  final Color background;
  final Color surface;
  final Color surfaceSubtle;
  final Color border;
  final Color borderStrong;
  final Color success;
  final Color successContainer;
  final Color error;
  final Color errorContainer;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color onPrimary;

  /// Bản sáng (AppColors).
  static const AppPalette light = AppPalette(
    primary: AppColors.primary,
    primaryContainer: AppColors.primaryContainer,
    primaryHover: AppColors.primaryHover,
    accent: AppColors.accent,
    accentContainer: AppColors.accentContainer,
    background: AppColors.background,
    surface: AppColors.surface,
    surfaceSubtle: AppColors.surfaceSubtle,
    border: AppColors.border,
    borderStrong: AppColors.borderStrong,
    success: AppColors.success,
    successContainer: AppColors.successContainer,
    error: AppColors.error,
    errorContainer: AppColors.errorContainer,
    onSurface: AppColors.onSurface,
    onSurfaceVariant: AppColors.onSurfaceVariant,
    onPrimary: AppColors.onPrimary,
  );

  /// Bản tối (AppDarkColors).
  static const AppPalette dark = AppPalette(
    primary: AppDarkColors.primary,
    primaryContainer: AppDarkColors.primaryContainer,
    primaryHover: AppDarkColors.primaryHover,
    accent: AppDarkColors.accent,
    accentContainer: AppDarkColors.accentContainer,
    background: AppDarkColors.background,
    surface: AppDarkColors.surface,
    surfaceSubtle: AppDarkColors.surfaceSubtle,
    border: AppDarkColors.border,
    borderStrong: AppDarkColors.borderStrong,
    success: AppDarkColors.success,
    successContainer: AppDarkColors.successContainer,
    error: AppDarkColors.error,
    errorContainer: AppDarkColors.errorContainer,
    onSurface: AppDarkColors.onSurface,
    onSurfaceVariant: AppDarkColors.onSurfaceVariant,
    onPrimary: AppDarkColors.onPrimary,
  );

  @override
  AppPalette copyWith({
    Color? primary,
    Color? primaryContainer,
    Color? primaryHover,
    Color? accent,
    Color? accentContainer,
    Color? background,
    Color? surface,
    Color? surfaceSubtle,
    Color? border,
    Color? borderStrong,
    Color? success,
    Color? successContainer,
    Color? error,
    Color? errorContainer,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? onPrimary,
  }) {
    return AppPalette(
      primary: primary ?? this.primary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      primaryHover: primaryHover ?? this.primaryHover,
      accent: accent ?? this.accent,
      accentContainer: accentContainer ?? this.accentContainer,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      error: error ?? this.error,
      errorContainer: errorContainer ?? this.errorContainer,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      onPrimary: onPrimary ?? this.onPrimary,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      primary: mix(primary, other.primary),
      primaryContainer: mix(primaryContainer, other.primaryContainer),
      primaryHover: mix(primaryHover, other.primaryHover),
      accent: mix(accent, other.accent),
      accentContainer: mix(accentContainer, other.accentContainer),
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      surfaceSubtle: mix(surfaceSubtle, other.surfaceSubtle),
      border: mix(border, other.border),
      borderStrong: mix(borderStrong, other.borderStrong),
      success: mix(success, other.success),
      successContainer: mix(successContainer, other.successContainer),
      error: mix(error, other.error),
      errorContainer: mix(errorContainer, other.errorContainer),
      onSurface: mix(onSurface, other.onSurface),
      onSurfaceVariant: mix(onSurfaceVariant, other.onSurfaceVariant),
      onPrimary: mix(onPrimary, other.onPrimary),
    );
  }
}
