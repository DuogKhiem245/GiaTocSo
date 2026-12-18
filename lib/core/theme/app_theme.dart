// Đóng gói ThemeData cho giao diện sáng (chưa có giao diện tối).
// Ghép màu (app_colors) và kiểu chữ (app_text_styles) thành theme chung.
//
// Dùng trong MaterialApp:  theme: AppTheme.light
// Dùng cho widget thuần Cupertino:  CupertinoApp(theme: AppTheme.cupertino)

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoThemeData;
import 'package:material_ui/material_ui.dart'
    show Brightness, ColorScheme, DividerThemeData, ThemeData;

import 'app_colors.dart';
import 'app_text_styles.dart';

abstract final class AppTheme {
  /// Theme Cupertino: màu chủ đạo, nền, thanh điều hướng và font Noto Serif.
  /// Material tự suy ra màu cho widget Cupertino nhưng không đổi font,
  /// nên cần khai báo riêng và gắn vào ThemeData.cupertinoOverrideTheme.
  static CupertinoThemeData get cupertino => CupertinoThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    primaryContrastingColor: AppColors.onPrimary,
    scaffoldBackgroundColor: AppColors.background,
    barBackgroundColor: AppColors.surface,
    textTheme: AppTextStyles.cupertinoTextTheme,
  );

  /// Theme sáng dùng cho MaterialApp.
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      onPrimaryContainer: AppColors.primaryHover,
      secondary: AppColors.accent,
      secondaryContainer: AppColors.accentContainer,
      error: AppColors.error,
      errorContainer: AppColors.errorContainer,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      onSurfaceVariant: AppColors.onSurfaceVariant,
      surfaceContainerLow: AppColors.surfaceSubtle,
      outline: AppColors.border,
      outlineVariant: AppColors.borderStrong,
    ),
    scaffoldBackgroundColor: AppColors.background,
    dividerColor: AppColors.border,
    dividerTheme: const DividerThemeData(color: AppColors.border),
    textTheme: AppTextStyles.textTheme,
    cupertinoOverrideTheme: cupertino,
  );
}
