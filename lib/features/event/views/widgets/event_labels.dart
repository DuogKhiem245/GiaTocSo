import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/core/utils/lunar_calendar.dart';
import 'package:gia_toc_so/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/family_event.dart';

/// Tên và icon hiển thị của các lựa chọn trong sự kiện.
extension EventTypeLabel on EventType {
  String label(AppLocalizations l10n) => switch (this) {
    EventType.anniversary => l10n.eventAnniversary,
    EventType.birthday => l10n.eventBirthday,
    EventType.gathering => l10n.eventGathering,
    EventType.holiday => l10n.eventHoliday,
    EventType.other => l10n.eventOther,
  };

  IconData get icon => switch (this) {
    EventType.anniversary => Icons.local_florist_outlined,
    EventType.birthday => Icons.cake_outlined,
    EventType.gathering => Icons.groups_outlined,
    EventType.holiday => Icons.celebration_outlined,
    EventType.other => Icons.event_outlined,
  };
}

extension AttendanceLabel on Attendance {
  String label(AppLocalizations l10n) => switch (this) {
    Attendance.going => l10n.attendGoing,
    Attendance.maybe => l10n.attendMaybe,
    Attendance.declined => l10n.attendDeclined,
  };
}

extension EventRepeatLabel on EventRepeat {
  String label(AppLocalizations l10n) => switch (this) {
    EventRepeat.lunarYearly => l10n.repeatLunar,
    EventRepeat.solarYearly => l10n.repeatSolar,
    EventRepeat.none => l10n.repeatNone,
  };
}

extension EventAudienceLabel on EventAudience {
  String label(AppLocalizations l10n, int members) => switch (this) {
    EventAudience.wholeClan => l10n.audienceClan(members),
    EventAudience.branch => l10n.audienceBranch,
    EventAudience.admins => l10n.audienceAdmins,
  };
}

extension FamilyEventLabel on FamilyEvent {
  /// "16/11 Âm lịch"
  String lunarText(AppLocalizations l10n) =>
      l10n.lunarDate(LunarDate.from(start).text);

  /// "08:30 – 12:00", "18:00" hoặc "Cả ngày".
  String timeText(AppLocalizations l10n) {
    if (allDay) return l10n.allDay;
    return end == null ? start.hm : '${start.hm} – ${end!.hm}';
  }

  /// "Hôm nay", "Còn 7 ngày" hoặc "Đã diễn ra".
  String daysLeftText(AppLocalizations l10n) =>
      start.daysLeft < 0 ? l10n.eventPast : l10n.daysLeft(start.daysLeft);
}
