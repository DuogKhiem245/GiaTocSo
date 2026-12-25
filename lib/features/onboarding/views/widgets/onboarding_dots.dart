import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

/// Chấm chỉ trang, chấm của trang hiện tại kéo dài ra.
class OnboardingDots extends StatelessWidget {
  const OnboardingDots({super.key, required this.index, required this.count});

  final int index;
  final int count;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    spacing: AppSpacing.sm,
    children: [
      for (var i = 0; i < count; i++)
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: i == index ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: i == index
                ? context.colorScheme.primary
                : context.colorScheme.outline,
            borderRadius: AppRadius.fullAll,
          ),
        ),
    ],
  );
}
