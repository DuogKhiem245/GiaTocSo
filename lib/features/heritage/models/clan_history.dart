/// Nguồn gốc và truyền thống của gia tộc.
class ClanHistory {
  const ClanHistory({
    required this.founder,
    required this.foundedYear,
    required this.origin,
    required this.precept,
  });

  /// Vị Thủy tổ.
  final String founder;
  final int foundedYear;

  /// Câu chuyện nguồn gốc.
  final String origin;

  /// Lời gia huấn.
  final String precept;
}

/// Một cột mốc lịch sử.
class Milestone {
  const Milestone({
    required this.year,
    this.label = '',
    required this.title,
    this.body = '',
  });

  final int year;

  /// Tên giai đoạn, ví dụ "Khởi lập".
  final String label;
  final String title;
  final String body;
}
