enum ClanRole { leader, admin, member }

/// Tài khoản tham gia một gia tộc.
class ClanAccount {
  const ClanAccount({
    required this.id,
    required this.name,
    this.photo,
    this.role = ClanRole.member,
    this.memberId,
    this.isYou = false,
    this.pending = false,
    this.message = '',
  });

  final String id;
  final String name;
  final String? photo;
  final ClanRole role;

  /// Hồ sơ gia phả đã liên kết, null nếu chưa.
  final String? memberId;
  final bool isYou;

  /// Đang chờ phê duyệt vào gia tộc.
  final bool pending;

  /// Lời nhắn khi xin tham gia.
  final String message;

  ClanAccount copyWith({
    String? name,
    ClanRole? role,
    String? memberId,
    bool? pending,
  }) => ClanAccount(
    id: id,
    name: name ?? this.name,
    photo: photo,
    role: role ?? this.role,
    memberId: memberId ?? this.memberId,
    isYou: isYou,
    pending: pending ?? this.pending,
    message: message,
  );
}
