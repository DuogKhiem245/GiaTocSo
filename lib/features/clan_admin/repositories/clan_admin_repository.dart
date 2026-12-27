import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';

import '../models/clan_account.dart';

/// Người đứng đầu và số thành viên của một chi.
typedef BranchInfo = ({String leader, int members});

/// Một lần chỉnh sửa gia phả.
typedef EditRecord = ({String author, String action, DateTime time});

/// Dữ liệu quản trị. Bản mẫu: chỉ gia tộc mẫu "duong" có sẵn dữ liệu.
// TODO: gọi API.
class ClanAdminRepository {
  static bool _hasSample(String? clanId) => clanId == 'duong';

  List<ClanAccount> accounts(String? clanId, {required String yourName}) => [
    if (_hasSample(clanId))
      const ClanAccount(
        id: 'hung',
        name: 'Dương Quốc Hùng',
        photo: AppAssets.memberHung,
        role: ClanRole.leader,
        memberId: 'hung',
      ),
    ClanAccount(
      id: 'you',
      name: yourName,
      photo: AppAssets.avatar,
      role: ClanRole.admin,
      memberId: _hasSample(clanId) ? 'an' : null,
      isYou: true,
    ),
    if (_hasSample(clanId)) ...const [
      ClanAccount(id: 'lan-anh', name: 'Dương Thị Lan Anh'),
      ClanAccount(
        id: 'hai',
        name: 'Dương Quang Hải',
        pending: true,
        message:
            'Con là con trai ông Dương Quốc Dũng (Chi 2), xin phép được tham '
            'gia cây gia phả dòng họ.',
      ),
    ],
  ];

  /// Các chi, xếp theo thứ tự Chi 1, Chi 2...
  List<BranchInfo> branches(String? clanId) => !_hasSample(clanId)
      ? []
      : const [
          (leader: 'Dương Quốc Hùng', members: 42),
          (leader: 'Dương Quốc Dũng', members: 36),
          (leader: 'Dương Công Cường', members: 28),
          (leader: 'Dương Minh Đức', members: 22),
        ];

  List<EditRecord> recentEdits(String? clanId) => !_hasSample(clanId)
      ? []
      : [
          (
            author: 'Dương Minh An',
            action: 'Cập nhật tiểu sử Đời 5',
            time: DateTime(2026, 12, 14, 14, 15),
          ),
          (
            author: 'Dương Thị Lan',
            action: 'Thêm ảnh kỷ vật',
            time: DateTime(2026, 12, 14, 9, 20),
          ),
        ];
}

final clanAdminRepositoryProvider = Provider((ref) => ClanAdminRepository());
