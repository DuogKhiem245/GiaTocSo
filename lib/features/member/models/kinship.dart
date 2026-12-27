// Tính vai vế giữa hai thành viên theo liên kết cha mẹ trong gia phả.
// Cách xưng hô là tiếng Việt nên không dịch. Gọi theo lối miền Nam: chị của
// cha là "cô", anh chị em của mẹ là "cậu", "dì".

import 'member.dart';

/// Một người trên sơ đồ quan hệ và cách A gọi người đó, null là chính A.
typedef KinStep = ({Member member, String? term});

class Kinship {
  const Kinship({
    required this.term,
    required this.reverse,
    this.parent,
    this.parentTerm,
    this.ancestor,
    this.pathToA = const [],
    this.pathToB = const [],
  });

  /// A gọi B là gì.
  final String term;

  /// B gọi A là gì.
  final String reverse;

  /// Cha hoặc mẹ của A nằm trên đường nối tới B, và cách người đó gọi B.
  /// Null khi A là anh chị em, vợ chồng hoặc bề trên của B.
  final Member? parent;
  final String? parentTerm;

  /// Tổ tiên chung gần nhất, null với vợ chồng.
  final KinStep? ancestor;

  /// Từ dưới tổ tiên chung xuống tới A, và xuống tới B.
  final List<KinStep> pathToA;
  final List<KinStep> pathToB;
}

/// Trả về null khi chưa đủ dữ liệu.
Kinship? findKinship(List<Member> members, Member a, Member b) {
  if (a.spouseId == b.id) {
    return Kinship(
      term: _pick(b, 'Chồng', 'Vợ'),
      reverse: _pick(a, 'Chồng', 'Vợ'),
      pathToA: [(member: a, term: null)],
      pathToB: [(member: b, term: _pick(b, 'Chồng', 'Vợ'))],
    );
  }
  final aLines = _lines(members, a);
  final bLines = _lines(members, b);
  List<Member>? up;
  List<Member>? down;
  for (final line in aLines) {
    final other = bLines
        .where((item) => item.last.id == line.last.id)
        .firstOrNull;
    if (other == null) continue;
    if (up == null || line.length + other.length < up.length + down!.length) {
      up = line;
      down = other;
    }
  }
  if (up == null || down == null) return null;

  KinStep stepA(int i) => (
    member: up![i],
    term: i == 0 ? null : _term(up.sublist(0, i + 1), [up[i]]),
  );
  return Kinship(
    term: _term(up, down),
    reverse: _term(down, up),
    parent: up.length > 2 ? up[1] : null,
    parentTerm: up.length > 2 ? _term(up.sublist(1), down) : null,
    ancestor: stepA(up.length - 1),
    pathToA: [for (var i = up.length - 2; i >= 0; i--) stepA(i)],
    pathToB: [
      for (var i = down.length - 2; i >= 0; i--)
        (member: down[i], term: _term(up, down.sublist(i))),
    ],
  );
}

/// Mọi đường đi từ [member] lên từng tổ tiên, gần trước xa sau, bên cha trước.
/// Đường đầu tiên chỉ gồm chính [member].
List<List<Member>> _lines(List<Member> members, Member member) {
  final lines = [
    [member],
  ];
  for (var i = 0; i < lines.length; i++) {
    for (final id in [lines[i].last.fatherId, lines[i].last.motherId]) {
      final parent = members.byId(id);
      if (parent != null) lines.add([...lines[i], parent]);
    }
  }
  return lines;
}

/// A gọi B là gì. [up] đi từ A lên tổ tiên chung, [down] đi từ B lên.
String _term(List<Member> up, List<Member> down) {
  final b = down.first;
  final aSteps = up.length - 1;
  final bSteps = down.length - 1;

  // B là tổ tiên của A.
  if (bSteps == 0) {
    return switch (aSteps) {
      1 => _pick(b, 'Cha', 'Mẹ'),
      2 => '${_pick(b, 'Ông', 'Bà')} ${_side(up[1])}',
      3 => _pick(b, 'Ông cố', 'Bà cố'),
      _ => 'Tổ tiên',
    };
  }
  // B là con cháu của A.
  if (aSteps == 0) {
    return switch (bSteps) {
      1 => 'Con',
      2 => 'Cháu ${_side(down[1])}',
      3 => 'Chắt',
      _ => 'Hậu duệ',
    };
  }

  final suffix = aSteps + bSteps <= 3 ? 'ruột' : 'họ';
  if (aSteps < bSteps) return 'Cháu $suffix';

  // Vai trên dưới tính theo hai người con của tổ tiên chung.
  final older = _isOlder(down[bSteps - 1], up[aSteps - 1]);
  if (aSteps == bSteps) {
    return switch (older) {
      true => '${_pick(b, 'Anh', 'Chị')} $suffix',
      false => 'Em $suffix',
      null => 'Anh chị em $suffix',
    };
  }
  if (aSteps == bSteps + 1) {
    if (up[1].gender == Gender.female) {
      return '${_pick(b, 'Cậu', 'Dì')} $suffix';
    }
    final uncle = switch (older) {
      true => 'Bác',
      false => 'Chú',
      null => 'Chú/Bác',
    };
    return '${_pick(b, uncle, 'Cô')} $suffix';
  }
  if (aSteps == bSteps + 2) return '${_pick(b, 'Ông', 'Bà')} họ';
  return 'Cụ họ';
}

String _pick(Member member, String male, String female) =>
    member.gender == Gender.female ? female : male;

String _side(Member parent) => _pick(parent, 'nội', 'ngoại');

/// Null khi không rõ ai lớn hơn.
bool? _isOlder(Member a, Member b) {
  if (a.birthDate != null && b.birthDate != null) {
    return a.birthDate!.isBefore(b.birthDate!);
  }
  final (yearA, yearB) = (a.birthYear, b.birthYear);
  if (yearA == null || yearB == null || yearA == yearB) return null;
  return yearA < yearB;
}
