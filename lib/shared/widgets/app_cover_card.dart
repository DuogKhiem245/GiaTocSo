// Thẻ có ảnh bìa rộng ở trên, nội dung ở dưới: nhà thờ tổ, mộ phần.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

import 'app_card.dart';

class AppCoverCard extends StatelessWidget {
  const AppCoverCard({
    super.key,
    required this.asset,
    required this.children,
    this.imageHeight = 180,
  });

  final String asset;
  final List<Widget> children;
  final double imageHeight;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: 0,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.lg - 1),
          ),
          child: Image.asset(asset, height: imageHeight, fit: BoxFit.cover),
        ),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: children,
          ),
        ),
      ],
    ),
  );
}
