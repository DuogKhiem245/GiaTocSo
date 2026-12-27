enum NotificationKind { join, anniversary, birthday, member, tree, heirloom }

/// Một thông báo của gia tộc.
class ClanNotification {
  const ClanNotification({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.time,
    this.unread = false,
    this.accountId,
  });

  final String id;
  final NotificationKind kind;

  /// Phần in đậm ở đầu câu.
  final String title;
  final String body;
  final DateTime time;
  final bool unread;

  /// Tài khoản xin tham gia, chỉ có ở thông báo yêu cầu tham gia.
  final String? accountId;

  bool get isEvent =>
      kind == NotificationKind.anniversary || kind == NotificationKind.birthday;

  ClanNotification markRead() => ClanNotification(
    id: id,
    kind: kind,
    title: title,
    body: body,
    time: time,
    accountId: accountId,
  );
}
