// Nút phụ cao 44: nền surface có viền, hoặc nền primary khi filled.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

import 'app_pressable.dart';

class AppSmallButton extends StatelessWidget {
  const AppSmallButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.filled = false,
    this.color,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool filled;

  /// Màu chữ và viền, ví dụ màu lỗi cho nút xoá.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final foreground = filled ? colors.onPrimary : color ?? colors.onSurface;
    return AppPressable(
      onPressed: onPressed,
      child: Container(
        constraints: const BoxConstraints(minHeight: 44),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: filled ? colors.primary : colors.surface,
          borderRadius: AppRadius.mdAll,
          border: filled ? null : Border.all(color: color ?? colors.outline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.sm,
          children: [
            if (icon != null) Icon(icon, size: 18, color: foreground),
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: context.textTheme.labelMedium!.copyWith(
                  color: foreground,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
