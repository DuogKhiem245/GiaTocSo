/// Một bộ sưu tập kỷ vật.
class Album {
  const Album({
    required this.id,
    required this.name,
    required this.cover,
    required this.createdAt,
    required this.creator,
    this.count = 0,
    this.period = '',
    this.description = '',
  });

  final String id;
  final String name;
  final String cover;
  final DateTime createdAt;
  final String creator;

  /// Số kỷ vật.
  final int count;

  /// Khoảng thời gian, ví dụ "1950–2026".
  final String period;
  final String description;

  Album addOne() => Album(
    id: id,
    name: name,
    cover: cover,
    createdAt: createdAt,
    creator: creator,
    count: count + 1,
    period: period,
    description: description,
  );
}
