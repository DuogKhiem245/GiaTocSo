import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Trạng thái yêu cầu tham gia đang chờ duyệt.
class RequestPendingCard extends StatelessWidget {
  const RequestPendingCard({super.key, required this.clanName});

  final String clanName;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: AppCard(
      child: Row(
        spacing: AppSpacing.md,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.warning.withValues(alpha: 0.12),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.warning),
            ),
            child: const Icon(
              Icons.hourglass_top,
              size: 20,
              color: AppColors.warning,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  context.l10n.requestPending,
                  style: context.textTheme.labelLarge,
                ),
                Text(
                  context.l10n.requestPendingBody(clanName),
                  style: context.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
