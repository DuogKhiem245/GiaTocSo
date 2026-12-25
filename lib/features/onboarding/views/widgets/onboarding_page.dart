import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';

/// Nội dung một trang: ảnh minh họa, tiêu đề, mô tả.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.body,
  });

  final String image;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: AppSpacing.pagePadding,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Column(
          children: [
            AppCard(
              padding: AppSpacing.md,
              child: ClipRRect(
                borderRadius: AppRadius.lgAll,
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
              ),
            ),
            AppGap.vXl,
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textTheme.headlineLarge,
            ),
            AppGap.vMd,
            Text(
              body,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge!.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
