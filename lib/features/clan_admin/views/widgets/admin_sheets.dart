// Nội dung các bảng trượt của trang quản lý gia tộc: chi họ, lịch sử chỉnh
// sửa, quyền riêng tư.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_list_group.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../repositories/clan_admin_repository.dart';

class BranchesSheet extends ConsumerWidget {
  const BranchesSheet({super.key, required this.clan});

  final Clan clan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final infos = ref.read(clanAdminRepositoryProvider).branches(clan.id);
    return AppListGroup(
      children: [
        for (var i = 0; i < clan.branches; i++)
          AppListTile(
            icon: Icons.account_tree_outlined,
            label: l10n.branchValue(i + 1),
            subtitle: switch (infos.elementAtOrNull(i)) {
              null => null,
              final info =>
                '${l10n.branchLeader(info.leader)}\n'
                    '${l10n.memberCount(info.members)}',
            },
          ),
      ],
    );
  }
}

class EditHistorySheet extends ConsumerWidget {
  const EditHistorySheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final edits = ref
        .read(clanAdminRepositoryProvider)
        .recentEdits(ref.watch(activeClanProvider)?.id);
    if (edits.isEmpty) {
      return Text(context.l10n.noEdits, style: context.textTheme.bodySmall);
    }
    return AppListGroup(
      children: [
        for (final edit in edits)
          AppListTile(
            icon: Icons.edit_outlined,
            label: edit.action,
            subtitle: '${edit.author} · ${edit.time.dmy}, ${edit.time.hm}',
          ),
      ],
    );
  }
}

// TODO: lưu các thiết lập này lên máy chủ.
class ClanPrivacySheet extends StatefulWidget {
  const ClanPrivacySheet({super.key});

  @override
  State<ClanPrivacySheet> createState() => _ClanPrivacySheetState();
}

class _ClanPrivacySheetState extends State<ClanPrivacySheet> {
  // Giữ lại sau khi đóng bảng.
  static bool _requireApproval = true;
  static bool _hidePhone = true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppListGroup(
      children: [
        AppSwitchTile(
          icon: Icons.verified_user_outlined,
          label: l10n.requireApproval,
          value: _requireApproval,
          onChanged: (value) => setState(() => _requireApproval = value),
        ),
        AppSwitchTile(
          icon: Icons.phone_disabled_outlined,
          label: l10n.hidePhone,
          value: _hidePhone,
          onChanged: (value) => setState(() => _hidePhone = value),
        ),
      ],
    );
  }
}
