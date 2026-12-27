enum HeirloomType { photo, video, document, story }

/// Một kỷ vật: ảnh, video, tài liệu hoặc câu chuyện.
class Heirloom {
  const Heirloom({
    required this.id,
    required this.albumId,
    required this.type,
    required this.title,
    required this.image,
    required this.author,
    required this.date,
    this.generation = 6,
    this.description = '',
    this.duration,
    this.fileInfo,
  });

  final String id;
  final String albumId;
  final HeirloomType type;
  final String title;
  final String image;
  final String author;
  final DateTime date;

  /// Đời của người trong kỷ vật.
  final int generation;
  final String description;

  /// Thời lượng video, ví dụ "03:45".
  final String? duration;

  /// Loại và cỡ tệp, ví dụ "PDF · 2.4 MB".
  final String? fileInfo;
}
