// Kiểu chữ dùng chung, toàn bộ Noto Serif (google_fonts).
// Không gắn cứng màu để đổi được sáng/tối: màu lấy từ theme.
// Dùng: Text('...', style: AppTextStyles.titleLg). height = dòng / cỡ.

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoTextThemeData;
import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart' show TextTheme;

import 'app_palette.dart';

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

  /// 32/40, 700.
  static TextStyle get displayLg => _serif(
    size: 32,
    lineHeight: 40,
    weight: FontWeight.w700,
    letterSpacing: -0.25,
  );

  /// 28/36, 700.
  static TextStyle get headlineLg => _serif(
    size: 28,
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

  /// 16/24, 400.
  static TextStyle get bodyLg =>
      _serif(size: 16, lineHeight: 24, weight: FontWeight.w400);

  /// 14/22, 400.
  static TextStyle get bodyMd =>
      _serif(size: 14, lineHeight: 22, weight: FontWeight.w400);

  /// 15/20, 500.
  static TextStyle get labelLg => _serif(
    size: 15,
    lineHeight: 20,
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

  /// 12/16, 400.
  static TextStyle get caption => _serif(
    size: 12,
    lineHeight: 16,
    weight: FontWeight.w400,
    letterSpacing: 0.2,
  );

  // ---- Gắn vào theme ----

  /// TextTheme Material theo bộ màu [p].
  static TextTheme textThemeFor(AppPalette p) {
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
    ).apply(bodyColor: p.onSurface, displayColor: p.onSurface);
    // Chú thích dùng chữ phụ.
    return base.copyWith(
      bodySmall: base.bodySmall!.copyWith(color: p.onSurfaceVariant),
      labelSmall: base.labelSmall!.copyWith(color: p.onSurfaceVariant),
    );
  }

  /// TextTheme Cupertino theo bộ màu [p] (mặc định Cupertino dùng font hệ thống).
  static CupertinoTextThemeData cupertinoTextThemeFor(AppPalette p) {
    TextStyle on(TextStyle s, [Color? c]) =>
        s.copyWith(color: c ?? p.onSurface);
    return CupertinoTextThemeData(
      primaryColor: p.primary,
      textStyle: on(bodyLg),
      actionTextStyle: on(bodyLg, p.primary),
      tabLabelTextStyle: on(caption, p.onSurfaceVariant),
      navTitleTextStyle: on(titleMd),
      navLargeTitleTextStyle: on(headlineLg),
      navActionTextStyle: on(bodyLg, p.primary),
      pickerTextStyle: on(bodyLg),
      dateTimePickerTextStyle: on(bodyLg),
    );
  }
}
