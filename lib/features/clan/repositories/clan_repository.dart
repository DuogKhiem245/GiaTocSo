import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/clan.dart';

/// Dữ liệu gia tộc. Bản mẫu: dữ liệu cố định, chưa nối máy chủ.
class ClanRepository {
  static const _duong = Clan(
    id: 'duong',
    name: 'Dương Tộc',
    hometown: 'Tiền Giang, Việt Nam',
    memberCount: 128,
    generations: 7,
    branches: 4,
    isAdmin: true,
    code: 'DT-1842-TG',
  );
  static const _nguyen = Clan(
    id: 'nguyen',
    name: 'Họ Nguyễn — Bến Tre',
    hometown: 'Bến Tre, Việt Nam',
    memberCount: 64,
    generations: 5,
    branches: 2,
  );

  /// Các gia tộc đã tham gia.
  List<Clan> joinedClans() => const [_duong, _nguyen];

  // TODO: gọi API tìm theo mã mời.
  Future<Clan?> findByInviteCode(String code) async =>
      code.trim().toUpperCase() == 'DUONG-TG-2026' ? _duong : null;

  // TODO: gọi API gửi yêu cầu tham gia.
  Future<void> sendJoinRequest(Clan clan, String message) async {}
}

final clanRepositoryProvider = Provider((ref) => ClanRepository());
