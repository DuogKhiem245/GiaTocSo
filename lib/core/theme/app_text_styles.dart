// Kiểu chữ dùng chung, toàn bộ Noto Serif (google_fonts).
// Không gắn cứng màu để đổi được sáng/tối: màu lấy từ theme.
// Dùng: Text('...', style: AppTextStyles.titleLg). height = dòng / cỡ.
// Dòng phải cao từ 1.344 lần cỡ chữ, nếu không dấu tiếng Việt (Ấ, Ễ) bị tràn.

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoTextThemeData;
import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart' show ColorScheme, TextTheme;

abstract final class AppTextStyles {
  static TextStyle _serif({
    required double size,
    required double lineHeight,
    required FontWeight weight,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.notoSerif(
      fontSize: size,
      height: lineHeight / size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
    );
  }

  /// 32/44, 700.
  static TextStyle get displayLg => _serif(
    size: 32,
    lineHeight: 44,
    weight: FontWeight.w700,
    letterSpacing: -0.25,
  );

  /// 26/36, 700.
  static TextStyle get headlineLg => _serif(
    size: 26,
    lineHeight: 36,
    weight: FontWeight.w700,
    letterSpacing: -0.2,
  );

  /// 22/30, 600.
  static TextStyle get titleLg =>
      _serif(size: 22, lineHeight: 30, weight: FontWeight.w600);

  /// 18/26, 600.
  static TextStyle get titleMd =>
      _serif(size: 18, lineHeight: 26, weight: FontWeight.w600);

  /// 17/26, 400.
  static TextStyle get bodyLg =>
      _serif(size: 17, lineHeight: 26, weight: FontWeight.w400);

  /// 15/22, 400.
  static TextStyle get bodyMd =>
      _serif(size: 15, lineHeight: 22, weight: FontWeight.w400);

  /// 15/22, 500.
  static TextStyle get labelLg => _serif(
    size: 15,
    lineHeight: 22,
    weight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  /// 13/18, 500.
  static TextStyle get labelMd => _serif(
    size: 13,
    lineHeight: 18,
    weight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  /// 12/18, 400.
  static TextStyle get caption => _serif(
    size: 12,
    lineHeight: 18,
    weight: FontWeight.w400,
    letterSpacing: 0.2,
  );

  // ---- Gắn vào theme ----

  /// TextTheme Material theo bộ màu [colors].
  static TextTheme textThemeFor(ColorScheme colors) {
    final base = TextTheme(
      displayLarge: displayLg,
      displayMedium: displayLg,
      displaySmall: displayLg,
      headlineLarge: headlineLg,
      headlineMedium: headlineLg,
      headlineSmall: titleLg,
      titleLarge: titleLg,
      titleMedium: titleMd,
      titleSmall: labelLg,
      bodyLarge: bodyLg,
      bodyMedium: bodyMd,
      bodySmall: caption,
      labelLarge: labelLg,
      labelMedium: labelMd,
      labelSmall: caption,
    ).apply(bodyColor: colors.onSurface, displayColor: colors.onSurface);
    // Chú thích dùng chữ phụ.
    return base.copyWith(
      bodySmall: base.bodySmall!.copyWith(color: colors.onSurfaceVariant),
      labelSmall: base.labelSmall!.copyWith(color: colors.onSurfaceVariant),
    );
  }

  /// TextTheme Cupertino theo bộ màu [colors] (mặc định Cupertino dùng font hệ thống).
  static CupertinoTextThemeData cupertinoTextThemeFor(ColorScheme colors) {
    TextStyle on(TextStyle s, [Color? c]) =>
        s.copyWith(color: c ?? colors.onSurface);
    return CupertinoTextThemeData(
      primaryColor: colors.primary,
      textStyle: on(bodyLg),
      actionTextStyle: on(bodyLg, colors.primary),
      tabLabelTextStyle: on(caption, colors.onSurfaceVariant),
      navTitleTextStyle: on(titleMd),
      navLargeTitleTextStyle: on(headlineLg),
      navActionTextStyle: on(bodyLg, colors.primary),
      pickerTextStyle: on(bodyLg),
      dateTimePickerTextStyle: on(bodyLg),
    );
  }
}
