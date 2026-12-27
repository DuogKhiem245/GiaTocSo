import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/event/models/family_event.dart';
import 'package:gia_toc_so/features/event/views/event_detail_view.dart';
import 'package:gia_toc_so/features/event/views/widgets/event_labels.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Một sự kiện sắp diễn ra: ô ngày tháng, tên và địa điểm.
class HomeEventRow extends StatelessWidget {
  const HomeEventRow({super.key, required this.event});

  final FamilyEvent event;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final text = context.textTheme;
    return AppPressable(
      onPressed: () => context.push(EventDetailView(eventId: event.id)),
      child: AppCard(
        padding: AppSpacing.md,
        child: Row(
          spacing: AppSpacing.md,
          children: [
            Container(
              constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
              padding: const EdgeInsets.all(AppSpacing.xs),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: AppRadius.mdAll,
              ),
              child: Column(
                children: [
                  Text(
                    l10n.monthShort(event.start.month),
                    style: text.bodySmall,
                  ),
                  Text('${event.start.day}', style: text.titleMedium),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xs,
                children: [
                  Text(
                    event.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelLarge,
                  ),
                  Text(
                    [
                      event.lunarText(l10n),
                      if (event.place.isNotEmpty) event.place,
                    ].join(' · '),
                    style: text.bodySmall,
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 20, color: colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
