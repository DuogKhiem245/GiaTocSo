/// Một gia tộc.
class Clan {
  const Clan({
    required this.id,
    required this.name,
    required this.hometown,
    this.memberCount = 1,
    this.generations = 1,
    this.branches = 1,
    this.isAdmin = false,
    this.code = '',
  });

  final String id;
  final String name;
  final String hometown;
  final int memberCount;
  final int generations;

  /// Số chi họ.
  final int branches;

  /// Người dùng là quản trị viên của gia tộc này.
  final bool isAdmin;

  /// Mã gia tộc, ví dụ "DT-1842-TG".
  final String code;

  Clan copyWith({String? name, String? hometown, bool? isAdmin}) => Clan(
    id: id,
    name: name ?? this.name,
    hometown: hometown ?? this.hometown,
    memberCount: memberCount,
    generations: generations,
    branches: branches,
    isAdmin: isAdmin ?? this.isAdmin,
    code: code,
  );
}
