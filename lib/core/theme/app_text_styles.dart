// Các kiểu chữ dùng chung (tiêu đề, nội dung, chú thích...).
// Giúp font và cỡ chữ thống nhất toàn app.
// Toàn bộ dùng font Noto Serif (nạp bằng google_fonts).
// Cách dùng: Text('...', style: AppTextStyles.titleLg)
//
// Quy ước: "cỡ/dòng" trong thiết kế (vd 32/40) là fontSize / lineHeight.
// Flutter cần height dạng hệ số, nên height = lineHeight / fontSize.

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoTextThemeData;
import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart' show TextTheme;

import 'app_colors.dart';

abstract final class AppTextStyles {
  static TextStyle _serif({
    required double size,
    required double lineHeight,
    required FontWeight weight,
    double letterSpacing = 0,
    Color color = AppColors.onSurface,
  }) {
    return GoogleFonts.notoSerif(
      fontSize: size,
      height: lineHeight / size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  // ---- Tiêu đề lớn ----
  /// Display LG: 32/40, đậm 700. Tiêu đề lớn nhất (màn hình chào, số liệu lớn).
  static TextStyle get displayLg => _serif(
    size: 32,
    lineHeight: 40,
    weight: FontWeight.w700,
    letterSpacing: -0.25,
  );

  /// Headline LG: 28/36, đậm 700. Tiêu đề trang.
  static TextStyle get headlineLg => _serif(
    size: 28,
    lineHeight: 36,
    weight: FontWeight.w700,
    letterSpacing: -0.2,
  );

  // ---- Tiêu đề mục ----
  /// Title LG: 22/30, 600. Tiêu đề khối nội dung.
  static TextStyle get titleLg =>
      _serif(size: 22, lineHeight: 30, weight: FontWeight.w600);

  /// Title MD: 18/26, 600. Tiêu đề thẻ, tiêu đề AppBar.
  static TextStyle get titleMd =>
      _serif(size: 18, lineHeight: 26, weight: FontWeight.w600);

  // ---- Nội dung ----
  /// Body LG: 16/24, 400. Đoạn văn chính.
  static TextStyle get bodyLg =>
      _serif(size: 16, lineHeight: 24, weight: FontWeight.w400);

  /// Body MD: 14/22, 400. Nội dung phụ, danh sách.
  static TextStyle get bodyMd =>
      _serif(size: 14, lineHeight: 22, weight: FontWeight.w400);

  // ---- Nhãn ----
  /// Label LG: 15/20, 500. Chữ trên nút, nhãn lớn.
  static TextStyle get labelLg => _serif(
    size: 15,
    lineHeight: 20,
    weight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  /// Label MD: 13/18, 500. Nhãn ô nhập, chip, tab.
  static TextStyle get labelMd => _serif(
    size: 13,
    lineHeight: 18,
    weight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  /// Caption: 12/16, 400. Chú thích nhỏ, thời gian, ghi chú.
  static TextStyle get caption => _serif(
    size: 12,
    lineHeight: 16,
    weight: FontWeight.w400,
    letterSpacing: 0.2,
    color: AppColors.onSurfaceVariant,
  );

  // ---- Gắn vào theme ----

  /// TextTheme của Material: để widget có sẵn (AppBar, Button, ListTile...)
  /// cũng tự dùng Noto Serif.
  static TextTheme get textTheme => TextTheme(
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
  );

  /// TextTheme của Cupertino: widget kiểu iOS mặc định dùng font hệ thống,
  /// nên cần khai báo riêng để cũng ra Noto Serif.
  static CupertinoTextThemeData get cupertinoTextTheme =>
      CupertinoTextThemeData(
        primaryColor: AppColors.primary,
        textStyle: bodyLg,
        actionTextStyle: bodyLg.copyWith(color: AppColors.primary),
        tabLabelTextStyle: caption,
        navTitleTextStyle: titleMd,
        navLargeTitleTextStyle: headlineLg,
        navActionTextStyle: bodyLg.copyWith(color: AppColors.primary),
        pickerTextStyle: bodyLg,
        dateTimePickerTextStyle: bodyLg,
      );
}
