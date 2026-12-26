// Bảng màu: AppColors (dùng chung + bản sáng) và AppDarkColors (bản tối).
// Màu đổi theo sáng/tối: context.colorScheme.surface, .onSurface, .outline (viền)...
// Màu dùng chung: gọi thẳng AppColors.success, AppColors.accent...

import 'package:flutter/widgets.dart';

abstract final class AppColors {
  // ======== Dùng chung cho cả sáng và tối ========

  // ---- Màu chủ đạo (đỏ rượu vang) ----
  /// Nút chính, tiêu đề, icon, điểm nhấn thương hiệu. Chữ màu primary cũng
  /// dùng màu này (cỡ lớn; tránh đoạn chữ nhỏ trên nền tối).
  static const Color primary = Color.fromARGB(255, 106, 41, 47);

  /// Đỏ rượu đậm: nền khung logo.
  static const Color primaryDark = Color(0xFF5B1921);

  /// Chữ và icon nằm trên nền primary.
  static const Color onPrimary = Color(0xFFFFFCF5);

  // ---- Màu nhấn (vàng đồng) ----
  /// Làm nổi vài chỗ đặc biệt (huy hiệu Trưởng tộc, ngày giỗ...).
  static const Color accent = Color(0xFFA9833F);

  // ---- Trạng thái ----
  // Dùng cho icon, nền, viền; câu thông báo dùng onSurface.
  /// Thành công.
  static const Color success = Color(0xFF4A855C);

  /// Cảnh báo.
  static const Color warning = Color(0xFFBE701C);

  /// Lỗi.
  static const Color error = Color(0xFFCC4628);

  /// Thông tin.
  static const Color info = Color(0xFF437DA8);

  // ======== Bản sáng ========

  /// Nền nhạt của primary (mục đang chọn...). Chữ bên trên dùng onSurface.
  static const Color primaryContainer = Color(0xFFF3DDD6);

  /// Nền màn hình.
  static const Color background = Color(0xFFF5EFE3);

  /// Thẻ, hộp thoại, ô nhập.
  static const Color surface = Color(0xFFFFFCF5);

  /// Đường viền. Muốn viền đậm thì tăng nét: AppBorderWidth.strong.
  static const Color border = Color(0xFFD6C8B0);

  /// Chữ chính.
  static const Color onSurface = Color(0xFF1C1C1E);

  /// Chữ phụ.
  static const Color onSurfaceVariant = Color(0xFF66605B);
}

/// Bản tối: chỉ gồm các màu khác bản sáng, còn lại lấy từ AppColors.
abstract final class AppDarkColors {
  static const Color primaryContainer = Color(0xFF4A2A2D);
  static const Color background = Color(0xFF17110F);
  static const Color surface = Color(0xFF211916);
  static const Color border = Color(0xFF4A3D36);
  static const Color onSurface = Color(0xFFF5F5F5);
  static const Color onSurfaceVariant = Color(0xFFB3ACA6);
}
