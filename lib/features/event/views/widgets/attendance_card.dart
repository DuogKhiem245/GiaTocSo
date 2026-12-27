import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';

import '../../models/family_event.dart';
import 'event_labels.dart';

/// Trả lời tham dự và bật/tắt nhắc nhở.
class AttendanceCard extends StatelessWidget {
  const AttendanceCard({
    super.key,
    required this.event,
    required this.onChanged,
  });

  final FamilyEvent event;
  final ValueChanged<FamilyEvent> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(l10n.attendanceTitle, style: text.titleMedium),
          AppChoices(
            values: Attendance.values,
            labelOf: (value) => value.label(l10n),
            selected: event.attendance,
            layout: ChoiceLayout.equal,
            onSelected: (value) => onChanged(event.copyWith(attendance: value)),
          ),
          Container(height: 1, color: context.colorScheme.outline),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.remindBefore(event.remindDays),
                  style: text.bodyMedium,
                ),
              ),
              AdaptiveSwitch(
                value: event.reminderOn,
                activeColor: context.colorScheme.primary,
                onChanged: (on) => onChanged(event.copyWith(reminderOn: on)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
