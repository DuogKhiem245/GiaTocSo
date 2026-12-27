import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/notification/viewmodels/notifications_view_model.dart';
import 'package:gia_toc_so/features/notification/views/notifications_view.dart';
import 'package:gia_toc_so/features/settings/viewmodels/profile_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Lời chào, tên người dùng và nút thông báo.
class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final profile = ref.watch(profileViewModelProvider);
    final unread = ref.watch(unreadCountProvider);
    final isAdmin = ref.watch(activeClanProvider)?.isAdmin ?? false;
    return Row(
      spacing: AppSpacing.md,
      children: [
        DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.accent),
          ),
          child: AvatarWidget(
            asset: profile.avatar,
            size: 44,
            borderRadius: AppRadius.fullAll,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.greeting(isAdmin ? l10n.roleAdmin : l10n.roleMember),
                style: text.bodySmall,
              ),
              Text(profile.name, style: text.titleMedium),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            AppIconButton(
              icon: Icons.notifications_none,
              label: l10n.notifications,
              onPressed: () => context.push(const NotificationsView()),
            ),
            if (unread > 0)
              Positioned(top: -2, right: -2, child: _UnreadBadge('$unread')),
          ],
        ),
      ],
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge(this.count);

  final String count;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Container(
      constraints: const BoxConstraints(minWidth: 18),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      decoration: const BoxDecoration(
        color: AppColors.error,
        borderRadius: AppRadius.fullAll,
      ),
      child: Text(
        count,
        textAlign: TextAlign.center,
        style: context.textTheme.bodySmall!.copyWith(
          color: AppColors.onPrimary,
        ),
      ),
    ),
  );
}
