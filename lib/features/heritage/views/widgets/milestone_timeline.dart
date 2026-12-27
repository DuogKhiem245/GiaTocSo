import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_border.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

import '../../models/clan_history.dart';

/// Các cột mốc nối nhau bằng một đường dọc màu vàng đồng.
class MilestoneTimeline extends StatelessWidget {
  const MilestoneTimeline({super.key, required this.milestones});

  final List<Milestone> milestones;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final (index, milestone) in milestones.indexed)
        _MilestoneRow(
          milestone: milestone,
          last: index == milestones.length - 1,
        ),
    ],
  );
}

class _MilestoneRow extends StatelessWidget {
  const _MilestoneRow({required this.milestone, required this.last});

  final Milestone milestone;
  final bool last;

  static const double _dot = 12;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    return Stack(
      children: [
        // Đường dọc đi qua tâm chấm tròn.
        const Positioned(
          left: _dot / 2 - 1,
          top: _dot / 2,
          bottom: 0,
          width: AppBorderWidth.strong,
          child: ColoredBox(color: AppColors.accent),
        ),
        Positioned(
          top: 4,
          width: _dot,
          height: _dot,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: context.colorScheme.primary,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.accent,
                width: AppBorderWidth.strong,
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            left: _dot + AppSpacing.md,
            bottom: last ? 0 : AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                milestone.label.isEmpty
                    ? '${milestone.year}'
                    : '${milestone.year} · ${milestone.label}',
                style: text.labelMedium!.copyWith(
                  color: context.highlightColor,
                ),
              ),
              Text(milestone.title, style: text.labelLarge),
              if (milestone.body.isNotEmpty)
                Text(
                  milestone.body,
                  style: text.bodyMedium!.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
