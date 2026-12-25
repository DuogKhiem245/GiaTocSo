import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Thông báo đã gửi liên kết khôi phục mật khẩu.
class ResetSentCard extends StatelessWidget {
  const ResetSentCard({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.12),
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.success),
      ),
      child: Row(
        spacing: AppSpacing.md,
        children: [
          const Icon(
            Icons.mark_email_read_outlined,
            size: 22,
            color: AppColors.success,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  context.l10n.resetSentTitle,
                  style: context.textTheme.labelLarge,
                ),
                Text(
                  context.l10n.resetSentBody(email),
                  style: context.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
