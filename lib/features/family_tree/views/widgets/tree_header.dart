import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/features/member/views/kinship_view.dart';
import 'package:gia_toc_so/features/member/views/members_view.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../export_tree_view.dart';

enum _Option { members, kinship, export }

/// Đầu trang cây gia phả: gia huy, tên gia tộc, nút tìm và tuỳ chọn.
class TreeHeader extends StatelessWidget {
  const TreeHeader({super.key, required this.clan});

  final Clan? clan;

  Future<void> _showOptions(BuildContext context) async {
    final l10n = context.l10n;
    final option = await showOptions(
      context,
      title: l10n.shortcutTree,
      options: _Option.values,
      labelOf: (option) => switch (option) {
        _Option.members => l10n.clanMembers,
        _Option.kinship => l10n.shortcutKinship,
        _Option.export => l10n.exportTree,
      },
    );
    if (option == null || !context.mounted) return;
    switch (option) {
      case _Option.members:
        context.push(const MembersView());
      case _Option.kinship:
        context.push(const KinshipView());
      case _Option.export:
        context.push(const ExportTreeView());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return Row(
      spacing: AppSpacing.sm,
      children: [
        const AvatarWidget(asset: AppAssets.clanCrest, size: 40),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.treeTitle(clan?.name ?? ''), style: text.titleMedium),
              if (clan != null)
                Text(
                  l10n.clanStats(clan!.memberCount, clan!.generations),
                  style: text.bodySmall,
                ),
            ],
          ),
        ),
        AppIconButton(
          icon: Icons.search,
          label: l10n.searchMembers,
          onPressed: () => context.push(const MembersView()),
        ),
        AppIconButton(
          icon: Icons.more_horiz,
          label: l10n.more,
          onPressed: () => _showOptions(context),
        ),
      ],
    );
  }
}
