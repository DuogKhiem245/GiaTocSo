/// Lời tưởng nhớ gửi tới một người đã khuất.
class Tribute {
  const Tribute({
    required this.memberId,
    required this.authorId,
    required this.author,
    required this.date,
    required this.text,
  });

  /// Người được tưởng nhớ.
  final String memberId;

  /// Người viết, null nếu chưa liên kết hồ sơ gia phả.
  final String? authorId;
  final String author;
  final DateTime date;
  final String text;
}
