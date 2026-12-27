// Screen 30 – Quản lý gia tộc.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/family_tree/views/export_tree_view.dart';
import 'package:gia_toc_so/features/member/views/members_view.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_list_group.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../viewmodels/accounts_view_model.dart';
import 'accounts_view.dart';
import 'invite_view.dart';
import 'widgets/admin_sheets.dart';
import 'widgets/clan_danger_card.dart';
import 'widgets/clan_overview_admin_card.dart';
import 'widgets/transfer_admin_card.dart';

class ClanAdminView extends ConsumerWidget {
  const ClanAdminView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final clan = ref.watch(activeClanProvider);
    // Vừa rời hoặc xóa gia tộc, trang này sắp đóng.
    if (clan == null) return const AppPage(child: SizedBox());
    final pending = ref.watch(pendingCountProvider);
    void openSheet(String title, Widget child) =>
        showAppSheet<void>(context, title: title, child: child);
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(
            title: l10n.manageClan,
            actions: [AppBadge(label: l10n.roleAdmin, filled: true)],
          ),
          ClanOverviewAdminCard(clan: clan),
          AppListGroup(
            title: l10n.adminFunctions,
            children: [
              AppListTile(
                icon: Icons.group_outlined,
                label: l10n.manageMembers,
                onPressed: () => context.push(const MembersView()),
              ),
              AppListTile(
                icon: Icons.account_tree_outlined,
                label: l10n.manageBranches,
                value: l10n.branchCount(clan.branches),
                onPressed: () =>
                    openSheet(l10n.manageBranches, BranchesSheet(clan: clan)),
              ),
              AppListTile(
                icon: Icons.admin_panel_settings_outlined,
                label: l10n.manageAccounts,
                onPressed: () => context.push(const AccountsView()),
              ),
              AppListTile(
                icon: Icons.person_add_alt_1_outlined,
                label: l10n.joinRequests,
                value: pending == 0 ? null : l10n.pendingCount(pending),
                onPressed: () =>
                    context.push(const AccountsView(showPending: true)),
              ),
              AppListTile(
                icon: Icons.qr_code_2,
                label: l10n.inviteMembers,
                onPressed: () => context.push(const InviteView()),
              ),
              AppListTile(
                icon: Icons.history,
                label: l10n.editHistory,
                onPressed: () =>
                    openSheet(l10n.editHistory, const EditHistorySheet()),
              ),
              AppListTile(
                icon: Icons.ios_share,
                label: l10n.exportData,
                onPressed: () => context.push(const ExportTreeView()),
              ),
              AppListTile(
                icon: Icons.lock_outline,
                label: l10n.clanPrivacy,
                onPressed: () =>
                    openSheet(l10n.clanPrivacy, const ClanPrivacySheet()),
              ),
            ],
          ),
          const TransferAdminCard(),
          ClanDangerCard(clan: clan),
          AppGap.vSm,
        ],
      ),
    );
  }
}
