import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/shared/widgets/app_text_button.dart';

/// Số trang bên trái, nút "Bỏ qua" bên phải (trang cuối không có).
class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({
    super.key,
    required this.index,
    required this.count,
    required this.onSkip,
  });

  final int index;
  final int count;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final muted = context.colorScheme.onSurfaceVariant;
    return SizedBox(
      height: 48,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${index + 1} / $count',
            style: context.textTheme.labelMedium!.copyWith(color: muted),
          ),
          if (onSkip != null)
            AppTextButton(
              label: context.l10n.skip,
              color: muted,
              onPressed: onSkip!,
            ),
        ],
      ),
    );
  }
}
