import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/family_event.dart';
import 'event_labels.dart';

/// Ảnh, tên, ngày giờ và địa điểm của sự kiện.
class EventInfoCard extends StatelessWidget {
  const EventInfoCard({super.key, required this.event});

  final FamilyEvent event;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final weekday = DateFormat.EEEE(l10n.localeName).format(event.start);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          if (event.image != null)
            ClipRRect(
              borderRadius: AppRadius.mdAll,
              child: Image.asset(event.image!, height: 160, fit: BoxFit.cover),
            ),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              AppBadge(label: event.type.label(l10n)),
              AppBadge(label: event.daysLeftText(l10n), filled: true),
            ],
          ),
          Text(event.title, style: text.headlineLarge),
          Container(height: 1, color: context.colorScheme.outline),
          _Row(
            icon: Icons.calendar_today_outlined,
            title: '$weekday, ${event.start.dmy}',
            subtitle: '${event.lunarText(l10n)} · ${event.timeText(l10n)}',
          ),
          if (event.place.isNotEmpty)
            _Row(
              icon: Icons.location_on_outlined,
              title: l10n.place,
              subtitle: event.place,
              trailing: AppSmallButton(
                label: l10n.map,
                onPressed: () => showComingSoon(context),
              ),
            ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.md,
    children: [
      AppIconBox(icon: icon, size: 40),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: context.textTheme.labelLarge),
            Text(subtitle, style: context.textTheme.bodySmall),
          ],
        ),
      ),
      ?trailing,
    ],
  );
}
