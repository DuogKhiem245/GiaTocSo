import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_picker.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_note.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/clan_account.dart';
import '../../viewmodels/accounts_view_model.dart';
import 'account_header.dart';
import 'change_role_form.dart';
import 'clan_role_labels.dart';

/// Tài khoản đang tham gia: vai trò, hồ sơ liên kết, nút liên kết, đổi quyền.
class AccountCard extends ConsumerWidget {
  const AccountCard({super.key, required this.account});

  final ClanAccount account;

  Future<void> _link(BuildContext context, WidgetRef ref) async {
    // Hồ sơ của người còn sống và chưa thuộc tài khoản nào.
    final linkedIds = {
      for (final item in ref.read(accountsViewModelProvider)) item.memberId,
    };
    final picked = await showMemberPicker(
      context,
      title: context.l10n.linkProfile,
      members: [
        for (final member in ref.read(membersViewModelProvider))
          if (!member.deceased && !linkedIds.contains(member.id)) member,
      ],
    );
    final member = picked?.member;
    if (member == null) return;
    ref.read(accountsViewModelProvider.notifier).linkMember(account, member.id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final member = ref.watch(membersViewModelProvider).byId(account.memberId);
    final buttons = [
      if (member == null)
        AppSmallButton(
          label: l10n.link,
          icon: Icons.link,
          onPressed: () => _link(context, ref),
        ),
      // Quyền của Trưởng tộc và của chính mình đổi ở mục chuyển quyền.
      if (account.role != ClanRole.leader && !account.isYou)
        AppSmallButton(
          label: l10n.changeRole,
          icon: Icons.manage_accounts_outlined,
          onPressed: () => showAppSheet<void>(
            context,
            title: l10n.changeRole,
            child: ChangeRoleForm(account: account),
          ),
        ),
    ];
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AccountHeader(
            account: account,
            subtitle: account.isYou ? l10n.you : l10n.accountActive,
            badge: account.role.label(l10n),
            badgeFilled: account.role != ClanRole.member,
          ),
          AppNote(
            icon: member == null ? Icons.link_off : Icons.link,
            text: member == null
                ? l10n.notLinked
                : l10n.linkedTo(
                    '${member.name} '
                    '(${l10n.generationValue(member.generation)} · '
                    '${l10n.branchValue(member.branch)})',
                  ),
            color: member == null ? null : AppColors.success,
          ),
          if (buttons.isNotEmpty)
            Row(
              spacing: AppSpacing.sm,
              children: [for (final button in buttons) Expanded(child: button)],
            ),
        ],
      ),
    );
  }
}
