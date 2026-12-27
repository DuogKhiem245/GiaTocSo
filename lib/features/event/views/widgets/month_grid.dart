import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/core/utils/lunar_calendar.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';

import '../../models/family_event.dart';

/// Lưới lịch một tháng, tuần bắt đầu từ thứ Hai, kèm ngày âm.
class MonthGrid extends StatelessWidget {
  const MonthGrid({
    super.key,
    required this.month,
    required this.selected,
    required this.events,
    required this.showLunar,
    required this.onSelected,
  });

  final DateTime month;
  final DateTime selected;
  final List<FamilyEvent> events;
  final bool showLunar;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final offset = month.weekday - 1;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final weeks = ((offset + daysInMonth) / 7).ceil();
    return AppCard(
      padding: AppSpacing.sm,
      child: Column(
        spacing: AppSpacing.xs,
        children: [
          Row(
            children: [
              for (final day in context.l10n.weekdaysShort.split(','))
                Expanded(
                  child: Text(
                    day,
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall,
                  ),
                ),
            ],
          ),
          for (var week = 0; week < weeks; week++)
            Row(
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: _day(
                      DateTime(
                        month.year,
                        month.month,
                        week * 7 + i - offset + 1,
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _day(DateTime date) => _Day(
    date: date,
    showLunar: showLunar,
    selected: date.isSameDay(selected),
    inMonth: date.month == month.month,
    hasEvent: events.any((event) => event.start.isSameDay(date)),
    onPressed: () => onSelected(date),
  );
}

class _Day extends StatelessWidget {
  const _Day({
    required this.date,
    required this.showLunar,
    required this.selected,
    required this.inMonth,
    required this.hasEvent,
    required this.onPressed,
  });

  final DateTime date;
  final bool showLunar;
  final bool selected;

  /// False là ngày của tháng trước hoặc tháng sau.
  final bool inMonth;
  final bool hasEvent;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final text = context.textTheme;
    final isToday = date.isSameDay(DateTime.now());
    final lunar = LunarDate.from(date);
    final dayColor = selected ? colors.onPrimary : colors.onSurface;
    return AppPressable(
      onPressed: onPressed,
      child: Opacity(
        opacity: inMonth || selected ? 1 : 0.4,
        child: Container(
          margin: const EdgeInsets.all(1),
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          decoration: BoxDecoration(
            color: selected ? colors.primary : null,
            borderRadius: AppRadius.mdAll,
            border: Border.all(
              color: isToday ? AppColors.accent : const Color(0x00000000),
            ),
          ),
          child: Column(
            children: [
              Text(
                '${date.day}',
                style: text.labelLarge!.copyWith(color: dayColor),
              ),
              if (showLunar)
                Text(
                  // Mùng 1 ghi thêm tháng cho dễ theo dõi.
                  lunar.day == 1 ? lunar.text : '${lunar.day}',
                  maxLines: 1,
                  style: text.bodySmall!.copyWith(
                    color: selected ? colors.onPrimary : null,
                  ),
                ),
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: hasEvent ? AppColors.accent : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
