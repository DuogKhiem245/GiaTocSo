import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Nút đổi người được tưởng niệm.
class MemorialPersonButton extends StatelessWidget {
  const MemorialPersonButton({
    super.key,
    required this.member,
    required this.onPressed,
  });

  final Member member;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = l10n.elder(member.name);
    return AppPressable(
      onPressed: onPressed,
      child: AppCard(
        padding: AppSpacing.md,
        child: Row(
          spacing: AppSpacing.sm,
          children: [
            Icon(Icons.spa_outlined, size: 20, color: context.highlightColor),
            Expanded(
              child: Text(
                '$name · ${l10n.generationOrdinal(member.generation)}',
                style: context.textTheme.labelMedium,
              ),
            ),
            Icon(
              Icons.expand_more,
              size: 20,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
