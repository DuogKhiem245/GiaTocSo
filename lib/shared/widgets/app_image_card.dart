// Thẻ có ảnh ở trên, tên và dòng phụ ở dưới: album, kỷ vật.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import 'app_card.dart';
import 'app_pressable.dart';

class AppImageCard extends StatelessWidget {
  const AppImageCard({
    super.key,
    required this.asset,
    required this.title,
    required this.subtitle,
    required this.onPressed,
    this.imageHeight = 112,
    this.duration,
  });

  final String asset;
  final String title;
  final String subtitle;
  final VoidCallback onPressed;
  final double imageHeight;

  /// Thời lượng, chỉ có với video.
  final String? duration;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    return AppPressable(
      onPressed: onPressed,
      child: AppCard(
        padding: 0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg - 1),
              ),
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Image.asset(
                    asset,
                    width: double.infinity,
                    height: imageHeight,
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -0.8), // không cắt mất đầu
                  ),
                  if (duration != null) _Duration(duration!),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.xs,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelLarge,
                  ),
                  Text(subtitle, style: text.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Duration extends StatelessWidget {
  const _Duration(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(AppSpacing.sm),
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
    decoration: const BoxDecoration(
      color: Color(0xB3000000),
      borderRadius: AppRadius.fullAll,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.play_arrow, size: 14, color: AppColors.onPrimary),
        Text(
          label,
          style: context.textTheme.bodySmall!.copyWith(
            color: AppColors.onPrimary,
          ),
        ),
      ],
    ),
  );
}

/// Xếp các thẻ thành hai cột, hai thẻ cùng hàng cao bằng nhau.
class AppTwoColumns extends StatelessWidget {
  const AppTwoColumns({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.md,
    children: [
      for (var i = 0; i < children.length; i += 2)
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              Expanded(child: children[i]),
              Expanded(
                child: i + 1 < children.length
                    ? children[i + 1]
                    : const SizedBox(),
              ),
            ],
          ),
        ),
    ],
  );
}
