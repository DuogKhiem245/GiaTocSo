import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';

import '../models/member.dart';

/// Dữ liệu thành viên. Bản mẫu: chỉ gia tộc mẫu "duong" có sẵn người.
class MemberRepository {
  /// Thành viên đã liên kết với tài khoản đang dùng.
  // TODO: lấy từ hồ sơ người dùng.
  String get currentMemberId => 'an';

  // TODO: gọi API lấy thành viên của gia tộc.
  List<Member> members(String? clanId) => clanId != 'duong'
      ? []
      : [
          const Member(
            id: 'minh',
            name: 'Dương Văn Minh',
            generation: 4,
            birthYearOnly: 1920,
            deceased: true,
            deathYear: 1998,
            homePlace: 'Châu Thành, Tiền Giang',
            bio:
                'Cụ là người có công lớn trong việc gìn giữ gia phả qua thời '
                'kỳ biến động, chăm lo quỹ khuyến học cho con cháu và trùng '
                'tu từ đường vào năm 1982.',
            photo: AppAssets.memberMinh,
            spouseId: 'hoa',
          ),
          const Member(
            id: 'hoa',
            name: 'Nguyễn Thị Hoa',
            generation: 4,
            gender: Gender.female,
            birthYearOnly: 1924,
            deceased: true,
            deathYear: 2005,
            photo: AppAssets.memberHoa,
            spouseId: 'minh',
          ),
          Member(
            id: 'hung',
            name: 'Dương Quốc Hùng',
            nickname: 'Ông Ba Hùng',
            generation: 5,
            birthDate: DateTime(1955, 4, 12),
            homePlace: 'Châu Thành, Tiền Giang',
            residence: 'TP. Mỹ Tho, Tiền Giang',
            occupation: 'Giáo viên nghỉ hưu',
            bio:
                'Trưởng nam của Cụ Dương Văn Minh, có 35 năm giảng dạy tại '
                'Tiền Giang và hiện là người trông nom việc hương khói tại '
                'Nhà thờ Dương Tộc.',
            photo: AppAssets.memberHung,
            fatherId: 'minh',
            motherId: 'hoa',
            spouseId: 'mai',
            updatedAt: DateTime(2026, 12, 14),
            updatedBy: 'Dương Minh An',
          ),
          const Member(
            id: 'mai',
            name: 'Trần Thị Mai',
            generation: 5,
            gender: Gender.female,
            birthYearOnly: 1960,
            spouseId: 'hung',
          ),
          const Member(
            id: 'dung',
            name: 'Dương Quốc Dũng',
            generation: 5,
            branch: 2,
            birthYearOnly: 1959,
            fatherId: 'minh',
            motherId: 'hoa',
          ),
          const Member(
            id: 'an',
            name: 'Dương Minh An',
            generation: 6,
            birthYearOnly: 1988,
            photo: AppAssets.avatar,
            fatherId: 'hung',
            motherId: 'mai',
          ),
          const Member(
            id: 'lan',
            name: 'Dương Thị Lan',
            generation: 6,
            gender: Gender.female,
            birthYearOnly: 1991,
            photo: AppAssets.memberLan,
            fatherId: 'hung',
            motherId: 'mai',
          ),
          const Member(
            id: 'hai',
            name: 'Dương Quang Hải',
            generation: 6,
            branch: 2,
            birthYearOnly: 1990,
            fatherId: 'dung',
          ),
          const Member(
            id: 'lan-anh',
            name: 'Dương Thị Lan Anh',
            generation: 6,
            branch: 2,
            gender: Gender.female,
            birthYearOnly: 1994,
            fatherId: 'dung',
          ),
        ];
}

final memberRepositoryProvider = Provider((ref) => MemberRepository());
