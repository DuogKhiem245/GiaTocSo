// ThemeData sáng/tối, ghép từ AppPalette và AppTextStyles.
// Dùng: theme: AppTheme.light, darkTheme: AppTheme.dark.
// Widget thuần Cupertino: CupertinoApp(theme: AppTheme.cupertinoLight).

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoThemeData;
import 'package:material_ui/material_ui.dart'
    show Brightness, ColorScheme, DividerThemeData, ThemeData;

import 'app_palette.dart';
import 'app_text_styles.dart';

abstract final class AppTheme {
  /// Theme sáng.
  static ThemeData get light => _build(AppPalette.light, Brightness.light);

  /// Theme tối.
  static ThemeData get dark => _build(AppPalette.dark, Brightness.dark);

  /// Cupertino bản sáng.
  static CupertinoThemeData get cupertinoLight =>
      _cupertino(AppPalette.light, Brightness.light);

  /// Cupertino bản tối.
  static CupertinoThemeData get cupertinoDark =>
      _cupertino(AppPalette.dark, Brightness.dark);

  // Material không đổi font cho widget Cupertino, nên khai báo riêng ở đây.
  static CupertinoThemeData _cupertino(AppPalette p, Brightness brightness) {
    return CupertinoThemeData(
      brightness: brightness,
      primaryColor: p.primary,
      primaryContrastingColor: p.onPrimary,
      scaffoldBackgroundColor: p.background,
      barBackgroundColor: p.surface,
      textTheme: AppTextStyles.cupertinoTextThemeFor(p),
    );
  }

  static ThemeData _build(AppPalette p, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.primary,
      onPrimary: p.onPrimary,
      primaryContainer: p.primaryContainer,
      onPrimaryContainer: p.primaryHover,
      secondary: p.accent,
      onSecondary: p.onPrimary,
      secondaryContainer: p.accentContainer,
      onSecondaryContainer: p.onSurface,
      error: p.error,
      onError: p.onPrimary,
      errorContainer: p.errorContainer,
      onErrorContainer: p.error,
      surface: p.surface,
      onSurface: p.onSurface,
      onSurfaceVariant: p.onSurfaceVariant,
      surfaceContainerLow: p.surfaceSubtle,
      outline: p.border,
      outlineVariant: p.borderStrong,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.background,
      dividerColor: p.border,
      dividerTheme: DividerThemeData(color: p.border),
      textTheme: AppTextStyles.textThemeFor(p),
      cupertinoOverrideTheme: _cupertino(p, brightness),
      // Bộ màu riêng (có success...): đọc bằng context.colors.
      extensions: [p],
    );
  }
}
