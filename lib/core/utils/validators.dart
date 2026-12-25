// Kiểm tra dữ liệu nhập: trả về câu báo lỗi, hoặc null nếu hợp lệ.

import 'package:gia_toc_so/l10n/app_localizations.dart';

abstract final class Validators {
  // Chỉ nhận ký tự không dấu, tránh bàn phím Telex tự thêm dấu vào email.
  static final RegExp _email = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

  static String? required(AppLocalizations l10n, String value) =>
      value.trim().isEmpty ? l10n.errorRequired : null;

  static String? email(AppLocalizations l10n, String value) =>
      _email.hasMatch(value.trim()) ? null : l10n.errorEmail;

  static String? newPassword(AppLocalizations l10n, String value) =>
      value.length < 8 ? l10n.errorPasswordLength : null;

  /// Năm không bắt buộc, nhưng đã nhập thì phải đúng.
  static String? optionalYear(AppLocalizations l10n, String value) {
    if (value.trim().isEmpty) return null;
    final year = int.tryParse(value.trim());
    final valid = year != null && year > 0 && year <= DateTime.now().year;
    return valid ? null : l10n.errorYear;
  }
}
