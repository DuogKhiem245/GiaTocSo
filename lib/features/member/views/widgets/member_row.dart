import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/member.dart';
import '../../viewmodels/members_view_model.dart';
import 'member_avatar.dart';
import 'member_labels.dart';

/// Một thành viên trong danh sách.
class MemberRow extends ConsumerWidget {
  const MemberRow({super.key, required this.member, required this.onPressed});

  final Member member;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final isYou = ref.watch(currentMemberProvider)?.id == member.id;
    final years = member.deceased
        ? member.lifeSpan(l10n)
        : l10n.bornIn('${member.birthYear ?? '?'}');
    return AppPressable(
      onPressed: onPressed,
      child: AppCard(
        padding: AppSpacing.md,
        child: Row(
          spacing: AppSpacing.md,
          children: [
            MemberAvatar(member: member),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xs,
                children: [
                  Wrap(
                    spacing: AppSpacing.sm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(member.name, style: text.labelLarge),
                      if (isYou) AppBadge(label: l10n.you, filled: true),
                    ],
                  ),
                  Text('$years · ${member.place(l10n)}', style: text.bodySmall),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 20,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
