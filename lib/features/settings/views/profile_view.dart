// Screen 34 – Cá nhân.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/features/auth/views/sign_in_view.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/clan/views/clan_select_view.dart';
import 'package:gia_toc_so/features/clan/views/create_clan_view.dart';
import 'package:gia_toc_so/features/clan/views/join_clan_view.dart';
import 'package:gia_toc_so/features/clan_admin/views/clan_admin_view.dart';
import 'package:gia_toc_so/features/family_tree/views/export_tree_view.dart';
import 'package:gia_toc_so/features/notification/views/notifications_view.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_list_group.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:gia_toc_so/shared/widgets/app_tab_page.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../viewmodels/profile_view_model.dart';
import 'security_view.dart';
import 'settings_view.dart';
import 'widgets/linked_member_card.dart';
import 'widgets/profile_card.dart';

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  Future<void> _signOut(BuildContext context, String clan) async {
    final l10n = context.l10n;
    final confirmed = await showConfirm(
      context,
      title: l10n.signOutTitle,
      message: l10n.signOutBody(clan),
      confirmLabel: l10n.signOut,
      destructive: true,
    );
    if (confirmed && context.mounted) {
      context.pushAndClear(const SignInView());
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profile = ref.watch(profileViewModelProvider);
    final (:clans, :activeId) = ref.watch(clansViewModelProvider);
    final clan = clans.where((clan) => clan.id == activeId).firstOrNull;
    void later() => showComingSoon(context);
    void openSettings() => context.push(const SettingsView());
    return AppTabPage(
      children: [
        AppTabHeader(
          title: l10n.tabProfile,
          actions: [
            AppIconButton(
              icon: Icons.settings_outlined,
              label: l10n.settings,
              onPressed: openSettings,
            ),
          ],
        ),
        ProfileCard(profile: profile, clan: clan),
        const LinkedMemberCard(),
        AppListGroup(
          title: l10n.myClan,
          children: [
            if (clan != null)
              AppListTile(
                icon: Icons.account_balance_outlined,
                label: clan.name,
                subtitle: l10n.clanInUse,
                trailing: const Icon(
                  Icons.check_circle,
                  size: 20,
                  color: AppColors.success,
                ),
              ),
            AppListTile(
              icon: Icons.swap_horiz,
              label: l10n.switchClan,
              onPressed: () => context.push(const ClanSelectView()),
            ),
            AppListTile(
              icon: Icons.add_circle_outline,
              label: l10n.createNewClan,
              onPressed: () => context.push(const CreateClanView()),
            ),
            AppListTile(
              icon: Icons.group_add_outlined,
              label: l10n.joinClan,
              onPressed: () => context.push(const JoinClanView()),
            ),
          ],
        ),
        AppListGroup(
          title: l10n.management,
          children: [
            if (clan?.isAdmin ?? false)
              AppListTile(
                icon: Icons.admin_panel_settings_outlined,
                label: l10n.manageClan,
                onPressed: () => context.push(const ClanAdminView()),
              ),
            AppListTile(
              icon: Icons.notifications_none,
              label: l10n.notifications,
              onPressed: () => context.push(const NotificationsView()),
            ),
            AppListTile(
              icon: Icons.ios_share,
              label: l10n.exportTree,
              onPressed: () => context.push(const ExportTreeView()),
            ),
          ],
        ),
        AppListGroup(
          title: l10n.application,
          children: [
            AppListTile(
              icon: Icons.settings_outlined,
              label: l10n.settings,
              onPressed: openSettings,
            ),
            AppListTile(
              icon: Icons.shield_outlined,
              label: l10n.securityAndPrivacy,
              onPressed: () => context.push(const SecurityView()),
            ),
            AppListTile(
              icon: Icons.help_outline,
              label: l10n.helpSupport,
              onPressed: later,
            ),
            AppListTile(
              icon: Icons.info_outline,
              label: l10n.aboutApp,
              onPressed: later,
            ),
          ],
        ),
        AppSmallButton(
          label: l10n.signOut,
          icon: Icons.logout,
          color: AppColors.error,
          onPressed: () => _signOut(context, clan?.name ?? l10n.appTitle),
        ),
      ],
    );
  }
}
