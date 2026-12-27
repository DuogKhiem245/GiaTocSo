import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/clan.dart';
import 'clan_summary.dart';

/// Thẻ gia tộc đã tham gia, chạm để vào. Thẻ đang sử dụng có viền đậm.
class ClanCard extends StatelessWidget {
  const ClanCard({
    super.key,
    required this.clan,
    required this.active,
    required this.onPressed,
  });

  final Clan clan;
  final bool active;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: AppCard(
        highlighted: active,
        child: Column(
          spacing: AppSpacing.md,
          children: [
            Row(
              spacing: AppSpacing.sm,
              children: [
                Expanded(child: ClanSummary(clan: clan, crestSize: 56)),
                Icon(
                  active ? Icons.check_circle : Icons.chevron_right,
                  size: 22,
                  color: active ? colors.primary : colors.onSurfaceVariant,
                ),
              ],
            ),
            Container(height: 1, color: colors.outline),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: AppSpacing.sm,
                children: [
                  AppBadge(
                    label: clan.isAdmin ? l10n.roleAdmin : l10n.roleMember,
                  ),
                  if (active)
                    AppBadge(label: l10n.clanActive, filled: true)
                  else
                    Text(
                      l10n.clanSwitch,
                      style: context.textTheme.labelMedium!.copyWith(
                        color: colors.primary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
