// Khoảng cách chuẩn: AppSpacing.lg, AppSpacing.pagePadding, AppGap.vLg...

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

  /// 16px: lề hai bên trang.
  static const double pageX = 20;

  /// 24px: giữa các khối trong trang.
  static const double section = 24;

  /// 24px
  static const double xl = 24;

  /// 32px (thiết kế gọi là "2xl").
  static const double xxl = 32;

  /// 48px (thiết kế gọi là "3xl").
  static const double xxxl = 48;

  /// Padding ngang của trang.
  static const EdgeInsets pagePadding = EdgeInsets.symmetric(horizontal: pageX);
}

/// SizedBox dựng sẵn: v = dọc (cao), h = ngang (rộng).
abstract final class AppGap {
  // Dọc (Column)
  static const SizedBox vXs = SizedBox(height: AppSpacing.xs);
  static const SizedBox vSm = SizedBox(height: AppSpacing.sm);
  static const SizedBox vMd = SizedBox(height: AppSpacing.md);
  static const SizedBox vLg = SizedBox(height: AppSpacing.lg);
  static const SizedBox vSection = SizedBox(height: AppSpacing.section);
  static const SizedBox vXl = SizedBox(height: AppSpacing.xl);
  static const SizedBox v2xl = SizedBox(height: AppSpacing.xxl);
  static const SizedBox v3xl = SizedBox(height: AppSpacing.xxxl);

  // Ngang (Row)
  static const SizedBox hXs = SizedBox(width: AppSpacing.xs);
  static const SizedBox hSm = SizedBox(width: AppSpacing.sm);
  static const SizedBox hMd = SizedBox(width: AppSpacing.md);
  static const SizedBox hLg = SizedBox(width: AppSpacing.lg);
  static const SizedBox hSection = SizedBox(width: AppSpacing.section);
  static const SizedBox hXl = SizedBox(width: AppSpacing.xl);
  static const SizedBox h2xl = SizedBox(width: AppSpacing.xxl);
  static const SizedBox h3xl = SizedBox(width: AppSpacing.xxxl);
}
