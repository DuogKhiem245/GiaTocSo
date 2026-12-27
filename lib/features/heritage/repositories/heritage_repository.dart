import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';

import '../models/ancestral_hall.dart';
import '../models/clan_history.dart';
import '../models/grave.dart';
import '../models/tribute.dart';

/// Lịch sử, nhà thờ, mộ phần và lời tưởng nhớ. Bản mẫu: chỉ gia tộc mẫu
/// "duong" có sẵn dữ liệu.
// TODO: gọi API.
class HeritageRepository {
  static bool _hasSample(String? clanId) => clanId == 'duong';

  ClanHistory? history(String? clanId) => !_hasSample(clanId)
      ? null
      : const ClanHistory(
          founder: 'Cụ Dương Công Khanh',
          foundedYear: 1842,
          origin:
              'Dương Tộc khởi nguồn từ vùng đất phù sa Châu Thành, Tiền Giang '
              'vào giữa thế kỷ XIX. Trải qua 7 thế hệ, con cháu 4 chi họ luôn '
              'giữ gìn nền nếp gia phong và tinh thần hiếu học.',
          precept:
              'Uống nước nhớ nguồn, kính trên nhường dưới; lấy hiếu nghĩa làm '
              'gốc, lấy tri thức lập thân.',
        );

  List<Milestone> milestones(String? clanId) => !_hasSample(clanId)
      ? []
      : const [
          Milestone(
            year: 1842,
            label: 'Khởi lập',
            title: 'Định cư tại Châu Thành, Tiền Giang',
            body:
                'Cụ Thủy tổ khai khẩn đất vườn, lập nên cơ nghiệp đầu tiên '
                'của dòng họ.',
          ),
          Milestone(
            year: 1898,
            label: 'Phân chi',
            title: 'Hình thành 4 chi họ',
            body:
                'Đời thứ 3 phân chia thành 4 chi, mở rộng giao thương khắp '
                'vùng đồng bằng sông Cửu Long.',
          ),
          Milestone(
            year: 1935,
            label: 'Từ đường',
            title: 'Xây dựng Nhà thờ tổ Dương Tộc',
            body:
                'Con cháu đồng lòng dựng nhà thờ gỗ lim ba gian làm nơi '
                'phụng thờ tổ tiên.',
          ),
          Milestone(
            year: 2026,
            label: 'Hiện tại',
            title: 'Số hóa gia phả 128 thành viên',
            body: 'Lưu giữ trọn vẹn dữ liệu 7 đời trên nền tảng Gia Tộc Số.',
          ),
        ];

  List<AncestralHall> halls(String? clanId) => !_hasSample(clanId)
      ? []
      : const [
          AncestralHall(
            shortName: 'Nhà thờ chính (Châu Thành)',
            name: 'Nhà thờ tổ Tiền Giang',
            address:
                'Ấp Tân Phú, Xã Tân Hương, Huyện Châu Thành, Tỉnh Tiền Giang',
            photo: AppAssets.ancestralHouse,
            history:
                'Được xây dựng năm 1935 theo kiến trúc nhà ba gian truyền '
                'thống Nam Bộ và trùng tu gần nhất vào năm 2018.',
            caretaker: 'Ông Dương Quốc Hùng · Chi 1',
            caretakerPhoto: AppAssets.memberHung,
            rituals: [
              (name: 'Lễ Giỗ Tổ toàn tộc', date: '15/11 Âm lịch'),
              (name: 'Lễ Kỳ Yên đầu xuân', date: '15/01 Âm lịch'),
            ],
            rules: [
              'Ăn mặc trang nghiêm, giữ gìn vệ sinh và sự yên tĩnh.',
              'Liên hệ trước với người phụ trách nếu đi theo đoàn đông.',
            ],
          ),
          AncestralHall(
            shortName: 'Từ đường Chi 2 (Mỹ Tho)',
            name: 'Từ đường Chi 2 Mỹ Tho',
            address: 'TP. Mỹ Tho, Tỉnh Tiền Giang',
            photo: AppAssets.oldHouse,
            history: 'Nơi thờ tự của con cháu Chi 2 tại Mỹ Tho.',
            caretaker: 'Ông Dương Quốc Dũng · Chi 2',
          ),
        ];

  List<Grave> graves(String? clanId) => !_hasSample(clanId)
      ? []
      : const [
          Grave(
            memberId: 'minh',
            name: 'Dương Văn Minh',
            generation: 4,
            branch: 1,
            lifeSpan: '1920 – 1998',
            province: 'Tiền Giang',
            place: 'Khu vườn tổ Châu Thành, Tiền Giang',
            address:
                'Khu vườn tổ Dương Tộc, Xã Tân Hương, Châu Thành, Tiền Giang',
            photo: AppAssets.graveMinh,
            coordinates: '10.3600° N, 106.3600° E',
            plot: 'Lô A1 · Gần lối vào Nhà thờ tổ',
            buriedOn: 'Năm 1998',
            lastRepair: 'Tháng 03/2024',
            careNote:
                'Đá hoa cương xám khắc bia truyền thống; con cháu Chi 1 dọn '
                'dẹp định kỳ trước Thanh Minh và ngày giỗ.',
          ),
          Grave(
            memberId: 'hoa',
            name: 'Nguyễn Thị Hoa',
            generation: 4,
            branch: 1,
            lifeSpan: '1924 – 2005',
            province: 'Tiền Giang',
            place: 'Khu vườn tổ Châu Thành, Tiền Giang',
            address:
                'Khu vườn tổ Dương Tộc, Xã Tân Hương, Châu Thành, Tiền Giang',
            photo: AppAssets.graveHoa,
            coordinates: '10.3600° N, 106.3600° E',
            plot: 'Lô A2 · Gần lối vào Nhà thờ tổ',
          ),
        ];

  List<Tribute> tributes(String? clanId) => !_hasSample(clanId)
      ? []
      : [
          Tribute(
            memberId: 'minh',
            authorId: 'an',
            author: 'Dương Minh An',
            date: DateTime(2026, 12, 15),
            text:
                'Con cháu luôn nhớ lời dạy của Ông về lòng nhân ái và sự gắn '
                'kết trong gia đình.',
          ),
          Tribute(
            memberId: 'minh',
            authorId: 'lan',
            author: 'Dương Thị Lan',
            date: DateTime(2026, 12, 12),
            text:
                'Mỗi dịp giỗ tổ, cả nhà lại sum họp bên từ đường như lời Ông '
                'hằng mong mỏi.',
          ),
        ];
}

final heritageRepositoryProvider = Provider((ref) => HeritageRepository());
