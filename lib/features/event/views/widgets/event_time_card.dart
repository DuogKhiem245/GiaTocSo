import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/core/utils/lunar_calendar.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_picker_field.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/family_event.dart';
import 'event_labels.dart';

/// Phần thời gian của sự kiện: ngày âm/dương, giờ, lặp lại.
class EventTimeCard extends StatefulWidget {
  const EventTimeCard({
    super.key,
    required this.start,
    required this.allDay,
    required this.repeat,
    required this.moveShortMonth,
    required this.onStart,
    required this.onAllDay,
    required this.onRepeat,
    required this.onMoveShortMonth,
  });

  final DateTime start;
  final bool allDay;
  final EventRepeat repeat;
  final bool moveShortMonth;
  final ValueChanged<DateTime> onStart;
  final ValueChanged<bool> onAllDay;
  final ValueChanged<EventRepeat> onRepeat;
  final ValueChanged<bool> onMoveShortMonth;

  @override
  State<EventTimeCard> createState() => _EventTimeCardState();
}

class _EventTimeCardState extends State<EventTimeCard> {
  /// Ô ngày hiện theo âm lịch hay dương lịch.
  bool _lunar = true;

  Future<void> _pick(String title, CupertinoDatePickerMode mode) async {
    final picked = await showDateSheet(
      context,
      title: title,
      initial: widget.start,
      mode: mode,
    );
    if (picked != null) widget.onStart(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Text(l10n.timeAndLunar, style: text.titleMedium),
          CupertinoSlidingSegmentedControl<bool>(
            groupValue: _lunar,
            thumbColor: context.colorScheme.primaryContainer,
            onValueChanged: (value) => setState(() => _lunar = value!),
            children: {
              true: Text(l10n.lunarCalendar, style: text.labelMedium),
              false: Text(l10n.solarCalendar, style: text.labelMedium),
            },
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: AppPickerField(
                  label: l10n.date,
                  value: _lunar
                      ? l10n.lunarShort(LunarDate.from(widget.start).text)
                      : widget.start.dmy,
                  icon: Icons.calendar_today_outlined,
                  onPressed: () =>
                      _pick(l10n.pickSolarDate, CupertinoDatePickerMode.date),
                ),
              ),
              if (!widget.allDay)
                Expanded(
                  child: AppPickerField(
                    label: l10n.startTime,
                    value: widget.start.hm,
                    icon: Icons.schedule,
                    onPressed: () =>
                        _pick(l10n.startTime, CupertinoDatePickerMode.time),
                  ),
                ),
            ],
          ),
          Row(
            children: [
              Expanded(child: Text(l10n.allDayEvent, style: text.bodyMedium)),
              AdaptiveSwitch(
                value: widget.allDay,
                activeColor: context.colorScheme.primary,
                onChanged: widget.onAllDay,
              ),
            ],
          ),
          AppSelectField(
            label: l10n.repeatYearly,
            value: widget.repeat,
            options: EventRepeat.values,
            labelOf: (value) => value.label(l10n),
            onChanged: widget.onRepeat,
          ),
          if (widget.repeat == EventRepeat.lunarYearly)
            AppSelectField(
              label: l10n.shortMonth,
              value: widget.moveShortMonth,
              options: const [true, false],
              labelOf: (move) =>
                  move ? l10n.shortMonthMove : l10n.shortMonthSkip,
              onChanged: widget.onMoveShortMonth,
            ),
        ],
      ),
    );
  }
}
