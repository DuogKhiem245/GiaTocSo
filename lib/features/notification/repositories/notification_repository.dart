import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/clan_notification.dart';

/// Dữ liệu thông báo. Bản mẫu: chỉ gia tộc mẫu "duong" có sẵn, thời gian tính
/// từ lúc mở app.
class NotificationRepository {
  // TODO: gọi API lấy thông báo.
  List<ClanNotification> notifications(String? clanId) {
    if (clanId != 'duong') return [];
    final now = DateTime.now();
    DateTime yesterday(int hour, int minute) =>
        DateTime(now.year, now.month, now.day - 1, hour, minute);
    return [
      ClanNotification(
        id: 'xin-vao',
        kind: NotificationKind.join,
        title: 'Dương Quang Hải',
        body: 'đã gửi yêu cầu tham gia gia tộc Dương Tộc.',
        time: now.subtract(const Duration(minutes: 15)),
        unread: true,
        accountId: 'hai',
      ),
      ClanNotification(
        id: 'ngay-gio',
        kind: NotificationKind.anniversary,
        title: 'Ngày giỗ sắp tới:',
        body: 'Lễ giỗ Cụ Tổ Dương Văn Minh sẽ diễn ra sau 7 ngày nữa.',
        time: now.subtract(const Duration(hours: 2)),
        unread: true,
      ),
      ClanNotification(
        id: 'sinh-nhat',
        kind: NotificationKind.birthday,
        title: 'Sinh nhật hôm nay:',
        body: 'Chúc mừng sinh nhật của Dương Thị Lan Anh (Chi 2).',
        time: now.subtract(const Duration(hours: 3)),
      ),
      ClanNotification(
        id: 'thanh-vien',
        kind: NotificationKind.member,
        title: 'Thành viên mới:',
        body: 'Dương Quốc Huy đã hoàn tất liên kết hồ sơ Đời thứ 6.',
        time: yesterday(19, 40),
        unread: true,
      ),
      ClanNotification(
        id: 'gia-pha',
        kind: NotificationKind.tree,
        title: 'Cập nhật gia phả:',
        body: 'Dương Minh An đã bổ sung tiểu sử cho Cụ Dương Văn Minh.',
        time: yesterday(14, 15),
      ),
      ClanNotification(
        id: 'ky-vat',
        kind: NotificationKind.heirloom,
        title: 'Kỷ vật mới:',
        body: 'Dương Thị Lan đã thêm 4 hình ảnh vào album “Họp mặt gia đình”.',
        time: DateTime(now.year, now.month, now.day - 5, 9, 20),
      ),
    ];
  }
}

final notificationRepositoryProvider = Provider(
  (ref) => NotificationRepository(),
);
