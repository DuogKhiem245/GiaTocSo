// Độ bo góc chuẩn của ứng dụng (thẻ, nút, ô nhập, ảnh...).
// Cách dùng:
//   borderRadius: AppRadius.lgAll
//   Radius.circular(AppRadius.md)

import 'package:flutter/painting.dart';

abstract final class AppRadius {
  /// 8px
  static const double sm = 8;

  /// 12px
  static const double md = 12;

  /// 16px
  static const double lg = 16;

  /// 20px
  static const double xl = 20;

  /// 9999px: bo tròn hoàn toàn (nút dạng viên thuốc, ảnh đại diện tròn).
  static const double full = 9999;

  // BorderRadius dựng sẵn, bo đều 4 góc.
  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlAll = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius fullAll = BorderRadius.all(Radius.circular(full));
}
