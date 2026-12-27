// Screen 29 – Thông báo.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_empty_state.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/clan_notification.dart';
import '../viewmodels/notifications_view_model.dart';
import 'widgets/notification_card.dart';

enum _Filter { all, unread, events, clan }

class NotificationsView extends ConsumerStatefulWidget {
  const NotificationsView({super.key});

  @override
  ConsumerState<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends ConsumerState<NotificationsView> {
  _Filter _filter = _Filter.all;

  bool _matches(ClanNotification item) => switch (_filter) {
    _Filter.all => true,
    _Filter.unread => item.unread,
    _Filter.events => item.isEvent,
    _Filter.clan => !item.isEvent,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final unread = ref.watch(unreadCountProvider);
    final found = ref
        .watch(notificationsViewModelProvider)
        .where(_matches)
        .toList();
    // Hôm nay, hôm qua, trước đó.
    final groups = [
      (l10n.today, found.where((item) => item.time.daysLeft >= 0)),
      (l10n.yesterday, found.where((item) => item.time.daysLeft == -1)),
      (l10n.earlier, found.where((item) => item.time.daysLeft < -1)),
    ];
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AppBackHeader(
            title: l10n.notifications,
            actions: [
              if (unread > 0)
                AppIconButton(
                  icon: Icons.done_all,
                  label: l10n.markAllRead,
                  onPressed: ref
                      .read(notificationsViewModelProvider.notifier)
                      .markAllRead,
                ),
            ],
          ),
          AppChoices(
            values: _Filter.values,
            labelOf: (filter) => switch (filter) {
              _Filter.all => l10n.all,
              _Filter.unread => l10n.unreadCount(unread),
              _Filter.events => l10n.filterEvents,
              _Filter.clan => l10n.filterClan,
            },
            selected: _filter,
            onSelected: (filter) => setState(() => _filter = filter),
          ),
          if (found.isEmpty)
            AppEmptyState(
              icon: Icons.notifications_off_outlined,
              title: l10n.noNotificationsTitle,
              body: l10n.noNotificationsBody,
              action: _filter == _Filter.all ? null : l10n.viewAllNotifications,
              onAction: () => setState(() => _filter = _Filter.all),
            ),
          for (final (title, items) in groups)
            if (items.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Text(title, style: context.textTheme.titleMedium),
              ),
              for (final item in items)
                NotificationCard(key: ValueKey(item.id), notification: item),
            ],
          AppGap.vSm,
        ],
      ),
    );
  }
}
