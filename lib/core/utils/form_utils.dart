// Kiểm tra form và cuộn tới ô lỗi đầu tiên.

import 'package:flutter/widgets.dart';

/// Trả về true nếu mọi ô hợp lệ.
bool validateForm(GlobalKey<FormState> formKey) {
  final invalidFields = formKey.currentState!.validateGranularly();
  if (invalidFields.isEmpty) return true;
  Scrollable.ensureVisible(
    invalidFields.first.context,
    alignment: 0.2,
    duration: const Duration(milliseconds: 300),
  );
  return false;
}
