import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/family_event.dart';

/// Người được tưởng nhớ (hoặc liên quan) và người tổ chức.
class EventPeopleCard extends StatelessWidget {
  const EventPeopleCard({super.key, required this.event});

  final FamilyEvent event;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      child: Column(
        spacing: AppSpacing.md,
        children: [
          if (event.honoree != null)
            _person(
              context,
              event.type == EventType.anniversary
                  ? l10n.eventHonoree
                  : l10n.relatedMember,
              event.honoree!,
            ),
          if (event.organizer != null)
            _person(context, l10n.eventOrganizer, event.organizer!),
        ],
      ),
    );
  }

  Widget _person(BuildContext context, String role, EventPerson person) => Row(
    spacing: AppSpacing.md,
    children: [
      if (person.avatar == null)
        const AppIconBox(icon: Icons.person_outline)
      else
        AvatarWidget(
          asset: person.avatar!,
          size: 44,
          borderRadius: AppRadius.fullAll,
        ),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(role, style: context.textTheme.bodySmall),
            Text(person.name, style: context.textTheme.labelLarge),
          ],
        ),
      ),
    ],
  );
}
