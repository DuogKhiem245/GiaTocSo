import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/features/clan/views/clan_select_view.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Gia tộc đang sử dụng, chạm để chuyển sang gia tộc khác.
class ClanSwitchPill extends StatelessWidget {
  const ClanSwitchPill({super.key, required this.clan});

  final Clan clan;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      onPressed: () => context.push(const ClanSelectView()),
      child: Container(
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: AppRadius.fullAll,
          border: Border.all(color: colors.outline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.sm,
          children: [
            const Icon(Icons.verified, size: 16, color: AppColors.accent),
            Flexible(
              child: Text(
                '${clan.name} · ${clan.hometown.split(',').first}',
                style: context.textTheme.labelMedium,
              ),
            ),
            Icon(Icons.expand_more, size: 18, color: colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
