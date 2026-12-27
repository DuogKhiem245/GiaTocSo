import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../viewmodels/accounts_view_model.dart';
import 'edit_clan_form.dart';

/// Tên, mã gia tộc, nút chỉnh sửa và số tài khoản, hồ sơ, yêu cầu chờ duyệt.
class ClanOverviewAdminCard extends ConsumerWidget {
  const ClanOverviewAdminCard({super.key, required this.clan});

  final Clan clan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final pending = ref.watch(pendingCountProvider);
    final accounts = ref.watch(accountsViewModelProvider).length - pending;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              const AvatarWidget(asset: AppAssets.clanCrest, size: 64),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(clan.name, style: text.titleLarge),
                    Text(
                      [
                        if (clan.code.isNotEmpty) l10n.clanCode(clan.code),
                        l10n.memberCount(clan.memberCount),
                      ].join(' · '),
                      style: text.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppSmallButton(
            label: l10n.editClanInfo,
            icon: Icons.edit_outlined,
            onPressed: () => showAppSheet<void>(
              context,
              title: l10n.editClanInfo,
              child: EditClanForm(clan: clan),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.sm,
            children: [
              for (final (value, label) in [
                (accounts, l10n.accounts),
                (clan.memberCount, l10n.treeProfile),
                (pending, l10n.pendingApproval),
              ])
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '$value',
                        style: text.titleMedium!.copyWith(
                          color: context.highlightColor,
                        ),
                      ),
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        style: text.bodySmall,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
