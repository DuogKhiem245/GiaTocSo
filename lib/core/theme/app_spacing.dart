// Khoảng cách chuẩn của ứng dụng (padding, margin, khoảng giữa các widget).
// Cách dùng:
//   padding: AppSpacing.pagePadding
//   const SizedBox(height: AppSpacing.lg)   hoặc   AppGap.vLg

import 'package:flutter/widgets.dart';

abstract final class AppSpacing {
  /// 4px
  static const double xs = 4;

  /// 8px
  static const double sm = 8;

  /// 12px
  static const double md = 12;

  /// 16px
  static const double lg = 16;

  /// 20px: lề trái/phải của trang.
  static const double pageX = 20;

  /// 24px: khoảng giữa các khối (section) trong trang.
  static const double section = 24;

  /// 24px
  static const double xl = 24;

  /// 32px (thiết kế đặt tên "2xl"; Dart không cho tên bắt đầu bằng số).
  static const double xxl = 32;

  /// Padding hai bên của một trang.
  static const EdgeInsets pagePadding = EdgeInsets.symmetric(horizontal: pageX);
}

/// Khoảng trống dựng sẵn để chèn giữa các widget trong Column / Row.
/// Chữ đầu: v = dọc (chiều cao), h = ngang (chiều rộng).
abstract final class AppGap {
  // Dọc (dùng trong Column)
  static const SizedBox vXs = SizedBox(height: AppSpacing.xs);
  static const SizedBox vSm = SizedBox(height: AppSpacing.sm);
  static const SizedBox vMd = SizedBox(height: AppSpacing.md);
  static const SizedBox vLg = SizedBox(height: AppSpacing.lg);
  static const SizedBox vSection = SizedBox(height: AppSpacing.section);
  static const SizedBox vXl = SizedBox(height: AppSpacing.xl);
  static const SizedBox vXxl = SizedBox(height: AppSpacing.xxl);

  // Ngang (dùng trong Row)
  static const SizedBox hXs = SizedBox(width: AppSpacing.xs);
  static const SizedBox hSm = SizedBox(width: AppSpacing.sm);
  static const SizedBox hMd = SizedBox(width: AppSpacing.md);
  static const SizedBox hLg = SizedBox(width: AppSpacing.lg);
  static const SizedBox hSection = SizedBox(width: AppSpacing.section);
  static const SizedBox hXl = SizedBox(width: AppSpacing.xl);
  static const SizedBox hXxl = SizedBox(width: AppSpacing.xxl);
}
