import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';

import '../../models/clan.dart';

/// Gia huy, tên, số thành viên và số thế hệ; thêm quê quán khi cần.
class ClanSummary extends StatelessWidget {
  const ClanSummary({
    super.key,
    required this.clan,
    required this.crestSize,
    this.showHometown = false,
  });

  final Clan clan;
  final double crestSize;
  final bool showHometown;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = context.textTheme.bodyMedium!.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Row(
      spacing: AppSpacing.md,
      children: [
        AvatarWidget(asset: AppAssets.clanCrest, size: crestSize),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(clan.name, style: context.textTheme.titleMedium),
              if (showHometown)
                Text(l10n.hometownValue(clan.hometown), style: muted),
              Text(
                l10n.clanStats(clan.memberCount, clan.generations),
                style: muted,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
