// Screen 19 – Chi tiết sự kiện.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../viewmodels/events_view_model.dart';
import 'create_event_view.dart';
import 'widgets/attendance_card.dart';
import 'widgets/event_info_card.dart';
import 'widgets/event_people_card.dart';

class EventDetailView extends ConsumerWidget {
  const EventDetailView({super.key, required this.eventId});

  final String eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final event = ref
        .watch(eventsViewModelProvider)
        .firstWhere((event) => event.id == eventId);
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(
            title: l10n.eventDetail,
            actions: [
              AppIconButton(
                icon: Icons.edit_outlined,
                label: l10n.edit,
                onPressed: () => context.push(CreateEventView(event: event)),
              ),
              AppIconButton(
                icon: Icons.share_outlined,
                label: l10n.share,
                onPressed: () => showComingSoon(context),
              ),
            ],
          ),
          EventInfoCard(event: event),
          if (event.honoree != null || event.organizer != null)
            EventPeopleCard(event: event),
          if (event.note.isNotEmpty)
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.sm,
                children: [
                  Text(l10n.eventNotes, style: text.titleMedium),
                  Text(event.note, style: text.bodyMedium),
                ],
              ),
            ),
          AttendanceCard(
            event: event,
            onChanged: ref.read(eventsViewModelProvider.notifier).save,
          ),
          AppButton(
            label: l10n.addToDeviceCalendar,
            icon: Icons.edit_calendar_outlined,
            onPressed: () => showComingSoon(context),
          ),
          AppGap.vSm,
        ],
      ),
    );
  }
}
