import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/member.dart';
import 'member_avatar.dart';
import 'member_labels.dart';

/// Ô chọn một trong hai người cần tra vai vế.
class KinshipMemberCard extends StatelessWidget {
  const KinshipMemberCard({
    super.key,
    required this.label,
    required this.member,
    required this.onPressed,
  });

  final String label;
  final Member? member;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppPressable(
      onPressed: onPressed,
      child: AppCard(
        padding: AppSpacing.md,
        child: Row(
          spacing: AppSpacing.md,
          children: [
            if (member == null)
              const AppIconBox(icon: Icons.person_add_alt_1_outlined)
            else
              MemberAvatar(member: member!, size: 44),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: text.bodySmall),
                  Text(
                    member?.nameWithGeneration(l10n) ?? l10n.chooseMember,
                    style: text.labelLarge,
                  ),
                ],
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
