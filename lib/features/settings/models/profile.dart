/// Hồ sơ tài khoản đang đăng nhập.
class Profile {
  const Profile({
    required this.name,
    required this.email,
    required this.phone,
    required this.avatar,
  });

  final String name;
  final String email;
  final String phone;
  final String avatar;

  Profile copyWith({required String name, required String phone}) =>
      Profile(name: name, phone: phone, email: email, avatar: avatar);
}
