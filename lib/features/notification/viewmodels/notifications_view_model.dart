import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';

import '../models/clan_notification.dart';
import '../repositories/notification_repository.dart';

/// Thông báo của gia tộc đang sử dụng, mới nhất ở trên.
class NotificationsViewModel extends Notifier<List<ClanNotification>> {
  @override
  List<ClanNotification> build() => ref
      .read(notificationRepositoryProvider)
      .notifications(
        ref.watch(clansViewModelProvider.select((state) => state.activeId)),
      );

  void markRead(String id) => state = [
    for (final item in state) item.id == id ? item.markRead() : item,
  ];

  void markAllRead() => state = [for (final item in state) item.markRead()];
}

final notificationsViewModelProvider =
    NotifierProvider<NotificationsViewModel, List<ClanNotification>>(
      NotificationsViewModel.new,
    );

/// Số thông báo chưa đọc.
final unreadCountProvider = Provider(
  (ref) => ref
      .watch(notificationsViewModelProvider)
      .where((item) => item.unread)
      .length,
);
