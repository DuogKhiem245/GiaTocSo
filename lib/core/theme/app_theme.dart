// ThemeData sáng/tối, ghép từ AppColors và AppTextStyles.
// Dùng: theme: AppTheme.light, darkTheme: AppTheme.dark.
// Widget thuần Cupertino: CupertinoApp(theme: AppTheme.cupertinoLight).

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

abstract final class AppTheme {
  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.primaryContainer,
    onPrimaryContainer: AppColors.onSurface,
    secondary: AppColors.accent,
    onSecondary: AppColors.onSurface,
    secondaryContainer: AppColors.primaryContainer,
    onSecondaryContainer: AppColors.onSurface,
    error: AppColors.error,
    onError: AppColors.onPrimary,
    surface: AppColors.surface,
    onSurface: AppColors.onSurface,
    onSurfaceVariant: AppColors.onSurfaceVariant,
    outline: AppColors.border,
    outlineVariant: AppColors.border,
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.primaryDark,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppDarkColors.primaryContainer,
    onPrimaryContainer: AppDarkColors.onSurface,
    secondary: AppColors.accent,
    onSecondary: AppColors.onSurface, // chữ đậm trên vàng đồng
    secondaryContainer: AppDarkColors.primaryContainer,
    onSecondaryContainer: AppDarkColors.onSurface,
    error: AppColors.error,
    onError: AppColors.onPrimary,
    surface: AppDarkColors.surface,
    onSurface: AppDarkColors.onSurface,
    onSurfaceVariant: AppDarkColors.onSurfaceVariant,
    outline: AppDarkColors.border,
    outlineVariant: AppDarkColors.border,
  );

  /// Theme sáng.
  static ThemeData get light => _build(_lightScheme, AppColors.background);

  /// Theme tối.
  static ThemeData get dark => _build(_darkScheme, AppDarkColors.background);

  /// Cupertino bản sáng.
  static CupertinoThemeData get cupertinoLight =>
      _cupertino(_lightScheme, AppColors.background);

  /// Cupertino bản tối.
  static CupertinoThemeData get cupertinoDark =>
      _cupertino(_darkScheme, AppDarkColors.background);

  static ThemeData _build(ColorScheme colors, Color background) {
    return ThemeData(
      colorScheme: colors,
      scaffoldBackgroundColor: background,
      dividerColor: colors.outline,
      dividerTheme: DividerThemeData(color: colors.outline),
      textTheme: AppTextStyles.textThemeFor(colors),
      cupertinoOverrideTheme: _cupertino(colors, background),
    );
  }

  // Material không đổi font cho widget Cupertino, nên khai báo riêng ở đây.
  static CupertinoThemeData _cupertino(ColorScheme colors, Color background) {
    return CupertinoThemeData(
      brightness: colors.brightness,
      primaryColor: colors.primary,
      primaryContrastingColor: colors.onPrimary,
      scaffoldBackgroundColor: background,
      barBackgroundColor: colors.surface,
      textTheme: AppTextStyles.cupertinoTextThemeFor(colors),
    );
  }
}
