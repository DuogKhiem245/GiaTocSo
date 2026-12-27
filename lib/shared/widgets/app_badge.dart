import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

/// Nhãn nhỏ bo tròn: vai trò, loại sự kiện, số ngày còn lại...
class AppBadge extends StatelessWidget {
  const AppBadge({super.key, required this.label, this.filled = false});

  final String label;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: filled ? colors.primaryContainer : null,
        borderRadius: AppRadius.fullAll,
        border: Border.all(
          color: filled ? colors.primaryContainer : colors.outline,
        ),
      ),
      child: Text(
        label,
        style: context.textTheme.labelMedium!.copyWith(color: colors.onSurface),
      ),
    );
  }
}
