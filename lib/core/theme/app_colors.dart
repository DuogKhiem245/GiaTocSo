// Bảng màu: AppColors (sáng) và AppDarkColors (tối).
// Trong widget dùng context.colors.x để tự đổi theo sáng/tối.

import 'package:flutter/widgets.dart';

abstract final class AppColors {
  // ---- Màu chủ đạo (đỏ rượu vang) ----
  /// Nút chính, điểm nhấn thương hiệu.
  static const Color primary = Color(0xFF782F36);

  /// Nền nhạt của primary.
  static const Color primaryContainer = Color(0xFFFFEDEC);

  /// Primary khi hover / nhấn.
  static const Color primaryHover = Color(0xFF5B1921);

  // ---- Màu nhấn (vàng đồng) ----
  /// Màu nhấn phụ (vàng đồng).
  static const Color accent = Color(0xFFB39258);

  /// Nền nhạt của accent.
  static const Color accentContainer = Color(0xFFFFEED8);

  // ---- Nền và bề mặt ----
  /// Nền màn hình.
  static const Color background = Color(0xFFF5EFE3);

  /// Thẻ, hộp thoại, ô nhập.
  static const Color surface = Color(0xFFFFFCF5);

  /// Bề mặt phụ, hơi đậm hơn surface.
  static const Color surfaceSubtle = Color(0xFFF6F0E4);

  // ---- Đường viền ----
  /// Viền mặc định.
  static const Color border = Color(0xFFDCD0BB);

  /// Viền đậm.
  static const Color borderStrong = Color(0xFFCBC6BB);

  // ---- Trạng thái ----
  /// Thành công.
  static const Color success = Color(0xFF53674D);

  /// Nền nhạt của success.
  static const Color successContainer = Color(0xFFE0F8D6);

  /// Lỗi.
  static const Color error = Color(0xFFB33F3F);

  /// Nền nhạt của error.
  static const Color errorContainer = Color(0xFFFFEDEB);

  // ---- Màu chữ (bổ sung, không có trong thiết kế) ----
  /// Chữ chính.
  static const Color onSurface = Color(0xFF2E2520);

  /// Chữ phụ.
  static const Color onSurfaceVariant = Color(0xFF6B6259);

  /// Chữ trên nền primary.
  static const Color onPrimary = Color(0xFFFFFCF5);
}

/// Bảng màu tối (đề xuất, chưa có trong thiết kế; chỉnh lại nếu cần).
abstract final class AppDarkColors {
  static const Color primary = Color(0xFFD9737D);
  static const Color primaryContainer = Color(0xFF4A1F25);
  static const Color primaryHover = Color(0xFFE99AA2);

  static const Color accent = Color(0xFFD4B574);
  static const Color accentContainer = Color(0xFF3D3020);

  static const Color background = Color(0xFF17110F);
  static const Color surface = Color(0xFF211916);
  static const Color surfaceSubtle = Color(0xFF2A201C);

  static const Color border = Color(0xFF3D322C);
  static const Color borderStrong = Color(0xFF54473F);

  static const Color success = Color(0xFF9DBB93);
  static const Color successContainer = Color(0xFF25301F);
  static const Color error = Color(0xFFE07A7A);
  static const Color errorContainer = Color(0xFF3F1D1D);

  static const Color onSurface = Color(0xFFF2E9DC);
  static const Color onSurfaceVariant = Color(0xFFB5A99B);
  static const Color onPrimary = Color(0xFF3A0E14);
}
