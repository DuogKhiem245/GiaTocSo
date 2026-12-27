enum EventType { anniversary, birthday, gathering, holiday, other }

enum Attendance { going, maybe, declined }

/// Cách lặp lại hàng năm.
enum EventRepeat { lunarYearly, solarYearly, none }

/// Ai nhận được thông báo.
enum EventAudience { wholeClan, branch, admins }

/// Người liên quan tới sự kiện.
typedef EventPerson = ({String name, String? avatar});

/// Một sự kiện của gia tộc.
class FamilyEvent {
  const FamilyEvent({
    required this.id,
    required this.type,
    required this.title,
    required this.start,
    this.end,
    this.allDay = false,
    this.place = '',
    this.note = '',
    this.image,
    this.honoree,
    this.organizer,
    this.repeat = EventRepeat.lunarYearly,
    this.moveShortMonth = true,
    this.remindDays = 3,
    this.reminderOn = true,
    this.audience = EventAudience.wholeClan,
    this.attendance,
  });

  final String id;
  final EventType type;
  final String title;

  /// Ngày và giờ bắt đầu.
  final DateTime start;
  final DateTime? end;
  final bool allDay;
  final String place;
  final String note;
  final String? image;
  final EventPerson? honoree;
  final EventPerson? organizer;
  final EventRepeat repeat;

  /// Năm không có ngày âm này (ngày 30 của tháng thiếu) thì dời sang ngày
  /// cuối tháng. False là bỏ qua năm đó.
  final bool moveShortMonth;
  final int remindDays;
  final bool reminderOn;
  final EventAudience audience;

  /// Null là người dùng chưa trả lời.
  final Attendance? attendance;

  FamilyEvent copyWith({Attendance? attendance, bool? reminderOn}) =>
      FamilyEvent(
        id: id,
        type: type,
        title: title,
        start: start,
        end: end,
        allDay: allDay,
        place: place,
        note: note,
        image: image,
        honoree: honoree,
        organizer: organizer,
        repeat: repeat,
        moveShortMonth: moveShortMonth,
        remindDays: remindDays,
        reminderOn: reminderOn ?? this.reminderOn,
        audience: audience,
        attendance: attendance ?? this.attendance,
      );
}
