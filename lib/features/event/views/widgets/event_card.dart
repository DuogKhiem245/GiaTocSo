import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';

import '../../models/family_event.dart';
import '../event_detail_view.dart';
import 'event_labels.dart';

/// Thẻ một sự kiện trong trang Lịch, chạm để xem chi tiết.
class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event});

  final FamilyEvent event;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppPressable(
      onPressed: () => context.push(EventDetailView(eventId: event.id)),
      child: AppCard(
        child: Row(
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
                    '${event.start.dmy} · ${event.lunarText(l10n)}',
                    style: text.bodySmall,
                  ),
                  AppBadge(label: event.daysLeftText(l10n), filled: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
