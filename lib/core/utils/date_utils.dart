// Tiện ích ngày tháng: định dạng, so sánh ngày, đếm số ngày còn lại.

extension DateTimeExtensions on DateTime {
  static String _two(int value) => value.toString().padLeft(2, '0');

  /// 24/12/2026
  String get dmy => '${_two(day)}/${_two(month)}/$year';

  /// 08:30
  String get hm => '${_two(hour)}:${_two(minute)}';

  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  /// Số ngày từ hôm nay, âm nếu đã qua.
  int get daysLeft {
    final now = DateTime.now();
    return DateTime.utc(
      year,
      month,
      day,
    ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
  }
}
