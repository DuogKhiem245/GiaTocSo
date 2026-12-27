import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';

/// Thẻ giới thiệu gia tộc: gia huy, tên, quê quán và ba con số.
class ClanOverviewCard extends StatelessWidget {
  const ClanOverviewCard({super.key, required this.clan});

  final Clan clan;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final small = text.bodySmall!.copyWith(color: AppColors.onPrimary);
    return ClipRRect(
      borderRadius: AppRadius.xlAll,
      child: Container(
        foregroundDecoration: BoxDecoration(
          borderRadius: AppRadius.xlAll,
          border: Border.all(color: AppColors.accent),
        ),
        color: context.colorScheme.primary,
        child: Stack(
          children: [
            Positioned(
              top: -24,
              right: -24,
              child: Image.asset(AppAssets.motifCard, width: 140, height: 140),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                spacing: AppSpacing.lg,
                children: [
                  Row(
                    spacing: AppSpacing.lg,
                    children: [
                      DecoratedBox(
                        position: DecorationPosition.foreground,
                        decoration: BoxDecoration(
                          borderRadius: AppRadius.lgAll,
                          border: Border.all(color: AppColors.accent),
                        ),
                        child: const AvatarWidget(
                          asset: AppAssets.clanCrest,
                          size: 64,
                          borderRadius: AppRadius.lgAll,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l10n.traditionalTree, style: small),
                            Text(
                              clan.name,
                              style: text.headlineLarge!.copyWith(
                                color: AppColors.onPrimary,
                              ),
                            ),
                            Text(
                              l10n.hometownValue(clan.hometown),
                              style: small,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(height: 1, color: AppColors.accent),
                  IntrinsicHeight(
                    child: Row(
                      children: [
                        _Stat(clan.memberCount, l10n.roleMember),
                        Container(width: 1, color: AppColors.accent),
                        _Stat(clan.generations, l10n.statGenerations),
                        Container(width: 1, color: AppColors.accent),
                        _Stat(clan.branches, l10n.statBranches),
                      ],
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

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    return Expanded(
      child: Column(
        children: [
          Text(
            '$value',
            style: text.titleLarge!.copyWith(color: AppColors.onPrimary),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: text.bodySmall!.copyWith(color: AppColors.onPrimary),
          ),
        ],
      ),
    );
  }
}
