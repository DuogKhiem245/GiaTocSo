import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/features/auth/repositories/auth_repository.dart';

import '../models/profile.dart';

/// Hồ sơ người dùng. Bản mẫu: chưa nối máy chủ.
class ProfileRepository {
  ProfileRepository(this._auth);

  final AuthRepository _auth;

  // TODO: gọi API lấy hồ sơ.
  Profile load() => Profile(
    name: _auth.userName,
    email: 'duongminhan@gmail.com',
    phone: '0901 234 567',
    avatar: AppAssets.avatar,
    linkedMember: 'Dương Minh An · Đời 6 · Chi 1',
  );

  // TODO: gọi API lưu hồ sơ.
  void save(Profile profile) => _auth.userName = profile.name;
}

final profileRepositoryProvider = Provider(
  (ref) => ProfileRepository(ref.read(authRepositoryProvider)),
);
