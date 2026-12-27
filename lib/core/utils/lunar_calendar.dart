// Đổi dương lịch sang âm lịch Việt Nam (múi giờ +7), theo thuật toán của
// Hồ Ngọc Đức. Dùng: LunarDate.from(date).text → "16/11".

import 'dart:math';

class LunarDate {
  const LunarDate(this.day, this.month, {this.leap = false});

  final int day;
  final int month;

  /// Tháng nhuận.
  final bool leap;

  /// "16/11", tháng nhuận có thêm dấu +: "16/6+".
  String get text => '$day/$month${leap ? '+' : ''}';

  factory LunarDate.from(DateTime date) {
    final dayNumber = _julianDay(date.day, date.month, date.year);
    final k = (dayNumber - 2415021.076998695) ~/ _synodicMonth;
    var monthStart = _newMoonDay(k + 1);
    if (monthStart > dayNumber) monthStart = _newMoonDay(k);

    // a11, b11: ngày đầu tháng 11 âm trước và sau ngày cần đổi.
    var a11 = _lunarMonth11(date.year);
    var b11 = a11;
    if (a11 >= monthStart) {
      a11 = _lunarMonth11(date.year - 1);
    } else {
      b11 = _lunarMonth11(date.year + 1);
    }

    final diff = (monthStart - a11) ~/ 29;
    var month = diff + 11;
    var leap = false;
    if (b11 - a11 > 365) {
      final leapDiff = _leapMonthOffset(a11);
      if (diff >= leapDiff) {
        month = diff + 10;
        leap = diff == leapDiff;
      }
    }
    if (month > 12) month -= 12;
    return LunarDate(dayNumber - monthStart + 1, month, leap: leap);
  }

  /// Đổi ngày âm sang dương (tháng thường, không tính tháng nhuận), trả về
  /// null nếu năm đó không có ngày này.
  static DateTime? toSolar(int day, int month, int year) {
    var newYearFound = false;
    // Tết rơi vào cuối tháng 1 đến cuối tháng 2, năm âm dài nhất 385 ngày.
    for (var i = 0; i < 420; i++) {
      final date = DateTime(year, 1, 20 + i);
      final lunar = LunarDate.from(date);
      final isNewYear = lunar.day == 1 && lunar.month == 1;
      if (isNewYear && newYearFound) return null;
      newYearFound = newYearFound || isNewYear;
      if (newYearFound &&
          lunar.day == day &&
          lunar.month == month &&
          !lunar.leap) {
        return date;
      }
    }
    return null;
  }

  static const double _timeZone = 7;
  static const double _synodicMonth = 29.530588853;

  static int _julianDay(int dd, int mm, int yy) {
    final a = (14 - mm) ~/ 12;
    final y = yy + 4800 - a;
    final m = mm + 12 * a - 3;
    final days = dd + (153 * m + 2) ~/ 5 + 365 * y + y ~/ 4;
    final jd = days - y ~/ 100 + y ~/ 400 - 32045;
    return jd < 2299161 ? days - 32083 : jd;
  }

  /// Thời điểm trăng mới thứ [k] tính từ 1/1/1900.
  static double _newMoon(int k) {
    final t = k / 1236.85;
    final t2 = t * t;
    final t3 = t2 * t;
    const dr = pi / 180;
    var jd =
        2415020.75933 +
        _synodicMonth * k +
        0.0001178 * t2 -
        0.000000155 * t3 +
        0.00033 * sin((166.56 + 132.87 * t - 0.009173 * t2) * dr);
    final m = 359.2242 + 29.10535608 * k - 0.0000333 * t2 - 0.00000347 * t3;
    final mpr = 306.0253 + 385.81691806 * k + 0.0107306 * t2 + 0.00001236 * t3;
    final f = 21.2964 + 390.67050646 * k - 0.0016528 * t2 - 0.00000239 * t3;
    jd +=
        (0.1734 - 0.000393 * t) * sin(m * dr) +
        0.0021 * sin(2 * dr * m) -
        0.4068 * sin(mpr * dr) +
        0.0161 * sin(dr * 2 * mpr) -
        0.0004 * sin(dr * 3 * mpr) +
        0.0104 * sin(dr * 2 * f) -
        0.0051 * sin(dr * (m + mpr)) -
        0.0074 * sin(dr * (m - mpr)) +
        0.0004 * sin(dr * (2 * f + m)) -
        0.0004 * sin(dr * (2 * f - m)) -
        0.0006 * sin(dr * (2 * f + mpr)) +
        0.0010 * sin(dr * (2 * f - mpr)) +
        0.0005 * sin(dr * (2 * mpr + m));
    final deltaT = t < -11
        ? 0.001 +
              0.000839 * t +
              0.0002261 * t2 -
              0.00000845 * t3 -
              0.000000081 * t * t3
        : -0.000278 + 0.000265 * t + 0.000262 * t2;
    return jd - deltaT;
  }

  static int _newMoonDay(int k) => (_newMoon(k) + 0.5 + _timeZone / 24).floor();

  /// Cung hoàng đạo (0–11) của mặt trời lúc bắt đầu ngày [dayNumber].
  static int _sunSector(int dayNumber) {
    final t = (dayNumber - 0.5 - _timeZone / 24 - 2451545.0) / 36525;
    final t2 = t * t;
    const dr = pi / 180;
    final m =
        357.52910 + 35999.05030 * t - 0.0001559 * t2 - 0.00000048 * t * t2;
    final l0 = 280.46645 + 36000.76983 * t + 0.0003032 * t2;
    final dl =
        (1.914600 - 0.004817 * t - 0.000014 * t2) * sin(dr * m) +
        (0.019993 - 0.000101 * t) * sin(dr * 2 * m) +
        0.000290 * sin(dr * 3 * m);
    return ((l0 + dl) * dr % (2 * pi) / pi * 6).floor();
  }

  /// Ngày đầu tháng 11 âm của năm [yy].
  static int _lunarMonth11(int yy) {
    final k = (_julianDay(31, 12, yy) - 2415021) ~/ _synodicMonth;
    final day = _newMoonDay(k);
    return _sunSector(day) >= 9 ? _newMoonDay(k - 1) : day;
  }

  /// Tháng nhuận là tháng thứ mấy sau tháng 11 âm.
  static int _leapMonthOffset(int a11) {
    final k = ((a11 - 2415021.076998695) / _synodicMonth + 0.5).floor();
    var i = 1;
    var last = 0;
    var arc = _sunSector(_newMoonDay(k + i));
    do {
      last = arc;
      i++;
      arc = _sunSector(_newMoonDay(k + i));
    } while (arc != last && i < 14);
    return i - 1;
  }
}
