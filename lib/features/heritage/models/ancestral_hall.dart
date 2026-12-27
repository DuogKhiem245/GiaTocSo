/// Nhà thờ tổ hoặc từ đường của một chi.
class AncestralHall {
  const AncestralHall({
    required this.shortName,
    required this.name,
    required this.address,
    required this.photo,
    required this.history,
    required this.caretaker,
    this.caretakerPhoto,
    this.rituals = const [],
    this.rules = const [],
  });

  /// Tên ngắn để chọn giữa các nhà thờ.
  final String shortName;
  final String name;
  final String address;
  final String photo;
  final String history;
  final String caretaker;
  final String? caretakerPhoto;
  final List<({String name, String date})> rituals;

  /// Lưu ý khi đến thăm.
  final List<String> rules;
}
