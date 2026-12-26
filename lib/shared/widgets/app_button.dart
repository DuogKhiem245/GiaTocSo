// Nút bấm dùng chung: nền primary, hoặc chỉ có viền khi outlined.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.outlined = false,
    this.loading = false,
    this.compact = false,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool outlined;
  final bool loading;

  /// Chỉ rộng bằng nội dung, thay vì rộng hết hàng.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final foreground = outlined ? colors.primary : colors.onPrimary;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: loading ? null : onPressed,
      child: Container(
        constraints: const BoxConstraints(minHeight: 52),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: context.colorScheme.primary,
          borderRadius: AppRadius.lgAll,
          border: outlined ? Border.all(color: colors.primary) : null,
        ),
        child: Row(
          mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.sm,
          children: [
            if (loading)
              CupertinoActivityIndicator(color: foreground)
            else if (icon != null)
              Icon(icon, size: 20, color: foreground),
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: context.textTheme.labelLarge!.copyWith(color: foreground),
              ),
            ),
            if (trailingIcon != null)
              Icon(
                trailingIcon,
                size: 18,
                color: context.textTheme.labelLarge!.color,
              ),
          ],
        ),
      ),
    );
  }
}
