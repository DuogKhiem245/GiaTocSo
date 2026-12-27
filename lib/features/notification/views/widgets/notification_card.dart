import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/clan_admin/viewmodels/accounts_view_model.dart';
import 'package:gia_toc_so/features/clan_admin/views/widgets/approval_buttons.dart';
import 'package:gia_toc_so/l10n/app_localizations.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/clan_notification.dart';
import '../../viewmodels/notifications_view_model.dart';

/// Một thông báo, chạm vào để đánh dấu đã đọc.
class NotificationCard extends ConsumerWidget {
  const NotificationCard({super.key, required this.notification});

  final ClanNotification notification;

  IconData get _icon => switch (notification.kind) {
    NotificationKind.join => Icons.person_add_alt_1_outlined,
    NotificationKind.anniversary => Icons.local_florist_outlined,
    NotificationKind.birthday => Icons.cake_outlined,
    NotificationKind.member => Icons.how_to_reg_outlined,
    NotificationKind.tree => Icons.account_tree_outlined,
    NotificationKind.heirloom => Icons.photo_library_outlined,
  };

  /// "15 phút trước", "Hôm qua, 19:40" hoặc "14/12/2026".
  String _time(AppLocalizations l10n) {
    final time = notification.time;
    if (time.daysLeft == -1) return '${l10n.yesterday}, ${time.hm}';
    if (time.daysLeft < -1) return time.dmy;
    final passed = DateTime.now().difference(time);
    return passed.inHours > 0
        ? l10n.hoursAgo(passed.inHours)
        : l10n.minutesAgo(passed.inMinutes);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final unread = notification.unread;
    final status = !unread
        ? l10n.read
        : notification.isEvent
        ? l10n.filterEvents
        : notification.accountId != null
        ? l10n.joinRequest
        : l10n.filterClan;
    final isAdmin = ref.watch(activeClanProvider)?.isAdmin ?? false;
    // Chỉ quản trị viên được duyệt; đã xử lý rồi thì không hiện nút nữa.
    final request = ref
        .watch(accountsViewModelProvider)
        .where(
          (account) => account.pending && account.id == notification.accountId,
        )
        .firstOrNull;
    return AppPressable(
      onPressed: () => ref
          .read(notificationsViewModelProvider.notifier)
          .markRead(notification.id),
      child: AppCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.md,
          children: [
            AppIconBox(icon: _icon, size: 40),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.xs,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${notification.title} ',
                          style: text.labelLarge,
                        ),
                        TextSpan(text: notification.body),
                      ],
                    ),
                    style: text.bodyMedium,
                  ),
                  Text('${_time(l10n)} · $status', style: text.bodySmall),
                  if (isAdmin && request != null)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.sm),
                      child: ApprovalButtons(account: request),
                    ),
                ],
              ),
            ),
            // Giữ chỗ cả khi đã đọc để chữ không bị xô.
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(top: AppSpacing.sm),
              decoration: BoxDecoration(
                color: unread ? AppColors.error : null,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
