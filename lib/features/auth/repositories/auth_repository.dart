import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Tài khoản người dùng.
/// Bản mẫu: chưa nối máy chủ, thông tin hợp lệ nào cũng thành công.
class AuthRepository {
  String userName = 'Dương Minh An';

  // TODO: gọi API đăng nhập.
  Future<void> signIn({
    required String email,
    required String password,
  }) async {}

  // TODO: gọi API đăng ký.
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    userName = name;
  }

  // TODO: gọi API gửi email khôi phục mật khẩu.
  Future<void> sendResetLink(String email) async {}
}

final authRepositoryProvider = Provider((ref) => AuthRepository());
