import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/auth_repository.dart';

/// Đăng nhập, đăng ký, khôi phục mật khẩu. State = đang xử lý hay không.
class AuthViewModel extends Notifier<bool> {
  @override
  bool build() => false;

  AuthRepository get _repository => ref.read(authRepositoryProvider);

  Future<void> signIn({required String email, required String password}) =>
      _run(() => _repository.signIn(email: email.trim(), password: password));

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) => _run(
    () => _repository.signUp(
      name: name.trim(),
      email: email.trim(),
      password: password,
    ),
  );

  Future<void> sendResetLink(String email) =>
      _run(() => _repository.sendResetLink(email.trim()));

  Future<void> _run(Future<void> Function() task) async {
    state = true;
    try {
      await task();
    } finally {
      state = false;
    }
  }
}

final authViewModelProvider = NotifierProvider<AuthViewModel, bool>(
  AuthViewModel.new,
);
