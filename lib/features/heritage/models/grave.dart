/// Mộ phần của một người đã khuất.
class Grave {
  const Grave({
    required this.memberId,
    required this.name,
    required this.generation,
    required this.branch,
    required this.lifeSpan,
    required this.province,
    required this.place,
    required this.address,
    required this.photo,
    this.coordinates = '',
    this.plot = '',
    this.buriedOn = '',
    this.lastRepair = '',
    this.careNote = '',
  });

  /// Hồ sơ của người này trong gia phả.
  final String memberId;
  final String name;
  final int generation;
  final int branch;

  /// "1920 – 1998"
  final String lifeSpan;
  final String province;

  /// Tên khu mộ, dùng trong danh sách.
  final String place;
  final String address;
  final String photo;
  final String coordinates;

  /// Lô và cách tìm.
  final String plot;
  final String buriedOn;
  final String lastRepair;
  final String careNote;
}
