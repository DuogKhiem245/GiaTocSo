import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';

import '../models/family_event.dart';

/// Dữ liệu sự kiện. Bản mẫu: ngày tính từ hôm nay để luôn có sự kiện sắp tới.
class EventRepository {
  // TODO: gọi API lấy sự kiện.
  List<FamilyEvent> events() {
    final now = DateTime.now();
    DateTime at(int days, int hour, [int minute = 0]) =>
        DateTime(now.year, now.month, now.day + days, hour, minute);
    return [
      FamilyEvent(
        id: 'gio-to',
        type: EventType.anniversary,
        title: 'Giỗ Cụ Tổ Dương Văn Minh',
        start: at(7, 8, 30),
        end: at(7, 12),
        place: 'Nhà thờ tổ Dương Tộc, Châu Thành, Tiền Giang',
        note:
            'Kính mời con cháu 4 chi có mặt lúc 08:30 sáng để làm lễ dâng '
            'hương. Gia đình chuẩn bị trang phục chỉnh tề, lịch sự.',
        image: AppAssets.ancestralHouse,
        honoree: (
          name: 'Cụ Dương Văn Minh (Đời 4)',
          avatar: AppAssets.memberMinh,
        ),
        organizer: (
          name: 'Ông Dương Quốc Hùng · Trưởng Chi 1',
          avatar: AppAssets.memberHung,
        ),
      ),
      FamilyEvent(
        id: 'hop-mat',
        type: EventType.gathering,
        title: 'Họp mặt tổng kết cuối năm Chi 1',
        start: at(11, 18),
        place: 'Nhà thờ Dương Tộc',
        repeat: EventRepeat.none,
        audience: EventAudience.branch,
        image: AppAssets.familyGathering,
        organizer: (
          name: 'Ông Dương Quốc Hùng · Trưởng Chi 1',
          avatar: AppAssets.memberHung,
        ),
      ),
      FamilyEvent(
        id: 'mung-tho',
        type: EventType.birthday,
        title: 'Mừng thọ Bác Dương Quốc Hùng',
        start: at(18, 10),
        place: 'TP. Mỹ Tho',
        repeat: EventRepeat.solarYearly,
        honoree: (name: 'Dương Quốc Hùng', avatar: AppAssets.memberHung),
      ),
    ];
  }
}

final eventRepositoryProvider = Provider((ref) => EventRepository());
