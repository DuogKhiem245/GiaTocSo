import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/features/event/models/family_event.dart';
import 'package:gia_toc_so/features/event/views/event_detail_view.dart';
import 'package:gia_toc_so/features/event/views/widgets/event_labels.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Ngày giỗ gần nhất, chạm để xem chi tiết.
class NextAnniversaryCard extends StatelessWidget {
  const NextAnniversaryCard({super.key, required this.event});

  final FamilyEvent event;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final text = context.textTheme;
    return AppPressable(
      onPressed: () => context.push(EventDetailView(eventId: event.id)),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.md,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.md,
              children: [
                AppIconBox(icon: event.type.icon),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.xs,
                    children: [
                      Text(event.title, style: text.labelLarge),
                      Text(
                        '${event.lunarText(l10n)} · ${event.start.dmy}',
                        style: text.bodySmall,
                      ),
                      AppBadge(label: event.daysLeftText(l10n), filled: true),
                    ],
                  ),
                ),
              ],
            ),
            Container(height: 1, color: colors.outline),
            Row(
              spacing: AppSpacing.sm,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 18,
                  color: colors.onSurfaceVariant,
                ),
                Expanded(child: Text(event.place, style: text.bodySmall)),
                Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
