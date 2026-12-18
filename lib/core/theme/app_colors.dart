// Bảng màu của ứng dụng (màu chủ đạo, nền, chữ, cảnh báo...).
// Mọi màu dùng trong app nên khai báo ở đây, không viết cứng ở từng màn hình.
// Cách dùng: AppColors.primary, AppColors.surface...

import 'package:flutter/widgets.dart';

abstract final class AppColors {
  // ---- Màu chủ đạo (đỏ rượu vang) ----
  /// Màu chủ đạo: nút chính, thanh tiêu đề, điểm nhấn thương hiệu.
  static const Color primary = Color(0xFF782F36);

  /// Nền nhạt của màu chủ đạo: chip, thẻ được chọn, vùng nhấn nhẹ.
  static const Color primaryContainer = Color(0xFFFFEDEC);

  /// Màu chủ đạo khi rê chuột / nhấn giữ (đậm hơn primary).
  static const Color primaryHover = Color(0xFF5B1921);

  // ---- Màu nhấn (vàng đồng) ----
  /// Màu nhấn phụ: biểu tượng, đường viền nổi bật, huy hiệu.
  static const Color accent = Color(0xFFB39258);

  /// Nền nhạt của màu nhấn.
  static const Color accentContainer = Color(0xFFFFEED8);

  // ---- Nền và bề mặt ----
  /// Nền toàn màn hình (scaffold).
  static const Color background = Color(0xFFF5EFE3);

  /// Bề mặt của thẻ, hộp thoại, ô nhập liệu (sáng hơn nền).
  static const Color surface = Color(0xFFFFFCF5);

  /// Bề mặt phụ, hơi đậm hơn surface: vùng chia khối, hàng xen kẽ.
  static const Color surfaceSubtle = Color(0xFFF6F0E4);

  // ---- Đường viền ----
  /// Viền mặc định của thẻ, ô nhập, đường kẻ.
  static const Color border = Color(0xFFDCD0BB);

  /// Viền đậm hơn: khi cần nhấn mạnh ranh giới.
  static const Color borderStrong = Color(0xFFCBC6BB);

  // ---- Trạng thái ----
  /// Thành công (xanh lá rêu).
  static const Color success = Color(0xFF53674D);

  /// Nền nhạt cho thông báo thành công.
  static const Color successContainer = Color(0xFFE0F8D6);

  /// Lỗi / cảnh báo nguy hiểm (đỏ).
  static const Color error = Color(0xFFB33F3F);

  /// Nền nhạt cho thông báo lỗi.
  static const Color errorContainer = Color(0xFFFFEDEB);

  // ---- Màu chữ (không có trong bảng thiết kế, bổ sung thêm) ----
  /// Chữ chính, nâu đậm ấm.
  static const Color onSurface = Color(0xFF2E2520);

  /// Chữ phụ, chú thích (nâu xám).
  static const Color onSurfaceVariant = Color(0xFF6B6259);

  /// Chữ / biểu tượng đặt trên nền primary.
  static const Color onPrimary = Color(0xFFFFFCF5);
}
