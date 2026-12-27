enum Gender { male, female, other }

/// Ai xem được thông tin của thành viên.
enum MemberVisibility { wholeClan, relatives }

/// Một thành viên trong gia phả.
class Member {
  const Member({
    required this.id,
    required this.name,
    required this.generation,
    this.branch = 1,
    this.nickname = '',
    this.gender = Gender.male,
    this.birthDate,
    this.birthYearOnly,
    this.deceased = false,
    this.deathYear,
    this.homePlace = '',
    this.residence = '',
    this.occupation = '',
    this.bio = '',
    this.photo,
    this.fatherId,
    this.motherId,
    this.spouseId,
    this.visibility = MemberVisibility.wholeClan,
    this.updatedAt,
    this.updatedBy = '',
  });

  final String id;
  final String name;

  /// Đời thứ mấy.
  final int generation;

  /// Chi thứ mấy.
  final int branch;
  final String nickname;
  final Gender gender;

  /// Ngày sinh dương lịch.
  final DateTime? birthDate;

  /// Năm sinh, khi không rõ ngày tháng.
  final int? birthYearOnly;
  final bool deceased;
  final int? deathYear;
  final String homePlace;
  final String residence;
  final String occupation;
  final String bio;
  final String? photo;
  final String? fatherId;
  final String? motherId;
  final String? spouseId;
  final MemberVisibility visibility;
  final DateTime? updatedAt;
  final String updatedBy;

  int? get birthYear => birthDate?.year ?? birthYearOnly;

  /// Đổi các liên kết cha, mẹ, vợ/chồng.
  Member withLinks({
    required String? fatherId,
    required String? motherId,
    required String? spouseId,
  }) => Member(
    id: id,
    name: name,
    generation: generation,
    branch: branch,
    nickname: nickname,
    gender: gender,
    birthDate: birthDate,
    birthYearOnly: birthYearOnly,
    deceased: deceased,
    deathYear: deathYear,
    homePlace: homePlace,
    residence: residence,
    occupation: occupation,
    bio: bio,
    photo: photo,
    fatherId: fatherId,
    motherId: motherId,
    spouseId: spouseId,
    visibility: visibility,
    updatedAt: updatedAt,
    updatedBy: updatedBy,
  );
}

/// Tìm người thân trong danh sách thành viên.
extension MemberListExtensions on List<Member> {
  Member? byId(String? id) => where((member) => member.id == id).firstOrNull;

  /// Các con, lớn trước nhỏ sau.
  List<Member> childrenOf(Member parent) => [
    for (final member in this)
      if (member.fatherId == parent.id || member.motherId == parent.id) member,
  ]..sort(_byAge);

  /// Anh chị em cùng cha hoặc cùng mẹ.
  List<Member> siblingsOf(Member member) => [
    for (final other in this)
      if (other.id != member.id &&
          ((member.fatherId != null && other.fatherId == member.fatherId) ||
              (member.motherId != null && other.motherId == member.motherId)))
        other,
  ]..sort(_byAge);

  /// Mọi con cháu, không gồm chính [member].
  List<Member> descendantsOf(Member member) => [
    for (final child in childrenOf(member)) ...[child, ...descendantsOf(child)],
  ];

  static int _byAge(Member a, Member b) {
    final years = (a.birthYear ?? 9999).compareTo(b.birthYear ?? 9999);
    return years != 0 ? years : a.name.compareTo(b.name);
  }
}
